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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0GDObjectsFactory extends Object*)
TYPE
  GD0GDObjectsFactory* = POINTER TO GD0GDObjectsFactoryDesc;
  GD0GDObjectsFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90Invader1GDObjectFactory*: Object;
    f90Invader2GDObjectFactory*: Object;
    f90Invader3GDObjectFactory*: Object;
    f90ShipGDObjectFactory*: Object;
    f90BackgroundGDObjectFactory*: Object;
    f90BulletGDObjectFactory*: Object;
    f90LeftGDObjectFactory*: Object;
    f90RightGDObjectFactory*: Object;
    f90FireGDObjectFactory*: Object;
    f90ScoreTEXTGDObjectFactory*: Object;
    f90ScoreNUMGDObjectFactory*: Object;
    f90UFOGDObjectFactory*: Object;
    f90BombGDObjectFactory*: Object;
    f90CountGDObjectFactory*: Object;
    f90BombTextNUMGDObjectFactory*: Object;
    f90BaseGDObjectFactory*: Object;
    f90EnemyGDObjectFactoryList*: Object;
  END;
VAR
  GD0GDObjectsFactory9090sinit: BOOLEAN;
  GD0GDObjectsFactory9090sv90instance*: Object;
PROCEDURE GD0GDObjectsFactory9090sget90instance*(): Object; BEGIN GD0GDObjectsFactory9090clinit(); RETURN GD0GDObjectsFactory9090sv90instance END GD0GDObjectsFactory9090sget90instance;
PROCEDURE GD0GDObjectsFactory9090sset90instance*(v: Object): Object; BEGIN GD0GDObjectsFactory9090clinit(); GD0GDObjectsFactory9090sv90instance := v; RETURN v END GD0GDObjectsFactory9090sset90instance;
PROCEDURE GD0GDObjectsFactory9090clinit*();
BEGIN
    IF GD0GDObjectsFactory9090sinit THEN RETURN END;
    GD0GDObjectsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0GDObjectsFactory9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory9090clinit;
PROCEDURE GD0GDObjectsFactory9090initFields*(this: GD0GDObjectsFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1GDObjectFactory := Invader1GDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2GDObjectFactory := Invader2GDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3GDObjectFactory := Invader3GDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipGDObjectFactory := ShipGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDObjectFactory := GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletGDObjectFactory := BulletGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftGDObjectFactory := LeftGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightGDObjectFactory := RightGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireGDObjectFactory := FireGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTGDObjectFactory := ScoreTEXTGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMGDObjectFactory := ScoreNUMGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOGDObjectFactory := UFOGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombGDObjectFactory := BombGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountGDObjectFactory := CountGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMGDObjectFactory := BombTextNUMGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseGDObjectFactory := BaseGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGDObjectFactoryList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory9090initFields;
PROCEDURE GD0GDObjectsFactory9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD0GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0GDObjectsFactory9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0GDObjectsFactory9090sget90instance(), GD0GDObjectsFactory9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0GDObjectsFactory(GD0GDObjectsFactory9090sget90instance());
    RETURN NIL;
END GD0GDObjectsFactory9090s90getInstanceOrCreate9009090p;
PROCEDURE GD0GDObjectsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GD0GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0GDObjectsFactory(GD0GDObjectsFactory9090sget90instance());
    RETURN NIL;
END GD0GDObjectsFactory9090s90getInstance9009090p;
PROCEDURE GD0GDObjectsFactory9090init9009090p*(this: GD0GDObjectsFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0GDObjectsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDObjectFactoryList, this.f90Invader1GDObjectFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDObjectFactoryList, this.f90Invader2GDObjectFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDObjectFactoryList, this.f90Invader3GDObjectFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory9090init9009090p;
PROCEDURE GD0GDObjectsFactory9090new9009090p*(): Object;
  VAR this: GD0GDObjectsFactory;
BEGIN
    GD0GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GDObjectsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GDObjectsFactory9090new9009090p;
(*jparams GD0GDObjectsFactory__m_getEnemyIndex_1__pT_rI String*)
PROCEDURE (VAR this: GD0GDObjectsFactoryDesc) m90getEnemyIndex9019090pT90rI*(l90name: Object): INTEGER;
BEGIN
        IF (l90name = jgetf90INVADER190OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN 0;
        ELSIF (l90name = jgetf90INVADER290OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN 1;
        ELSIF (l90name = jgetf90INVADER390OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN 2;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90throw(RuntimeException9090new9019090hT(jr90concat(jr90str("Missing index for Name: "), l90name)));
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90getEnemyIndex9019090pT90rI;
(*jparams GD0GDObjectsFactory__m_getEnemyName_1__pT_rT String*)
PROCEDURE (VAR this: GD0GDObjectsFactoryDesc) m90getEnemyName9019090pT90rT*(l90name: Object): Object;
BEGIN
        IF (l90name = jgetf90INVADER190OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER190OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        ELSIF (l90name = jgetf90INVADER290OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER290OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        ELSIF (l90name = jgetf90INVADER390OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER390OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        ELSIF jm90equals9019090hT9090cString(l90name, jgetf90INVADER190OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER190OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        ELSIF jm90equals9019090hT9090cString(l90name, jgetf90INVADER290OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER290OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        ELSIF jm90equals9019090hT9090cString(l90name, jgetf90INVADER390OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
            RETURN jgetf90INVADER390OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90throw(RuntimeException9090new9019090hT(jr90concat(jr90str("Missing Name: "), l90name)));
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getEnemyName9019090pT90rT;

(*jclass GD0GDObjectsFactory_Enemy extends GDObject*)
(*jouter GD0GDObjectsFactory_Enemy GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory90Enemy* = POINTER TO GD0GDObjectsFactory90EnemyDesc;
  GD0GDObjectsFactory90EnemyDesc* = RECORD (GDObjectDesc)
    f90jouter90GD0GDObjectsFactory90Enemy*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>VAR
  GD0GDObjectsFactory90Enemy9090sinit: BOOLEAN;
PROCEDURE GD0GDObjectsFactory90Enemy9090clinit*();
BEGIN
    IF GD0GDObjectsFactory90Enemy9090sinit THEN RETURN END;
    GD0GDObjectsFactory90Enemy9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Enemy9090clinit;
PROCEDURE GD0GDObjectsFactory90Enemy9090initFields*(this: GD0GDObjectsFactory90Enemy);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Enemy9090initFields;
PROCEDURE GD0GDObjectsFactory90Enemy9090init9059090pOIITT*(this: GD0GDObjectsFactory90Enemy; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object);
BEGIN
    this.f90jouter90GD0GDObjectsFactory90Enemy := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, l90type);
            IF jr90exc # NIL THEN RETURN END;
            GD0GDObjectsFactory90Enemy9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Enemy9090init9059090pOIITT;
PROCEDURE GD0GDObjectsFactory90Enemy9090new9059090pOIITT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object): Object;
  VAR this: GD0GDObjectsFactory90Enemy;
BEGIN
    GD0GDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GDObjectsFactory90Enemy9090init9059090pOIITT(this, l90jouter, l90width, l90height, l90name, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GDObjectsFactory90Enemy9090new9059090pOIITT;
PROCEDURE (VAR this: GD0GDObjectsFactory90EnemyDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;

(*jclass Invader1 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader1 GD0GDObjectsFactory inner*)
TYPE
  Invader1* = POINTER TO Invader1Desc;
  Invader1Desc* = RECORD (GD0GDObjectsFactory90EnemyDesc)
    f90jouter90Invader1*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Invader19090sinit: BOOLEAN;
PROCEDURE Invader19090clinit*();
BEGIN
    IF Invader19090sinit THEN RETURN END;
    Invader19090sinit := TRUE;
    GD0GDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader19090clinit;
PROCEDURE Invader19090initFields*(this: Invader1);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90putObj(jr90newObjArray(1), 0, jgetf90INVADER9090cGD0SpecialAnimationGlobals(this.f90globals));
    IF jr90exc # NIL THEN RETURN END;
END Invader19090initFields;
PROCEDURE Invader19090init9049090pOIIT*(this: Invader1; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Invader1 := l90jouter;
            GD0GDObjectsFactory90Enemy9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Invader19090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Invader19090init9049090pOIIT;
PROCEDURE Invader19090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Invader1;
BEGIN
    Invader19090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader19090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader19090new9049090pOIIT;
PROCEDURE (VAR this: Invader1Desc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN this.f90ANIMATION90NAMES.a[l90index];
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Invader1__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: Invader1Desc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Invader1__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: Invader1Desc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass Invader1GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader1GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader1GDObjectClassGDObjectFactory* = POINTER TO Invader1GDObjectClassGDObjectFactoryDesc;
  Invader1GDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Invader1GDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Invader1GDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Invader1GDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Invader1GDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    Invader1GDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader1GDObjectClassGDObjectFactory9090clinit;
PROCEDURE Invader1GDObjectClassGDObjectFactory9090initFields*(this: Invader1GDObjectClassGDObjectFactory);
BEGIN
END Invader1GDObjectClassGDObjectFactory9090initFields;
PROCEDURE Invader1GDObjectClassGDObjectFactory9090init9019090pO*(this: Invader1GDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90Invader1GDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Invader1GDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Invader1GDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Invader1GDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Invader1GDObjectClassGDObjectFactory;
BEGIN
    Invader1GDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader1GDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader1GDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Invader1GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Invader1GDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Invader19090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Invader2 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader2 GD0GDObjectsFactory inner*)
TYPE
  Invader2* = POINTER TO Invader2Desc;
  Invader2Desc* = RECORD (GD0GDObjectsFactory90EnemyDesc)
    f90jouter90Invader2*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Invader29090sinit: BOOLEAN;
PROCEDURE Invader29090clinit*();
BEGIN
    IF Invader29090sinit THEN RETURN END;
    Invader29090sinit := TRUE;
    GD0GDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader29090clinit;
PROCEDURE Invader29090initFields*(this: Invader2);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Invader29090initFields;
PROCEDURE Invader29090init9049090pOIIT*(this: Invader2; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Invader2 := l90jouter;
            GD0GDObjectsFactory90Enemy9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Invader29090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Invader29090init9049090pOIIT;
PROCEDURE Invader29090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>  VAR this: Invader2;
BEGIN
    Invader29090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader29090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader29090new9049090pOIIT;
PROCEDURE (VAR this: Invader2Desc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Invader2__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: Invader2Desc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Invader2__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: Invader2Desc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass Invader2GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader2GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader2GDObjectClassGDObjectFactory* = POINTER TO Invader2GDObjectClassGDObjectFactoryDesc;
  Invader2GDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Invader2GDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Invader2GDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Invader2GDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Invader2GDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    Invader2GDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader2GDObjectClassGDObjectFactory9090clinit;
PROCEDURE Invader2GDObjectClassGDObjectFactory9090initFields*(this: Invader2GDObjectClassGDObjectFactory);
BEGIN
END Invader2GDObjectClassGDObjectFactory9090initFields;
PROCEDURE Invader2GDObjectClassGDObjectFactory9090init9019090pO*(this: Invader2GDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90Invader2GDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Invader2GDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Invader2GDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Invader2GDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Invader2GDObjectClassGDObjectFactory;
BEGIN
    Invader2GDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader2GDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader2GDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Invader2GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Invader2GDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Invader29090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Invader3 extends GD0GDObjectsFactory_Enemy*)
(*jouter Invader3 GD0GDObjectsFactory inner*)
TYPE
  Invader3* = POINTER TO Invader3Desc;
  Invader3Desc* = RECORD (GD0GDObjectsFactory90EnemyDesc)
    f90jouter90Invader3*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Invader39090sinit: BOOLEAN;
PROCEDURE Invader39090clinit*();
BEGIN
    IF Invader39090sinit THEN RETURN END;
    Invader39090sinit := TRUE;
    GD0GDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader39090clinit;
PROCEDURE Invader39090initFields*(this: Invader3);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Invader39090initFields;
PROCEDURE Invader39090init9049090pOIIT*(this: Invader3; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Invader3 := l90jouter;
            GD0GDObjectsFactory90Enemy9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Invader39090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Invader39090init9049090pOIIT;
PROCEDURE Invader39090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Invader3;
BEGIN
    Invader39090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader39090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader39090new9049090pOIIT;
PROCEDURE (VAR this: Invader3Desc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Invader3__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: Invader3Desc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Invader3__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: Invader3Desc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass Invader3GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Invader3GDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  Invader3GDObjectClassGDObjectFactory* = POINTER TO Invader3GDObjectClassGDObjectFactoryDesc;
  Invader3GDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Invader3GDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Invader3GDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Invader3GDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Invader3GDObjectClassGDObjectFactory9090sinit THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    Invader3GDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Invader3GDObjectClassGDObjectFactory9090clinit;
PROCEDURE Invader3GDObjectClassGDObjectFactory9090initFields*(this: Invader3GDObjectClassGDObjectFactory);
BEGIN
END Invader3GDObjectClassGDObjectFactory9090initFields;
PROCEDURE Invader3GDObjectClassGDObjectFactory9090init9019090pO*(this: Invader3GDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90Invader3GDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Invader3GDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Invader3GDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Invader3GDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Invader3GDObjectClassGDObjectFactory;
BEGIN
    Invader3GDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Invader3GDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Invader3GDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Invader3GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Invader3GDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Invader39090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Ship extends GDObject*)
(*jouter Ship GD0GDObjectsFactory inner*)
TYPE
  Ship* = POINTER TO ShipDesc;
  ShipDesc* = RECORD (GDObjectDesc)
    f90jouter90Ship*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Ship9090sinit: BOOLEAN;
PROCEDURE Ship9090clinit*();
BEGIN
    IF Ship9090sinit THEN RETURN END;
    Ship9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Ship9090clinit;
PROCEDURE Ship9090initFields*(this: Ship);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90putObj(jr90newObjArray(1), 0, jgetf90SHIP9090cGD0SpecialAnimationGlobals(this.f90globals));
    IF jr90exc # NIL THEN RETURN END;
END Ship9090initFields;
PROCEDURE (VAR this: ShipDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Ship9090init9049090pOIIT*(this: Ship; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Ship := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Ship9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Ship9090init9049090pOIIT;
PROCEDURE Ship9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Ship;
BEGIN
    Ship9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Ship9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Ship9090new9049090pOIIT;
PROCEDURE (VAR this: ShipDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN this.f90ANIMATION90NAMES.a[l90index];
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Ship__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: ShipDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Ship__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: ShipDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass ShipGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ShipGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ShipGDObjectClassGDObjectFactory* = POINTER TO ShipGDObjectClassGDObjectFactoryDesc;
  ShipGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90ShipGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  ShipGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE ShipGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF ShipGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    ShipGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ShipGDObjectClassGDObjectFactory9090clinit;
PROCEDURE ShipGDObjectClassGDObjectFactory9090initFields*(this: ShipGDObjectClassGDObjectFactory);
BEGIN
END ShipGDObjectClassGDObjectFactory9090initFields;
PROCEDURE ShipGDObjectClassGDObjectFactory9090init9019090pO*(this: ShipGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90ShipGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ShipGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ShipGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE ShipGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: ShipGDObjectClassGDObjectFactory;
BEGIN
    ShipGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ShipGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ShipGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams ShipGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: ShipGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Ship9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass GD0GDObjectsFactory_Background extends GDObject*)
(*jouter GD0GDObjectsFactory_Background GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory90Background* = POINTER TO GD0GDObjectsFactory90BackgroundDesc;
  GD0GDObjectsFactory90BackgroundDesc* = RECORD (GDObjectDesc)
    f90jouter90GD0GDObjectsFactory90Background*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  GD0GDObjectsFactory90Background9090sinit: BOOLEAN;
PROCEDURE GD0GDObjectsFactory90Background9090clinit*();
BEGIN
    IF GD0GDObjectsFactory90Background9090sinit THEN RETURN END;
    GD0GDObjectsFactory90Background9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Background9090clinit;
PROCEDURE GD0GDObjectsFactory90Background9090initFields*(this: GD0GDObjectsFactory90Background);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Background9090initFields;
PROCEDURE (VAR this: GD0GDObjectsFactory90BackgroundDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE GD0GDObjectsFactory90Background9090init9049090pOIIT*(this: GD0GDObjectsFactory90Background; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90GD0GDObjectsFactory90Background := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            GD0GDObjectsFactory90Background9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>END GD0GDObjectsFactory90Background9090init9049090pOIIT;
PROCEDURE GD0GDObjectsFactory90Background9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: GD0GDObjectsFactory90Background;
BEGIN
    GD0GDObjectsFactory90Background9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GDObjectsFactory90Background9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GDObjectsFactory90Background9090new9049090pOIIT;
PROCEDURE (VAR this: GD0GDObjectsFactory90BackgroundDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams GD0GDObjectsFactory_Background__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: GD0GDObjectsFactory90BackgroundDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams GD0GDObjectsFactory_Background__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: GD0GDObjectsFactory90BackgroundDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory* = POINTER TO GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc;
  GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit;
PROCEDURE GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields*(this: GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory);
BEGIN
END GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields;
PROCEDURE GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO*(this: GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory;
BEGIN
    GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: GD0GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN GD0GDObjectsFactory90Background9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass GD0GDObjectsFactory_Bullet extends GDObject*)
(*jouter GD0GDObjectsFactory_Bullet GD0GDObjectsFactory inner*)
TYPE
  GD0GDObjectsFactory90Bullet* = POINTER TO GD0GDObjectsFactory90BulletDesc;
  GD0GDObjectsFactory90BulletDesc* = RECORD (GDObjectDesc)
    f90jouter90GD0GDObjectsFactory90Bullet*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  GD0GDObjectsFactory90Bullet9090sinit: BOOLEAN;
PROCEDURE GD0GDObjectsFactory90Bullet9090clinit*();
BEGIN
    IF GD0GDObjectsFactory90Bullet9090sinit THEN RETURN END;
    GD0GDObjectsFactory90Bullet9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Bullet9090clinit;
PROCEDURE GD0GDObjectsFactory90Bullet9090initFields*(this: GD0GDObjectsFactory90Bullet);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Bullet9090initFields;
PROCEDURE (VAR this: GD0GDObjectsFactory90BulletDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE GD0GDObjectsFactory90Bullet9090init9049090pOIIT*(this: GD0GDObjectsFactory90Bullet; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90GD0GDObjectsFactory90Bullet := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            GD0GDObjectsFactory90Bullet9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD0GDObjectsFactory90Bullet9090init9049090pOIIT;
PROCEDURE GD0GDObjectsFactory90Bullet9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: GD0GDObjectsFactory90Bullet;
BEGIN
    GD0GDObjectsFactory90Bullet9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GDObjectsFactory90Bullet9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GDObjectsFactory90Bullet9090new9049090pOIIT;
PROCEDURE (VAR this: GD0GDObjectsFactory90BulletDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams GD0GDObjectsFactory_Bullet__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: GD0GDObjectsFactory90BulletDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams GD0GDObjectsFactory_Bullet__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: GD0GDObjectsFactory90BulletDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass BulletGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BulletGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BulletGDObjectClassGDObjectFactory* = POINTER TO BulletGDObjectClassGDObjectFactoryDesc;
  BulletGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90BulletGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  BulletGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE BulletGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF BulletGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    BulletGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BulletGDObjectClassGDObjectFactory9090clinit;
PROCEDURE BulletGDObjectClassGDObjectFactory9090initFields*(this: BulletGDObjectClassGDObjectFactory);
BEGIN
END BulletGDObjectClassGDObjectFactory9090initFields;
PROCEDURE BulletGDObjectClassGDObjectFactory9090init9019090pO*(this: BulletGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90BulletGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BulletGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BulletGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE BulletGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: BulletGDObjectClassGDObjectFactory;
BEGIN
    BulletGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BulletGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BulletGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams BulletGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: BulletGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN GD0GDObjectsFactory90Bullet9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Left extends GDObject*)
(*jouter Left GD0GDObjectsFactory inner*)
TYPE
  Left* = POINTER TO LeftDesc;
  LeftDesc* = RECORD (GDObjectDesc)
    f90jouter90Left*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Left9090sinit: BOOLEAN;
PROCEDURE Left9090clinit*();
BEGIN
    IF Left9090sinit THEN RETURN END;
    Left9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Left9090clinit;
PROCEDURE Left9090initFields*(this: Left);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Left9090initFields;
PROCEDURE (VAR this: LeftDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Left9090init9049090pOIIT*(this: Left; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Left := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Left9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Left9090init9049090pOIIT;
PROCEDURE Left9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Left;
BEGIN
    Left9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Left9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Left9090new9049090pOIIT;
PROCEDURE (VAR this: LeftDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Left__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: LeftDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Left__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: LeftDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass LeftGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter LeftGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  LeftGDObjectClassGDObjectFactory* = POINTER TO LeftGDObjectClassGDObjectFactoryDesc;
  LeftGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90LeftGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  LeftGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE LeftGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF LeftGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    LeftGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END LeftGDObjectClassGDObjectFactory9090clinit;
PROCEDURE LeftGDObjectClassGDObjectFactory9090initFields*(this: LeftGDObjectClassGDObjectFactory);
BEGIN
END LeftGDObjectClassGDObjectFactory9090initFields;
PROCEDURE LeftGDObjectClassGDObjectFactory9090init9019090pO*(this: LeftGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90LeftGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    LeftGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END LeftGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE LeftGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: LeftGDObjectClassGDObjectFactory;
BEGIN
    LeftGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    LeftGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END LeftGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams LeftGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: LeftGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Left9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Right extends GDObject*)
(*jouter Right GD0GDObjectsFactory inner*)
TYPE
  Right* = POINTER TO RightDesc;
  RightDesc* = RECORD (GDObjectDesc)
    f90jouter90Right*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Right9090sinit: BOOLEAN;
PROCEDURE Right9090clinit*();
BEGIN
    IF Right9090sinit THEN RETURN END;
    Right9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Right9090clinit;
PROCEDURE Right9090initFields*(this: Right);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Right9090initFields;
PROCEDURE (VAR this: RightDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Right9090init9049090pOIIT*(this: Right; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Right := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Right9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Right9090init9049090pOIIT;
PROCEDURE Right9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Right;
BEGIN
    Right9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Right9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Right9090new9049090pOIIT;
PROCEDURE (VAR this: RightDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Right__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: RightDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Right__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: RightDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass RightGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter RightGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  RightGDObjectClassGDObjectFactory* = POINTER TO RightGDObjectClassGDObjectFactoryDesc;
  RightGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90RightGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  RightGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE RightGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF RightGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    RightGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END RightGDObjectClassGDObjectFactory9090clinit;
PROCEDURE RightGDObjectClassGDObjectFactory9090initFields*(this: RightGDObjectClassGDObjectFactory);
BEGIN
END RightGDObjectClassGDObjectFactory9090initFields;
PROCEDURE RightGDObjectClassGDObjectFactory9090init9019090pO*(this: RightGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90RightGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    RightGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END RightGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE RightGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: RightGDObjectClassGDObjectFactory;
BEGIN
    RightGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    RightGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END RightGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams RightGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: RightGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Right9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Fire extends GDObject*)
(*jouter Fire GD0GDObjectsFactory inner*)
TYPE
  Fire* = POINTER TO FireDesc;
  FireDesc* = RECORD (GDObjectDesc)
    f90jouter90Fire*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Fire9090sinit: BOOLEAN;
PROCEDURE Fire9090clinit*();
BEGIN
    IF Fire9090sinit THEN RETURN END;
    Fire9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Fire9090clinit;
PROCEDURE Fire9090initFields*(this: Fire);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Fire9090initFields;
PROCEDURE (VAR this: FireDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Fire9090init9049090pOIIT*(this: Fire; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Fire := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Fire9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Fire9090init9049090pOIIT;
PROCEDURE Fire9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Fire;
BEGIN
    Fire9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Fire9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Fire9090new9049090pOIIT;
PROCEDURE (VAR this: FireDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Fire__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: FireDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Fire__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: FireDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass FireGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter FireGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  FireGDObjectClassGDObjectFactory* = POINTER TO FireGDObjectClassGDObjectFactoryDesc;
  FireGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90FireGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  FireGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE FireGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF FireGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    FireGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END FireGDObjectClassGDObjectFactory9090clinit;
PROCEDURE FireGDObjectClassGDObjectFactory9090initFields*(this: FireGDObjectClassGDObjectFactory);
BEGIN
END FireGDObjectClassGDObjectFactory9090initFields;
PROCEDURE FireGDObjectClassGDObjectFactory9090init9019090pO*(this: FireGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90FireGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    FireGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END FireGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE FireGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: FireGDObjectClassGDObjectFactory;
BEGIN
    FireGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    FireGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END FireGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams FireGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: FireGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Fire9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass ScoreTEXT extends GDObject*)
(*jouter ScoreTEXT GD0GDObjectsFactory inner*)
TYPE
  ScoreTEXT* = POINTER TO ScoreTEXTDesc;
  ScoreTEXTDesc* = RECORD (GDObjectDesc)
    f90jouter90ScoreTEXT*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  ScoreTEXT9090sinit: BOOLEAN;
PROCEDURE ScoreTEXT9090clinit*();
BEGIN
    IF ScoreTEXT9090sinit THEN RETURN END;
    ScoreTEXT9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScoreTEXT9090clinit;
PROCEDURE ScoreTEXT9090initFields*(this: ScoreTEXT);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ScoreTEXT9090initFields;
PROCEDURE (VAR this: ScoreTEXTDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE ScoreTEXT9090init9049090pOIIT*(this: ScoreTEXT; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90ScoreTEXT := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            ScoreTEXT9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END ScoreTEXT9090init9049090pOIIT;
PROCEDURE ScoreTEXT9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: ScoreTEXT;
BEGIN
    ScoreTEXT9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScoreTEXT9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScoreTEXT9090new9049090pOIIT;

(*jclass ScoreTEXTGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ScoreTEXTGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ScoreTEXTGDObjectClassGDObjectFactory* = POINTER TO ScoreTEXTGDObjectClassGDObjectFactoryDesc;
  ScoreTEXTGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90ScoreTEXTGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  ScoreTEXTGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF ScoreTEXTGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    ScoreTEXTGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScoreTEXTGDObjectClassGDObjectFactory9090clinit;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory9090initFields*(this: ScoreTEXTGDObjectClassGDObjectFactory);
BEGIN
END ScoreTEXTGDObjectClassGDObjectFactory9090initFields;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory9090init9019090pO*(this: ScoreTEXTGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90ScoreTEXTGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ScoreTEXTGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ScoreTEXTGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE ScoreTEXTGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: ScoreTEXTGDObjectClassGDObjectFactory;
BEGIN
    ScoreTEXTGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScoreTEXTGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScoreTEXTGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams ScoreTEXTGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: ScoreTEXTGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN ScoreTEXT9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass ScoreNUM extends GDObject*)
(*jouter ScoreNUM GD0GDObjectsFactory inner*)
TYPE
  ScoreNUM* = POINTER TO ScoreNUMDesc;
  ScoreNUMDesc* = RECORD (GDObjectDesc)
    f90jouter90ScoreNUM*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  ScoreNUM9090sinit: BOOLEAN;
PROCEDURE ScoreNUM9090clinit*();
BEGIN
    IF ScoreNUM9090sinit THEN RETURN END;
    ScoreNUM9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScoreNUM9090clinit;
PROCEDURE ScoreNUM9090initFields*(this: ScoreNUM);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ScoreNUM9090initFields;
PROCEDURE (VAR this: ScoreNUMDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE ScoreNUM9090init9049090pOIIT*(this: ScoreNUM; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90ScoreNUM := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            ScoreNUM9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END ScoreNUM9090init9049090pOIIT;
PROCEDURE ScoreNUM9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: ScoreNUM;
BEGIN
    ScoreNUM9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScoreNUM9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScoreNUM9090new9049090pOIIT;

(*jclass ScoreNUMGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter ScoreNUMGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  ScoreNUMGDObjectClassGDObjectFactory* = POINTER TO ScoreNUMGDObjectClassGDObjectFactoryDesc;
  ScoreNUMGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90ScoreNUMGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  ScoreNUMGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF ScoreNUMGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    ScoreNUMGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScoreNUMGDObjectClassGDObjectFactory9090clinit;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory9090initFields*(this: ScoreNUMGDObjectClassGDObjectFactory);
BEGIN
END ScoreNUMGDObjectClassGDObjectFactory9090initFields;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory9090init9019090pO*(this: ScoreNUMGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90ScoreNUMGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ScoreNUMGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ScoreNUMGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE ScoreNUMGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: ScoreNUMGDObjectClassGDObjectFactory;
BEGIN
    ScoreNUMGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScoreNUMGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScoreNUMGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams ScoreNUMGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: ScoreNUMGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>BEGIN
            RETURN ScoreNUM9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass UFO extends GDObject*)
(*jouter UFO GD0GDObjectsFactory inner*)
TYPE
  UFO* = POINTER TO UFODesc;
  UFODesc* = RECORD (GDObjectDesc)
    f90jouter90UFO*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  UFO9090sinit: BOOLEAN;
PROCEDURE UFO9090clinit*();
BEGIN
    IF UFO9090sinit THEN RETURN END;
    UFO9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END UFO9090clinit;
PROCEDURE UFO9090initFields*(this: UFO);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END UFO9090initFields;
PROCEDURE (VAR this: UFODesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE UFO9090init9049090pOIIT*(this: UFO; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90UFO := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            UFO9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END UFO9090init9049090pOIIT;
PROCEDURE UFO9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: UFO;
BEGIN
    UFO9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    UFO9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END UFO9090new9049090pOIIT;
PROCEDURE (VAR this: UFODesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams UFO__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: UFODesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams UFO__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: UFODesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass UFOGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter UFOGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  UFOGDObjectClassGDObjectFactory* = POINTER TO UFOGDObjectClassGDObjectFactoryDesc;
  UFOGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90UFOGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  UFOGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE UFOGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF UFOGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    UFOGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END UFOGDObjectClassGDObjectFactory9090clinit;
PROCEDURE UFOGDObjectClassGDObjectFactory9090initFields*(this: UFOGDObjectClassGDObjectFactory);
BEGIN
END UFOGDObjectClassGDObjectFactory9090initFields;
PROCEDURE UFOGDObjectClassGDObjectFactory9090init9019090pO*(this: UFOGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90UFOGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    UFOGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END UFOGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE UFOGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: UFOGDObjectClassGDObjectFactory;
BEGIN
    UFOGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    UFOGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END UFOGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams UFOGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: UFOGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN UFO9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Bomb extends GDObject*)
(*jouter Bomb GD0GDObjectsFactory inner*)
TYPE
  Bomb* = POINTER TO BombDesc;
  BombDesc* = RECORD (GDObjectDesc)
    f90jouter90Bomb*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Bomb9090sinit: BOOLEAN;
PROCEDURE Bomb9090clinit*();
BEGIN
    IF Bomb9090sinit THEN RETURN END;
    Bomb9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Bomb9090clinit;
PROCEDURE Bomb9090initFields*(this: Bomb);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Bomb9090initFields;
PROCEDURE (VAR this: BombDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Bomb9090init9049090pOIIT*(this: Bomb; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Bomb := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Bomb9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Bomb9090init9049090pOIIT;
PROCEDURE Bomb9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Bomb;
BEGIN
    Bomb9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Bomb9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Bomb9090new9049090pOIIT;
PROCEDURE (VAR this: BombDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Bomb__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: BombDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(*jparams Bomb__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: BombDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass BombGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BombGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BombGDObjectClassGDObjectFactory* = POINTER TO BombGDObjectClassGDObjectFactoryDesc;
  BombGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90BombGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  BombGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE BombGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF BombGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    BombGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BombGDObjectClassGDObjectFactory9090clinit;
PROCEDURE BombGDObjectClassGDObjectFactory9090initFields*(this: BombGDObjectClassGDObjectFactory);
BEGIN
END BombGDObjectClassGDObjectFactory9090initFields;
PROCEDURE BombGDObjectClassGDObjectFactory9090init9019090pO*(this: BombGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90BombGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BombGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BombGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE BombGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: BombGDObjectClassGDObjectFactory;
BEGIN
    BombGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BombGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BombGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams BombGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: BombGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Bomb9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Count extends GDObject*)
(*jouter Count GD0GDObjectsFactory inner*)
TYPE
  Count* = POINTER TO CountDesc;
  CountDesc* = RECORD (GDObjectDesc)
    f90jouter90Count*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  Count9090sinit: BOOLEAN;
PROCEDURE Count9090clinit*();
BEGIN
    IF Count9090sinit THEN RETURN END;
    Count9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Count9090clinit;
PROCEDURE Count9090initFields*(this: Count);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Count9090initFields;
PROCEDURE (VAR this: CountDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Count9090init9049090pOIIT*(this: Count; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Count := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Count9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Count9090init9049090pOIIT;
PROCEDURE Count9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Count;
BEGIN
    Count9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Count9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Count9090new9049090pOIIT;

(*jclass CountGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter CountGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  CountGDObjectClassGDObjectFactory* = POINTER TO CountGDObjectClassGDObjectFactoryDesc;
  CountGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90CountGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  CountGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE CountGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF CountGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    CountGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END CountGDObjectClassGDObjectFactory9090clinit;
PROCEDURE CountGDObjectClassGDObjectFactory9090initFields*(this: CountGDObjectClassGDObjectFactory);
BEGIN
END CountGDObjectClassGDObjectFactory9090initFields;
PROCEDURE CountGDObjectClassGDObjectFactory9090init9019090pO*(this: CountGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90CountGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    CountGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END CountGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE CountGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: CountGDObjectClassGDObjectFactory;
BEGIN
    CountGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    CountGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END CountGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams CountGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: CountGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Count9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass BombTextNUM extends GDObject*)
(*jouter BombTextNUM GD0GDObjectsFactory inner*)
TYPE
  BombTextNUM* = POINTER TO BombTextNUMDesc;
  BombTextNUMDesc* = RECORD (GDObjectDesc)
    f90jouter90BombTextNUM*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  BombTextNUM9090sinit: BOOLEAN;
PROCEDURE BombTextNUM9090clinit*();
BEGIN
    IF BombTextNUM9090sinit THEN RETURN END;
    BombTextNUM9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BombTextNUM9090clinit;
PROCEDURE BombTextNUM9090initFields*(this: BombTextNUM);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END BombTextNUM9090initFields;
PROCEDURE (VAR this: BombTextNUMDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE BombTextNUM9090init9049090pOIIT*(this: BombTextNUM; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90BombTextNUM := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            BombTextNUM9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END BombTextNUM9090init9049090pOIIT;
PROCEDURE BombTextNUM9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: BombTextNUM;
BEGIN
    BombTextNUM9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BombTextNUM9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BombTextNUM9090new9049090pOIIT;

(*jclass BombTextNUMGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BombTextNUMGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BombTextNUMGDObjectClassGDObjectFactory* = POINTER TO BombTextNUMGDObjectClassGDObjectFactoryDesc;
  BombTextNUMGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90BombTextNUMGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  BombTextNUMGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF BombTextNUMGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    BombTextNUMGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BombTextNUMGDObjectClassGDObjectFactory9090clinit;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory9090initFields*(this: BombTextNUMGDObjectClassGDObjectFactory);
BEGIN
END BombTextNUMGDObjectClassGDObjectFactory9090initFields;
PROCEDURE BombTextNUMGDObjectClassGDObjectFactory9090init9019090pO*(this: BombTextNUMGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90BombTextNUMGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BombTextNUMGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BombTextNUMGDObjectClassGDObjectFactory9090init9019090pO;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>PROCEDURE BombTextNUMGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: BombTextNUMGDObjectClassGDObjectFactory;
BEGIN
    BombTextNUMGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BombTextNUMGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BombTextNUMGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams BombTextNUMGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: BombTextNUMGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN BombTextNUM9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Base extends GDObject*)
(*jouter Base GD0GDObjectsFactory inner*)
TYPE
  Base* = POINTER TO BaseDesc;
  BaseDesc* = RECORD (GDObjectDesc)
    f90jouter90Base*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  Base9090sinit: BOOLEAN;
PROCEDURE Base9090clinit*();
BEGIN
    IF Base9090sinit THEN RETURN END;
    Base9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Base9090clinit;
PROCEDURE Base9090initFields*(this: Base);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Base9090initFields;
PROCEDURE (VAR this: BaseDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Base9090init9049090pOIIT*(this: Base; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Base := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Base9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Base9090init9049090pOIIT;
PROCEDURE Base9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Base;
BEGIN
    Base9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Base9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Base9090new9049090pOIIT;
PROCEDURE (VAR this: BaseDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams Base__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: BaseDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams Base__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: BaseDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass BaseGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter BaseGDObjectClassGDObjectFactory GD0GDObjectsFactory inner*)
TYPE
  BaseGDObjectClassGDObjectFactory* = POINTER TO BaseGDObjectClassGDObjectFactoryDesc;
  BaseGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90BaseGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  BaseGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE BaseGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF BaseGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    BaseGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BaseGDObjectClassGDObjectFactory9090clinit;
PROCEDURE BaseGDObjectClassGDObjectFactory9090initFields*(this: BaseGDObjectClassGDObjectFactory);
BEGIN
END BaseGDObjectClassGDObjectFactory9090initFields;
PROCEDURE BaseGDObjectClassGDObjectFactory9090init9019090pO*(this: BaseGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90BaseGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BaseGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BaseGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE BaseGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: BaseGDObjectClassGDObjectFactory;
BEGIN
    BaseGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BaseGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BaseGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams BaseGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: BaseGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Base9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1GDObjectsFactory extends Object*)
TYPE
  GD1GDObjectsFactory* = POINTER TO GD1GDObjectsFactoryDesc;
  GD1GDObjectsFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90BackgroundGDObjectFactory*: Object;
    f90TitleGDObjectFactory*: Object;
    f90Instruction1GDObjectFactory*: Object;
    f90Instruction2GDObjectFactory*: Object;
    f90Instruction1bGDObjectFactory*: Object;
  END;
VAR
  GD1GDObjectsFactory9090sinit: BOOLEAN;
  GD1GDObjectsFactory9090sv90instance*: Object;
PROCEDURE GD1GDObjectsFactory9090sget90instance*(): Object; BEGIN GD1GDObjectsFactory9090clinit(); RETURN GD1GDObjectsFactory9090sv90instance END GD1GDObjectsFactory9090sget90instance;
PROCEDURE GD1GDObjectsFactory9090sset90instance*(v: Object): Object; BEGIN GD1GDObjectsFactory9090clinit(); GD1GDObjectsFactory9090sv90instance := v; RETURN v END GD1GDObjectsFactory9090sset90instance;
PROCEDURE GD1GDObjectsFactory9090clinit*();
BEGIN
    IF GD1GDObjectsFactory9090sinit THEN RETURN END;
    GD1GDObjectsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1GDObjectsFactory9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory9090clinit;
PROCEDURE GD1GDObjectsFactory9090initFields*(this: GD1GDObjectsFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDObjectFactory := GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleGDObjectFactory := TitleGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1GDObjectFactory := Instruction1GDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2GDObjectFactory := Instruction2GDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bGDObjectFactory := Instruction1bGDObjectClassGDObjectFactory9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory9090initFields;
PROCEDURE GD1GDObjectsFactory9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD1GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1GDObjectsFactory9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1GDObjectsFactory9090sget90instance(), GD1GDObjectsFactory9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1GDObjectsFactory(GD1GDObjectsFactory9090sget90instance());
    RETURN NIL;
END GD1GDObjectsFactory9090s90getInstanceOrCreate9009090p;
PROCEDURE GD1GDObjectsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GD1GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1GDObjectsFactory(GD1GDObjectsFactory9090sget90instance());
    RETURN NIL;
END GD1GDObjectsFactory9090s90getInstance9009090p;
PROCEDURE GD1GDObjectsFactory9090init9009090p*(this: GD1GDObjectsFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1GDObjectsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory9090init9009090p;
PROCEDURE GD1GDObjectsFactory9090new9009090p*(): Object;
  VAR this: GD1GDObjectsFactory;
BEGIN
    GD1GDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GDObjectsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GDObjectsFactory9090new9009090p;

(*jclass GD1GDObjectsFactory_Enemy extends GDObject*)
(*jouter GD1GDObjectsFactory_Enemy GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory90Enemy* = POINTER TO GD1GDObjectsFactory90EnemyDesc;
  GD1GDObjectsFactory90EnemyDesc* = RECORD (GDObjectDesc)
    f90jouter90GD1GDObjectsFactory90Enemy*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  GD1GDObjectsFactory90Enemy9090sinit: BOOLEAN;
PROCEDURE GD1GDObjectsFactory90Enemy9090clinit*();
BEGIN
    IF GD1GDObjectsFactory90Enemy9090sinit THEN RETURN END;
    GD1GDObjectsFactory90Enemy9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Enemy9090clinit;
PROCEDURE GD1GDObjectsFactory90Enemy9090initFields*(this: GD1GDObjectsFactory90Enemy);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Enemy9090initFields;
PROCEDURE GD1GDObjectsFactory90Enemy9090init9059090pOIITT*(this: GD1GDObjectsFactory90Enemy; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object);
BEGIN
    this.f90jouter90GD1GDObjectsFactory90Enemy := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, l90type);
            IF jr90exc # NIL THEN RETURN END;
            GD1GDObjectsFactory90Enemy9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Enemy9090init9059090pOIITT;
PROCEDURE GD1GDObjectsFactory90Enemy9090new9059090pOIITT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object): Object;
  VAR this: GD1GDObjectsFactory90Enemy;
BEGIN
    GD1GDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GDObjectsFactory90Enemy9090init9059090pOIITT(this, l90jouter, l90width, l90height, l90name, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GDObjectsFactory90Enemy9090new9059090pOIITT;
PROCEDURE (VAR this: GD1GDObjectsFactory90EnemyDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;

(*jclass GD1GDObjectsFactory_Background extends GDObject*)
(*jouter GD1GDObjectsFactory_Background GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory90Background* = POINTER TO GD1GDObjectsFactory90BackgroundDesc;
  GD1GDObjectsFactory90BackgroundDesc* = RECORD (GDObjectDesc)
    f90jouter90GD1GDObjectsFactory90Background*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
    f90ANIMATION90NAMES*: JObjArray;
  END;
VAR
  GD1GDObjectsFactory90Background9090sinit: BOOLEAN;
PROCEDURE GD1GDObjectsFactory90Background9090clinit*();
BEGIN
    IF GD1GDObjectsFactory90Background9090sinit THEN RETURN END;
    GD1GDObjectsFactory90Background9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Background9090clinit;
PROCEDURE GD1GDObjectsFactory90Background9090initFields*(this: GD1GDObjectsFactory90Background);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ANIMATION90NAMES := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Background9090initFields;
PROCEDURE (VAR this: GD1GDObjectsFactory90BackgroundDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE GD1GDObjectsFactory90Background9090init9049090pOIIT*(this: GD1GDObjectsFactory90Background; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90GD1GDObjectsFactory90Background := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90SPRITE9090cGD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            GD1GDObjectsFactory90Background9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90Background9090init9049090pOIIT;
PROCEDURE GD1GDObjectsFactory90Background9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: GD1GDObjectsFactory90Background;
BEGIN
    GD1GDObjectsFactory90Background9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GDObjectsFactory90Background9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GDObjectsFactory90Background9090new9049090pOIIT;
PROCEDURE (VAR this: GD1GDObjectsFactory90BackgroundDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>(*jparams GD1GDObjectsFactory_Background__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: GD1GDObjectsFactory90BackgroundDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jm90compareTo9029090hTT9090cTsUtil(this.f90tsUtil, this.f90ANIMATION90NAMES.a[l90index], l90animationName) = 0) THEN
                    RETURN this.f90ANIMATION90NAMES.a[l90index];
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90animationName));
            IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams GD1GDObjectsFactory_Background__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: GD1GDObjectsFactory90BackgroundDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
            l90size := jr90alen(this.f90ANIMATION90NAMES);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90ANIMATION90NAMES.a[l90index] = l90animationName) THEN
                    IF (this.f90animation # l90index) THEN
                        this.f90animation := l90index;
                        RETURN TRUE;
                    ELSIF (jr90alen(this.f90ANIMATION90NAMES) = 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;

(*jclass GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory* = POINTER TO GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc;
  GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit;
PROCEDURE GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields*(this: GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory);
BEGIN
END GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields;
PROCEDURE GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO*(this: GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory;
BEGIN
    GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: GD1GDObjectsFactory90BackgroundGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN GD1GDObjectsFactory90Background9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Title extends GDObject*)
(*jouter Title GD1GDObjectsFactory inner*)
TYPE
  Title* = POINTER TO TitleDesc;
  TitleDesc* = RECORD (GDObjectDesc)
    f90jouter90Title*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  Title9090sinit: BOOLEAN;
PROCEDURE Title9090clinit*();
BEGIN
    IF Title9090sinit THEN RETURN END;
    Title9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Title9090clinit;
PROCEDURE Title9090initFields*(this: Title);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Title9090initFields;
PROCEDURE (VAR this: TitleDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Title9090init9049090pOIIT*(this: Title; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Title := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Title9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Title9090init9049090pOIIT;
PROCEDURE Title9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Title;
BEGIN
    Title9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Title9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Title9090new9049090pOIIT;

(*jclass TitleGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter TitleGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  TitleGDObjectClassGDObjectFactory* = POINTER TO TitleGDObjectClassGDObjectFactoryDesc;
  TitleGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90TitleGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  TitleGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE TitleGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF TitleGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    TitleGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END TitleGDObjectClassGDObjectFactory9090clinit;
PROCEDURE TitleGDObjectClassGDObjectFactory9090initFields*(this: TitleGDObjectClassGDObjectFactory);
BEGIN
END TitleGDObjectClassGDObjectFactory9090initFields;
PROCEDURE TitleGDObjectClassGDObjectFactory9090init9019090pO*(this: TitleGDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90TitleGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TitleGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TitleGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE TitleGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: TitleGDObjectClassGDObjectFactory;
BEGIN
    TitleGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TitleGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TitleGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams TitleGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: TitleGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Title9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Instruction1 extends GDObject*)
(*jouter Instruction1 GD1GDObjectsFactory inner*)
TYPE
  Instruction1* = POINTER TO Instruction1Desc;
  Instruction1Desc* = RECORD (GDObjectDesc)
    f90jouter90Instruction1*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  Instruction19090sinit: BOOLEAN;
PROCEDURE Instruction19090clinit*();
BEGIN
    IF Instruction19090sinit THEN RETURN END;
    Instruction19090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction19090clinit;
PROCEDURE Instruction19090initFields*(this: Instruction1);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Instruction19090initFields;
PROCEDURE (VAR this: Instruction1Desc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Instruction19090init9049090pOIIT*(this: Instruction1; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>BEGIN
    this.f90jouter90Instruction1 := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Instruction19090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Instruction19090init9049090pOIIT;
PROCEDURE Instruction19090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Instruction1;
BEGIN
    Instruction19090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction19090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction19090new9049090pOIIT;

(*jclass Instruction1GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction1GDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction1GDObjectClassGDObjectFactory* = POINTER TO Instruction1GDObjectClassGDObjectFactoryDesc;
  Instruction1GDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Instruction1GDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Instruction1GDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Instruction1GDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Instruction1GDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    Instruction1GDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction1GDObjectClassGDObjectFactory9090clinit;
PROCEDURE Instruction1GDObjectClassGDObjectFactory9090initFields*(this: Instruction1GDObjectClassGDObjectFactory);
BEGIN
END Instruction1GDObjectClassGDObjectFactory9090initFields;
PROCEDURE Instruction1GDObjectClassGDObjectFactory9090init9019090pO*(this: Instruction1GDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90Instruction1GDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Instruction1GDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Instruction1GDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Instruction1GDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Instruction1GDObjectClassGDObjectFactory;
BEGIN
    Instruction1GDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction1GDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction1GDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Instruction1GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Instruction1GDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Instruction19090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Instruction2 extends GDObject*)
(*jouter Instruction2 GD1GDObjectsFactory inner*)
TYPE
  Instruction2* = POINTER TO Instruction2Desc;
  Instruction2Desc* = RECORD (GDObjectDesc)
    f90jouter90Instruction2*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  Instruction29090sinit: BOOLEAN;
PROCEDURE Instruction29090clinit*();
BEGIN
    IF Instruction29090sinit THEN RETURN END;
    Instruction29090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction29090clinit;
PROCEDURE Instruction29090initFields*(this: Instruction2);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Instruction29090initFields;
PROCEDURE (VAR this: Instruction2Desc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Instruction29090init9049090pOIIT*(this: Instruction2; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Instruction2 := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Instruction29090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Instruction29090init9049090pOIIT;
PROCEDURE Instruction29090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Instruction2;
BEGIN
    Instruction29090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction29090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction29090new9049090pOIIT;

(*jclass Instruction2GDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction2GDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction2GDObjectClassGDObjectFactory* = POINTER TO Instruction2GDObjectClassGDObjectFactoryDesc;
  Instruction2GDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Instruction2GDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Instruction2GDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Instruction2GDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Instruction2GDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    Instruction2GDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction2GDObjectClassGDObjectFactory9090clinit;
PROCEDURE Instruction2GDObjectClassGDObjectFactory9090initFields*(this: Instruction2GDObjectClassGDObjectFactory);
BEGIN
END Instruction2GDObjectClassGDObjectFactory9090initFields;
PROCEDURE Instruction2GDObjectClassGDObjectFactory9090init9019090pO*(this: Instruction2GDObjectClassGDObjectFactory; l90jouter: Object);
BEGIN
    this.f90jouter90Instruction2GDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Instruction2GDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Instruction2GDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Instruction2GDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Instruction2GDObjectClassGDObjectFactory;
BEGIN
    Instruction2GDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction2GDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction2GDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Instruction2GDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Instruction2GDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Instruction29090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

(*jclass Instruction1b extends GDObject*)
(*jouter Instruction1b GD1GDObjectsFactory inner*)
TYPE
  Instruction1b* = POINTER TO Instruction1bDesc;
  Instruction1bDesc* = RECORD (GDObjectDesc)
    f90jouter90Instruction1b*: Object;
    f90globals*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  Instruction1b9090sinit: BOOLEAN;
PROCEDURE Instruction1b9090clinit*();
BEGIN
    IF Instruction1b9090sinit THEN RETURN END;
    Instruction1b9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction1b9090clinit;
PROCEDURE Instruction1b9090initFields*(this: Instruction1b);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Instruction1b9090initFields;
PROCEDURE (VAR this: Instruction1bDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE Instruction1b9090init9049090pOIIT*(this: Instruction1b; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object);
BEGIN
    this.f90jouter90Instruction1b := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            Instruction1b9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END Instruction1b9090init9049090pOIIT;
PROCEDURE Instruction1b9090new9049090pOIIT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
  VAR this: Instruction1b;
BEGIN
    Instruction1b9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction1b9090init9049090pOIIT(this, l90jouter, l90width, l90height, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction1b9090new9049090pOIIT;

(*jclass Instruction1bGDObjectClassGDObjectFactory extends GDObjectFactory*)
(*jouter Instruction1bGDObjectClassGDObjectFactory GD1GDObjectsFactory inner*)
TYPE
  Instruction1bGDObjectClassGDObjectFactory* = POINTER TO Instruction1bGDObjectClassGDObjectFactoryDesc;
  Instruction1bGDObjectClassGDObjectFactoryDesc* = RECORD (GDObjectFactoryDesc)
    f90jouter90Instruction1bGDObjectClassGDObjectFactory*: Object;
  END;
VAR
  Instruction1bGDObjectClassGDObjectFactory9090sinit: BOOLEAN;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory9090clinit*();
BEGIN
    IF Instruction1bGDObjectClassGDObjectFactory9090sinit THEN RETURN END;
    Instruction1bGDObjectClassGDObjectFactory9090sinit := TRUE;
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Instruction1bGDObjectClassGDObjectFactory9090clinit;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory9090initFields*(this: Instruction1bGDObjectClassGDObjectFactory);
BEGIN
END Instruction1bGDObjectClassGDObjectFactory9090initFields;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory9090init9019090pO*(this: Instruction1bGDObjectClassGDObjectFactory; l90jouter: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>BEGIN
    this.f90jouter90Instruction1bGDObjectClassGDObjectFactory := l90jouter;
    GDObjectFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Instruction1bGDObjectClassGDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Instruction1bGDObjectClassGDObjectFactory9090init9019090pO;
PROCEDURE Instruction1bGDObjectClassGDObjectFactory9090new9019090pO*(l90jouter: Object): Object;
  VAR this: Instruction1bGDObjectClassGDObjectFactory;
BEGIN
    Instruction1bGDObjectClassGDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Instruction1bGDObjectClassGDObjectFactory9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Instruction1bGDObjectClassGDObjectFactory9090new9019090pO;
(*jparams Instruction1bGDObjectClassGDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: Instruction1bGDObjectClassGDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
            RETURN Instruction1b9090new9049090hOIIT(this.jself, l90width, l90height, l90name);
    RETURN NIL;
END m90get9039090pIIT90rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
