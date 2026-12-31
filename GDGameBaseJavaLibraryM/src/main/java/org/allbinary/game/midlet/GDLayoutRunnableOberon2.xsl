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
  GDGamePhase1CanvasRunnable* = POINTER TO GDGamePhase1CanvasRunnableDesc;
  GDGamePhase1CanvasRunnableDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90demoGameMidlet*: Object;
    f90hashtable*: Object;
    f90startGameMidletEvent*: Object;
  END;
VAR
  GDGamePhase1CanvasRunnable9090sinit: BOOLEAN;
PROCEDURE GDGamePhase1CanvasRunnable9090clinit*();
BEGIN
    IF GDGamePhase1CanvasRunnable9090sinit THEN RETURN END;
    GDGamePhase1CanvasRunnable9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1CanvasRunnable9090clinit;
PROCEDURE GDGamePhase1CanvasRunnable9090initFields*(this: GDGamePhase1CanvasRunnable);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1CanvasRunnable9090initFields;
PROCEDURE GDGamePhase1CanvasRunnable9090init9029090pOO*(this: GDGamePhase1CanvasRunnable; l90demoGameMidlet90j1: Object; l90hashtable: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGamePhase1CanvasRunnable9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90demoGameMidlet := jcast90GDGameMIDlet(l90demoGameMidlet90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90hashtable := l90hashtable;
        this.f90startGameMidletEvent := DemoGameMidletEvent9090new9029090hOO(this, jgetf90START90GAME9090cDemoGameMidletStateFactory(DemoGameMidletStateFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1CanvasRunnable9090init9029090pOO;
PROCEDURE GDGamePhase1CanvasRunnable9090new9029090pOO*(l90demoGameMidlet90j1: Object; l90hashtable: Object): Object;
  VAR this: GDGamePhase1CanvasRunnable;
BEGIN
    GDGamePhase1CanvasRunnable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamePhase1CanvasRunnable9090init9029090pOO(this, l90demoGameMidlet90j1, l90hashtable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamePhase1CanvasRunnable9090new9029090pOO;
PROCEDURE (VAR this: GDGamePhase1CanvasRunnableDesc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N75727: Object;
    jexc90N75727: Object;
    jtbrk90N75727: BOOLEAN;
    jtcont90N75727: BOOLEAN;
  PROCEDURE jtry90N75727();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START90RUNNABLE9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cGDGameMIDlet(this.f90demoGameMidlet, jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), ProgressCanvasFactory9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90stopGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90setGameCanvasRunnableInterface9019090hO9090cGDGameMIDlet(this.f90demoGameMidlet, jm90createGDGamePhase1CanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet));
            IF jr90exc # NIL THEN RETURN END;
            jm90setLoadStateHashtable9019090hO9090cGameCanvasRunnableInterface(jm90getGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet), this.f90hashtable);
            IF jr90exc # NIL THEN RETURN END;
            jm90startGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90fireEvent9019090hO9090cDemoGameMidletEventHandler(DemoGameMidletEventHandler9090s90getInstance9009090h(), this.f90startGameMidletEvent);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END90RUNNABLE9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N75727;
BEGIN
        jtbrk90N75727 := FALSE; jtcont90N75727 := FALSE; jres90N75727 := NIL;
        jtry90N75727(); jres90N75727 := jr90takeExc();
        IF jres90N75727 # NIL THEN
            jexc90N75727 := jr90excObj(jres90N75727);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N75727) THEN
                l90e := jexc90N75727;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N75727);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90run9009090p90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.midlet*)

(*jclass GDGameTitleCanvasRunnable extends Object implements Runnable*)
TYPE
  GDGameTitleCanvasRunnable* = POINTER TO GDGameTitleCanvasRunnableDesc;
  GDGameTitleCanvasRunnableDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90demoGameMidlet*: Object;
    f90hashtable*: Object;
    f90startGameMidletEvent*: Object;
  END;
VAR
  GDGameTitleCanvasRunnable9090sinit: BOOLEAN;
PROCEDURE GDGameTitleCanvasRunnable9090clinit*();
BEGIN
    IF GDGameTitleCanvasRunnable9090sinit THEN RETURN END;
    GDGameTitleCanvasRunnable9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvasRunnable9090clinit;
PROCEDURE GDGameTitleCanvasRunnable9090initFields*(this: GDGameTitleCanvasRunnable);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvasRunnable9090initFields;
PROCEDURE GDGameTitleCanvasRunnable9090init9029090pOO*(this: GDGameTitleCanvasRunnable; l90demoGameMidlet90j1: Object; l90hashtable: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameTitleCanvasRunnable9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90demoGameMidlet := jcast90GDGameMIDlet(l90demoGameMidlet90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90hashtable := l90hashtable;
        this.f90startGameMidletEvent := DemoGameMidletEvent9090new9029090hOO(this, jgetf90START90GAME9090cDemoGameMidletStateFactory(DemoGameMidletStateFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvasRunnable9090init9029090pOO;
PROCEDURE GDGameTitleCanvasRunnable9090new9029090pOO*(l90demoGameMidlet90j1: Object; l90hashtable: Object): Object;
  VAR this: GDGameTitleCanvasRunnable;
BEGIN
    GDGameTitleCanvasRunnable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameTitleCanvasRunnable9090init9029090pOO(this, l90demoGameMidlet90j1, l90hashtable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameTitleCanvasRunnable9090new9029090pOO;
PROCEDURE (VAR this: GDGameTitleCanvasRunnableDesc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N75727: Object;
    jexc90N75727: Object;
    jtbrk90N75727: BOOLEAN;
    jtcont90N75727: BOOLEAN;
  PROCEDURE jtry90N75727();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START90RUNNABLE9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cGDGameMIDlet(this.f90demoGameMidlet, jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), ProgressCanvasFactory9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90stopGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90setGameCanvasRunnableInterface9019090hO9090cGDGameMIDlet(this.f90demoGameMidlet, jm90createGDGameTitleCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet));
            IF jr90exc # NIL THEN RETURN END;
            jm90setLoadStateHashtable9019090hO9090cGameCanvasRunnableInterface(jm90getGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet), this.f90hashtable);
            IF jr90exc # NIL THEN RETURN END;
            jm90startGameCanvasRunnableInterface9009090h9090cGDGameMIDlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90fireEvent9019090hO9090cDemoGameMidletEventHandler(DemoGameMidletEventHandler9090s90getInstance9009090h(), this.f90startGameMidletEvent);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END90RUNNABLE9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N75727;
BEGIN
        jtbrk90N75727 := FALSE; jtcont90N75727 := FALSE; jres90N75727 := NIL;
        jtry90N75727(); jres90N75727 := jr90takeExc();
        IF jres90N75727 # NIL THEN
            jexc90N75727 := jr90excObj(jres90N75727);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N75727) THEN
                l90e := jexc90N75727;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N75727);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90run9009090p90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
