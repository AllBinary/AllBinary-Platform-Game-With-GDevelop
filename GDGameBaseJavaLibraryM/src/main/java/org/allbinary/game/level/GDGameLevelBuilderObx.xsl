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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.level*)

(*jclass GDGamePhase1LevelBuilder extends Object implements LayerInterfaceVisitor*)
TYPE
  GDGamePhase1LevelBuilder* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_commonSeps*: Object
    f_COLORS*: JObjArray
    f_gdResources*: Object
    f_layerManager*: Object
    f_generatedWidth*: INT32
    f_generatedHeight*: INT32
  END
VAR
  GDGamePhase1LevelBuilder__sinit: BOOLEAN
PROCEDURE GDGamePhase1LevelBuilder__clinit*();
BEGIN
    IF GDGamePhase1LevelBuilder__sinit THEN RETURN END
    GDGamePhase1LevelBuilder__sinit := TRUE
    Object__clinit()
END GDGamePhase1LevelBuilder__clinit;
PROCEDURE GDGamePhase1LevelBuilder__initFields*(this: GDGamePhase1LevelBuilder);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_commonSeps := CommonSeps__s_getInstance_0__h()
    this.f_COLORS := jr_putObj(jr_putObj(jr_newObjArray(2), 0, jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())), 1, jgetf_GREEN__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h()))
    this.f_gdResources := GDResources__s_getInstance_0__h()
END GDGamePhase1LevelBuilder__initFields;
PROCEDURE GDGamePhase1LevelBuilder__init_1__pO*(this: GDGamePhase1LevelBuilder; l_layerManager: Object);
BEGIN
    Object__init_0__h(this)
    GDGamePhase1LevelBuilder__initFields(this)
        this.f_layerManager := l_layerManager
END GDGamePhase1LevelBuilder__init_1__pO;
PROCEDURE GDGamePhase1LevelBuilder__new_1__pO*(l_layerManager: Object): Object;
  VAR this: GDGamePhase1LevelBuilder
BEGIN
    GDGamePhase1LevelBuilder__clinit()
    NEW(this)
    GDGamePhase1LevelBuilder__init_1__pO(this, l_layerManager)
    RETURN this
END GDGamePhase1LevelBuilder__new_1__pO;
PROCEDURE (this: GDGamePhase1LevelBuilder) m_init_0__p_rV*();
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_layerInterfaceFactory: Object
    l_artificialIntelligenceInterfaceFactoryInterfaceFactory: Object
BEGIN
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        l_layerInterfaceFactory := LayerInterfaceFactory__s_getInstance_0__h()
        jm_init_0__h__cLayerInterfaceFactory(l_layerInterfaceFactory)
        jgetf_movementBehavior__cTempMovementBehaviorFactory(TempMovementBehaviorFactory__s_getInstance_0__h()) := TempNoMapMovementBehavior__s_getInstance_0__h()
        l_artificialIntelligenceInterfaceFactoryInterfaceFactory := ArtificialIntelligenceInterfaceFactoryInterfaceFactory__s_getInstance_0__h()
        jm_clear_0__h__cArtificialIntelligenceInterfaceFactoryInterfaceFactory(l_artificialIntelligenceInterfaceFactoryInterfaceFactory)
END m_init_0__p_rV;
PROCEDURE (this: GDGamePhase1LevelBuilder) m_build_0__p_rV*();
BEGIN
        GDGamePhase1LevelBuilder__u_init_0__h(this)
END m_build_0__p_rV;
(*jparams GDGamePhase1LevelBuilder__m_visit_1__pO_rV AllBinaryLayer*)
PROCEDURE (this: GDGamePhase1LevelBuilder) m_visit_1__pO_rV*(l_layerInterface: Object);
BEGIN
        jm_setVisible_1__hZ__cAllBinaryLayer(l_layerInterface, TRUE)
        jm_append_1__hO__cAllBinaryGameLayerManager(this.f_layerManager, l_layerInterface)
END m_visit_1__pO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.level*)

(*jclass GDGameTitleLevelBuilder extends Object implements LayerInterfaceVisitor*)
TYPE
  GDGameTitleLevelBuilder* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_commonSeps*: Object
    f_COLORS*: JObjArray
    f_gdResources*: Object
    f_layerManager*: Object
    f_generatedWidth*: INT32
    f_generatedHeight*: INT32
  END
VAR
  GDGameTitleLevelBuilder__sinit: BOOLEAN
PROCEDURE GDGameTitleLevelBuilder__clinit*();
BEGIN
    IF GDGameTitleLevelBuilder__sinit THEN RETURN END
    GDGameTitleLevelBuilder__sinit := TRUE
    Object__clinit()
END GDGameTitleLevelBuilder__clinit;
PROCEDURE GDGameTitleLevelBuilder__initFields*(this: GDGameTitleLevelBuilder);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_commonSeps := CommonSeps__s_getInstance_0__h()
    this.f_COLORS := jr_putObj(jr_putObj(jr_newObjArray(2), 0, jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())), 1, jgetf_GREEN__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h()))
    this.f_gdResources := GDResources__s_getInstance_0__h()
END GDGameTitleLevelBuilder__initFields;
PROCEDURE GDGameTitleLevelBuilder__init_1__pO*(this: GDGameTitleLevelBuilder; l_layerManager: Object);
BEGIN
    Object__init_0__h(this)
    GDGameTitleLevelBuilder__initFields(this)
        this.f_layerManager := l_layerManager
END GDGameTitleLevelBuilder__init_1__pO;
PROCEDURE GDGameTitleLevelBuilder__new_1__pO*(l_layerManager: Object): Object;
  VAR this: GDGameTitleLevelBuilder
BEGIN
    GDGameTitleLevelBuilder__clinit()
    NEW(this)
    GDGameTitleLevelBuilder__init_1__pO(this, l_layerManager)
    RETURN this
END GDGameTitleLevelBuilder__new_1__pO;
PROCEDURE (this: GDGameTitleLevelBuilder) m_init_0__p_rV*();
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_layerInterfaceFactory: Object
    l_artificialIntelligenceInterfaceFactoryInterfaceFactory: Object
BEGIN
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        l_layerInterfaceFactory := LayerInterfaceFactory__s_getInstance_0__h()
        jm_init_0__h__cLayerInterfaceFactory(l_layerInterfaceFactory)
        jgetf_movementBehavior__cTempMovementBehaviorFactory(TempMovementBehaviorFactory__s_getInstance_0__h()) := TempNoMapMovementBehavior__s_getInstance_0__h()
        l_artificialIntelligenceInterfaceFactoryInterfaceFactory := ArtificialIntelligenceInterfaceFactoryInterfaceFactory__s_getInstance_0__h()
        jm_clear_0__h__cArtificialIntelligenceInterfaceFactoryInterfaceFactory(l_artificialIntelligenceInterfaceFactoryInterfaceFactory)
END m_init_0__p_rV;
PROCEDURE (this: GDGameTitleLevelBuilder) m_build_0__p_rV*();
BEGIN
        GDGameTitleLevelBuilder__u_init_0__h(this)
END m_build_0__p_rV;
(*jparams GDGameTitleLevelBuilder__m_visit_1__pO_rV AllBinaryLayer*)
PROCEDURE (this: GDGameTitleLevelBuilder) m_visit_1__pO_rV*(l_layerInterface: Object);
BEGIN
        jm_setVisible_1__hZ__cAllBinaryLayer(l_layerInterface, TRUE)
        jm_append_1__hO__cAllBinaryGameLayerManager(this.f_layerManager, l_layerInterface)
END m_visit_1__pO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
