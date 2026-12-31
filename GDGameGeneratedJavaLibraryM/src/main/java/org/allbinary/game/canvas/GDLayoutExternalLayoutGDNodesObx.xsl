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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalLayoutGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_globals*: Object
    f_layoutNameList*: Object
    f_layoutGDNodeList*: Object
  END
VAR
  GD0SpecialAnimationExternalLayoutGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalLayoutGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalLayoutGDNodes__clinit(); RETURN GD0SpecialAnimationExternalLayoutGDNodes__sv_instance END GD0SpecialAnimationExternalLayoutGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalLayoutGDNodes__clinit(); GD0SpecialAnimationExternalLayoutGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalLayoutGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalLayoutGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalLayoutGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalLayoutGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalLayoutGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__initFields*(this: GD0SpecialAnimationExternalLayoutGDNodes);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_layoutNameList := BasicArrayListD__new_0__h()
    this.f_layoutGDNodeList := BasicArrayListD__new_0__h()
END GD0SpecialAnimationExternalLayoutGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalLayoutGDNodes__clinit()
        IF (GD0SpecialAnimationExternalLayoutGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalLayoutGDNodes__sget_instance() := GD0SpecialAnimationExternalLayoutGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalLayoutGDNodes(GD0SpecialAnimationExternalLayoutGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__p;
PROCEDURE (this: GD0SpecialAnimationExternalLayoutGDNodes) m_createSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N82417: JAny
    jexc_N82417: Object
    jtbrk_N82417: BOOLEAN
    jtcont_N82417: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N82417();
  BEGIN
            jretv := GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N82417;
BEGIN
        jtbrk_N82417 := FALSE; jtcont_N82417 := FALSE; jres_N82417 := NIL
        PCALL(jres_N82417, jtry_N82417)
        IF jres_N82417 # NIL THEN
            jexc_N82417 := jr_excObj(jres_N82417)
            IF jisa_Exception(jexc_N82417) THEN
                l_e := jexc_N82417
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD0SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N82417)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD0SpecialAnimationExternalLayoutGDNodes) m_createSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N82600: JAny
    jexc_N82600: Object
    jtbrk_N82600: BOOLEAN
    jtcont_N82600: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N82600();
  BEGIN
            jretv := GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N82600;
BEGIN
        jtbrk_N82600 := FALSE; jtcont_N82600 := FALSE; jres_N82600 := NIL
        PCALL(jres_N82600, jtry_N82600)
        IF jres_N82600 # NIL THEN
            jexc_N82600 := jr_excObj(jres_N82600)
            IF jisa_Exception(jexc_N82600) THEN
                l_e := jexc_N82600
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N82600)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationGDResources_0__p_rO;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__init_0__p*(this: GD0SpecialAnimationExternalLayoutGDNodes);
  VAR
    l_imageResources: Object
    l_resources: Object
    l_e: Object
    jres_N82798: JAny
    jexc_N82798: Object
    jtbrk_N82798: BOOLEAN
    jtcont_N82798: BOOLEAN
  PROCEDURE jtry_N82798();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_imageResources := GD0SpecialAnimationExternalLayoutGDNodes__u_createSpecialAnimationImageResources_0__h(this)
            l_resources := GD0SpecialAnimationExternalLayoutGDNodes__u_createSpecialAnimationGDResources_0__h(this)
            jm_init_2__hOO__cGD0Game0ExternalLinkLayoutGDNode(GD0Game0ExternalLinkLayoutGDNode__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_add_1__hT__cBasicArrayList(this.f_layoutNameList, jr_str("LandscapeBases"))
            jm_add_1__hO__cBasicArrayList(this.f_layoutGDNodeList, jgetf_LandscapeBasesGDNode__cGD0SpecialAnimationGlobals(this.f_globals))
            jm_init_2__hOO__cGD0Game1ExternalLinkLayoutGDNode(GD0Game1ExternalLinkLayoutGDNode__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_add_1__hT__cBasicArrayList(this.f_layoutNameList, jr_str("PortraitBases"))
            jm_add_1__hO__cBasicArrayList(this.f_layoutGDNodeList, jgetf_PortraitBasesGDNode__cGD0SpecialAnimationGlobals(this.f_globals))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N82798;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalLayoutGDNodes__initFields(this)
        jtbrk_N82798 := FALSE; jtcont_N82798 := FALSE; jres_N82798 := NIL
        PCALL(jres_N82798, jtry_N82798)
        IF jres_N82798 # NIL THEN
            jexc_N82798 := jr_excObj(jres_N82798)
            IF jisa_Exception(jexc_N82798) THEN
                l_e := jexc_N82798
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N82798)
            END
        END
END GD0SpecialAnimationExternalLayoutGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalLayoutGDNodes
BEGIN
    GD0SpecialAnimationExternalLayoutGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalLayoutGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalLayoutGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalLayoutGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_globals*: Object
    f_layoutNameList*: Object
    f_layoutGDNodeList*: Object
  END
VAR
  GD1SpecialAnimationExternalLayoutGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalLayoutGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalLayoutGDNodes__clinit(); RETURN GD1SpecialAnimationExternalLayoutGDNodes__sv_instance END GD1SpecialAnimationExternalLayoutGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalLayoutGDNodes__clinit(); GD1SpecialAnimationExternalLayoutGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalLayoutGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalLayoutGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalLayoutGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalLayoutGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalLayoutGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__initFields*(this: GD1SpecialAnimationExternalLayoutGDNodes);
BEGIN
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_layoutNameList := BasicArrayListD__new_0__h()
    this.f_layoutGDNodeList := BasicArrayListD__new_0__h()
END GD1SpecialAnimationExternalLayoutGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalLayoutGDNodes__clinit()
        IF (GD1SpecialAnimationExternalLayoutGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalLayoutGDNodes__sget_instance() := GD1SpecialAnimationExternalLayoutGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalLayoutGDNodes(GD1SpecialAnimationExternalLayoutGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__p;
PROCEDURE (this: GD1SpecialAnimationExternalLayoutGDNodes) m_createSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N80527: JAny
    jexc_N80527: Object
    jtbrk_N80527: BOOLEAN
    jtcont_N80527: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N80527();
  BEGIN
            jretv := GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N80527;
BEGIN
        jtbrk_N80527 := FALSE; jtcont_N80527 := FALSE; jres_N80527 := NIL
        PCALL(jres_N80527, jtry_N80527)
        IF jres_N80527 # NIL THEN
            jexc_N80527 := jr_excObj(jres_N80527)
            IF jisa_Exception(jexc_N80527) THEN
                l_e := jexc_N80527
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD1SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N80527)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD1SpecialAnimationExternalLayoutGDNodes) m_createSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N80710: JAny
    jexc_N80710: Object
    jtbrk_N80710: BOOLEAN
    jtcont_N80710: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N80710();
  BEGIN
            jretv := GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N80710;
BEGIN
        jtbrk_N80710 := FALSE; jtcont_N80710 := FALSE; jres_N80710 := NIL
        PCALL(jres_N80710, jtry_N80710)
        IF jres_N80710 # NIL THEN
            jexc_N80710 := jr_excObj(jres_N80710)
            IF jisa_Exception(jexc_N80710) THEN
                l_e := jexc_N80710
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N80710)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationGDResources_0__p_rO;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__init_0__p*(this: GD1SpecialAnimationExternalLayoutGDNodes);
  VAR
    l_imageResources: Object
    l_resources: Object
    l_e: Object
    jres_N80908: JAny
    jexc_N80908: Object
    jtbrk_N80908: BOOLEAN
    jtcont_N80908: BOOLEAN
  PROCEDURE jtry_N80908();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_imageResources := GD1SpecialAnimationExternalLayoutGDNodes__u_createSpecialAnimationImageResources_0__h(this)
            l_resources := GD1SpecialAnimationExternalLayoutGDNodes__u_createSpecialAnimationGDResources_0__h(this)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N80908;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalLayoutGDNodes__initFields(this)
        jtbrk_N80908 := FALSE; jtcont_N80908 := FALSE; jres_N80908 := NIL
        PCALL(jres_N80908, jtry_N80908)
        IF jres_N80908 # NIL THEN
            jexc_N80908 := jr_excObj(jres_N80908)
            IF jisa_Exception(jexc_N80908) THEN
                l_e := jexc_N80908
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N80908)
            END
        END
END GD1SpecialAnimationExternalLayoutGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalLayoutGDNodes
BEGIN
    GD1SpecialAnimationExternalLayoutGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalLayoutGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalLayoutGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
