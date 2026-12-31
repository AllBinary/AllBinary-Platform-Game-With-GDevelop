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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD0GameSoundsFactory extends Object*)
TYPE
  GD0GameSoundsFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_soundList*: Object
  END
VAR
  GD0GameSoundsFactory__sinit: BOOLEAN
  GD0GameSoundsFactory__sv_instance*: Object
PROCEDURE GD0GameSoundsFactory__sget_instance*(): Object; BEGIN GD0GameSoundsFactory__clinit(); RETURN GD0GameSoundsFactory__sv_instance END GD0GameSoundsFactory__sget_instance;
PROCEDURE GD0GameSoundsFactory__sset_instance*(v: Object): Object; BEGIN GD0GameSoundsFactory__clinit(); GD0GameSoundsFactory__sv_instance := v; RETURN v END GD0GameSoundsFactory__sset_instance;
PROCEDURE GD0GameSoundsFactory__clinit*();
BEGIN
    IF GD0GameSoundsFactory__sinit THEN RETURN END
    GD0GameSoundsFactory__sinit := TRUE
    Object__clinit()
    GD0GameSoundsFactory__sv_instance := GD0GameSoundsFactory__new_0__h()
END GD0GameSoundsFactory__clinit;
PROCEDURE GD0GameSoundsFactory__initFields*(this: GD0GameSoundsFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_soundList := BasicArrayListD__new_0__h()
END GD0GameSoundsFactory__initFields;
PROCEDURE GD0GameSoundsFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD0GameSoundsFactory__clinit()
        RETURN GD0GameSoundsFactory__sget_instance()
    RETURN NIL
END GD0GameSoundsFactory__s_getInstance_0__p;
PROCEDURE GD0GameSoundsFactory__init_0__p*(this: GD0GameSoundsFactory);
  VAR
    l_e: Object
    jres_N68162: JAny
    jexc_N68162: Object
    jtbrk_N68162: BOOLEAN
    jtcont_N68162: BOOLEAN
  PROCEDURE jtry_N68162();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDLowrandomSound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDLaserretro004Sound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDBombLaserretro003Sound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDTwotone2Sound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDRetroExplosionShort07Sound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDRetroExplosionShort08Sound__s_getInstance_0__h())
            jm_add_1__hO__cBasicArrayList(this.f_soundList, GDRetroExplosionShort10Sound__s_getInstance_0__h())
  END jtry_N68162;
BEGIN
    Object__init_0__h(this)
    GD0GameSoundsFactory__initFields(this)
        jtbrk_N68162 := FALSE; jtcont_N68162 := FALSE; jres_N68162 := NIL
        PCALL(jres_N68162, jtry_N68162)
        IF jres_N68162 # NIL THEN
            jexc_N68162 := jr_excObj(jres_N68162)
            IF jisa_Exception(jexc_N68162) THEN
                l_e := jexc_N68162
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N68162)
            END
        END
END GD0GameSoundsFactory__init_0__p;
PROCEDURE GD0GameSoundsFactory__new_0__p*(): Object;
  VAR this: GD0GameSoundsFactory
BEGIN
    GD0GameSoundsFactory__clinit()
    NEW(this)
    GD0GameSoundsFactory__init_0__p(this)
    RETURN this
END GD0GameSoundsFactory__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD1GameSoundsFactory extends Object*)
TYPE
  GD1GameSoundsFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_soundList*: Object
  END
VAR
  GD1GameSoundsFactory__sinit: BOOLEAN
  GD1GameSoundsFactory__sv_instance*: Object
PROCEDURE GD1GameSoundsFactory__sget_instance*(): Object; BEGIN GD1GameSoundsFactory__clinit(); RETURN GD1GameSoundsFactory__sv_instance END GD1GameSoundsFactory__sget_instance;
PROCEDURE GD1GameSoundsFactory__sset_instance*(v: Object): Object; BEGIN GD1GameSoundsFactory__clinit(); GD1GameSoundsFactory__sv_instance := v; RETURN v END GD1GameSoundsFactory__sset_instance;
PROCEDURE GD1GameSoundsFactory__clinit*();
BEGIN
    IF GD1GameSoundsFactory__sinit THEN RETURN END
    GD1GameSoundsFactory__sinit := TRUE
    Object__clinit()
    GD1GameSoundsFactory__sv_instance := GD1GameSoundsFactory__new_0__h()
END GD1GameSoundsFactory__clinit;
PROCEDURE GD1GameSoundsFactory__initFields*(this: GD1GameSoundsFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_soundList := BasicArrayListD__new_0__h()
END GD1GameSoundsFactory__initFields;
PROCEDURE GD1GameSoundsFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD1GameSoundsFactory__clinit()
        RETURN GD1GameSoundsFactory__sget_instance()
    RETURN NIL
END GD1GameSoundsFactory__s_getInstance_0__p;
PROCEDURE GD1GameSoundsFactory__init_0__p*(this: GD1GameSoundsFactory);
  VAR
    l_e: Object
    jres_N67437: JAny
    jexc_N67437: Object
    jtbrk_N67437: BOOLEAN
    jtcont_N67437: BOOLEAN
  PROCEDURE jtry_N67437();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N67437;
BEGIN
    Object__init_0__h(this)
    GD1GameSoundsFactory__initFields(this)
        jtbrk_N67437 := FALSE; jtcont_N67437 := FALSE; jres_N67437 := NIL
        PCALL(jres_N67437, jtry_N67437)
        IF jres_N67437 # NIL THEN
            jexc_N67437 := jr_excObj(jres_N67437)
            IF jisa_Exception(jexc_N67437) THEN
                l_e := jexc_N67437
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N67437)
            END
        END
END GD1GameSoundsFactory__init_0__p;
PROCEDURE GD1GameSoundsFactory__new_0__p*(): Object;
  VAR this: GD1GameSoundsFactory
BEGIN
    GD1GameSoundsFactory__clinit()
    NEW(this)
    GD1GameSoundsFactory__init_0__p(this)
    RETURN this
END GD1GameSoundsFactory__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
