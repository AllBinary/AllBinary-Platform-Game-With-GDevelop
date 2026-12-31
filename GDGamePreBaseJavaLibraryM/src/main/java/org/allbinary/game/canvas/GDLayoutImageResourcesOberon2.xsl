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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationImageResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationImageResources* = POINTER TO GD0SpecialAnimationImageResourcesDesc;
  GD0SpecialAnimationImageResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90imageCopyUtil*: Object;
    f90imageScaleUtil*: Object;
    f90imageCache*: Object;
    f90gdResources*: Object;
    f90platformAssetManager*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
    f90EnemyImageArrayList*: Object;
    f90Invader1Rectangle*: Object;
    f90Invader1ImageArray*: JObjArray;
    f90Invader1ResourceArray*: JObjArray;
    f90Invader2Rectangle*: Object;
    f90Invader2ImageArray*: JObjArray;
    f90Invader2ResourceArray*: JObjArray;
    f90Invader3Rectangle*: Object;
    f90Invader3ImageArray*: JObjArray;
    f90Invader3ResourceArray*: JObjArray;
    f90ShipRectangle*: Object;
    f90ShipImageArray*: JObjArray;
    f90ShipResourceArray*: JObjArray;
    f90BackgroundRectangle*: Object;
    f90BackgroundImageArray*: JObjArray;
    f90BackgroundResourceArray*: JObjArray;
    f90BulletRectangle*: Object;
    f90BulletImageArray*: JObjArray;
    f90BulletResourceArray*: JObjArray;
    f90LeftRectangle*: Object;
    f90LeftImageArray*: JObjArray;
    f90LeftResourceArray*: JObjArray;
    f90RightRectangle*: Object;
    f90RightImageArray*: JObjArray;
    f90RightResourceArray*: JObjArray;
    f90FireRectangle*: Object;
    f90FireImageArray*: JObjArray;
    f90FireResourceArray*: JObjArray;
    f90ScoreTEXTRectangle*: Object;
    f90ScoreNUMRectangle*: Object;
    f90UFORectangle*: Object;
    f90UFOImageArray*: JObjArray;
    f90UFOResourceArray*: JObjArray;
    f90BombRectangle*: Object;
    f90BombImageArray*: JObjArray;
    f90BombResourceArray*: JObjArray;
    f90CountRectangle*: Object;
    f90BombTextNUMRectangle*: Object;
    f90BaseRectangle*: Object;
    f90BaseImageArray*: JObjArray;
    f90BaseResourceArray*: JObjArray;
  END;
VAR
  GD0SpecialAnimationImageResources9090sinit: BOOLEAN;
  GD0SpecialAnimationImageResources9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationImageResources9090sget90instance*(): Object; BEGIN GD0SpecialAnimationImageResources9090clinit(); RETURN GD0SpecialAnimationImageResources9090sv90instance END GD0SpecialAnimationImageResources9090sget90instance;
PROCEDURE GD0SpecialAnimationImageResources9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationImageResources9090clinit(); GD0SpecialAnimationImageResources9090sv90instance := v; RETURN v END GD0SpecialAnimationImageResources9090sset90instance;
PROCEDURE GD0SpecialAnimationImageResources9090clinit*();
BEGIN
    IF GD0SpecialAnimationImageResources9090sinit THEN RETURN END;
    GD0SpecialAnimationImageResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationImageResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationImageResources9090clinit;
PROCEDURE GD0SpecialAnimationImageResources9090initFields*(this: GD0SpecialAnimationImageResources);
BEGIN
    this.f90imageCopyUtil := ImageCopyUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageScaleUtil := ImageScaleUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90platformAssetManager := PlatformAssetManager9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD0SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyImageArrayList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationImageResources9090initFields;
PROCEDURE GD0SpecialAnimationImageResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD0SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationImageResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationImageResources9090sget90instance(), GD0SpecialAnimationImageResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationImageResources(GD0SpecialAnimationImageResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationImageResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD0SpecialAnimationImageResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationImageResources(GD0SpecialAnimationImageResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationImageResources9090s90getInstance9009090p;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90getEnemyWidth9019090pI90rI*(l90createIndex: INTEGER): INTEGER;
BEGIN
        RETURN (jm90getWidth9009090h9090cImage(jr90elemObjArray((jr90toObjArray(jm90get9019090hI9090cBasicArrayList(this.f90EnemyImageArrayList, l90createIndex))), 0)));
    RETURN 0;
END m90getEnemyWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90getEnemyHeight9019090pI90rI*(l90createIndex: INTEGER): INTEGER;
BEGIN
        RETURN (jm90getHeight9009090h9090cImage(jr90elemObjArray((jr90toObjArray(jm90get9019090hI9090cBasicArrayList(this.f90EnemyImageArrayList, l90createIndex))), 0)));
    RETURN 0;
END m90getEnemyHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader1Width9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90Invader1ImageArray.a[l90index]);
    RETURN 0;
END m90Invader1Width9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader1Height9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90Invader1ImageArray.a[l90index]);
    RETURN 0;
END m90Invader1Height9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader2Width9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90Invader2ImageArray.a[l90index]);
    RETURN 0;
END m90Invader2Width9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader2Height9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90Invader2ImageArray.a[l90index]);
    RETURN 0;
END m90Invader2Height9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader3Width9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90Invader3ImageArray.a[l90index]);
    RETURN 0;
END m90Invader3Width9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90Invader3Height9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90Invader3ImageArray.a[l90index]);
    RETURN 0;
END m90Invader3Height9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90ShipWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90ShipImageArray.a[l90index]);
    RETURN 0;
END m90ShipWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90ShipHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90ShipImageArray.a[l90index]);
    RETURN 0;
END m90ShipHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BackgroundWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90BackgroundImageArray.a[l90index]);
    RETURN 0;
END m90BackgroundWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BackgroundHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90BackgroundImageArray.a[l90index]);
    RETURN 0;
END m90BackgroundHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BulletWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90BulletImageArray.a[l90index]);
    RETURN 0;
END m90BulletWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BulletHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90BulletImageArray.a[l90index]);
    RETURN 0;
END m90BulletHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90LeftWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90LeftImageArray.a[l90index]);
    RETURN 0;
END m90LeftWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90LeftHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90LeftImageArray.a[l90index]);
    RETURN 0;
END m90LeftHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90RightWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90RightImageArray.a[l90index]);
    RETURN 0;
END m90RightWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90RightHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90RightImageArray.a[l90index]);
    RETURN 0;
END m90RightHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90FireWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90FireImageArray.a[l90index]);
    RETURN 0;
END m90FireWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90FireHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90FireImageArray.a[l90index]);
    RETURN 0;
END m90FireHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90UFOWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90UFOImageArray.a[l90index]);
    RETURN 0;
END m90UFOWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90UFOHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90UFOImageArray.a[l90index]);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    RETURN 0;
END m90UFOHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BombWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90BombImageArray.a[l90index]);
    RETURN 0;
END m90BombWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BombHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90BombImageArray.a[l90index]);
    RETURN 0;
END m90BombHeight9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BaseWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90BaseImageArray.a[l90index]);
    RETURN 0;
END m90BaseWidth9019090pI90rI;
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90BaseHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90BaseImageArray.a[l90index]);
    RETURN 0;
END m90BaseHeight9019090pI90rI;
PROCEDURE GD0SpecialAnimationImageResources9090init9009090p*(this: GD0SpecialAnimationImageResources);
  VAR
    l90pointFactory: Object;
    l90hashTable: Object;
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90size: INTEGER;
    l90Invader1Image0: Object;
    l90Invader2Image0: Object;
    l90Invader3Image0: Object;
    l90ShipImage0: Object;
    l90BackgroundImage0: Object;
    l90BulletImage0: Object;
    l90LeftImage0: Object;
    l90RightImage0: Object;
    l90FireImage0: Object;
    l90UFOImage0: Object;
    l90BombImage0: Object;
    l90BaseImage0: Object;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationImageResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90pointFactory := PointFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90hashTable := jm90getHashtableP9009090h9090cImageCache(this.f90imageCache);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := 1.0E0;
        
        this.f90Invader1ResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90A18902590SPACE90SHIPS90059090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader1Image0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90Invader1ResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1ImageArray := jr90putObj(jr90newObjArray(1), 0, l90Invader1Image0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90INVADER190IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90Invader1ImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1Rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90Invader1ImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90Invader1ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2ResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90A18902590SPACE90SHIPS902999090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader2Image0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90Invader2ResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2ImageArray := jr90putObj(jr90newObjArray(1), 0, l90Invader2Image0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90INVADER290IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90Invader2ImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2Rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90Invader2ImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90Invader2ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3ResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90A18902590SPACE90SHIPS90449090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader3Image0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90Invader3ResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3ImageArray := jr90putObj(jr90newObjArray(1), 0, l90Invader3Image0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90INVADER390IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90Invader3ImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3Rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90Invader3ImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90Invader3ImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90PLAYER9018902590SPACE90SHIPS90469090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90ShipImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90ShipResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipImageArray := jr90putObj(jr90newObjArray(1), 0, l90ShipImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90SHIP90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90ShipImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90ShipImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90ShipImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90BG9029090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90BackgroundResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundImageArray := jr90putObj(jr90newObjArray(1), 0, l90BackgroundImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90BACKGROUND90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90BackgroundImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90BackgroundImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90BackgroundImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90LASER9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BulletImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90BulletResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletImageArray := jr90putObj(jr90newObjArray(1), 0, l90BulletImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90BULLET90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90BulletImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90BulletImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90BulletImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90LEFT9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90LeftImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90LeftResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftImageArray := jr90putObj(jr90newObjArray(1), 0, l90LeftImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90LEFT90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90LeftImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90LeftImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90LeftImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90RIGHT9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90RightImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90RightResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightImageArray := jr90putObj(jr90newObjArray(1), 0, l90RightImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90RIGHT90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90RightImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90RightImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90RightImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90FIRE9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90FireImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90FireResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireImageArray := jr90putObj(jr90newObjArray(1), 0, l90FireImage0);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90FIRE90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90FireImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90FireImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90FireImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90SPACESTATION900029090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90UFOImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90UFOResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOImageArray := jr90putObj(jr90newObjArray(1), 0, l90UFOImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90UFO90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90UFOImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFORectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90UFOImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90UFOImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90BOMB9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BombImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90BombResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombImageArray := jr90putObj(jr90newObjArray(1), 0, l90BombImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90BOMB90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90BombImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90BombImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90BombImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90BASE9090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BaseImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90BaseResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseImageArray := jr90putObj(jr90newObjArray(1), 0, l90BaseImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90BASE90IMAGE90ARRAY90NAME9090cGD0SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90BaseImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90BaseImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90BaseImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hAO9090cBasicArrayList(this.f90EnemyImageArrayList, this.f90Invader1ImageArray);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hAO9090cBasicArrayList(this.f90EnemyImageArrayList, this.f90Invader2ImageArray);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hAO9090cBasicArrayList(this.f90EnemyImageArrayList, this.f90Invader3ImageArray);
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationImageResources9090init9009090p;
PROCEDURE GD0SpecialAnimationImageResources9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationImageResources;
BEGIN
    GD0SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationImageResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationImageResources9090new9009090p;
(*jparams GD0SpecialAnimationImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationImageResourcesDesc) m90validateSprites9039090pTATAO90rV*(l90name: Object; l90resourceArray: JObjArray; l90imageArray: JObjArray);
  VAR
    l90commonSeps: Object;
    l90size: INTEGER;
    l90image: Object;
    l90index: INTEGER;
BEGIN
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90imageArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90image := l90imageArray.a[l90index];
            IF ((jm90getWidth9009090h9090cImage(l90image) &gt; jm90getHeight9009090h9090cImage(l90image)) &amp; (jr90irem(jm90getWidth9009090h9090cImage(l90image), jm90getHeight9009090h9090cImage(l90image)) # 0)) THEN
                jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(StringMaker9090new9009090h(), l90index), l90name), jm90getWidth9009090h9090cImage(l90image)), jgetf90COLON9090cCommonSeps(l90commonSeps)), jm90getHeight9009090h9090cImage(l90image))), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), Exception9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90validateSprites9039090pTATAO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationImageResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationImageResources* = POINTER TO GD1SpecialAnimationImageResourcesDesc;
  GD1SpecialAnimationImageResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90imageCopyUtil*: Object;
    f90imageScaleUtil*: Object;
    f90imageCache*: Object;
    f90gdResources*: Object;
    f90platformAssetManager*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
    f90BackgroundRectangle*: Object;
    f90BackgroundImageArray*: JObjArray;
    f90BackgroundResourceArray*: JObjArray;
    f90TitleRectangle*: Object;
    f90Instruction1Rectangle*: Object;
    f90Instruction2Rectangle*: Object;
    f90Instruction1bRectangle*: Object;
  END;
VAR
  GD1SpecialAnimationImageResources9090sinit: BOOLEAN;
  GD1SpecialAnimationImageResources9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationImageResources9090sget90instance*(): Object; BEGIN GD1SpecialAnimationImageResources9090clinit(); RETURN GD1SpecialAnimationImageResources9090sv90instance END GD1SpecialAnimationImageResources9090sget90instance;
PROCEDURE GD1SpecialAnimationImageResources9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationImageResources9090clinit(); GD1SpecialAnimationImageResources9090sv90instance := v; RETURN v END GD1SpecialAnimationImageResources9090sset90instance;
PROCEDURE GD1SpecialAnimationImageResources9090clinit*();
BEGIN
    IF GD1SpecialAnimationImageResources9090sinit THEN RETURN END;
    GD1SpecialAnimationImageResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationImageResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationImageResources9090clinit;
PROCEDURE GD1SpecialAnimationImageResources9090initFields*(this: GD1SpecialAnimationImageResources);
BEGIN
    this.f90imageCopyUtil := ImageCopyUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageScaleUtil := ImageScaleUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90platformAssetManager := PlatformAssetManager9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD1SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationImageResources9090initFields;
PROCEDURE GD1SpecialAnimationImageResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD1SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationImageResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationImageResources9090sget90instance(), GD1SpecialAnimationImageResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationImageResources(GD1SpecialAnimationImageResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationImageResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD1SpecialAnimationImageResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationImageResources(GD1SpecialAnimationImageResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationImageResources9090s90getInstance9009090p;
PROCEDURE (VAR this: GD1SpecialAnimationImageResourcesDesc) m90BackgroundWidth9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cImage(this.f90BackgroundImageArray.a[l90index]);
    RETURN 0;
END m90BackgroundWidth9019090pI90rI;
PROCEDURE (VAR this: GD1SpecialAnimationImageResourcesDesc) m90BackgroundHeight9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cImage(this.f90BackgroundImageArray.a[l90index]);
    RETURN 0;
END m90BackgroundHeight9019090pI90rI;
PROCEDURE GD1SpecialAnimationImageResources9090init9009090p*(this: GD1SpecialAnimationImageResources);
  VAR
    l90pointFactory: Object;
    l90hashTable: Object;
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90size: INTEGER;
    l90BackgroundImage0: Object;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationImageResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90pointFactory := PointFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90hashTable := jm90getHashtableP9009090h9090cImageCache(this.f90imageCache);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        
        this.f90BackgroundResourceArray := jr90putObj(jr90newObjArray(1), 0, jgetf90BG9029090cGDResources(this.f90gdResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundImage0 := jm90getWithKey9019090hT9090cImageCache(this.f90imageCache, this.f90BackgroundResourceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundImageArray := jr90putObj(jr90newObjArray(1), 0, l90BackgroundImage0);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTAO9090cABHashtable(l90hashTable, jgetf90BACKGROUND90IMAGE90ARRAY90NAME9090cGD1SpecialAnimationResources(this.f90animationInterfaceFactoryInterfaceFactory), this.f90BackgroundImageArray);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), jm90getWidth9009090h9090cImage(this.f90BackgroundImageArray.a[0]), jm90getHeight9009090h9090cImage(this.f90BackgroundImageArray.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1Rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2Rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bRectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(l90pointFactory), 0, 0);
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationImageResources9090init9009090p;
PROCEDURE GD1SpecialAnimationImageResources9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationImageResources;
BEGIN
    GD1SpecialAnimationImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationImageResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationImageResources9090new9009090p;
(*jparams GD1SpecialAnimationImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationImageResourcesDesc) m90validateSprites9039090pTATAO90rV*(l90name: Object; l90resourceArray: JObjArray; l90imageArray: JObjArray);
  VAR
    l90commonSeps: Object;
    l90size: INTEGER;
    l90image: Object;
    l90index: INTEGER;
BEGIN
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90imageArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90image := l90imageArray.a[l90index];
            IF ((jm90getWidth9009090h9090cImage(l90image) &gt; jm90getHeight9009090h9090cImage(l90image)) &amp; (jr90irem(jm90getWidth9009090h9090cImage(l90image), jm90getHeight9009090h9090cImage(l90image)) # 0)) THEN
                jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(StringMaker9090new9009090h(), l90index), l90name), jm90getWidth9009090h9090cImage(l90image)), jgetf90COLON9090cCommonSeps(l90commonSeps)), jm90getHeight9009090h9090cImage(l90image))), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), Exception9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90validateSprites9039090pTATAO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
