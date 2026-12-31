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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance extends Object*)
TYPE
  GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance* = POINTER TO RECORD (Object)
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
  GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sinit: BOOLEAN
  GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sv_instance*: Object
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sget_instance*(): Object; BEGIN GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit(); RETURN GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sv_instance END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sget_instance;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit(); GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sv_instance := v; RETURN v END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sset_instance;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit*();
BEGIN
    IF GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sinit THEN RETURN END
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sinit := TRUE
    Object__clinit()
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__initFields*(this: GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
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
END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__initFields;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit()
        IF (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sget_instance() := GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__new_0__h()
        END
        RETURN jcast_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance(GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__sget_instance())
    RETURN NIL
END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__s_getInstance_0__p;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__init_0__p*(this: GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__initFields(this)
END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__init_0__p;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__new_0__p*(): Object;
  VAR this: GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance
BEGIN
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__clinit()
    NEW(this)
    GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__init_0__p(this)
    RETURN this
END GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__new_0__p;
(*jparams GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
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
    l_BaseX: INT32
    l_BaseY: INT32
    l_Base: Object
    l_index: INT32
    l_stringBuilder: Object
    l_BaseGDGameLayer: Object
    l_e: Object
    jres_N99941: JAny
    jexc_N99941: Object
    jtbrk_N99941: BOOLEAN
    jtcont_N99941: BOOLEAN
  PROCEDURE jtry_N99941();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_BaseRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_BaseRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_BaseX := jr_d2i(l_tempX)
                l_BaseY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Base := jcast_Base(jm_get_3__hIIT__cGDObjectFactory(jgetf_BaseGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_BASE_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cBase(l_Base, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_BaseX, l_BaseY, 201)
                jgetf_customScale__cBase(l_Base) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_BaseGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_BaseGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_BASE_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Base, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_BaseGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BaseGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_BaseGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BaseGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_BaseGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_BaseGDGameLayer)
            END
  END jtry_N99941;
BEGIN
        jtbrk_N99941 := FALSE; jtcont_N99941 := FALSE; jres_N99941 := NIL
        PCALL(jres_N99941, jtry_N99941)
        IF jres_N99941 # NIL THEN
            jexc_N99941 := jr_excObj(jres_N99941)
            IF jisa_Exception(jexc_N99941) THEN
                l_e := jexc_N99941
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99941)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
