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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
    f90stringUtil*: Object;
    f90pointFactory*: Object;
    f90specialAnimationResources*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
    f90animationScale*: INTEGER;
    f90NaN*: INTEGER;
    f90angleIncrement*: INTEGER;
    f90sequenceArray*: JIntArray;
  END;
VAR
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD0SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := 1.0E0;
    this.f90animationScale := 1;
    this.f90NaN := 0;
    this.f90angleIncrement := 1;
    this.f90sequenceArray := jr90putInt(jr90newIntArray(1), 0, (-1));
    IF jr90exc # NIL THEN RETURN END;
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, jr90str("Game Image Animations"), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p*(): Object;
  VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p;
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90init9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90gameTickDisplayInfoSingleton: Object;
    l90e: Object;
    jres90N78555: Object;
    jexc90N78555: Object;
    jtbrk90N78555: BOOLEAN;
    jtcont90N78555: BOOLEAN;
  PROCEDURE jtry90N78555();
  BEGIN
            l90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInvader1SpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInvader2SpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInvader3SpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addShipSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBackgroundSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBulletSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addLeftSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRightSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addFireSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addScoreTEXTTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addScoreNUMTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addUFOSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBombSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addCountTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBombTextNUMTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBaseSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9019090hI9090cGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090hOOO(GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getHashtable9009090h(this.jself), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getRectangleHashtable9009090h(this.jself), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getRectangleArrayOfArraysHashtable9009090h(this.jself)), (-1));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N78555;
BEGIN
        IF GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N78555 := FALSE; jtcont90N78555 := FALSE; jres90N78555 := NIL;
        jtry90N78555(); jres90N78555 := jr90takeExc();
        IF jres90N78555 # NIL THEN
            jexc90N78555 := jr90excObj(jres90N78555);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N78555) THEN
                l90e := jexc90N78555;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N78555);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9029090pOI90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader1SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInvader1SpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Invader1ImageArray: JObjArray;
    l90Invader1AnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader1LayerInfo: Object;
BEGIN
        l90Invader1ImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90INVADER190IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Invader1ImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("Invader1ImageArray was null (This happens 1 time during the initial loading)")));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Invader1ImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90Invader1AnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 0, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90Invader1ImageArray.a[0], jm90getWidth9009090h9090cImage(l90Invader1ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader1ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII((-1), 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER190ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader1AnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER190PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader1LayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90Invader1ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader1ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INVADER190RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90Invader1LayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addInvader1SpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader2SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInvader2SpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Invader2ImageArray: JObjArray;
    l90Invader2AnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader2LayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Invader21CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90Invader2ImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90INVADER290IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Invader2ImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("Invader2ImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Invader2ImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90Invader2AnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 1, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90Invader2ImageArray.a[0], jm90getWidth9009090h9090cImage(l90Invader2ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader2ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER290ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader2AnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER290PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader2LayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90Invader2ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader2ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INVADER290RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90Invader2LayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Invader21CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((48 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((48 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Invader21CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90INVADER290ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addInvader2SpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader3SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInvader3SpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Invader3ImageArray: JObjArray;
    l90Invader3AnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Invader3LayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Invader31CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90Invader3ImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90INVADER390IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Invader3ImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("Invader3ImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Invader3ImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90Invader3AnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 2, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90Invader3ImageArray.a[0], jm90getWidth9009090h9090cImage(l90Invader3ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader3ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER390ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader3AnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INVADER390PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader3LayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90Invader3ImageArray.a[0]), jm90getHeight9009090h9090cImage(l90Invader3ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INVADER390RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90Invader3LayerInfo);
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Invader31CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((48 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((48 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Invader31CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90INVADER390ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addInvader3SpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addShipSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addShipSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90ShipImageArray: JObjArray;
    l90ShipAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ShipProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ShipLayerInfo: Object;
BEGIN
        l90ShipImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90SHIP90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90ShipImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("ShipImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("ShipImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90ShipAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 3, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90ShipImageArray.a[0], jm90getWidth9009090h9090cImage(l90ShipImageArray.a[0]), jm90getHeight9009090h9090cImage(l90ShipImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90ShipProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SHIP90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ShipAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SHIP90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ShipProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90ShipLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getWidth9009090h9090cImage(l90ShipImageArray.a[0]), jm90getHeight9009090h9090cImage(l90ShipImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90SHIP90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90ShipLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addShipSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBackgroundSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BackgroundImageArray: JObjArray;
    l90BackgroundAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BackgroundLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90autoScale: REAL;
    l90newX: REAL;
    l90newY: REAL;
    l90BackgroundRotationCollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90BackgroundImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90BACKGROUND90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BackgroundImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("BackgroundImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("BackgroundImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew(this.jself, 1, 4, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90BackgroundImageArray.a[0], jm90getWidth9009090h9090cImage(l90BackgroundImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BackgroundImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BACKGROUND90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BackgroundAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BACKGROUND90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), 1000, 600);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BACKGROUND90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90BackgroundLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90autoScale := 1.0E0;
        l90newX := ((((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90BackgroundLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90BackgroundLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90newY := ((((jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90BackgroundLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90BackgroundLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundRotationCollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i((((l90newX * jr90d2f(jr90d(3.0E0))) * l90autoScale))), jr90d2i((((l90newY * jr90d2f(jr90d(3.0E0))) * l90autoScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getWidth9009090h9090cRectangle(l90BackgroundLayerInfo) * 3)))) * l90autoScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getHeight9009090h9090cRectangle(l90BackgroundLayerInfo) * 3)))) * l90autoScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90BackgroundRotationCollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90BACKGROUND90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addBackgroundSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBulletSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBulletSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BulletImageArray: JObjArray;
    l90BulletAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BulletProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    l90BulletLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Bullet1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90BulletImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90BULLET90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BulletImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("BulletImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("BulletImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90BulletAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 5, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90BulletImageArray.a[0], jm90getWidth9009090h9090cImage(l90BulletImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BulletImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90BulletProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BULLET90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BulletAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BULLET90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BulletProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90BulletLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90BulletImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BulletImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BULLET90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90BulletLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Bullet1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((8 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((8 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Bullet1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90BULLET90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addBulletSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addLeftSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addLeftSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90LeftImageArray: JObjArray;
    l90LeftAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90LeftProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90LeftLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90autoScale: REAL;
    l90newX: REAL;
    l90newY: REAL;
    l90LeftRotationCollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90LeftImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90LEFT90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90LeftImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("LeftImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("LeftImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90LeftAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 6, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90LeftImageArray.a[0], jm90getWidth9009090h9090cImage(l90LeftImageArray.a[0]), jm90getHeight9009090h9090cImage(l90LeftImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90LeftProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90LEFT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90LeftAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90LEFT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90LeftProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90LeftLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), 128, 128);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90LEFT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90LeftLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90autoScale := 1.0E0;
        l90newX := ((((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90LeftLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90LeftLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90newY := ((((jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90LeftLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90LeftLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90LeftRotationCollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i((((l90newX * jr90d2f(jr90d(3.0E0))) * l90autoScale))), jr90d2i((((l90newY * jr90d2f(jr90d(3.0E0))) * l90autoScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getWidth9009090h9090cRectangle(l90LeftLayerInfo) * 3)))) * l90autoScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getHeight9009090h9090cRectangle(l90LeftLayerInfo) * 3)))) * l90autoScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90LeftRotationCollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90LEFT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addLeftSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRightSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRightSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90RightImageArray: JObjArray;
    l90RightAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90RightProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90RightLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Right1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90RightImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90RIGHT90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90RightImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("RightImageArray was null (This happens 1 time during the initial loading)")));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("RightImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90RightAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 7, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90RightImageArray.a[0], jm90getWidth9009090h9090cImage(l90RightImageArray.a[0]), jm90getHeight9009090h9090cImage(l90RightImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90RightProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90RIGHT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90RightAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90RIGHT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90RightProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90RightLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), 128, 128);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90RIGHT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90RightLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Right1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((512 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((512 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Right1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90RIGHT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addRightSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addFireSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addFireSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90FireImageArray: JObjArray;
    l90FireAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90FireProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90FireLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90autoScale: REAL;
    l90newX: REAL;
    l90newY: REAL;
    l90FireRotationCollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90FireImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90FIRE90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90FireImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("FireImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("FireImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90FireAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 8, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90FireImageArray.a[0], jm90getWidth9009090h9090cImage(l90FireImageArray.a[0]), jm90getHeight9009090h9090cImage(l90FireImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90FireProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90FIRE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90FireAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90FIRE90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90FireProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90FireLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), 128, 128);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90FIRE90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90FireLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90autoScale := 1.0E0;
        l90newX := ((((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90FireLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(l90FireLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90newY := ((((jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90FireLayerInfo)))) * 1.44E0) - jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(l90FireLayerInfo)))))) / jr90d2f(jr90d(2.0E0)));
        IF jr90exc # NIL THEN RETURN END;
        l90FireRotationCollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i((((l90newX * jr90d2f(jr90d(3.0E0))) * l90autoScale))), jr90d2i((((l90newY * jr90d2f(jr90d(3.0E0))) * l90autoScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getWidth9009090h9090cRectangle(l90FireLayerInfo) * 3)))) * l90autoScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f((jm90getHeight9009090h9090cRectangle(l90FireLayerInfo) * 3)))) * l90autoScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90FireRotationCollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90FIRE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addFireSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreTEXTTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addScoreTEXTTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90ScoreTEXTTextAnimationSize: INTEGER;
    l90ScoreTEXTAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ScoreTEXTLayerInfo: Object;
BEGIN
        l90ScoreTEXTTextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreTEXTAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("SCORE:"), l90ScoreTEXTTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SCORETEXT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ScoreTEXTAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SCORETEXT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90ScoreTEXTLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90ScoreTEXTTextAnimationSize * ((12 - 1))), l90ScoreTEXTTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90SCORETEXT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90ScoreTEXTLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addScoreTEXTTextObjectAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreNUMTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addScoreNUMTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90ScoreNUMTextAnimationSize: INTEGER;
    l90ScoreNUMAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90ScoreNUMLayerInfo: Object;
BEGIN
        l90ScoreNUMTextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreNUMAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("00000"), l90ScoreNUMTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SCORENUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ScoreNUMAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90SCORENUM90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreNUMLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90ScoreNUMTextAnimationSize * ((12 - 1))), l90ScoreNUMTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90SCORENUM90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90ScoreNUMLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addScoreNUMTextObjectAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addUFOSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addUFOSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90UFOImageArray: JObjArray;
    l90UFOAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90UFOProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90UFOLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90UFO1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90UFOImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90UFO90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90UFOImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("UFOImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("UFOImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90UFOAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 11, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90UFOImageArray.a[0], jm90getWidth9009090h9090cImage(l90UFOImageArray.a[0]), jm90getHeight9009090h9090cImage(l90UFOImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90UFOProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90UFO90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90UFOAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90UFO90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90UFOProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90UFOLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90UFOImageArray.a[0]), jm90getHeight9009090h9090cImage(l90UFOImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90UFO90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90UFOLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90UFO1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((64 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((64 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90UFO1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90UFO90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addUFOSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBombSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BombImageArray: JObjArray;
    l90BombAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BombProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BombLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Bomb1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90BombImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90BOMB90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BombImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("BombImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("BombImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90BombAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 12, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90BombImageArray.a[0], jm90getWidth9009090h9090cImage(l90BombImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BombImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90BombProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BOMB90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BombAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BOMB90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BombProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90BombLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90BombImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BombImageArray.a[0]));
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BOMB90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90BombLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Bomb1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((16 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((16 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Bomb1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90BOMB90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addBombSpriteAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addCountTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addCountTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90CountTextAnimationSize: INTEGER;
    l90CountAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90CountProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90CountLayerInfo: Object;
BEGIN
        l90CountTextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90CountAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("24"), l90CountTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90CountProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90COUNT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90CountAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90COUNT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90CountProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90CountLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90CountTextAnimationSize * ((12 - 1))), l90CountTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90COUNT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90CountLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addCountTextObjectAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombTextNUMTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBombTextNUMTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BombTextNUMTextAnimationSize: INTEGER;
    l90BombTextNUMAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BombTextNUMLayerInfo: Object;
BEGIN
        l90BombTextNUMTextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90BombTextNUMAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("Text"), l90BombTextNUMTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BOMBTEXTNUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BombTextNUMAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BOMBTEXTNUM90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90BombTextNUMLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90BombTextNUMTextAnimationSize * ((12 - 1))), l90BombTextNUMTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BOMBTEXTNUM90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90BombTextNUMLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addBombTextNUMTextObjectAnimations9019090pO90rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBaseSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBaseSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BaseImageArray: JObjArray;
    l90BaseAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BaseProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BaseLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Base1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90BaseImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90BASE90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BaseImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("BaseImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("BaseImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90BaseAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, LazyImageRotationAnimationFactory9090new9039090hIIO(1, 15, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90BaseImageArray.a[0], jm90getWidth9009090h9090cImage(l90BaseImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BaseImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90BaseProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BASE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BaseAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BASE90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BaseProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90BaseLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), jm90getHeight9009090h9090cImage(l90BaseImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BaseImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BASE90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90BaseLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Base1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((5 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((8 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Base1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90BASE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addBaseSpriteAnimations9019090pO90rV;
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = jm90getLevel9009090h9090cResourceLoadingLevel(jgetf90LOAD90GAME9090cResourceLoadingLevelFactory(ResourceLoadingLevelFactory9090s90getInstance9009090h()))) THEN
            RETURN TRUE;
        ELSE
            RETURN GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90isLoadingLevel9019090hI(this.jself, l90level);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h())) &amp; jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h()))) &amp; (~jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

(*jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory*)
(*jouter GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory inner*)
TYPE
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901* = POINTER TO GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc;
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc* = RECORD (LazyImageRotationAnimationFactoryDesc)
    f90jouter90GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901*: Object;
  END;
VAR
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090sinit: BOOLEAN;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090clinit*(); BEGIN END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090clinit;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901);
BEGIN
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew*(l90jouter: Object; a1: INTEGER; a2: INTEGER; a3: Object): Object;
  VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901 := l90jouter;
    LazyImageRotationAnimationFactory9090init9039090hIIO(this, a1, a2, a3);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
  VAR
    l90scaleProperties1: Object;
BEGIN
                l90scaleProperties1 := ScaleProperties9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90shouldScale9090cScaleProperties(l90scaleProperties1), jgetf90shouldScale9090cScaleProperties(l90scaleProperties));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleX9090cScaleProperties(l90scaleProperties1), ((jgetf90scaleX9090cScaleProperties(l90scaleProperties) * jr90d2f(jr90d(116.0E0))) / jr90d2f(jr90d(100.0E0))));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cScaleProperties(l90scaleProperties1), ((jgetf90scaleY9090cScaleProperties(l90scaleProperties) * jr90d2f(jr90d(116.0E0))) / jr90d2f(jr90d(100.0E0))));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleWidth9090cScaleProperties(l90scaleProperties1), jr90idiv((jgetf90scaleWidth9090cScaleProperties(l90scaleProperties) * 116), 100));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleHeight9090cScaleProperties(l90scaleProperties1), jr90idiv((jgetf90scaleHeight9090cScaleProperties(l90scaleProperties) * 116), 100));
                IF jr90exc # NIL THEN RETURN END;
                GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090super90setInitialScale9019090hO(this.jself, l90scaleProperties1);
                IF jr90exc # NIL THEN RETURN END;
END m90setInitialScale9019090pO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
    f90stringUtil*: Object;
    f90pointFactory*: Object;
    f90specialAnimationResources*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
    f90animationScale*: INTEGER;
    f90NaN*: INTEGER;
    f90angleIncrement*: INTEGER;
    f90sequenceArray*: JIntArray;
  END;
VAR
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD1SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationScale := 1;
    this.f90NaN := 0;
    this.f90angleIncrement := 1;
    this.f90sequenceArray := jr90putInt(jr90newIntArray(1), 0, (-1));
    IF jr90exc # NIL THEN RETURN END;
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, jr90str("Game Image Animations"), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p*(): Object;
  VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p;
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90init9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90gameTickDisplayInfoSingleton: Object;
    l90e: Object;
    jres90N78300: Object;
    jexc90N78300: Object;
    jtbrk90N78300: BOOLEAN;
    jtcont90N78300: BOOLEAN;
  PROCEDURE jtry90N78300();
  BEGIN
            l90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addBackgroundSpriteAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addTitleTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInstruction1TextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInstruction2TextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addInstruction1bTextObjectAnimations9019090hO(this.jself, l90imageCache);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9019090hI9090cGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090hOOO(GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getHashtable9009090h(this.jself), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getRectangleHashtable9009090h(this.jself), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90getRectangleArrayOfArraysHashtable9009090h(this.jself)), (-1));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N78300;
BEGIN
        IF GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N78300 := FALSE; jtcont90N78300 := FALSE; jres90N78300 := NIL;
        jtry90N78300(); jres90N78300 := jr90takeExc();
        IF jres90N78300 # NIL THEN
            jexc90N78300 := jr90excObj(jres90N78300);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N78300) THEN
                l90e := jexc90N78300;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N78300);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9029090pOI90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addBackgroundSpriteAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90BackgroundImageArray: JObjArray;
    l90BackgroundAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90BackgroundLayerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90hackScale: REAL;
    l90Background1CollisionMask: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90BackgroundImageArray := jr90toObjArray(jm90get9019090hT9090cABHashtable(jm90getHashtableP9009090h9090cImageCache(l90imageCache), jgetf90BACKGROUND90IMAGE90ARRAY90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BackgroundImageArray = NIL) THEN
            jr90throw(Exception9090new9019090hT(jr90str("BackgroundImageArray was null (This happens 1 time during the initial loading)")));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("BackgroundImageArray found"), this.jself, jgetf90INIT9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew(this.jself, 2, 0, AllBinaryJ2SEImageRotationAnimationFactory9090new9069090hOIIIOZ(l90BackgroundImageArray.a[0], jm90getWidth9009090h9090cImage(l90BackgroundImageArray.a[0]), jm90getHeight9009090h9090cImage(l90BackgroundImageArray.a[0]), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090uget90angleIncrement(this.jself), IndexedAnimationBehaviorFactory9090new9029090hII(1, 1000), TRUE)));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BACKGROUND90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BackgroundAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90BACKGROUND90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), 1077, 557);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90BACKGROUND90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90BackgroundLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangleArrayOfArrays := jr90newObjArray2(1, 360);
        IF jr90exc # NIL THEN RETURN END;
        l90hackScale := this.f90scale;
        l90Background1CollisionMask := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(0.0E0)) * l90hackScale)))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((2250 - 0))))) * l90hackScale))), jr90d2i(((jr90d2f(jr90d(jr90d2f(((1500 - 0))))) * l90hackScale))));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index &lt; 360) DO
            IF jr90exc # NIL THEN RETURN END;
                l90rectangleArrayOfArrays.a[l90index2](JObjArray).a[l90index] := l90Background1CollisionMask;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangleArrayOfArrays9029090hTAO2(this.jself, jgetf90BACKGROUND90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90rectangleArrayOfArrays);
        IF jr90exc # NIL THEN RETURN END;
END m90addBackgroundSpriteAnimations9019090pO90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addTitleTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addTitleTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90TitleTextAnimationSize: INTEGER;
    l90TitleAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90TitleProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90TitleLayerInfo: Object;
BEGIN
        l90TitleTextAnimationSize := (jr90idiv((34 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90TitleAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("Mini Space Invaders"), l90TitleTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90TitleProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90TITLE90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90TitleAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90TITLE90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90TitleProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90TitleLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90TitleTextAnimationSize * ((12 - 1))), l90TitleTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90TITLE90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90TitleLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addTitleTextObjectAnimations9019090pO90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1TextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInstruction1TextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Instruction1TextAnimationSize: INTEGER;
    l90Instruction1AnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction1LayerInfo: Object;
BEGIN
        l90Instruction1TextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1AnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), l90Instruction1TextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION190ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction1AnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION190PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1LayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90Instruction1TextAnimationSize * ((12 - 1))), l90Instruction1TextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INSTRUCTION190RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90Instruction1LayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addInstruction1TextObjectAnimations9019090pO90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction2TextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInstruction2TextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Instruction2TextAnimationSize: INTEGER;
    l90Instruction2AnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction2LayerInfo: Object;
BEGIN
        l90Instruction2TextAnimationSize := (jr90idiv((28 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction2AnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("Touch or press any key to start."), l90Instruction2TextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION290ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction2AnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION290PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction2LayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90Instruction2TextAnimationSize * ((12 - 1))), l90Instruction2TextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INSTRUCTION290RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90Instruction2LayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addInstruction2TextObjectAnimations9019090pO90rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1bTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addInstruction1bTextObjectAnimations9019090pO90rV*(l90imageCache: Object);
  VAR
    l90Instruction1bTextAnimationSize: INTEGER;
    l90Instruction1bAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90Instruction1bLayerInfo: Object;
BEGIN
        l90Instruction1bTextAnimationSize := (jr90idiv((20 * 3), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1bAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, CustomTextAnimationFactory9090new9039090hTIO(jr90str("Mobile - Use touch controls"), l90Instruction1bTextAnimationSize, AnimationBehaviorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION1B90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction1bAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90add9029090hTO(this.jself, jgetf90INSTRUCTION1B90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite9090new9019090hAO(l90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1bLayerInfo := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, 0, 0), (l90Instruction1bTextAnimationSize * ((12 - 1))), l90Instruction1bTextAnimationSize);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangle9029090hTO(this.jself, jgetf90INSTRUCTION1B90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources), l90Instruction1bLayerInfo);
        IF jr90exc # NIL THEN RETURN END;
END m90addInstruction1bTextObjectAnimations9019090pO90rV;
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = jm90getLevel9009090h9090cResourceLoadingLevel(jgetf90LOAD90GAME9090cResourceLoadingLevelFactory(ResourceLoadingLevelFactory9090s90getInstance9009090h()))) THEN
            RETURN TRUE;
        ELSE
            RETURN GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90isLoadingLevel9019090hI(this.jself, l90level);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h())) &amp; jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h()))) &amp; (~jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

(*jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory*)
(*jouter GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory inner*)
TYPE
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901* = POINTER TO GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc;
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc* = RECORD (LazyImageRotationAnimationFactoryDesc)
    f90jouter90GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901*: Object;
  END;
VAR
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090sinit: BOOLEAN;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090clinit*(); BEGIN END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090clinit;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901);
BEGIN
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew*(l90jouter: Object; a1: INTEGER; a2: INTEGER; a3: Object): Object;
  VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901 := l90jouter;
    LazyImageRotationAnimationFactory9090init9039090hIIO(this, a1, a2, a3);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090anew;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory901Desc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
  VAR
    l90scaleProperties1: Object;
BEGIN
                l90scaleProperties1 := ScaleProperties9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90shouldScale9090cScaleProperties(l90scaleProperties1), jgetf90shouldScale9090cScaleProperties(l90scaleProperties));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleX9090cScaleProperties(l90scaleProperties1), ((jgetf90scaleX9090cScaleProperties(l90scaleProperties) * jr90d2f(jr90d(116.0E0))) / jr90d2f(jr90d(100.0E0))));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cScaleProperties(l90scaleProperties1), ((jgetf90scaleY9090cScaleProperties(l90scaleProperties) * jr90d2f(jr90d(116.0E0))) / jr90d2f(jr90d(100.0E0))));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleWidth9090cScaleProperties(l90scaleProperties1), jr90idiv((jgetf90scaleWidth9090cScaleProperties(l90scaleProperties) * 116), 100));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleHeight9090cScaleProperties(l90scaleProperties1), jr90idiv((jgetf90scaleHeight9090cScaleProperties(l90scaleProperties) * 116), 100));
                IF jr90exc # NIL THEN RETURN END;
                GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9019090super90setInitialScale9019090hO(this.jself, l90scaleProperties1);
                IF jr90exc # NIL THEN RETURN END;
END m90setInitialScale9019090pO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
