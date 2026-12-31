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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationTouchImageResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationTouchImageResources* = POINTER TO GD0SpecialAnimationTouchImageResourcesDesc;
  GD0SpecialAnimationTouchImageResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90imageCopyUtil*: Object;
    f90imageScaleUtil*: Object;
    f90imageCache*: Object;
    f90gdResources*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
  END;
VAR
  GD0SpecialAnimationTouchImageResources9090sinit: BOOLEAN;
  GD0SpecialAnimationTouchImageResources9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationTouchImageResources9090sget90instance*(): Object; BEGIN GD0SpecialAnimationTouchImageResources9090clinit(); RETURN GD0SpecialAnimationTouchImageResources9090sv90instance END GD0SpecialAnimationTouchImageResources9090sget90instance;
PROCEDURE GD0SpecialAnimationTouchImageResources9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationTouchImageResources9090clinit(); GD0SpecialAnimationTouchImageResources9090sv90instance := v; RETURN v END GD0SpecialAnimationTouchImageResources9090sset90instance;
PROCEDURE GD0SpecialAnimationTouchImageResources9090clinit*();
BEGIN
    IF GD0SpecialAnimationTouchImageResources9090sinit THEN RETURN END;
    GD0SpecialAnimationTouchImageResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationTouchImageResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationTouchImageResources9090clinit;
PROCEDURE GD0SpecialAnimationTouchImageResources9090initFields*(this: GD0SpecialAnimationTouchImageResources);
BEGIN
    this.f90imageCopyUtil := ImageCopyUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageScaleUtil := ImageScaleUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD0SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationTouchImageResources9090initFields;
PROCEDURE GD0SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD0SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationTouchImageResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationTouchImageResources9090sget90instance(), GD0SpecialAnimationTouchImageResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationTouchImageResources(GD0SpecialAnimationTouchImageResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD0SpecialAnimationTouchImageResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationTouchImageResources(GD0SpecialAnimationTouchImageResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationTouchImageResources9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationTouchImageResources9090init9009090p*(this: GD0SpecialAnimationTouchImageResources);
  VAR
    l90pointFactory: Object;
    l90hashTable: Object;
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90size: INTEGER;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationTouchImageResources9090initFields(this);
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
        
END GD0SpecialAnimationTouchImageResources9090init9009090p;
PROCEDURE GD0SpecialAnimationTouchImageResources9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationTouchImageResources;
BEGIN
    GD0SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationTouchImageResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationTouchImageResources9090new9009090p;
(*jparams GD0SpecialAnimationTouchImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationTouchImageResourcesDesc) m90validateSprites9039090pTATAO90rV*(l90name: Object; l90resourceArray: JObjArray; l90imageArray: JObjArray);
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

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationTouchImageResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationTouchImageResources* = POINTER TO GD1SpecialAnimationTouchImageResourcesDesc;
  GD1SpecialAnimationTouchImageResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90imageCopyUtil*: Object;
    f90imageScaleUtil*: Object;
    f90imageCache*: Object;
    f90gdResources*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
  END;
VAR
  GD1SpecialAnimationTouchImageResources9090sinit: BOOLEAN;
  GD1SpecialAnimationTouchImageResources9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationTouchImageResources9090sget90instance*(): Object; BEGIN GD1SpecialAnimationTouchImageResources9090clinit(); RETURN GD1SpecialAnimationTouchImageResources9090sv90instance END GD1SpecialAnimationTouchImageResources9090sget90instance;
PROCEDURE GD1SpecialAnimationTouchImageResources9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationTouchImageResources9090clinit(); GD1SpecialAnimationTouchImageResources9090sv90instance := v; RETURN v END GD1SpecialAnimationTouchImageResources9090sset90instance;
PROCEDURE GD1SpecialAnimationTouchImageResources9090clinit*();
BEGIN
    IF GD1SpecialAnimationTouchImageResources9090sinit THEN RETURN END;
    GD1SpecialAnimationTouchImageResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationTouchImageResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationTouchImageResources9090clinit;
PROCEDURE GD1SpecialAnimationTouchImageResources9090initFields*(this: GD1SpecialAnimationTouchImageResources);
BEGIN
    this.f90imageCopyUtil := ImageCopyUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageScaleUtil := ImageScaleUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD1SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationTouchImageResources9090initFields;
PROCEDURE GD1SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD1SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationTouchImageResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationTouchImageResources9090sget90instance(), GD1SpecialAnimationTouchImageResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationTouchImageResources(GD1SpecialAnimationTouchImageResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD1SpecialAnimationTouchImageResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationTouchImageResources(GD1SpecialAnimationTouchImageResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationTouchImageResources9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationTouchImageResources9090init9009090p*(this: GD1SpecialAnimationTouchImageResources);
  VAR
    l90pointFactory: Object;
    l90hashTable: Object;
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90size: INTEGER;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationTouchImageResources9090initFields(this);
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
        
END GD1SpecialAnimationTouchImageResources9090init9009090p;
PROCEDURE GD1SpecialAnimationTouchImageResources9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationTouchImageResources;
BEGIN
    GD1SpecialAnimationTouchImageResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationTouchImageResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationTouchImageResources9090new9009090p;
(*jparams GD1SpecialAnimationTouchImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationTouchImageResourcesDesc) m90validateSprites9039090pTATAO90rV*(l90name: Object; l90resourceArray: JObjArray; l90imageArray: JObjArray);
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
