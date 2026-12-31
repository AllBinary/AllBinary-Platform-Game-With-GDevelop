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
  GDGamePhase1LevelBuilder* = POINTER TO GDGamePhase1LevelBuilderDesc;
  GDGamePhase1LevelBuilderDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90commonSeps*: Object;
    f90COLORS*: JObjArray;
    f90gdResources*: Object;
    f90layerManager*: Object;
    f90generatedWidth*: INTEGER;
    f90generatedHeight*: INTEGER;
  END;
VAR
  GDGamePhase1LevelBuilder9090sinit: BOOLEAN;
PROCEDURE GDGamePhase1LevelBuilder9090clinit*();
BEGIN
    IF GDGamePhase1LevelBuilder9090sinit THEN RETURN END;
    GDGamePhase1LevelBuilder9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1LevelBuilder9090clinit;
PROCEDURE GDGamePhase1LevelBuilder9090initFields*(this: GDGamePhase1LevelBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonSeps := CommonSeps9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90COLORS := jr90putObj(jr90putObj(jr90newObjArray(2), 0, jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())), 1, jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1LevelBuilder9090initFields;
PROCEDURE GDGamePhase1LevelBuilder9090init9019090pO*(this: GDGamePhase1LevelBuilder; l90layerManager: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGamePhase1LevelBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90layerManager := l90layerManager;
END GDGamePhase1LevelBuilder9090init9019090pO;
PROCEDURE GDGamePhase1LevelBuilder9090new9019090pO*(l90layerManager: Object): Object;
  VAR this: GDGamePhase1LevelBuilder;
BEGIN
    GDGamePhase1LevelBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamePhase1LevelBuilder9090init9019090pO(this, l90layerManager);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamePhase1LevelBuilder9090new9019090pO;
PROCEDURE (VAR this: GDGamePhase1LevelBuilderDesc) m90init9009090p90rV*();
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90layerInterfaceFactory: Object;
    l90artificialIntelligenceInterfaceFactoryInterfaceFactory: Object;
BEGIN
        l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := 1.0E0;
        l90layerInterfaceFactory := LayerInterfaceFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90init9009090h9090cLayerInterfaceFactory(l90layerInterfaceFactory);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90movementBehavior9090cTempMovementBehaviorFactory(TempMovementBehaviorFactory9090s90getInstance9009090h()), TempNoMapMovementBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90artificialIntelligenceInterfaceFactoryInterfaceFactory := ArtificialIntelligenceInterfaceFactoryInterfaceFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArtificialIntelligenceInterfaceFactoryInterfaceFactory(l90artificialIntelligenceInterfaceFactoryInterfaceFactory);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1LevelBuilderDesc) m90build9009090p90rV*();
BEGIN
        GDGamePhase1LevelBuilder9090u90init9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;
(*jparams GDGamePhase1LevelBuilder__m_visit_1__pO_rV AllBinaryLayer*)
PROCEDURE (VAR this: GDGamePhase1LevelBuilderDesc) m90visit9019090pO90rV*(l90layerInterface: Object);
BEGIN
        jm90setVisible9019090hZ9090cAllBinaryLayer(l90layerInterface, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hO9090cAllBinaryGameLayerManager(this.f90layerManager, l90layerInterface);
        IF jr90exc # NIL THEN RETURN END;
END m90visit9019090pO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.level*)

(*jclass GDGameTitleLevelBuilder extends Object implements LayerInterfaceVisitor*)
TYPE
  GDGameTitleLevelBuilder* = POINTER TO GDGameTitleLevelBuilderDesc;
  GDGameTitleLevelBuilderDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90commonSeps*: Object;
    f90COLORS*: JObjArray;
    f90gdResources*: Object;
    f90layerManager*: Object;
    f90generatedWidth*: INTEGER;
    f90generatedHeight*: INTEGER;
  END;
VAR
  GDGameTitleLevelBuilder9090sinit: BOOLEAN;
PROCEDURE GDGameTitleLevelBuilder9090clinit*();
BEGIN
    IF GDGameTitleLevelBuilder9090sinit THEN RETURN END;
    GDGameTitleLevelBuilder9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleLevelBuilder9090clinit;
PROCEDURE GDGameTitleLevelBuilder9090initFields*(this: GDGameTitleLevelBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonSeps := CommonSeps9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90COLORS := jr90putObj(jr90putObj(jr90newObjArray(2), 0, jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())), 1, jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleLevelBuilder9090initFields;
PROCEDURE GDGameTitleLevelBuilder9090init9019090pO*(this: GDGameTitleLevelBuilder; l90layerManager: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameTitleLevelBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90layerManager := l90layerManager;
END GDGameTitleLevelBuilder9090init9019090pO;
PROCEDURE GDGameTitleLevelBuilder9090new9019090pO*(l90layerManager: Object): Object;
  VAR this: GDGameTitleLevelBuilder;
BEGIN
    GDGameTitleLevelBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameTitleLevelBuilder9090init9019090pO(this, l90layerManager);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameTitleLevelBuilder9090new9019090pO;
PROCEDURE (VAR this: GDGameTitleLevelBuilderDesc) m90init9009090p90rV*();
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90layerInterfaceFactory: Object;
    l90artificialIntelligenceInterfaceFactoryInterfaceFactory: Object;
BEGIN
        l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        l90layerInterfaceFactory := LayerInterfaceFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90init9009090h9090cLayerInterfaceFactory(l90layerInterfaceFactory);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90movementBehavior9090cTempMovementBehaviorFactory(TempMovementBehaviorFactory9090s90getInstance9009090h()), TempNoMapMovementBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90artificialIntelligenceInterfaceFactoryInterfaceFactory := ArtificialIntelligenceInterfaceFactoryInterfaceFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArtificialIntelligenceInterfaceFactoryInterfaceFactory(l90artificialIntelligenceInterfaceFactoryInterfaceFactory);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;
PROCEDURE (VAR this: GDGameTitleLevelBuilderDesc) m90build9009090p90rV*();
BEGIN
        GDGameTitleLevelBuilder9090u90init9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;
(*jparams GDGameTitleLevelBuilder__m_visit_1__pO_rV AllBinaryLayer*)
PROCEDURE (VAR this: GDGameTitleLevelBuilderDesc) m90visit9019090pO90rV*(l90layerInterface: Object);
BEGIN
        jm90setVisible9019090hZ9090cAllBinaryLayer(l90layerInterface, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hO9090cAllBinaryGameLayerManager(this.f90layerManager, l90layerInterface);
        IF jr90exc # NIL THEN RETURN END;
END m90visit9019090pO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
