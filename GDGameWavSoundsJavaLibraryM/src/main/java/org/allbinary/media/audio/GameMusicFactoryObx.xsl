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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameMusicFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD0GameMusicFactory extends Object*)
TYPE
  GD0GameMusicFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_soundList*: Object
  END
VAR
  GD0GameMusicFactory__sinit: BOOLEAN
  GD0GameMusicFactory__sv_instance*: Object
PROCEDURE GD0GameMusicFactory__sget_instance*(): Object; BEGIN GD0GameMusicFactory__clinit(); RETURN GD0GameMusicFactory__sv_instance END GD0GameMusicFactory__sget_instance;
PROCEDURE GD0GameMusicFactory__sset_instance*(v: Object): Object; BEGIN GD0GameMusicFactory__clinit(); GD0GameMusicFactory__sv_instance := v; RETURN v END GD0GameMusicFactory__sset_instance;
PROCEDURE GD0GameMusicFactory__clinit*();
BEGIN
    IF GD0GameMusicFactory__sinit THEN RETURN END
    GD0GameMusicFactory__sinit := TRUE
    Object__clinit()
    GD0GameMusicFactory__sv_instance := GD0GameMusicFactory__new_0__h()
END GD0GameMusicFactory__clinit;
PROCEDURE GD0GameMusicFactory__initFields*(this: GD0GameMusicFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_soundList := BasicArrayListD__new_0__h()
END GD0GameMusicFactory__initFields;
PROCEDURE GD0GameMusicFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD0GameMusicFactory__clinit()
        RETURN GD0GameMusicFactory__sget_instance()
    RETURN NIL
END GD0GameMusicFactory__s_getInstance_0__p;
PROCEDURE GD0GameMusicFactory__init_0__p*(this: GD0GameMusicFactory);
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
    GD0GameMusicFactory__initFields(this)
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
END GD0GameMusicFactory__init_0__p;
PROCEDURE GD0GameMusicFactory__new_0__p*(): Object;
  VAR this: GD0GameMusicFactory
BEGIN
    GD0GameMusicFactory__clinit()
    NEW(this)
    GD0GameMusicFactory__init_0__p(this)
    RETURN this
END GD0GameMusicFactory__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD1GameMusicFactory extends Object*)
TYPE
  GD1GameMusicFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_soundList*: Object
  END
VAR
  GD1GameMusicFactory__sinit: BOOLEAN
  GD1GameMusicFactory__sv_instance*: Object
PROCEDURE GD1GameMusicFactory__sget_instance*(): Object; BEGIN GD1GameMusicFactory__clinit(); RETURN GD1GameMusicFactory__sv_instance END GD1GameMusicFactory__sget_instance;
PROCEDURE GD1GameMusicFactory__sset_instance*(v: Object): Object; BEGIN GD1GameMusicFactory__clinit(); GD1GameMusicFactory__sv_instance := v; RETURN v END GD1GameMusicFactory__sset_instance;
PROCEDURE GD1GameMusicFactory__clinit*();
BEGIN
    IF GD1GameMusicFactory__sinit THEN RETURN END
    GD1GameMusicFactory__sinit := TRUE
    Object__clinit()
    GD1GameMusicFactory__sv_instance := GD1GameMusicFactory__new_0__h()
END GD1GameMusicFactory__clinit;
PROCEDURE GD1GameMusicFactory__initFields*(this: GD1GameMusicFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_soundList := BasicArrayListD__new_0__h()
END GD1GameMusicFactory__initFields;
PROCEDURE GD1GameMusicFactory__s_getInstance_0__p*(): Object;
BEGIN
    GD1GameMusicFactory__clinit()
        RETURN GD1GameMusicFactory__sget_instance()
    RETURN NIL
END GD1GameMusicFactory__s_getInstance_0__p;
PROCEDURE GD1GameMusicFactory__init_0__p*(this: GD1GameMusicFactory);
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
    GD1GameMusicFactory__initFields(this)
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
END GD1GameMusicFactory__init_0__p;
PROCEDURE GD1GameMusicFactory__new_0__p*(): Object;
  VAR this: GD1GameMusicFactory
BEGIN
    GD1GameMusicFactory__clinit()
    NEW(this)
    GD1GameMusicFactory__init_0__p(this)
    RETURN this
END GD1GameMusicFactory__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
