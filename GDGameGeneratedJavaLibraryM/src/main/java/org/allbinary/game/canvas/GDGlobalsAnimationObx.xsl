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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsSpecialAnimation extends GDSpecialAnimation*)
TYPE
  GDGlobalsSpecialAnimation* = POINTER TO RECORD (GDSpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_pointFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
  END
VAR
  GDGlobalsSpecialAnimation__sinit: BOOLEAN
  GDGlobalsSpecialAnimation__sv_instance*: Object
PROCEDURE GDGlobalsSpecialAnimation__sget_instance*(): Object; BEGIN GDGlobalsSpecialAnimation__clinit(); RETURN GDGlobalsSpecialAnimation__sv_instance END GDGlobalsSpecialAnimation__sget_instance;
PROCEDURE GDGlobalsSpecialAnimation__sset_instance*(v: Object): Object; BEGIN GDGlobalsSpecialAnimation__clinit(); GDGlobalsSpecialAnimation__sv_instance := v; RETURN v END GDGlobalsSpecialAnimation__sset_instance;
PROCEDURE GDGlobalsSpecialAnimation__clinit*();
BEGIN
    IF GDGlobalsSpecialAnimation__sinit THEN RETURN END
    GDGlobalsSpecialAnimation__sinit := TRUE
    GDSpecialAnimation__clinit()
    GDGlobalsSpecialAnimation__sv_instance := GDGlobalsSpecialAnimation__new_0__h()
END GDGlobalsSpecialAnimation__clinit;
PROCEDURE GDGlobalsSpecialAnimation__initFields*(this: GDGlobalsSpecialAnimation);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
END GDGlobalsSpecialAnimation__initFields;
PROCEDURE GDGlobalsSpecialAnimation__s_getInstance_0__p*(): Object;
BEGIN
    GDGlobalsSpecialAnimation__clinit()
        RETURN GDGlobalsSpecialAnimation__sget_instance()
    RETURN NIL
END GDGlobalsSpecialAnimation__s_getInstance_0__p;
PROCEDURE GDGlobalsSpecialAnimation__init_0__p*(this: GDGlobalsSpecialAnimation);
BEGIN
    GDSpecialAnimation__init_0__h(this)
    GDGlobalsSpecialAnimation__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GDGlobalsSpecialAnimation__init_0__p;
PROCEDURE GDGlobalsSpecialAnimation__new_0__p*(): Object;
  VAR this: GDGlobalsSpecialAnimation
BEGIN
    GDGlobalsSpecialAnimation__clinit()
    NEW(this)
    GDGlobalsSpecialAnimation__init_0__p(this)
    RETURN this
END GDGlobalsSpecialAnimation__new_0__p;
PROCEDURE (this: GDGlobalsSpecialAnimation) m_process_1__pJ_rV*(l_timeDelta: INT64);
  VAR
    l_size: INT32
    l_e: Object
    jres_N88787: JAny
    jexc_N88787: Object
    jtbrk_N88787: BOOLEAN
    jtcont_N88787: BOOLEAN
  PROCEDURE jtry_N88787();
  BEGIN
            
  END jtry_N88787;
BEGIN
        jtbrk_N88787 := FALSE; jtcont_N88787 := FALSE; jres_N88787 := NIL
        PCALL(jres_N88787, jtry_N88787)
        IF jres_N88787 # NIL THEN
            jexc_N88787 := jr_excObj(jres_N88787)
            IF jisa_Exception(jexc_N88787) THEN
                l_e := jexc_N88787
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N88787)
            END
        END
END m_process_1__pJ_rV;
(*jparams GDGlobalsSpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (this: GDGlobalsSpecialAnimation) m_paint_3__pOII_rV*(l_graphics: Object; l_x: INT32; l_y: INT32);
  VAR
    l_basicColorUtil: Object
BEGIN
        l_basicColorUtil := BasicColorSetUtil__s_getInstance_0__h()
        jm_setBasicColorP3_3__hOOI__cBasicColorSetUtil(l_basicColorUtil, l_graphics, jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h()), jm_intValue_0__h__cBasicColor(jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())))
END m_paint_3__pOII_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
