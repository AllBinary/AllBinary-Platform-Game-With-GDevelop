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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0GDObjectsFactory extends Object*)
TYPE
  GD0GDObjectsFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_Invader1GDObjectFactory*: Object
    f_Invader2GDObjectFactory*: Object
    f_Invader3GDObjectFactory*: Object
    f_ShipGDObjectFactory*: Object
    f_BackgroundGDObjectFactory*: Object
    f_BulletGDObjectFactory*: Object
    f_LeftGDObjectFactory*: Object
    f_RightGDObjectFactory*: Object
    f_FireGDObjectFactory*: Object
    f_ScoreTEXTGDObjectFactory*: Object
    f_ScoreNUMGDObjectFactory*: Object
    f_UFOGDObjectFactory*: Object
    f_BombGDObjectFactory*: Object
    f_CountGDObjectFactory*: Object
    f_BombTextNUMGDObjectFactory*: Object
    f_BaseGDObjectFactory*: Object
    f_EnemyGDObjectFactoryList*: Object
  END
VAR
  GD0GDObjectsFactory__sinit: BOOLEAN
  GD0GDObjectsFactory__sv_instance*: Object
PROCEDURE GD0GDObjectsFactory__sget_instance*(): Object; BEGIN GD0GDObjectsFactory__clinit(); RETURN GD0GDObjectsFactory__sv_instance END GD0GDObjectsFactory__sget_instance;
PROCEDURE GD0GDObjectsFactory__sset_instance*(v: Object): Object; BEGIN GD0GDObjectsFactory__clinit(); GD0GDObjectsFactory__sv_instance := v; RETURN v END GD0GDObjectsFactory__sset_instance;
PROCEDURE GD0GDObjectsFactory__clinit*();
BEGIN
    IF GD0GDObjectsFactory__sinit THEN RETURN END
    GD0GDObjectsFactory__sinit := TRUE
    Object__clinit()
    GD0GDObjectsFactory__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0GDObjectsFactory__clinit;
PROCEDURE GD0GDObjectsFactory__initFields*(this: GD0GDObjectsFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_Invader1GDObjectFactory := Invader1GDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_Invader2GDObjectFactory := Invader2GDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_Invader3GDObjectFactory := Invader3GDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_ShipGDObjectFactory := ShipGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_BackgroundGDObjectFactory := GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_BulletGDObjectFactory := BulletGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_LeftGDObjectFactory := LeftGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_RightGDObjectFactory := RightGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_FireGDObjectFactory := FireGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_ScoreTEXTGDObjectFactory := ScoreTEXTGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_ScoreNUMGDObjectFactory := ScoreNUMGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_UFOGDObjectFactory := UFOGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_BombGDObjectFactory := BombGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_CountGDObjectFactory := CountGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_BombTextNUMGDObjectFactory := BombTextNUMGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_BaseGDObjectFactory := BaseGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_EnemyGDObjectFactoryList := BasicArrayListD__new_0__h()
END GD0GDObjectsFactory__initFields;
PROCEDURE GD0GDObjectsFactory__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD0GDObjectsFactory__clinit()
        IF (GD0GDObjectsFactory__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0GDObjectsFactory__sget_instance() := GD0GDObjectsFactory__new_0__h()
        END
        RETURN jcast_GD0GDObjectsFactory(GD0GDObjectsFactory__sget_instance())
    RETURN NIL
END GD0GDObjectsFactory__s_getInstanceOrCreate_0__p;
PROCEDURE GD0GDObjectsFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD0GDObjectsFactory__clinit()
        RETURN jcast_GD0GDObjectsFactory(GD0GDObjectsFactory__sget_instance())
    RETURN NIL
END GD0GDObjectsFactory__s_getInstance_0__p;
PROCEDURE GD0GDObjectsFactory__init_0__p*(this: GD0GDObjectsFactory);
BEGIN
    Object__init_0__h(this)
    GD0GDObjectsFactory__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDObjectFactoryList, this.f_Invader1GDObjectFactory)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDObjectFactoryList, this.f_Invader2GDObjectFactory)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDObjectFactoryList, this.f_Invader3GDObjectFactory)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD0GDObjectsFactory__init_0__p;
PROCEDURE GD0GDObjectsFactory__new_0__p*(): Object;
  VAR this: GD0GDObjectsFactory
BEGIN
    GD0GDObjectsFactory__clinit()
    NEW(this)
    GD0GDObjectsFactory__init_0__p(this)
    RETURN this
END GD0GDObjectsFactory__new_0__p;
(*jparams GD0GDObjectsFactory__m_getEnemyIndex_1__pT_rI String*)
PROCEDURE (this: GD0GDObjectsFactory) m_getEnemyIndex_1__pT_rI*(l_name: Object): INT32;
BEGIN
        IF (l_name = jgetf_INVADER1_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN 0
        ELSIF (l_name = jgetf_INVADER2_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN 1
        ELSIF (l_name = jgetf_INVADER3_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN 2
        END
        jr_throw(RuntimeException__new_1__hT(jr_concat(jr_str("Missing index for Name: "), l_name)))
    RETURN 0
END m_getEnemyIndex_1__pT_rI;
(*jparams GD0GDObjectsFactory__m_getEnemyName_1__pT_rT String*)
PROCEDURE (this: GD0GDObjectsFactory) m_getEnemyName_1__pT_rT*(l_name: Object): Object;
BEGIN
        IF (l_name = jgetf_INVADER1_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER1_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        ELSIF (l_name = jgetf_INVADER2_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER2_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        ELSIF (l_name = jgetf_INVADER3_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER3_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        ELSIF jm_equals_1__hT__cString(l_name, jgetf_INVADER1_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER1_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        ELSIF jm_equals_1__hT__cString(l_name, jgetf_INVADER2_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER2_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        ELSIF jm_equals_1__hT__cString(l_name, jgetf_INVADER3_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
            RETURN jgetf_INVADER3_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)
        END
        jr_throw(RuntimeException__new_1__hT(jr_concat(jr_str("Missing Name: "), l_name)))
    RETURN NIL
END m_getEnemyName_1__pT_rT;

(*jclass GD0GDObjectsFactory_Enemy extends GDObject*)
(*jouter GD0GDObjectsFactory_Enemy GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory_Enemy* = POINTER TO RECORD (GDObject)
    f_jouter_GD0GDObjectsFactory_Enemy*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  GD0GDObjectsFactory_Enemy__sinit: BOOLEAN
PROCEDURE GD0GDObjectsFactory_Enemy__clinit*();
BEGIN
    IF GD0GDObjectsFactory_Enemy__sinit THEN RETURN END
    GD0GDObjectsFactory_Enemy__sinit := TRUE
    GDObject__clinit()
END GD0GDObjectsFactory_Enemy__clinit;
PROCEDURE GD0GDObjectsFactory_Enemy__initFields*(this: GD0GDObjectsFactory_Enemy);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END GD0GDObjectsFactory_Enemy__initFields;
PROCEDURE GD0GDObjectsFactory_Enemy__init_5__pOIITT*(this: GD0GDObjectsFactory_Enemy; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object);
BEGIN
    this.f_jouter_GD0GDObjectsFactory_Enemy := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, l_type)
            GD0GDObjectsFactory_Enemy__initFields(this)
END GD0GDObjectsFactory_Enemy__init_5__pOIITT;
PROCEDURE GD0GDObjectsFactory_Enemy__new_5__pOIITT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object): Object;
  VAR this: GD0GDObjectsFactory_Enemy
BEGIN
    GD0GDObjectsFactory_Enemy__clinit()
    NEW(this)
    GD0GDObjectsFactory_Enemy__init_5__pOIITT(this, l_jouter, l_width, l_height, l_name, l_type)
    RETURN this
END GD0GDObjectsFactory_Enemy__new_5__pOIITT;
PROCEDURE (this: GD0GDObjectsFactory_Enemy) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;

(*jclass Invader1 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader1 GD0GDObjectsFactory inner*)
TYPE
  Invader1* = POINTER TO RECORD (GD0GDObjectsFactory_Enemy)
    f_jouter_Invader1*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Invader1__sinit: BOOLEAN
PROCEDURE Invader1__clinit*();
BEGIN
    IF Invader1__sinit THEN RETURN END
    Invader1__sinit := TRUE
    GD0GDObjectsFactory_Enemy__clinit()
END Invader1__clinit;
PROCEDURE Invader1__initFields*(this: Invader1);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_putObj(jr_newObjArray(1), 0, jgetf_INVADER__cGD0SpecialAnimationGlobals(this.f_globals))
END Invader1__initFields;
PROCEDURE Invader1__init_4__pOIIT*(this: Invader1; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Invader1 := l_jouter
            GD0GDObjectsFactory_Enemy__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            Invader1__initFields(this)
END Invader1__init_4__pOIIT;
PROCEDURE Invader1__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Invader1
BEGIN
    Invader1__clinit()
    NEW(this)
    Invader1__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Invader1__new_4__pOIIT;
PROCEDURE (this: Invader1) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN this.f_ANIMATION_NAMES.a[l_index]
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Invader1__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Invader1) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Invader1__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Invader1) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass Invader1GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader1GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader1GDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Invader1GDObjectClassGDObjectFactory*: Object
  END
VAR
  Invader1GDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Invader1GDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Invader1GDObjectClassGDObjectFactory__sinit THEN RETURN END
    Invader1GDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Invader1GDObjectClassGDObjectFactory__clinit;
PROCEDURE Invader1GDObjectClassGDObjectFactory__initFields*(this: Invader1GDObjectClassGDObjectFactory);
BEGIN
END Invader1GDObjectClassGDObjectFactory__initFields;
PROCEDURE Invader1GDObjectClassGDObjectFactory__init_1__pO*(this: Invader1GDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Invader1GDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Invader1GDObjectClassGDObjectFactory__initFields(this)
END Invader1GDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Invader1GDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Invader1GDObjectClassGDObjectFactory
BEGIN
    Invader1GDObjectClassGDObjectFactory__clinit()
    NEW(this)
    Invader1GDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Invader1GDObjectClassGDObjectFactory__new_1__pO;
(*jparams Invader1GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Invader1GDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Invader1__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Invader2 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader2 GD0GDObjectsFactory inner*)
TYPE
  Invader2* = POINTER TO RECORD (GD0GDObjectsFactory_Enemy)
    f_jouter_Invader2*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Invader2__sinit: BOOLEAN
PROCEDURE Invader2__clinit*();
BEGIN
    IF Invader2__sinit THEN RETURN END
    Invader2__sinit := TRUE
    GD0GDObjectsFactory_Enemy__clinit()
END Invader2__clinit;
PROCEDURE Invader2__initFields*(this: Invader2);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Invader2__initFields;
PROCEDURE Invader2__init_4__pOIIT*(this: Invader2; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Invader2 := l_jouter
            GD0GDObjectsFactory_Enemy__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Invader2__initFields(this)
END Invader2__init_4__pOIIT;
PROCEDURE Invader2__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Invader2
BEGIN
    Invader2__clinit()
    NEW(this)
    Invader2__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Invader2__new_4__pOIIT;
PROCEDURE (this: Invader2) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Invader2__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Invader2) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Invader2__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Invader2) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass Invader2GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader2GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader2GDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Invader2GDObjectClassGDObjectFactory*: Object
  END
VAR
  Invader2GDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Invader2GDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Invader2GDObjectClassGDObjectFactory__sinit THEN RETURN END
    Invader2GDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Invader2GDObjectClassGDObjectFactory__clinit;
PROCEDURE Invader2GDObjectClassGDObjectFactory__initFields*(this: Invader2GDObjectClassGDObjectFactory);
BEGIN
END Invader2GDObjectClassGDObjectFactory__initFields;
PROCEDURE Invader2GDObjectClassGDObjectFactory__init_1__pO*(this: Invader2GDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Invader2GDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Invader2GDObjectClassGDObjectFactory__initFields(this)
END Invader2GDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Invader2GDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Invader2GDObjectClassGDObjectFactory
BEGIN
    Invader2GDObjectClassGDObjectFactory__clinit()
    NEW(this)
    Invader2GDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Invader2GDObjectClassGDObjectFactory__new_1__pO;
(*jparams Invader2GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Invader2GDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Invader2__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Invader3 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader3 GD0GDObjectsFactory inner*)
TYPE
  Invader3* = POINTER TO RECORD (GD0GDObjectsFactory_Enemy)
    f_jouter_Invader3*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Invader3__sinit: BOOLEAN
PROCEDURE Invader3__clinit*();
BEGIN
    IF Invader3__sinit THEN RETURN END
    Invader3__sinit := TRUE
    GD0GDObjectsFactory_Enemy__clinit()
END Invader3__clinit;
PROCEDURE Invader3__initFields*(this: Invader3);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Invader3__initFields;
PROCEDURE Invader3__init_4__pOIIT*(this: Invader3; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Invader3 := l_jouter
            GD0GDObjectsFactory_Enemy__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Invader3__initFields(this)
END Invader3__init_4__pOIIT;
PROCEDURE Invader3__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Invader3
BEGIN
    Invader3__clinit()
    NEW(this)
    Invader3__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    RETURN this
END Invader3__new_4__pOIIT;
PROCEDURE (this: Invader3) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Invader3__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Invader3) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Invader3__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Invader3) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass Invader3GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader3GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader3GDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Invader3GDObjectClassGDObjectFactory*: Object
  END
VAR
  Invader3GDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Invader3GDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Invader3GDObjectClassGDObjectFactory__sinit THEN RETURN END
    Invader3GDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Invader3GDObjectClassGDObjectFactory__clinit;
PROCEDURE Invader3GDObjectClassGDObjectFactory__initFields*(this: Invader3GDObjectClassGDObjectFactory);
BEGIN
END Invader3GDObjectClassGDObjectFactory__initFields;
PROCEDURE Invader3GDObjectClassGDObjectFactory__init_1__pO*(this: Invader3GDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Invader3GDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Invader3GDObjectClassGDObjectFactory__initFields(this)
END Invader3GDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Invader3GDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Invader3GDObjectClassGDObjectFactory
BEGIN
    Invader3GDObjectClassGDObjectFactory__clinit()
    NEW(this)
    Invader3GDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Invader3GDObjectClassGDObjectFactory__new_1__pO;
(*jparams Invader3GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Invader3GDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Invader3__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Ship extends GDObject*)
(*jouter Ship GD0GDObjectsFactory inner*)
TYPE
  Ship* = POINTER TO RECORD (GDObject)
    f_jouter_Ship*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Ship__sinit: BOOLEAN
PROCEDURE Ship__clinit*();
BEGIN
    IF Ship__sinit THEN RETURN END
    Ship__sinit := TRUE
    GDObject__clinit()
END Ship__clinit;
PROCEDURE Ship__initFields*(this: Ship);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_putObj(jr_newObjArray(1), 0, jgetf_SHIP__cGD0SpecialAnimationGlobals(this.f_globals))
END Ship__initFields;
PROCEDURE (this: Ship) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Ship__init_4__pOIIT*(this: Ship; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Ship := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Ship__initFields(this)
END Ship__init_4__pOIIT;
PROCEDURE Ship__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Ship
BEGIN
    Ship__clinit()
    NEW(this)
    Ship__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Ship__new_4__pOIIT;
PROCEDURE (this: Ship) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN this.f_ANIMATION_NAMES.a[l_index]
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Ship__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Ship) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Ship__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Ship) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass ShipGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ShipGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ShipGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_ShipGDObjectClassGDObjectFactory*: Object
  END
VAR
  ShipGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE ShipGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF ShipGDObjectClassGDObjectFactory__sinit THEN RETURN END
    ShipGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END ShipGDObjectClassGDObjectFactory__clinit;
PROCEDURE ShipGDObjectClassGDObjectFactory__initFields*(this: ShipGDObjectClassGDObjectFactory);
BEGIN
END ShipGDObjectClassGDObjectFactory__initFields;
PROCEDURE ShipGDObjectClassGDObjectFactory__init_1__pO*(this: ShipGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_ShipGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    ShipGDObjectClassGDObjectFactory__initFields(this)
END ShipGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE ShipGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: ShipGDObjectClassGDObjectFactory
BEGIN
    ShipGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    ShipGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END ShipGDObjectClassGDObjectFactory__new_1__pO;
(*jparams ShipGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: ShipGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Ship__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass GD0GDObjectsFactory_Background extends GDObject*)
(*jouter GD0GDObjectsFactory_Background GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory_Background* = POINTER TO RECORD (GDObject)
    f_jouter_GD0GDObjectsFactory_Background*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  GD0GDObjectsFactory_Background__sinit: BOOLEAN
PROCEDURE GD0GDObjectsFactory_Background__clinit*();
BEGIN
    IF GD0GDObjectsFactory_Background__sinit THEN RETURN END
    GD0GDObjectsFactory_Background__sinit := TRUE
    GDObject__clinit()
END GD0GDObjectsFactory_Background__clinit;
PROCEDURE GD0GDObjectsFactory_Background__initFields*(this: GD0GDObjectsFactory_Background);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END GD0GDObjectsFactory_Background__initFields;
PROCEDURE (this: GD0GDObjectsFactory_Background) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE GD0GDObjectsFactory_Background__init_4__pOIIT*(this: GD0GDObjectsFactory_Background; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_GD0GDObjectsFactory_Background := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            GD0GDObjectsFactory_Background__initFields(this)
END GD0GDObjectsFactory_Background__init_4__pOIIT;
PROCEDURE GD0GDObjectsFactory_Background__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>  VAR this: GD0GDObjectsFactory_Background
BEGIN
    GD0GDObjectsFactory_Background__clinit()
    NEW(this)
    GD0GDObjectsFactory_Background__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END GD0GDObjectsFactory_Background__new_4__pOIIT;
PROCEDURE (this: GD0GDObjectsFactory_Background) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams GD0GDObjectsFactory_Background__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: GD0GDObjectsFactory_Background) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams GD0GDObjectsFactory_Background__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: GD0GDObjectsFactory_Background) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory*: Object
  END
VAR
  GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit THEN RETURN END
    GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit;
PROCEDURE GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields*(this: GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory);
BEGIN
END GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields;
PROCEDURE GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO*(this: GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields(this)
END GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory
BEGIN
    GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__pO;
(*jparams GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN GD0GDObjectsFactory_Background__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass GD0GDObjectsFactory_Bullet extends GDObject*)
(*jouter GD0GDObjectsFactory_Bullet GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory_Bullet* = POINTER TO RECORD (GDObject)
    f_jouter_GD0GDObjectsFactory_Bullet*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  GD0GDObjectsFactory_Bullet__sinit: BOOLEAN
PROCEDURE GD0GDObjectsFactory_Bullet__clinit*();
BEGIN
    IF GD0GDObjectsFactory_Bullet__sinit THEN RETURN END
    GD0GDObjectsFactory_Bullet__sinit := TRUE
    GDObject__clinit()
END GD0GDObjectsFactory_Bullet__clinit;
PROCEDURE GD0GDObjectsFactory_Bullet__initFields*(this: GD0GDObjectsFactory_Bullet);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END GD0GDObjectsFactory_Bullet__initFields;
PROCEDURE (this: GD0GDObjectsFactory_Bullet) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE GD0GDObjectsFactory_Bullet__init_4__pOIIT*(this: GD0GDObjectsFactory_Bullet; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_GD0GDObjectsFactory_Bullet := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            GD0GDObjectsFactory_Bullet__initFields(this)
END GD0GDObjectsFactory_Bullet__init_4__pOIIT;
PROCEDURE GD0GDObjectsFactory_Bullet__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: GD0GDObjectsFactory_Bullet
BEGIN
    GD0GDObjectsFactory_Bullet__clinit()
    NEW(this)
    GD0GDObjectsFactory_Bullet__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END GD0GDObjectsFactory_Bullet__new_4__pOIIT;
PROCEDURE (this: GD0GDObjectsFactory_Bullet) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams GD0GDObjectsFactory_Bullet__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: GD0GDObjectsFactory_Bullet) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams GD0GDObjectsFactory_Bullet__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: GD0GDObjectsFactory_Bullet) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass BulletGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BulletGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BulletGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_BulletGDObjectClassGDObjectFactory*: Object
  END
VAR
  BulletGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE BulletGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF BulletGDObjectClassGDObjectFactory__sinit THEN RETURN END
    BulletGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END BulletGDObjectClassGDObjectFactory__clinit;
PROCEDURE BulletGDObjectClassGDObjectFactory__initFields*(this: BulletGDObjectClassGDObjectFactory);
BEGIN
END BulletGDObjectClassGDObjectFactory__initFields;
PROCEDURE BulletGDObjectClassGDObjectFactory__init_1__pO*(this: BulletGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_BulletGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    BulletGDObjectClassGDObjectFactory__initFields(this)
END BulletGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE BulletGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: BulletGDObjectClassGDObjectFactory
BEGIN
    BulletGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    BulletGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END BulletGDObjectClassGDObjectFactory__new_1__pO;
(*jparams BulletGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: BulletGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN GD0GDObjectsFactory_Bullet__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Left extends GDObject*)
(*jouter Left GD0GDObjectsFactory inner*)
TYPE
  Left* = POINTER TO RECORD (GDObject)
    f_jouter_Left*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Left__sinit: BOOLEAN
PROCEDURE Left__clinit*();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>BEGIN
    IF Left__sinit THEN RETURN END
    Left__sinit := TRUE
    GDObject__clinit()
END Left__clinit;
PROCEDURE Left__initFields*(this: Left);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Left__initFields;
PROCEDURE (this: Left) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Left__init_4__pOIIT*(this: Left; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Left := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Left__initFields(this)
END Left__init_4__pOIIT;
PROCEDURE Left__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Left
BEGIN
    Left__clinit()
    NEW(this)
    Left__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Left__new_4__pOIIT;
PROCEDURE (this: Left) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Left__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Left) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Left__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Left) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass LeftGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter LeftGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  LeftGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_LeftGDObjectClassGDObjectFactory*: Object
  END
VAR
  LeftGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE LeftGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF LeftGDObjectClassGDObjectFactory__sinit THEN RETURN END
    LeftGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END LeftGDObjectClassGDObjectFactory__clinit;
PROCEDURE LeftGDObjectClassGDObjectFactory__initFields*(this: LeftGDObjectClassGDObjectFactory);
BEGIN
END LeftGDObjectClassGDObjectFactory__initFields;
PROCEDURE LeftGDObjectClassGDObjectFactory__init_1__pO*(this: LeftGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_LeftGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    LeftGDObjectClassGDObjectFactory__initFields(this)
END LeftGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE LeftGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: LeftGDObjectClassGDObjectFactory
BEGIN
    LeftGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    LeftGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END LeftGDObjectClassGDObjectFactory__new_1__pO;
(*jparams LeftGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: LeftGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Left__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Right extends GDObject*)
(*jouter Right GD0GDObjectsFactory inner*)
TYPE
  Right* = POINTER TO RECORD (GDObject)
    f_jouter_Right*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Right__sinit: BOOLEAN
PROCEDURE Right__clinit*();
BEGIN
    IF Right__sinit THEN RETURN END
    Right__sinit := TRUE
    GDObject__clinit()
END Right__clinit;
PROCEDURE Right__initFields*(this: Right);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Right__initFields;
PROCEDURE (this: Right) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Right__init_4__pOIIT*(this: Right; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Right := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Right__initFields(this)
END Right__init_4__pOIIT;
PROCEDURE Right__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Right
BEGIN
    Right__clinit()
    NEW(this)
    Right__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Right__new_4__pOIIT;
PROCEDURE (this: Right) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Right__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Right) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Right__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Right) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass RightGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter RightGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  RightGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_RightGDObjectClassGDObjectFactory*: Object
  END
VAR
  RightGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE RightGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF RightGDObjectClassGDObjectFactory__sinit THEN RETURN END
    RightGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END RightGDObjectClassGDObjectFactory__clinit;
PROCEDURE RightGDObjectClassGDObjectFactory__initFields*(this: RightGDObjectClassGDObjectFactory);
BEGIN
END RightGDObjectClassGDObjectFactory__initFields;
PROCEDURE RightGDObjectClassGDObjectFactory__init_1__pO*(this: RightGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_RightGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    RightGDObjectClassGDObjectFactory__initFields(this)
END RightGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE RightGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: RightGDObjectClassGDObjectFactory
BEGIN
    RightGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    RightGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END RightGDObjectClassGDObjectFactory__new_1__pO;
(*jparams RightGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: RightGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Right__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Fire extends GDObject*)
(*jouter Fire GD0GDObjectsFactory inner*)
TYPE
  Fire* = POINTER TO RECORD (GDObject)
    f_jouter_Fire*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Fire__sinit: BOOLEAN
PROCEDURE Fire__clinit*();
BEGIN
    IF Fire__sinit THEN RETURN END
    Fire__sinit := TRUE
    GDObject__clinit()
END Fire__clinit;
PROCEDURE Fire__initFields*(this: Fire);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Fire__initFields;
PROCEDURE (this: Fire) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>END m_reset_0__p_rV;
PROCEDURE Fire__init_4__pOIIT*(this: Fire; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Fire := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Fire__initFields(this)
END Fire__init_4__pOIIT;
PROCEDURE Fire__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Fire
BEGIN
    Fire__clinit()
    NEW(this)
    Fire__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Fire__new_4__pOIIT;
PROCEDURE (this: Fire) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Fire__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Fire) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Fire__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Fire) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass FireGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter FireGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  FireGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_FireGDObjectClassGDObjectFactory*: Object
  END
VAR
  FireGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE FireGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF FireGDObjectClassGDObjectFactory__sinit THEN RETURN END
    FireGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END FireGDObjectClassGDObjectFactory__clinit;
PROCEDURE FireGDObjectClassGDObjectFactory__initFields*(this: FireGDObjectClassGDObjectFactory);
BEGIN
END FireGDObjectClassGDObjectFactory__initFields;
PROCEDURE FireGDObjectClassGDObjectFactory__init_1__pO*(this: FireGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_FireGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    FireGDObjectClassGDObjectFactory__initFields(this)
END FireGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE FireGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: FireGDObjectClassGDObjectFactory
BEGIN
    FireGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    FireGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END FireGDObjectClassGDObjectFactory__new_1__pO;
(*jparams FireGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: FireGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Fire__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass ScoreTEXT extends GDObject*)
(*jouter ScoreTEXT GD0GDObjectsFactory inner*)
TYPE
  ScoreTEXT* = POINTER TO RECORD (GDObject)
    f_jouter_ScoreTEXT*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  ScoreTEXT__sinit: BOOLEAN
PROCEDURE ScoreTEXT__clinit*();
BEGIN
    IF ScoreTEXT__sinit THEN RETURN END
    ScoreTEXT__sinit := TRUE
    GDObject__clinit()
END ScoreTEXT__clinit;
PROCEDURE ScoreTEXT__initFields*(this: ScoreTEXT);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END ScoreTEXT__initFields;
PROCEDURE (this: ScoreTEXT) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE ScoreTEXT__init_4__pOIIT*(this: ScoreTEXT; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_ScoreTEXT := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            ScoreTEXT__initFields(this)
END ScoreTEXT__init_4__pOIIT;
PROCEDURE ScoreTEXT__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: ScoreTEXT
BEGIN
    ScoreTEXT__clinit()
    NEW(this)
    ScoreTEXT__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END ScoreTEXT__new_4__pOIIT;

(*jclass ScoreTEXTGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ScoreTEXTGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ScoreTEXTGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_ScoreTEXTGDObjectClassGDObjectFactory*: Object
  END
VAR
  ScoreTEXTGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF ScoreTEXTGDObjectClassGDObjectFactory__sinit THEN RETURN END
    ScoreTEXTGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END ScoreTEXTGDObjectClassGDObjectFactory__clinit;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory__initFields*(this: ScoreTEXTGDObjectClassGDObjectFactory);
BEGIN
END ScoreTEXTGDObjectClassGDObjectFactory__initFields;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory__init_1__pO*(this: ScoreTEXTGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_ScoreTEXTGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    ScoreTEXTGDObjectClassGDObjectFactory__initFields(this)
END ScoreTEXTGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: ScoreTEXTGDObjectClassGDObjectFactory
BEGIN
    ScoreTEXTGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    ScoreTEXTGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END ScoreTEXTGDObjectClassGDObjectFactory__new_1__pO;
(*jparams ScoreTEXTGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: ScoreTEXTGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN ScoreTEXT__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass ScoreNUM extends GDObject*)
(*jouter ScoreNUM GD0GDObjectsFactory inner*)
TYPE
  ScoreNUM* = POINTER TO RECORD (GDObject)
    f_jouter_ScoreNUM*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  ScoreNUM__sinit: BOOLEAN
PROCEDURE ScoreNUM__clinit*();
BEGIN
    IF ScoreNUM__sinit THEN RETURN END
    ScoreNUM__sinit := TRUE
    GDObject__clinit()
END ScoreNUM__clinit;
PROCEDURE ScoreNUM__initFields*(this: ScoreNUM);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END ScoreNUM__initFields;
PROCEDURE (this: ScoreNUM) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE ScoreNUM__init_4__pOIIT*(this: ScoreNUM; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_ScoreNUM := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            ScoreNUM__initFields(this)
END ScoreNUM__init_4__pOIIT;
PROCEDURE ScoreNUM__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: ScoreNUM
BEGIN
    ScoreNUM__clinit()
    NEW(this)
    ScoreNUM__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END ScoreNUM__new_4__pOIIT;

(*jclass ScoreNUMGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ScoreNUMGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ScoreNUMGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_ScoreNUMGDObjectClassGDObjectFactory*: Object
  END
VAR
  ScoreNUMGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF ScoreNUMGDObjectClassGDObjectFactory__sinit THEN RETURN END
    ScoreNUMGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END ScoreNUMGDObjectClassGDObjectFactory__clinit;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory__initFields*(this: ScoreNUMGDObjectClassGDObjectFactory);
BEGIN
END ScoreNUMGDObjectClassGDObjectFactory__initFields;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory__init_1__pO*(this: ScoreNUMGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_ScoreNUMGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    ScoreNUMGDObjectClassGDObjectFactory__initFields(this)
END ScoreNUMGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: ScoreNUMGDObjectClassGDObjectFactory
BEGIN
    ScoreNUMGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    ScoreNUMGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END ScoreNUMGDObjectClassGDObjectFactory__new_1__pO;
(*jparams ScoreNUMGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: ScoreNUMGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN ScoreNUM__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>
(*jclass UFO extends GDObject*)
(*jouter UFO GD0GDObjectsFactory inner*)
TYPE
  UFO* = POINTER TO RECORD (GDObject)
    f_jouter_UFO*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  UFO__sinit: BOOLEAN
PROCEDURE UFO__clinit*();
BEGIN
    IF UFO__sinit THEN RETURN END
    UFO__sinit := TRUE
    GDObject__clinit()
END UFO__clinit;
PROCEDURE UFO__initFields*(this: UFO);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END UFO__initFields;
PROCEDURE (this: UFO) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE UFO__init_4__pOIIT*(this: UFO; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_UFO := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            UFO__initFields(this)
END UFO__init_4__pOIIT;
PROCEDURE UFO__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: UFO
BEGIN
    UFO__clinit()
    NEW(this)
    UFO__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END UFO__new_4__pOIIT;
PROCEDURE (this: UFO) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams UFO__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: UFO) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams UFO__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: UFO) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass UFOGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter UFOGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  UFOGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_UFOGDObjectClassGDObjectFactory*: Object
  END
VAR
  UFOGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE UFOGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF UFOGDObjectClassGDObjectFactory__sinit THEN RETURN END
    UFOGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END UFOGDObjectClassGDObjectFactory__clinit;
PROCEDURE UFOGDObjectClassGDObjectFactory__initFields*(this: UFOGDObjectClassGDObjectFactory);
BEGIN
END UFOGDObjectClassGDObjectFactory__initFields;
PROCEDURE UFOGDObjectClassGDObjectFactory__init_1__pO*(this: UFOGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_UFOGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    UFOGDObjectClassGDObjectFactory__initFields(this)
END UFOGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE UFOGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: UFOGDObjectClassGDObjectFactory
BEGIN
    UFOGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    UFOGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END UFOGDObjectClassGDObjectFactory__new_1__pO;
(*jparams UFOGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: UFOGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN UFO__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Bomb extends GDObject*)
(*jouter Bomb GD0GDObjectsFactory inner*)
TYPE
  Bomb* = POINTER TO RECORD (GDObject)
    f_jouter_Bomb*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Bomb__sinit: BOOLEAN
PROCEDURE Bomb__clinit*();
BEGIN
    IF Bomb__sinit THEN RETURN END
    Bomb__sinit := TRUE
    GDObject__clinit()
END Bomb__clinit;
PROCEDURE Bomb__initFields*(this: Bomb);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Bomb__initFields;
PROCEDURE (this: Bomb) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Bomb__init_4__pOIIT*(this: Bomb; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Bomb := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Bomb__initFields(this)
END Bomb__init_4__pOIIT;
PROCEDURE Bomb__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Bomb
BEGIN
    Bomb__clinit()
    NEW(this)
    Bomb__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Bomb__new_4__pOIIT;
PROCEDURE (this: Bomb) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Bomb__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Bomb) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Bomb__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Bomb) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass BombGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BombGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BombGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_BombGDObjectClassGDObjectFactory*: Object
  END
VAR
  BombGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE BombGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF BombGDObjectClassGDObjectFactory__sinit THEN RETURN END
    BombGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END BombGDObjectClassGDObjectFactory__clinit;
PROCEDURE BombGDObjectClassGDObjectFactory__initFields*(this: BombGDObjectClassGDObjectFactory);
BEGIN
END BombGDObjectClassGDObjectFactory__initFields;
PROCEDURE BombGDObjectClassGDObjectFactory__init_1__pO*(this: BombGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_BombGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    BombGDObjectClassGDObjectFactory__initFields(this)
END BombGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE BombGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: BombGDObjectClassGDObjectFactory
BEGIN
    BombGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    BombGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END BombGDObjectClassGDObjectFactory__new_1__pO;
(*jparams BombGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: BombGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Bomb__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Count extends GDObject*)
(*jouter Count GD0GDObjectsFactory inner*)
TYPE
  Count* = POINTER TO RECORD (GDObject)
    f_jouter_Count*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  Count__sinit: BOOLEAN
PROCEDURE Count__clinit*();
BEGIN
    IF Count__sinit THEN RETURN END
    Count__sinit := TRUE
    GDObject__clinit()
END Count__clinit;
PROCEDURE Count__initFields*(this: Count);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>END Count__initFields;
PROCEDURE (this: Count) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Count__init_4__pOIIT*(this: Count; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Count := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            Count__initFields(this)
END Count__init_4__pOIIT;
PROCEDURE Count__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Count
BEGIN
    Count__clinit()
    NEW(this)
    Count__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Count__new_4__pOIIT;

(*jclass CountGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter CountGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  CountGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_CountGDObjectClassGDObjectFactory*: Object
  END
VAR
  CountGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE CountGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF CountGDObjectClassGDObjectFactory__sinit THEN RETURN END
    CountGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END CountGDObjectClassGDObjectFactory__clinit;
PROCEDURE CountGDObjectClassGDObjectFactory__initFields*(this: CountGDObjectClassGDObjectFactory);
BEGIN
END CountGDObjectClassGDObjectFactory__initFields;
PROCEDURE CountGDObjectClassGDObjectFactory__init_1__pO*(this: CountGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_CountGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    CountGDObjectClassGDObjectFactory__initFields(this)
END CountGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE CountGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: CountGDObjectClassGDObjectFactory
BEGIN
    CountGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    CountGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END CountGDObjectClassGDObjectFactory__new_1__pO;
(*jparams CountGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: CountGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Count__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass BombTextNUM extends GDObject*)
(*jouter BombTextNUM GD0GDObjectsFactory inner*)
TYPE
  BombTextNUM* = POINTER TO RECORD (GDObject)
    f_jouter_BombTextNUM*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  BombTextNUM__sinit: BOOLEAN
PROCEDURE BombTextNUM__clinit*();
BEGIN
    IF BombTextNUM__sinit THEN RETURN END
    BombTextNUM__sinit := TRUE
    GDObject__clinit()
END BombTextNUM__clinit;
PROCEDURE BombTextNUM__initFields*(this: BombTextNUM);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END BombTextNUM__initFields;
PROCEDURE (this: BombTextNUM) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE BombTextNUM__init_4__pOIIT*(this: BombTextNUM; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_BombTextNUM := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            BombTextNUM__initFields(this)
END BombTextNUM__init_4__pOIIT;
PROCEDURE BombTextNUM__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: BombTextNUM
BEGIN
    BombTextNUM__clinit()
    NEW(this)
    BombTextNUM__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END BombTextNUM__new_4__pOIIT;

(*jclass BombTextNUMGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BombTextNUMGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BombTextNUMGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_BombTextNUMGDObjectClassGDObjectFactory*: Object
  END
VAR
  BombTextNUMGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF BombTextNUMGDObjectClassGDObjectFactory__sinit THEN RETURN END
    BombTextNUMGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END BombTextNUMGDObjectClassGDObjectFactory__clinit;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory__initFields*(this: BombTextNUMGDObjectClassGDObjectFactory);
BEGIN
END BombTextNUMGDObjectClassGDObjectFactory__initFields;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory__init_1__pO*(this: BombTextNUMGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_BombTextNUMGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    BombTextNUMGDObjectClassGDObjectFactory__initFields(this)
END BombTextNUMGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: BombTextNUMGDObjectClassGDObjectFactory
BEGIN
    BombTextNUMGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    BombTextNUMGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END BombTextNUMGDObjectClassGDObjectFactory__new_1__pO;
(*jparams BombTextNUMGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: BombTextNUMGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN BombTextNUM__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Base extends GDObject*)
(*jouter Base GD0GDObjectsFactory inner*)
TYPE
  Base* = POINTER TO RECORD (GDObject)
    f_jouter_Base*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  Base__sinit: BOOLEAN
PROCEDURE Base__clinit*();
BEGIN
    IF Base__sinit THEN RETURN END
    Base__sinit := TRUE
    GDObject__clinit()
END Base__clinit;
PROCEDURE Base__initFields*(this: Base);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END Base__initFields;
PROCEDURE (this: Base) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Base__init_4__pOIIT*(this: Base; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Base := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__s_getInstance_0__h()))
            Base__initFields(this)
END Base__init_4__pOIIT;
PROCEDURE Base__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Base
BEGIN
    Base__clinit()
    NEW(this)
    Base__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Base__new_4__pOIIT;
PROCEDURE (this: Base) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams Base__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: Base) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams Base__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: Base) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass BaseGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BaseGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BaseGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_BaseGDObjectClassGDObjectFactory*: Object
  END
VAR
  BaseGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE BaseGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF BaseGDObjectClassGDObjectFactory__sinit THEN RETURN END
    BaseGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END BaseGDObjectClassGDObjectFactory__clinit;
PROCEDURE BaseGDObjectClassGDObjectFactory__initFields*(this: BaseGDObjectClassGDObjectFactory);
BEGIN
END BaseGDObjectClassGDObjectFactory__initFields;
PROCEDURE BaseGDObjectClassGDObjectFactory__init_1__pO*(this: BaseGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_BaseGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    BaseGDObjectClassGDObjectFactory__initFields(this)
END BaseGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE BaseGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: BaseGDObjectClassGDObjectFactory
BEGIN
    BaseGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    BaseGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END BaseGDObjectClassGDObjectFactory__new_1__pO;
(*jparams BaseGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: BaseGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>BEGIN
            RETURN Base__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1GDObjectsFactory extends Object*)
TYPE
  GD1GDObjectsFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_BackgroundGDObjectFactory*: Object
    f_TitleGDObjectFactory*: Object
    f_Instruction1GDObjectFactory*: Object
    f_Instruction2GDObjectFactory*: Object
    f_Instruction1bGDObjectFactory*: Object
  END
VAR
  GD1GDObjectsFactory__sinit: BOOLEAN
  GD1GDObjectsFactory__sv_instance*: Object
PROCEDURE GD1GDObjectsFactory__sget_instance*(): Object; BEGIN GD1GDObjectsFactory__clinit(); RETURN GD1GDObjectsFactory__sv_instance END GD1GDObjectsFactory__sget_instance;
PROCEDURE GD1GDObjectsFactory__sset_instance*(v: Object): Object; BEGIN GD1GDObjectsFactory__clinit(); GD1GDObjectsFactory__sv_instance := v; RETURN v END GD1GDObjectsFactory__sset_instance;
PROCEDURE GD1GDObjectsFactory__clinit*();
BEGIN
    IF GD1GDObjectsFactory__sinit THEN RETURN END
    GD1GDObjectsFactory__sinit := TRUE
    Object__clinit()
    GD1GDObjectsFactory__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1GDObjectsFactory__clinit;
PROCEDURE GD1GDObjectsFactory__initFields*(this: GD1GDObjectsFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_BackgroundGDObjectFactory := GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_TitleGDObjectFactory := TitleGDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_Instruction1GDObjectFactory := Instruction1GDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_Instruction2GDObjectFactory := Instruction2GDObjectClassGDObjectFactory__new_1__hO(this)
    this.f_Instruction1bGDObjectFactory := Instruction1bGDObjectClassGDObjectFactory__new_1__hO(this)
END GD1GDObjectsFactory__initFields;
PROCEDURE GD1GDObjectsFactory__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD1GDObjectsFactory__clinit()
        IF (GD1GDObjectsFactory__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1GDObjectsFactory__sget_instance() := GD1GDObjectsFactory__new_0__h()
        END
        RETURN jcast_GD1GDObjectsFactory(GD1GDObjectsFactory__sget_instance())
    RETURN NIL
END GD1GDObjectsFactory__s_getInstanceOrCreate_0__p;
PROCEDURE GD1GDObjectsFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD1GDObjectsFactory__clinit()
        RETURN jcast_GD1GDObjectsFactory(GD1GDObjectsFactory__sget_instance())
    RETURN NIL
END GD1GDObjectsFactory__s_getInstance_0__p;
PROCEDURE GD1GDObjectsFactory__init_0__p*(this: GD1GDObjectsFactory);
BEGIN
    Object__init_0__h(this)
    GD1GDObjectsFactory__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD1GDObjectsFactory__init_0__p;
PROCEDURE GD1GDObjectsFactory__new_0__p*(): Object;
  VAR this: GD1GDObjectsFactory
BEGIN
    GD1GDObjectsFactory__clinit()
    NEW(this)
    GD1GDObjectsFactory__init_0__p(this)
    RETURN this
END GD1GDObjectsFactory__new_0__p;

(*jclass GD1GDObjectsFactory_Enemy extends GDObject*)
(*jouter GD1GDObjectsFactory_Enemy GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory_Enemy* = POINTER TO RECORD (GDObject)
    f_jouter_GD1GDObjectsFactory_Enemy*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  GD1GDObjectsFactory_Enemy__sinit: BOOLEAN
PROCEDURE GD1GDObjectsFactory_Enemy__clinit*();
BEGIN
    IF GD1GDObjectsFactory_Enemy__sinit THEN RETURN END
    GD1GDObjectsFactory_Enemy__sinit := TRUE
    GDObject__clinit()
END GD1GDObjectsFactory_Enemy__clinit;
PROCEDURE GD1GDObjectsFactory_Enemy__initFields*(this: GD1GDObjectsFactory_Enemy);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END GD1GDObjectsFactory_Enemy__initFields;
PROCEDURE GD1GDObjectsFactory_Enemy__init_5__pOIITT*(this: GD1GDObjectsFactory_Enemy; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object);
BEGIN
    this.f_jouter_GD1GDObjectsFactory_Enemy := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, l_type)
            GD1GDObjectsFactory_Enemy__initFields(this)
END GD1GDObjectsFactory_Enemy__init_5__pOIITT;
PROCEDURE GD1GDObjectsFactory_Enemy__new_5__pOIITT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object): Object;
  VAR this: GD1GDObjectsFactory_Enemy
BEGIN
    GD1GDObjectsFactory_Enemy__clinit()
    NEW(this)
    GD1GDObjectsFactory_Enemy__init_5__pOIITT(this, l_jouter, l_width, l_height, l_name, l_type)
    RETURN this
END GD1GDObjectsFactory_Enemy__new_5__pOIITT;
PROCEDURE (this: GD1GDObjectsFactory_Enemy) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;

(*jclass GD1GDObjectsFactory_Background extends GDObject*)
(*jouter GD1GDObjectsFactory_Background GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory_Background* = POINTER TO RECORD (GDObject)
    f_jouter_GD1GDObjectsFactory_Background*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
    f_ANIMATION_NAMES*: JObjArray
  END
VAR
  GD1GDObjectsFactory_Background__sinit: BOOLEAN
PROCEDURE GD1GDObjectsFactory_Background__clinit*();
BEGIN
    IF GD1GDObjectsFactory_Background__sinit THEN RETURN END
    GD1GDObjectsFactory_Background__sinit := TRUE
    GDObject__clinit()
END GD1GDObjectsFactory_Background__clinit;
PROCEDURE GD1GDObjectsFactory_Background__initFields*(this: GD1GDObjectsFactory_Background);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
    this.f_ANIMATION_NAMES := jr_newObjArray(0)
END GD1GDObjectsFactory_Background__initFields;
PROCEDURE (this: GD1GDObjectsFactory_Background) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE GD1GDObjectsFactory_Background__init_4__pOIIT*(this: GD1GDObjectsFactory_Background; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_GD1GDObjectsFactory_Background := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_SPRITE__cGD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals__s_getInstance_0__h()))
            GD1GDObjectsFactory_Background__initFields(this)
END GD1GDObjectsFactory_Background__init_4__pOIIT;
PROCEDURE GD1GDObjectsFactory_Background__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: GD1GDObjectsFactory_Background
BEGIN
    GD1GDObjectsFactory_Background__clinit()
    NEW(this)
    GD1GDObjectsFactory_Background__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END GD1GDObjectsFactory_Background__new_4__pOIIT;
PROCEDURE (this: GD1GDObjectsFactory_Background) m_getAnimationFromIndex_1__pI_rT*(l_index: INT32): Object;
BEGIN
            RETURN jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    RETURN NIL
END m_getAnimationFromIndex_1__pI_rT;
(*jparams GD1GDObjectsFactory_Background__m_getAnimation_1__pT_rT String*)
PROCEDURE (this: GD1GDObjectsFactory_Background) m_getAnimation_1__pT_rT*(l_animationName: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (jm_compareTo_2__hTT__cTsUtil(this.f_tsUtil, this.f_ANIMATION_NAMES.a[l_index], l_animationName) = 0) THEN
                    RETURN this.f_ANIMATION_NAMES.a[l_index]
                END
                l_index := l_index + 1
            END
            jr_throw(RuntimeException__new_1__hT(l_animationName))
    RETURN NIL
END m_getAnimation_1__pT_rT;
(*jparams GD1GDObjectsFactory_Background__m_setAnimation_1__pT_rZ String*)
PROCEDURE (this: GD1GDObjectsFactory_Background) m_setAnimation_1__pT_rZ*(l_animationName: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
            l_size := jr_alen(this.f_ANIMATION_NAMES)
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                IF (this.f_ANIMATION_NAMES.a[l_index] = l_animationName) THEN
                    IF (this.f_animation # l_index) THEN
                        this.f_animation := l_index
                        RETURN TRUE
                    ELSIF (jr_alen(this.f_ANIMATION_NAMES) = 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
                END
                l_index := l_index + 1
            END
            RETURN FALSE
    RETURN FALSE
END m_setAnimation_1__pT_rZ;

(*jclass GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory*: Object
  END
VAR
  GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit THEN RETURN END
    GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit;
PROCEDURE GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields*(this: GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>BEGIN
END GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields;
PROCEDURE GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO*(this: GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__initFields(this)
END GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory
BEGIN
    GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__new_1__pO;
(*jparams GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN GD1GDObjectsFactory_Background__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Title extends GDObject*)
(*jouter Title GD1GDObjectsFactory inner*)
TYPE
  Title* = POINTER TO RECORD (GDObject)
    f_jouter_Title*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  Title__sinit: BOOLEAN
PROCEDURE Title__clinit*();
BEGIN
    IF Title__sinit THEN RETURN END
    Title__sinit := TRUE
    GDObject__clinit()
END Title__clinit;
PROCEDURE Title__initFields*(this: Title);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END Title__initFields;
PROCEDURE (this: Title) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Title__init_4__pOIIT*(this: Title; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Title := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            Title__initFields(this)
END Title__init_4__pOIIT;
PROCEDURE Title__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Title
BEGIN
    Title__clinit()
    NEW(this)
    Title__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Title__new_4__pOIIT;

(*jclass TitleGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter TitleGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  TitleGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_TitleGDObjectClassGDObjectFactory*: Object
  END
VAR
  TitleGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE TitleGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF TitleGDObjectClassGDObjectFactory__sinit THEN RETURN END
    TitleGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END TitleGDObjectClassGDObjectFactory__clinit;
PROCEDURE TitleGDObjectClassGDObjectFactory__initFields*(this: TitleGDObjectClassGDObjectFactory);
BEGIN
END TitleGDObjectClassGDObjectFactory__initFields;
PROCEDURE TitleGDObjectClassGDObjectFactory__init_1__pO*(this: TitleGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_TitleGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    TitleGDObjectClassGDObjectFactory__initFields(this)
END TitleGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE TitleGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: TitleGDObjectClassGDObjectFactory
BEGIN
    TitleGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    TitleGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END TitleGDObjectClassGDObjectFactory__new_1__pO;
(*jparams TitleGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: TitleGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Title__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Instruction1 extends GDObject*)
(*jouter Instruction1 GD1GDObjectsFactory inner*)
TYPE
  Instruction1* = POINTER TO RECORD (GDObject)
    f_jouter_Instruction1*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  Instruction1__sinit: BOOLEAN
PROCEDURE Instruction1__clinit*();
BEGIN
    IF Instruction1__sinit THEN RETURN END
    Instruction1__sinit := TRUE
    GDObject__clinit()
END Instruction1__clinit;
PROCEDURE Instruction1__initFields*(this: Instruction1);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END Instruction1__initFields;
PROCEDURE (this: Instruction1) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Instruction1__init_4__pOIIT*(this: Instruction1; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Instruction1 := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            Instruction1__initFields(this)
END Instruction1__init_4__pOIIT;
PROCEDURE Instruction1__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Instruction1
BEGIN
    Instruction1__clinit()
    NEW(this)
    Instruction1__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Instruction1__new_4__pOIIT;

(*jclass Instruction1GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction1GDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction1GDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Instruction1GDObjectClassGDObjectFactory*: Object
  END
VAR
  Instruction1GDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Instruction1GDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Instruction1GDObjectClassGDObjectFactory__sinit THEN RETURN END
    Instruction1GDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Instruction1GDObjectClassGDObjectFactory__clinit;
PROCEDURE Instruction1GDObjectClassGDObjectFactory__initFields*(this: Instruction1GDObjectClassGDObjectFactory);
BEGIN
END Instruction1GDObjectClassGDObjectFactory__initFields;
PROCEDURE Instruction1GDObjectClassGDObjectFactory__init_1__pO*(this: Instruction1GDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Instruction1GDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Instruction1GDObjectClassGDObjectFactory__initFields(this)
END Instruction1GDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Instruction1GDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Instruction1GDObjectClassGDObjectFactory
BEGIN
    Instruction1GDObjectClassGDObjectFactory__clinit()
    NEW(this)
    Instruction1GDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Instruction1GDObjectClassGDObjectFactory__new_1__pO;
(*jparams Instruction1GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Instruction1GDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Instruction1__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Instruction2 extends GDObject*)
(*jouter Instruction2 GD1GDObjectsFactory inner*)
TYPE
  Instruction2* = POINTER TO RECORD (GDObject)
    f_jouter_Instruction2*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  Instruction2__sinit: BOOLEAN
PROCEDURE Instruction2__clinit*();
BEGIN
    IF Instruction2__sinit THEN RETURN END
    Instruction2__sinit := TRUE
    GDObject__clinit()
END Instruction2__clinit;
PROCEDURE Instruction2__initFields*(this: Instruction2);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END Instruction2__initFields;
PROCEDURE (this: Instruction2) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Instruction2__init_4__pOIIT*(this: Instruction2; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Instruction2 := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            Instruction2__initFields(this)
END Instruction2__init_4__pOIIT;
PROCEDURE Instruction2__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Instruction2
BEGIN
    Instruction2__clinit()
    NEW(this)
    Instruction2__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Instruction2__new_4__pOIIT;

(*jclass Instruction2GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction2GDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction2GDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Instruction2GDObjectClassGDObjectFactory*: Object
  END
VAR
  Instruction2GDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Instruction2GDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Instruction2GDObjectClassGDObjectFactory__sinit THEN RETURN END
    Instruction2GDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Instruction2GDObjectClassGDObjectFactory__clinit;
PROCEDURE Instruction2GDObjectClassGDObjectFactory__initFields*(this: Instruction2GDObjectClassGDObjectFactory);
BEGIN
END Instruction2GDObjectClassGDObjectFactory__initFields;
PROCEDURE Instruction2GDObjectClassGDObjectFactory__init_1__pO*(this: Instruction2GDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Instruction2GDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Instruction2GDObjectClassGDObjectFactory__initFields(this)
END Instruction2GDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Instruction2GDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Instruction2GDObjectClassGDObjectFactory
BEGIN
    Instruction2GDObjectClassGDObjectFactory__clinit()
    NEW(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    Instruction2GDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Instruction2GDObjectClassGDObjectFactory__new_1__pO;
(*jparams Instruction2GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Instruction2GDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Instruction2__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

(*jclass Instruction1b extends GDObject*)
(*jouter Instruction1b GD1GDObjectsFactory inner*)
TYPE
  Instruction1b* = POINTER TO RECORD (GDObject)
    f_jouter_Instruction1b*: Object
    f_globals*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  Instruction1b__sinit: BOOLEAN
PROCEDURE Instruction1b__clinit*();
BEGIN
    IF Instruction1b__sinit THEN RETURN END
    Instruction1b__sinit := TRUE
    GDObject__clinit()
END Instruction1b__clinit;
PROCEDURE Instruction1b__initFields*(this: Instruction1b);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END Instruction1b__initFields;
PROCEDURE (this: Instruction1b) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;
PROCEDURE Instruction1b__init_4__pOIIT*(this: Instruction1b; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object);
BEGIN
    this.f_jouter_Instruction1b := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()))
            Instruction1b__initFields(this)
END Instruction1b__init_4__pOIIT;
PROCEDURE Instruction1b__new_4__pOIIT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object): Object;
  VAR this: Instruction1b
BEGIN
    Instruction1b__clinit()
    NEW(this)
    Instruction1b__init_4__pOIIT(this, l_jouter, l_width, l_height, l_name)
    RETURN this
END Instruction1b__new_4__pOIIT;

(*jclass Instruction1bGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction1bGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction1bGDObjectClassGDObjectFactory* = POINTER TO RECORD (GDObjectFactory)
    f_jouter_Instruction1bGDObjectClassGDObjectFactory*: Object
  END
VAR
  Instruction1bGDObjectClassGDObjectFactory__sinit: BOOLEAN
PROCEDURE Instruction1bGDObjectClassGDObjectFactory__clinit*();
BEGIN
    IF Instruction1bGDObjectClassGDObjectFactory__sinit THEN RETURN END
    Instruction1bGDObjectClassGDObjectFactory__sinit := TRUE
    GDObjectFactory__clinit()
END Instruction1bGDObjectClassGDObjectFactory__clinit;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory__initFields*(this: Instruction1bGDObjectClassGDObjectFactory);
BEGIN
END Instruction1bGDObjectClassGDObjectFactory__initFields;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory__init_1__pO*(this: Instruction1bGDObjectClassGDObjectFactory; l_jouter: Object);
BEGIN
    this.f_jouter_Instruction1bGDObjectClassGDObjectFactory := l_jouter
    GDObjectFactory__init_0__h(this)
    Instruction1bGDObjectClassGDObjectFactory__initFields(this)
END Instruction1bGDObjectClassGDObjectFactory__init_1__pO;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory__new_1__pO*(l_jouter: Object): Object;
  VAR this: Instruction1bGDObjectClassGDObjectFactory
BEGIN
    Instruction1bGDObjectClassGDObjectFactory__clinit()
    NEW(this)
    Instruction1bGDObjectClassGDObjectFactory__init_1__pO(this, l_jouter)
    RETURN this
END Instruction1bGDObjectClassGDObjectFactory__new_1__pO;
(*jparams Instruction1bGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (this: Instruction1bGDObjectClassGDObjectFactory) m_get_3__pIIT_rO*(l_width: INT32; l_height: INT32; l_name: Object): Object;
BEGIN
            RETURN Instruction1b__new_4__hOIIT(this, l_width, l_height, l_name)
    RETURN NIL
END m_get_3__pIIT_rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
