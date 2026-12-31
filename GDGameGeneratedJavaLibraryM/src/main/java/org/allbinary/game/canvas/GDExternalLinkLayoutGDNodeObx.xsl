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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game0ExternalLinkLayoutGDNode extends Object*)
TYPE
  GD0Game0ExternalLinkLayoutGDNode* = POINTER TO RECORD (Object)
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
  GD0Game0ExternalLinkLayoutGDNode__sinit: BOOLEAN
  GD0Game0ExternalLinkLayoutGDNode__sv_instance*: Object
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__sget_instance*(): Object; BEGIN GD0Game0ExternalLinkLayoutGDNode__clinit(); RETURN GD0Game0ExternalLinkLayoutGDNode__sv_instance END GD0Game0ExternalLinkLayoutGDNode__sget_instance;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__sset_instance*(v: Object): Object; BEGIN GD0Game0ExternalLinkLayoutGDNode__clinit(); GD0Game0ExternalLinkLayoutGDNode__sv_instance := v; RETURN v END GD0Game0ExternalLinkLayoutGDNode__sset_instance;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__clinit*();
BEGIN
    IF GD0Game0ExternalLinkLayoutGDNode__sinit THEN RETURN END
    GD0Game0ExternalLinkLayoutGDNode__sinit := TRUE
    Object__clinit()
    GD0Game0ExternalLinkLayoutGDNode__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game0ExternalLinkLayoutGDNode__clinit;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__initFields*(this: GD0Game0ExternalLinkLayoutGDNode);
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
END GD0Game0ExternalLinkLayoutGDNode__initFields;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game0ExternalLinkLayoutGDNode__clinit()
        IF (GD0Game0ExternalLinkLayoutGDNode__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game0ExternalLinkLayoutGDNode__sget_instance() := GD0Game0ExternalLinkLayoutGDNode__new_0__h()
        END
        RETURN jcast_GD0Game0ExternalLinkLayoutGDNode(GD0Game0ExternalLinkLayoutGDNode__sget_instance())
    RETURN NIL
END GD0Game0ExternalLinkLayoutGDNode__s_getInstance_0__p;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__init_0__p*(this: GD0Game0ExternalLinkLayoutGDNode);
BEGIN
    Object__init_0__h(this)
    GD0Game0ExternalLinkLayoutGDNode__initFields(this)
END GD0Game0ExternalLinkLayoutGDNode__init_0__p;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode__new_0__p*(): Object;
  VAR this: GD0Game0ExternalLinkLayoutGDNode
BEGIN
    GD0Game0ExternalLinkLayoutGDNode__clinit()
    NEW(this)
    GD0Game0ExternalLinkLayoutGDNode__init_0__p(this)
    RETURN this
END GD0Game0ExternalLinkLayoutGDNode__new_0__p;
(*jparams GD0Game0ExternalLinkLayoutGDNode__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game0ExternalLinkLayoutGDNode) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_NODE_106: Object
    l_e: Object
    jres_N114701: JAny
    jexc_N114701: Object
    jtbrk_N114701: BOOLEAN
    jtcont_N114701: BOOLEAN
  PROCEDURE jtry_N114701();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_106__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("106")))
            END
            l_NODE_106 := GD0Game0ExternalLinkLayoutGDNode_1__anew(this, 106)
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_106__cGDGameGlobals(this.f_gameGlobals), l_NODE_106)
            jgetf_LandscapeBasesGDNode__cGD0SpecialAnimationGlobals(this.f_globals) := l_NODE_106
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N114701;
BEGIN
        jtbrk_N114701 := FALSE; jtcont_N114701 := FALSE; jres_N114701 := NIL
        PCALL(jres_N114701, jtry_N114701)
        IF jres_N114701 # NIL THEN
            jexc_N114701 := jr_excObj(jres_N114701)
            IF jisa_Exception(jexc_N114701) THEN
                l_e := jexc_N114701
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N114701)
            END
        END
END m_init_2__pOO_rV;

(*jclass GD0Game0ExternalLinkLayoutGDNode_1 extends GDNode*)
(*jouter GD0Game0ExternalLinkLayoutGDNode_1 GD0Game0ExternalLinkLayoutGDNode inner*)
TYPE
  GD0Game0ExternalLinkLayoutGDNode_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD0Game0ExternalLinkLayoutGDNode_1*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_EVENT_AS_STRING_106*: Object
  END
VAR
  GD0Game0ExternalLinkLayoutGDNode_1__sinit: BOOLEAN
PROCEDURE GD0Game0ExternalLinkLayoutGDNode_1__clinit*(); BEGIN END GD0Game0ExternalLinkLayoutGDNode_1__clinit;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode_1__initFields*(this: GD0Game0ExternalLinkLayoutGDNode_1);
BEGIN
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_106 := jr_str("Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=")
END GD0Game0ExternalLinkLayoutGDNode_1__initFields;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0Game0ExternalLinkLayoutGDNode_1
BEGIN
    NEW(this)
    this.f_jouter_GD0Game0ExternalLinkLayoutGDNode_1 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0Game0ExternalLinkLayoutGDNode_1__initFields(this)
    RETURN this
END GD0Game0ExternalLinkLayoutGDNode_1__anew;
PROCEDURE (this: GD0Game0ExternalLinkLayoutGDNode_1) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_EVENT_AS_STRING_106, jr_str("LandscapeBases")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                    jm_init_2__hUU__cGD0GameExternal0CreateInstance(GD0GameExternal0CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal1CreateInstance(GD0GameExternal1CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal2CreateInstance(GD0GameExternal2CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal3CreateInstance(GD0GameExternal3CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal4CreateInstance(GD0GameExternal4CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal5CreateInstance(GD0GameExternal5CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal6CreateInstance(GD0GameExternal6CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal7CreateInstance(GD0GameExternal7CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal8CreateInstance(GD0GameExternal8CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal9CreateInstance(GD0GameExternal9CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal10CreateInstance(GD0GameExternal10CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal11CreateInstance(GD0GameExternal11CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal12CreateInstance(GD0GameExternal12CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal13CreateInstance(GD0GameExternal13CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal14CreateInstance(GD0GameExternal14CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal15CreateInstance(GD0GameExternal15CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal16CreateInstance(GD0GameExternal16CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal17CreateInstance(GD0GameExternal17CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal18CreateInstance(GD0GameExternal18CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal19CreateInstance(GD0GameExternal19CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal20CreateInstance(GD0GameExternal20CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal21CreateInstance(GD0GameExternal21CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal22CreateInstance(GD0GameExternal22CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal23CreateInstance(GD0GameExternal23CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal24CreateInstance(GD0GameExternal24CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal25CreateInstance(GD0GameExternal25CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal26CreateInstance(GD0GameExternal26CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal27CreateInstance(GD0GameExternal27CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal28CreateInstance(GD0GameExternal28CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal29CreateInstance(GD0GameExternal29CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal30CreateInstance(GD0GameExternal30CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal31CreateInstance(GD0GameExternal31CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal32CreateInstance(GD0GameExternal32CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal33CreateInstance(GD0GameExternal33CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal34CreateInstance(GD0GameExternal34CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal35CreateInstance(GD0GameExternal35CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal36CreateInstance(GD0GameExternal36CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal37CreateInstance(GD0GameExternal37CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal38CreateInstance(GD0GameExternal38CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal39CreateInstance(GD0GameExternal39CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal40CreateInstance(GD0GameExternal40CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal41CreateInstance(GD0GameExternal41CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal42CreateInstance(GD0GameExternal42CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal43CreateInstance(GD0GameExternal43CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal44CreateInstance(GD0GameExternal44CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal45CreateInstance(GD0GameExternal45CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal46CreateInstance(GD0GameExternal46CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal47CreateInstance(GD0GameExternal47CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal48CreateInstance(GD0GameExternal48CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal49CreateInstance(GD0GameExternal49CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal50CreateInstance(GD0GameExternal50CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal51CreateInstance(GD0GameExternal51CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal52CreateInstance(GD0GameExternal52CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal53CreateInstance(GD0GameExternal53CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal54CreateInstance(GD0GameExternal54CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal55CreateInstance(GD0GameExternal55CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal56CreateInstance(GD0GameExternal56CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal57CreateInstance(GD0GameExternal57CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal58CreateInstance(GD0GameExternal58CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal59CreateInstance(GD0GameExternal59CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal60CreateInstance(GD0GameExternal60CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal61CreateInstance(GD0GameExternal61CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal62CreateInstance(GD0GameExternal62CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal63CreateInstance(GD0GameExternal63CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal64CreateInstance(GD0GameExternal64CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal65CreateInstance(GD0GameExternal65CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal66CreateInstance(GD0GameExternal66CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal67CreateInstance(GD0GameExternal67CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal68CreateInstance(GD0GameExternal68CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal69CreateInstance(GD0GameExternal69CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal70CreateInstance(GD0GameExternal70CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal71CreateInstance(GD0GameExternal71CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal72CreateInstance(GD0GameExternal72CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal73CreateInstance(GD0GameExternal73CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal74CreateInstance(GD0GameExternal74CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal75CreateInstance(GD0GameExternal75CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal76CreateInstance(GD0GameExternal76CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal77CreateInstance(GD0GameExternal77CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal78CreateInstance(GD0GameExternal78CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal79CreateInstance(GD0GameExternal79CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal80CreateInstance(GD0GameExternal80CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal81CreateInstance(GD0GameExternal81CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal82CreateInstance(GD0GameExternal82CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal83CreateInstance(GD0GameExternal83CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal84CreateInstance(GD0GameExternal84CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal85CreateInstance(GD0GameExternal85CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal86CreateInstance(GD0GameExternal86CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal87CreateInstance(GD0GameExternal87CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal88CreateInstance(GD0GameExternal88CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal89CreateInstance(GD0GameExternal89CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal90CreateInstance(GD0GameExternal90CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal91CreateInstance(GD0GameExternal91CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal92CreateInstance(GD0GameExternal92CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal93CreateInstance(GD0GameExternal93CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal94CreateInstance(GD0GameExternal94CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal95CreateInstance(GD0GameExternal95CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal96CreateInstance(GD0GameExternal96CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal97CreateInstance(GD0GameExternal97CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal98CreateInstance(GD0GameExternal98CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal99CreateInstance(GD0GameExternal99CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal100CreateInstance(GD0GameExternal100CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal101CreateInstance(GD0GameExternal101CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal102CreateInstance(GD0GameExternal102CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal103CreateInstance(GD0GameExternal103CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal104CreateInstance(GD0GameExternal104CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal105CreateInstance(GD0GameExternal105CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal106CreateInstance(GD0GameExternal106CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal107CreateInstance(GD0GameExternal107CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal108CreateInstance(GD0GameExternal108CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal109CreateInstance(GD0GameExternal109CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal110CreateInstance(GD0GameExternal110CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal111CreateInstance(GD0GameExternal111CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal112CreateInstance(GD0GameExternal112CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal113CreateInstance(GD0GameExternal113CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal114CreateInstance(GD0GameExternal114CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal115CreateInstance(GD0GameExternal115CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal116CreateInstance(GD0GameExternal116CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal117CreateInstance(GD0GameExternal117CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal118CreateInstance(GD0GameExternal118CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal119CreateInstance(GD0GameExternal119CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal120CreateInstance(GD0GameExternal120CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal121CreateInstance(GD0GameExternal121CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal122CreateInstance(GD0GameExternal122CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal123CreateInstance(GD0GameExternal123CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal124CreateInstance(GD0GameExternal124CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal125CreateInstance(GD0GameExternal125CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal126CreateInstance(GD0GameExternal126CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal127CreateInstance(GD0GameExternal127CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal128CreateInstance(GD0GameExternal128CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal129CreateInstance(GD0GameExternal129CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal130CreateInstance(GD0GameExternal130CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal131CreateInstance(GD0GameExternal131CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal132CreateInstance(GD0GameExternal132CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal133CreateInstance(GD0GameExternal133CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal134CreateInstance(GD0GameExternal134CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal135CreateInstance(GD0GameExternal135CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal136CreateInstance(GD0GameExternal136CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal137CreateInstance(GD0GameExternal137CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal138CreateInstance(GD0GameExternal138CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal139CreateInstance(GD0GameExternal139CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal140CreateInstance(GD0GameExternal140CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal141CreateInstance(GD0GameExternal141CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal142CreateInstance(GD0GameExternal142CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal143CreateInstance(GD0GameExternal143CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal144CreateInstance(GD0GameExternal144CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal145CreateInstance(GD0GameExternal145CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal146CreateInstance(GD0GameExternal146CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal147CreateInstance(GD0GameExternal147CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal148CreateInstance(GD0GameExternal148CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal149CreateInstance(GD0GameExternal149CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal150CreateInstance(GD0GameExternal150CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal151CreateInstance(GD0GameExternal151CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal152CreateInstance(GD0GameExternal152CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal153CreateInstance(GD0GameExternal153CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal154CreateInstance(GD0GameExternal154CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal155CreateInstance(GD0GameExternal155CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal156CreateInstance(GD0GameExternal156CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal157CreateInstance(GD0GameExternal157CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal158CreateInstance(GD0GameExternal158CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal159CreateInstance(GD0GameExternal159CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal160CreateInstance(GD0GameExternal160CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal161CreateInstance(GD0GameExternal161CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal162CreateInstance(GD0GameExternal162CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal163CreateInstance(GD0GameExternal163CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal164CreateInstance(GD0GameExternal164CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal165CreateInstance(GD0GameExternal165CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal166CreateInstance(GD0GameExternal166CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal167CreateInstance(GD0GameExternal167CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal168CreateInstance(GD0GameExternal168CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal169CreateInstance(GD0GameExternal169CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal170CreateInstance(GD0GameExternal170CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal171CreateInstance(GD0GameExternal171CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal172CreateInstance(GD0GameExternal172CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal173CreateInstance(GD0GameExternal173CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal174CreateInstance(GD0GameExternal174CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal175CreateInstance(GD0GameExternal175CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal176CreateInstance(GD0GameExternal176CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal177CreateInstance(GD0GameExternal177CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal178CreateInstance(GD0GameExternal178CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal179CreateInstance(GD0GameExternal179CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal180CreateInstance(GD0GameExternal180CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal181CreateInstance(GD0GameExternal181CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal182CreateInstance(GD0GameExternal182CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal183CreateInstance(GD0GameExternal183CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal184CreateInstance(GD0GameExternal184CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal185CreateInstance(GD0GameExternal185CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal186CreateInstance(GD0GameExternal186CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal187CreateInstance(GD0GameExternal187CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal188CreateInstance(GD0GameExternal188CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal189CreateInstance(GD0GameExternal189CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal190CreateInstance(GD0GameExternal190CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal191CreateInstance(GD0GameExternal191CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal192CreateInstance(GD0GameExternal192CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal193CreateInstance(GD0GameExternal193CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal194CreateInstance(GD0GameExternal194CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal195CreateInstance(GD0GameExternal195CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal196CreateInstance(GD0GameExternal196CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal197CreateInstance(GD0GameExternal197CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal198CreateInstance(GD0GameExternal198CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal199CreateInstance(GD0GameExternal199CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal200CreateInstance(GD0GameExternal200CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal201CreateInstance(GD0GameExternal201CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal202CreateInstance(GD0GameExternal202CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal203CreateInstance(GD0GameExternal203CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal204CreateInstance(GD0GameExternal204CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal205CreateInstance(GD0GameExternal205CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal206CreateInstance(GD0GameExternal206CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal207CreateInstance(GD0GameExternal207CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal208CreateInstance(GD0GameExternal208CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal209CreateInstance(GD0GameExternal209CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal210CreateInstance(GD0GameExternal210CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal211CreateInstance(GD0GameExternal211CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal212CreateInstance(GD0GameExternal212CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal213CreateInstance(GD0GameExternal213CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal214CreateInstance(GD0GameExternal214CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal215CreateInstance(GD0GameExternal215CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game1ExternalLinkLayoutGDNode extends Object*)
TYPE
  GD0Game1ExternalLinkLayoutGDNode* = POINTER TO RECORD (Object)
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
  GD0Game1ExternalLinkLayoutGDNode__sinit: BOOLEAN
  GD0Game1ExternalLinkLayoutGDNode__sv_instance*: Object
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__sget_instance*(): Object; BEGIN GD0Game1ExternalLinkLayoutGDNode__clinit(); RETURN GD0Game1ExternalLinkLayoutGDNode__sv_instance END GD0Game1ExternalLinkLayoutGDNode__sget_instance;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__sset_instance*(v: Object): Object; BEGIN GD0Game1ExternalLinkLayoutGDNode__clinit(); GD0Game1ExternalLinkLayoutGDNode__sv_instance := v; RETURN v END GD0Game1ExternalLinkLayoutGDNode__sset_instance;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__clinit*();
BEGIN
    IF GD0Game1ExternalLinkLayoutGDNode__sinit THEN RETURN END
    GD0Game1ExternalLinkLayoutGDNode__sinit := TRUE
    Object__clinit()
    GD0Game1ExternalLinkLayoutGDNode__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game1ExternalLinkLayoutGDNode__clinit;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__initFields*(this: GD0Game1ExternalLinkLayoutGDNode);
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
END GD0Game1ExternalLinkLayoutGDNode__initFields;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game1ExternalLinkLayoutGDNode__clinit()
        IF (GD0Game1ExternalLinkLayoutGDNode__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game1ExternalLinkLayoutGDNode__sget_instance() := GD0Game1ExternalLinkLayoutGDNode__new_0__h()
        END
        RETURN jcast_GD0Game1ExternalLinkLayoutGDNode(GD0Game1ExternalLinkLayoutGDNode__sget_instance())
    RETURN NIL
END GD0Game1ExternalLinkLayoutGDNode__s_getInstance_0__p;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__init_0__p*(this: GD0Game1ExternalLinkLayoutGDNode);
BEGIN
    Object__init_0__h(this)
    GD0Game1ExternalLinkLayoutGDNode__initFields(this)
END GD0Game1ExternalLinkLayoutGDNode__init_0__p;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode__new_0__p*(): Object;
  VAR this: GD0Game1ExternalLinkLayoutGDNode
BEGIN
    GD0Game1ExternalLinkLayoutGDNode__clinit()
    NEW(this)
    GD0Game1ExternalLinkLayoutGDNode__init_0__p(this)
    RETURN this
END GD0Game1ExternalLinkLayoutGDNode__new_0__p;
(*jparams GD0Game1ExternalLinkLayoutGDNode__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game1ExternalLinkLayoutGDNode) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_NODE_7074: Object
    l_e: Object
    jres_N114701: JAny
    jexc_N114701: Object
    jtbrk_N114701: BOOLEAN
    jtcont_N114701: BOOLEAN
  PROCEDURE jtry_N114701();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_7074__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("7074")))
            END
            l_NODE_7074 := GD0Game1ExternalLinkLayoutGDNode_1__anew(this, 7074)
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_7074__cGDGameGlobals(this.f_gameGlobals), l_NODE_7074)
            jgetf_PortraitBasesGDNode__cGD0SpecialAnimationGlobals(this.f_globals) := l_NODE_7074
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N114701;
BEGIN
        jtbrk_N114701 := FALSE; jtcont_N114701 := FALSE; jres_N114701 := NIL
        PCALL(jres_N114701, jtry_N114701)
        IF jres_N114701 # NIL THEN
            jexc_N114701 := jr_excObj(jres_N114701)
            IF jisa_Exception(jexc_N114701) THEN
                l_e := jexc_N114701
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N114701)
            END
        END
END m_init_2__pOO_rV;

(*jclass GD0Game1ExternalLinkLayoutGDNode_1 extends GDNode*)
(*jouter GD0Game1ExternalLinkLayoutGDNode_1 GD0Game1ExternalLinkLayoutGDNode inner*)
TYPE
  GD0Game1ExternalLinkLayoutGDNode_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD0Game1ExternalLinkLayoutGDNode_1*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_EVENT_AS_STRING_7074*: Object
  END
VAR
  GD0Game1ExternalLinkLayoutGDNode_1__sinit: BOOLEAN
PROCEDURE GD0Game1ExternalLinkLayoutGDNode_1__clinit*(); BEGIN END GD0Game1ExternalLinkLayoutGDNode_1__clinit;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode_1__initFields*(this: GD0Game1ExternalLinkLayoutGDNode_1);
BEGIN
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_7074 := jr_str("Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=")
END GD0Game1ExternalLinkLayoutGDNode_1__initFields;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0Game1ExternalLinkLayoutGDNode_1
BEGIN
    NEW(this)
    this.f_jouter_GD0Game1ExternalLinkLayoutGDNode_1 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0Game1ExternalLinkLayoutGDNode_1__initFields(this)
    RETURN this
END GD0Game1ExternalLinkLayoutGDNode_1__anew;
PROCEDURE (this: GD0Game1ExternalLinkLayoutGDNode_1) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_EVENT_AS_STRING_7074, jr_str("PortraitBases")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                    jm_init_2__hUU__cGD0GameExternal0CreateInstance(GD0GameExternal0CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal1CreateInstance(GD0GameExternal1CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal2CreateInstance(GD0GameExternal2CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal3CreateInstance(GD0GameExternal3CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal4CreateInstance(GD0GameExternal4CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal5CreateInstance(GD0GameExternal5CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal6CreateInstance(GD0GameExternal6CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal7CreateInstance(GD0GameExternal7CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal8CreateInstance(GD0GameExternal8CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal9CreateInstance(GD0GameExternal9CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal10CreateInstance(GD0GameExternal10CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal11CreateInstance(GD0GameExternal11CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal12CreateInstance(GD0GameExternal12CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal13CreateInstance(GD0GameExternal13CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal14CreateInstance(GD0GameExternal14CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal15CreateInstance(GD0GameExternal15CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal16CreateInstance(GD0GameExternal16CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal17CreateInstance(GD0GameExternal17CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal18CreateInstance(GD0GameExternal18CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal19CreateInstance(GD0GameExternal19CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal20CreateInstance(GD0GameExternal20CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal21CreateInstance(GD0GameExternal21CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal22CreateInstance(GD0GameExternal22CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal23CreateInstance(GD0GameExternal23CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal24CreateInstance(GD0GameExternal24CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal25CreateInstance(GD0GameExternal25CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal26CreateInstance(GD0GameExternal26CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal27CreateInstance(GD0GameExternal27CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal28CreateInstance(GD0GameExternal28CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal29CreateInstance(GD0GameExternal29CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal30CreateInstance(GD0GameExternal30CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal31CreateInstance(GD0GameExternal31CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal32CreateInstance(GD0GameExternal32CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal33CreateInstance(GD0GameExternal33CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal34CreateInstance(GD0GameExternal34CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal35CreateInstance(GD0GameExternal35CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal36CreateInstance(GD0GameExternal36CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal37CreateInstance(GD0GameExternal37CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal38CreateInstance(GD0GameExternal38CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal39CreateInstance(GD0GameExternal39CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal40CreateInstance(GD0GameExternal40CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal41CreateInstance(GD0GameExternal41CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal42CreateInstance(GD0GameExternal42CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal43CreateInstance(GD0GameExternal43CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal44CreateInstance(GD0GameExternal44CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal45CreateInstance(GD0GameExternal45CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal46CreateInstance(GD0GameExternal46CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal47CreateInstance(GD0GameExternal47CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal48CreateInstance(GD0GameExternal48CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal49CreateInstance(GD0GameExternal49CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal50CreateInstance(GD0GameExternal50CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal51CreateInstance(GD0GameExternal51CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal52CreateInstance(GD0GameExternal52CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal53CreateInstance(GD0GameExternal53CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal54CreateInstance(GD0GameExternal54CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal55CreateInstance(GD0GameExternal55CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal56CreateInstance(GD0GameExternal56CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal57CreateInstance(GD0GameExternal57CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal58CreateInstance(GD0GameExternal58CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal59CreateInstance(GD0GameExternal59CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal60CreateInstance(GD0GameExternal60CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal61CreateInstance(GD0GameExternal61CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal62CreateInstance(GD0GameExternal62CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal63CreateInstance(GD0GameExternal63CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal64CreateInstance(GD0GameExternal64CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal65CreateInstance(GD0GameExternal65CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal66CreateInstance(GD0GameExternal66CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal67CreateInstance(GD0GameExternal67CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal68CreateInstance(GD0GameExternal68CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal69CreateInstance(GD0GameExternal69CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal70CreateInstance(GD0GameExternal70CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal71CreateInstance(GD0GameExternal71CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal72CreateInstance(GD0GameExternal72CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal73CreateInstance(GD0GameExternal73CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal74CreateInstance(GD0GameExternal74CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal75CreateInstance(GD0GameExternal75CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal76CreateInstance(GD0GameExternal76CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal77CreateInstance(GD0GameExternal77CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal78CreateInstance(GD0GameExternal78CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal79CreateInstance(GD0GameExternal79CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal80CreateInstance(GD0GameExternal80CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal81CreateInstance(GD0GameExternal81CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal82CreateInstance(GD0GameExternal82CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal83CreateInstance(GD0GameExternal83CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal84CreateInstance(GD0GameExternal84CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal85CreateInstance(GD0GameExternal85CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal86CreateInstance(GD0GameExternal86CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal87CreateInstance(GD0GameExternal87CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal88CreateInstance(GD0GameExternal88CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal89CreateInstance(GD0GameExternal89CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal90CreateInstance(GD0GameExternal90CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal91CreateInstance(GD0GameExternal91CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal92CreateInstance(GD0GameExternal92CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal93CreateInstance(GD0GameExternal93CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal94CreateInstance(GD0GameExternal94CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal95CreateInstance(GD0GameExternal95CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal96CreateInstance(GD0GameExternal96CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal97CreateInstance(GD0GameExternal97CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal98CreateInstance(GD0GameExternal98CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal99CreateInstance(GD0GameExternal99CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal100CreateInstance(GD0GameExternal100CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal101CreateInstance(GD0GameExternal101CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal102CreateInstance(GD0GameExternal102CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal103CreateInstance(GD0GameExternal103CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal104CreateInstance(GD0GameExternal104CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal105CreateInstance(GD0GameExternal105CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal106CreateInstance(GD0GameExternal106CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal107CreateInstance(GD0GameExternal107CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal108CreateInstance(GD0GameExternal108CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal109CreateInstance(GD0GameExternal109CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal110CreateInstance(GD0GameExternal110CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal111CreateInstance(GD0GameExternal111CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal112CreateInstance(GD0GameExternal112CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal113CreateInstance(GD0GameExternal113CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal114CreateInstance(GD0GameExternal114CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal115CreateInstance(GD0GameExternal115CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal116CreateInstance(GD0GameExternal116CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal117CreateInstance(GD0GameExternal117CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal118CreateInstance(GD0GameExternal118CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal119CreateInstance(GD0GameExternal119CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal120CreateInstance(GD0GameExternal120CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal121CreateInstance(GD0GameExternal121CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal122CreateInstance(GD0GameExternal122CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal123CreateInstance(GD0GameExternal123CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal124CreateInstance(GD0GameExternal124CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal125CreateInstance(GD0GameExternal125CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal126CreateInstance(GD0GameExternal126CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal127CreateInstance(GD0GameExternal127CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal128CreateInstance(GD0GameExternal128CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal129CreateInstance(GD0GameExternal129CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal130CreateInstance(GD0GameExternal130CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal131CreateInstance(GD0GameExternal131CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal132CreateInstance(GD0GameExternal132CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal133CreateInstance(GD0GameExternal133CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal134CreateInstance(GD0GameExternal134CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal135CreateInstance(GD0GameExternal135CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal136CreateInstance(GD0GameExternal136CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal137CreateInstance(GD0GameExternal137CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal138CreateInstance(GD0GameExternal138CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal139CreateInstance(GD0GameExternal139CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal140CreateInstance(GD0GameExternal140CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal141CreateInstance(GD0GameExternal141CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal142CreateInstance(GD0GameExternal142CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal143CreateInstance(GD0GameExternal143CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal144CreateInstance(GD0GameExternal144CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal145CreateInstance(GD0GameExternal145CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal146CreateInstance(GD0GameExternal146CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal147CreateInstance(GD0GameExternal147CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal148CreateInstance(GD0GameExternal148CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal149CreateInstance(GD0GameExternal149CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal150CreateInstance(GD0GameExternal150CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal151CreateInstance(GD0GameExternal151CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal152CreateInstance(GD0GameExternal152CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal153CreateInstance(GD0GameExternal153CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal154CreateInstance(GD0GameExternal154CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal155CreateInstance(GD0GameExternal155CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal156CreateInstance(GD0GameExternal156CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal157CreateInstance(GD0GameExternal157CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    jm_init_2__hUU__cGD0GameExternal158CreateInstance(GD0GameExternal158CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal159CreateInstance(GD0GameExternal159CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal160CreateInstance(GD0GameExternal160CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal161CreateInstance(GD0GameExternal161CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal162CreateInstance(GD0GameExternal162CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal163CreateInstance(GD0GameExternal163CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal164CreateInstance(GD0GameExternal164CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal165CreateInstance(GD0GameExternal165CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal166CreateInstance(GD0GameExternal166CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal167CreateInstance(GD0GameExternal167CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal168CreateInstance(GD0GameExternal168CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal169CreateInstance(GD0GameExternal169CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal170CreateInstance(GD0GameExternal170CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal171CreateInstance(GD0GameExternal171CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal172CreateInstance(GD0GameExternal172CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal173CreateInstance(GD0GameExternal173CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal174CreateInstance(GD0GameExternal174CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal175CreateInstance(GD0GameExternal175CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal176CreateInstance(GD0GameExternal176CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal177CreateInstance(GD0GameExternal177CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal178CreateInstance(GD0GameExternal178CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal179CreateInstance(GD0GameExternal179CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal180CreateInstance(GD0GameExternal180CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal181CreateInstance(GD0GameExternal181CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal182CreateInstance(GD0GameExternal182CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal183CreateInstance(GD0GameExternal183CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal184CreateInstance(GD0GameExternal184CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal185CreateInstance(GD0GameExternal185CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal186CreateInstance(GD0GameExternal186CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal187CreateInstance(GD0GameExternal187CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal188CreateInstance(GD0GameExternal188CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal189CreateInstance(GD0GameExternal189CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal190CreateInstance(GD0GameExternal190CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal191CreateInstance(GD0GameExternal191CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal192CreateInstance(GD0GameExternal192CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal193CreateInstance(GD0GameExternal193CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal194CreateInstance(GD0GameExternal194CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal195CreateInstance(GD0GameExternal195CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal196CreateInstance(GD0GameExternal196CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal197CreateInstance(GD0GameExternal197CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal198CreateInstance(GD0GameExternal198CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal199CreateInstance(GD0GameExternal199CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal200CreateInstance(GD0GameExternal200CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal201CreateInstance(GD0GameExternal201CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal202CreateInstance(GD0GameExternal202CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal203CreateInstance(GD0GameExternal203CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal204CreateInstance(GD0GameExternal204CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal205CreateInstance(GD0GameExternal205CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal206CreateInstance(GD0GameExternal206CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal207CreateInstance(GD0GameExternal207CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal208CreateInstance(GD0GameExternal208CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal209CreateInstance(GD0GameExternal209CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal210CreateInstance(GD0GameExternal210CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal211CreateInstance(GD0GameExternal211CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal212CreateInstance(GD0GameExternal212CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal213CreateInstance(GD0GameExternal213CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal214CreateInstance(GD0GameExternal214CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    jm_init_2__hUU__cGD0GameExternal215CreateInstance(GD0GameExternal215CreateInstance__s_getInstance_0__h(), this.f_imageResources, this.f_resources)
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
