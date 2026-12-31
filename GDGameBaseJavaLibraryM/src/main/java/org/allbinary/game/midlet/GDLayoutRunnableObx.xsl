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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.midlet*)

(*jclass GDGamePhase1CanvasRunnable extends Object implements Runnable*)
TYPE
  GDGamePhase1CanvasRunnable* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_demoGameMidlet*: Object
    f_hashtable*: Object
    f_startGameMidletEvent*: Object
  END
VAR
  GDGamePhase1CanvasRunnable__sinit: BOOLEAN
PROCEDURE GDGamePhase1CanvasRunnable__clinit*();
BEGIN
    IF GDGamePhase1CanvasRunnable__sinit THEN RETURN END
    GDGamePhase1CanvasRunnable__sinit := TRUE
    Object__clinit()
END GDGamePhase1CanvasRunnable__clinit;
PROCEDURE GDGamePhase1CanvasRunnable__initFields*(this: GDGamePhase1CanvasRunnable);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
END GDGamePhase1CanvasRunnable__initFields;
PROCEDURE GDGamePhase1CanvasRunnable__init_2__pOO*(this: GDGamePhase1CanvasRunnable; l_demoGameMidlet_j1: Object; l_hashtable: Object);
BEGIN
    Object__init_0__h(this)
    GDGamePhase1CanvasRunnable__initFields(this)
        this.f_demoGameMidlet := jcast_GDGameMIDlet(l_demoGameMidlet_j1)
        this.f_hashtable := l_hashtable
        this.f_startGameMidletEvent := DemoGameMidletEvent__new_2__hOO(this, jgetf_START_GAME__cDemoGameMidletStateFactory(DemoGameMidletStateFactory__s_getInstance_0__h()))
END GDGamePhase1CanvasRunnable__init_2__pOO;
PROCEDURE GDGamePhase1CanvasRunnable__new_2__pOO*(l_demoGameMidlet_j1: Object; l_hashtable: Object): Object;
  VAR this: GDGamePhase1CanvasRunnable
BEGIN
    GDGamePhase1CanvasRunnable__clinit()
    NEW(this)
    GDGamePhase1CanvasRunnable__init_2__pOO(this, l_demoGameMidlet_j1, l_hashtable)
    RETURN this
END GDGamePhase1CanvasRunnable__new_2__pOO;
PROCEDURE (this: GDGamePhase1CanvasRunnable) m_run_0__p_rV*();
  VAR
    l_e: Object
    jres_N75727: JAny
    jexc_N75727: Object
    jtbrk_N75727: BOOLEAN
    jtcont_N75727: BOOLEAN
  PROCEDURE jtry_N75727();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START_RUNNABLE__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings))
            jm_commandAction_2__hOO__cGDGameMIDlet(this.f_demoGameMidlet, jgetf_SET_DISPLAYABLE__cMyCommandsFactory(MyCommandsFactory__s_getInstance_0__h()), ProgressCanvasFactory__s_getInstance_0__h())
            jm_stopGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet)
            jm_setGameCanvasRunnableInterface_1__hO__cGDGameMIDlet(this.f_demoGameMidlet, jm_createGDGamePhase1CanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet))
            jm_setLoadStateHashtable_1__hO__cGameCanvasRunnableInterface(jm_getGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet), this.f_hashtable)
            jm_startGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet)
            jm_fireEvent_1__hO__cDemoGameMidletEventHandler(DemoGameMidletEventHandler__s_getInstance_0__h(), this.f_startGameMidletEvent)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END_RUNNABLE__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings))
  END jtry_N75727;
BEGIN
        jtbrk_N75727 := FALSE; jtcont_N75727 := FALSE; jres_N75727 := NIL
        PCALL(jres_N75727, jtry_N75727)
        IF jres_N75727 # NIL THEN
            jexc_N75727 := jr_excObj(jres_N75727)
            IF jisa_Exception(jexc_N75727) THEN
                l_e := jexc_N75727
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N75727)
            END
        END
END m_run_0__p_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.midlet*)

(*jclass GDGameTitleCanvasRunnable extends Object implements Runnable*)
TYPE
  GDGameTitleCanvasRunnable* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_demoGameMidlet*: Object
    f_hashtable*: Object
    f_startGameMidletEvent*: Object
  END
VAR
  GDGameTitleCanvasRunnable__sinit: BOOLEAN
PROCEDURE GDGameTitleCanvasRunnable__clinit*();
BEGIN
    IF GDGameTitleCanvasRunnable__sinit THEN RETURN END
    GDGameTitleCanvasRunnable__sinit := TRUE
    Object__clinit()
END GDGameTitleCanvasRunnable__clinit;
PROCEDURE GDGameTitleCanvasRunnable__initFields*(this: GDGameTitleCanvasRunnable);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
END GDGameTitleCanvasRunnable__initFields;
PROCEDURE GDGameTitleCanvasRunnable__init_2__pOO*(this: GDGameTitleCanvasRunnable; l_demoGameMidlet_j1: Object; l_hashtable: Object);
BEGIN
    Object__init_0__h(this)
    GDGameTitleCanvasRunnable__initFields(this)
        this.f_demoGameMidlet := jcast_GDGameMIDlet(l_demoGameMidlet_j1)
        this.f_hashtable := l_hashtable
        this.f_startGameMidletEvent := DemoGameMidletEvent__new_2__hOO(this, jgetf_START_GAME__cDemoGameMidletStateFactory(DemoGameMidletStateFactory__s_getInstance_0__h()))
END GDGameTitleCanvasRunnable__init_2__pOO;
PROCEDURE GDGameTitleCanvasRunnable__new_2__pOO*(l_demoGameMidlet_j1: Object; l_hashtable: Object): Object;
  VAR this: GDGameTitleCanvasRunnable
BEGIN
    GDGameTitleCanvasRunnable__clinit()
    NEW(this)
    GDGameTitleCanvasRunnable__init_2__pOO(this, l_demoGameMidlet_j1, l_hashtable)
    RETURN this
END GDGameTitleCanvasRunnable__new_2__pOO;
PROCEDURE (this: GDGameTitleCanvasRunnable) m_run_0__p_rV*();
  VAR
    l_e: Object
    jres_N75727: JAny
    jexc_N75727: Object
    jtbrk_N75727: BOOLEAN
    jtcont_N75727: BOOLEAN
  PROCEDURE jtry_N75727();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START_RUNNABLE__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings))
            jm_commandAction_2__hOO__cGDGameMIDlet(this.f_demoGameMidlet, jgetf_SET_DISPLAYABLE__cMyCommandsFactory(MyCommandsFactory__s_getInstance_0__h()), ProgressCanvasFactory__s_getInstance_0__h())
            jm_stopGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet)
            jm_setGameCanvasRunnableInterface_1__hO__cGDGameMIDlet(this.f_demoGameMidlet, jm_createGDGameTitleCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet))
            jm_setLoadStateHashtable_1__hO__cGameCanvasRunnableInterface(jm_getGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet), this.f_hashtable)
            jm_startGameCanvasRunnableInterface_0__h__cGDGameMIDlet(this.f_demoGameMidlet)
            jm_fireEvent_1__hO__cDemoGameMidletEventHandler(DemoGameMidletEventHandler__s_getInstance_0__h(), this.f_startGameMidletEvent)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END_RUNNABLE__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings))
  END jtry_N75727;
BEGIN
        jtbrk_N75727 := FALSE; jtcont_N75727 := FALSE; jres_N75727 := NIL
        PCALL(jres_N75727, jtry_N75727)
        IF jres_N75727 # NIL THEN
            jexc_N75727 := jr_excObj(jres_N75727)
            IF jisa_Exception(jexc_N75727) THEN
                l_e := jexc_N75727
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_RUN__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N75727)
            END
        END
END m_run_0__p_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
