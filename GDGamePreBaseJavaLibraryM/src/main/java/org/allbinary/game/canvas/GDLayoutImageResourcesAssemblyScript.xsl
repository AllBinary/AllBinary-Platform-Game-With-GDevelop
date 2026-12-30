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
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Image
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0SpecialAnimationResources
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.image.ImageCopyUtil
// import org.allbinary.media.image.ImageScaleUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.logic.NullUtil

//Layout name=Phase1
@global export class GD0SpecialAnimationImageResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationImageResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationImageResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationImageResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationImageResources.jclinitDone = true;
        GD0SpecialAnimationImageResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationImageResources.jclinit();
        return GD0SpecialAnimationImageResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationImageResources.jclinit();
        GD0SpecialAnimationImageResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationImageResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    imageCopyUtil: ImageCopyUtil | null = null;
    imageScaleUtil: ImageScaleUtil | null = null;
    imageCache: ImageCache | null = null;
    gdResources: GDResources | null = null;
    platformAssetManager: PlatformAssetManager | null = null;
    animationInterfaceFactoryInterfaceFactory: GD0SpecialAnimationResources | null = null;
    EnemyImageArrayList: BasicArrayList | null = null;
    Invader1Rectangle: Rectangle | null = null;
    Invader1ImageArray: StaticArray&lt;Image | null&gt; | null = null;
    Invader1ResourceArray: StaticArray&lt;string | null&gt; | null = null;
    Invader2Rectangle: Rectangle | null = null;
    Invader2ImageArray: StaticArray&lt;Image | null&gt; | null = null;
    Invader2ResourceArray: StaticArray&lt;string | null&gt; | null = null;
    Invader3Rectangle: Rectangle | null = null;
    Invader3ImageArray: StaticArray&lt;Image | null&gt; | null = null;
    Invader3ResourceArray: StaticArray&lt;string | null&gt; | null = null;
    ShipRectangle: Rectangle | null = null;
    ShipImageArray: StaticArray&lt;Image | null&gt; | null = null;
    ShipResourceArray: StaticArray&lt;string | null&gt; | null = null;
    BackgroundRectangle: Rectangle | null = null;
    BackgroundImageArray: StaticArray&lt;Image | null&gt; | null = null;
    BackgroundResourceArray: StaticArray&lt;string | null&gt; | null = null;
    BulletRectangle: Rectangle | null = null;
    BulletImageArray: StaticArray&lt;Image | null&gt; | null = null;
    BulletResourceArray: StaticArray&lt;string | null&gt; | null = null;
    LeftRectangle: Rectangle | null = null;
    LeftImageArray: StaticArray&lt;Image | null&gt; | null = null;
    LeftResourceArray: StaticArray&lt;string | null&gt; | null = null;
    RightRectangle: Rectangle | null = null;
    RightImageArray: StaticArray&lt;Image | null&gt; | null = null;
    RightResourceArray: StaticArray&lt;string | null&gt; | null = null;
    FireRectangle: Rectangle | null = null;
    FireImageArray: StaticArray&lt;Image | null&gt; | null = null;
    FireResourceArray: StaticArray&lt;string | null&gt; | null = null;
    ScoreTEXTRectangle: Rectangle | null = null;
    ScoreNUMRectangle: Rectangle | null = null;
    UFORectangle: Rectangle | null = null;
    UFOImageArray: StaticArray&lt;Image | null&gt; | null = null;
    UFOResourceArray: StaticArray&lt;string | null&gt; | null = null;
    BombRectangle: Rectangle | null = null;
    BombImageArray: StaticArray&lt;Image | null&gt; | null = null;
    BombResourceArray: StaticArray&lt;string | null&gt; | null = null;
    CountRectangle: Rectangle | null = null;
    BombTextNUMRectangle: Rectangle | null = null;
    BaseRectangle: Rectangle | null = null;
    BaseImageArray: StaticArray&lt;Image | null&gt; | null = null;
    BaseResourceArray: StaticArray&lt;string | null&gt; | null = null;

    jfields_GD0SpecialAnimationImageResources(): void {
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.imageScaleUtil = ImageScaleUtil.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.gdResources = GDResources.getInstance();
    this.platformAssetManager = PlatformAssetManager.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();
    this.EnemyImageArrayList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    }
    

    static getInstanceOrCreate(): GD0SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationImageResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationImageResources().jinit_GD0SpecialAnimationImageResources_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationImageResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationImageResources | null&gt;(GD0SpecialAnimationImageResources.instance);
    }
    

    static getInstance(): GD0SpecialAnimationImageResources | null {
        return changetype&lt;GD0SpecialAnimationImageResources | null&gt;(GD0SpecialAnimationImageResources.instance);
    }
    

    getEnemyWidth(createIndex: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (jnp(JArrays.get((changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(this.EnemyImageArrayList!.get(createIndex))), 0)).getWidth());
    }
    

    getEnemyHeight(createIndex: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (jnp(JArrays.get((changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(this.EnemyImageArrayList!.get(createIndex))), 0)).getHeight());
    }
    

    Invader1Width(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader1ImageArray, index)).getWidth();
    }
    

    Invader1Height(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader1ImageArray, index)).getHeight();
    }
    

    Invader2Width(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader2ImageArray, index)).getWidth();
    }
    

    Invader2Height(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader2ImageArray, index)).getHeight();
    }
    

    Invader3Width(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader3ImageArray, index)).getWidth();
    }
    

    Invader3Height(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.Invader3ImageArray, index)).getHeight();
    }
    

    ShipWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.ShipImageArray, index)).getWidth();
    }
    

    ShipHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.ShipImageArray, index)).getHeight();
    }
    

    BackgroundWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BackgroundImageArray, index)).getWidth();
    }
    

    BackgroundHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BackgroundImageArray, index)).getHeight();
    }
    

    BulletWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BulletImageArray, index)).getWidth();
    }
    

    BulletHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BulletImageArray, index)).getHeight();
    }
    

    LeftWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.LeftImageArray, index)).getWidth();
    }
    

    LeftHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.LeftImageArray, index)).getHeight();
    }
    

    RightWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.RightImageArray, index)).getWidth();
    }
    

    RightHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.RightImageArray, index)).getHeight();
    }
    

    FireWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.FireImageArray, index)).getWidth();
    }
    

    FireHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.FireImageArray, index)).getHeight();
    }
    

    UFOWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.UFOImageArray, index)).getWidth();
    }
    

    UFOHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.UFOImageArray, index)).getHeight();
    }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    

    BombWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BombImageArray, index)).getWidth();
    }
    

    BombHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BombImageArray, index)).getHeight();
    }
    

    BaseWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BaseImageArray, index)).getWidth();
    }
    

    BaseHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BaseImageArray, index)).getHeight();
    }
    

    jinit_GD0SpecialAnimationImageResources_0(): GD0SpecialAnimationImageResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.CONSTRUCTOR, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let pointFactory: PointFactory | null = PointFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let hashTable: ABHashtable | null = this.imageCache!.getHashtableP(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        let size: i32 = 0;
        this.Invader1ResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.A18_25_SPACE_SHIPS_05]);
        let Invader1Image0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.Invader1ResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.Invader1ImageArray = StaticArray.fromArray&lt;Image | null&gt;([Invader1Image0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.INVADER1_IMAGE_ARRAY_NAME, this.Invader1ImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.Invader1ImageArray, 0)).getWidth(), jnp(JArrays.get(this.Invader1ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.Invader1Rectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.Invader2ResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.A18_25_SPACE_SHIPS_29]);
        let Invader2Image0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.Invader2ResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.Invader2ImageArray = StaticArray.fromArray&lt;Image | null&gt;([Invader2Image0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.INVADER2_IMAGE_ARRAY_NAME, this.Invader2ImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.Invader2ImageArray, 0)).getWidth(), jnp(JArrays.get(this.Invader2ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.Invader2Rectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.Invader3ResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.A18_25_SPACE_SHIPS_44]);
        let Invader3Image0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.Invader3ResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.Invader3ImageArray = StaticArray.fromArray&lt;Image | null&gt;([Invader3Image0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.INVADER3_IMAGE_ARRAY_NAME, this.Invader3ImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.Invader3ImageArray, 0)).getWidth(), jnp(JArrays.get(this.Invader3ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.Invader3Rectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.ShipResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.PLAYER_18_25_SPACE_SHIPS_46]);
        let ShipImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.ShipResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.ShipImageArray = StaticArray.fromArray&lt;Image | null&gt;([ShipImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.SHIP_IMAGE_ARRAY_NAME, this.ShipImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.ShipImageArray, 0)).getWidth(), jnp(JArrays.get(this.ShipImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.ShipRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.BackgroundResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.BG_2]);
        let BackgroundImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.BackgroundResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.BackgroundImageArray = StaticArray.fromArray&lt;Image | null&gt;([BackgroundImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.BackgroundImageArray, 0)).getWidth(), jnp(JArrays.get(this.BackgroundImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.BackgroundRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.BulletResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.LASER]);
        let BulletImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.BulletResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.BulletImageArray = StaticArray.fromArray&lt;Image | null&gt;([BulletImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.BULLET_IMAGE_ARRAY_NAME, this.BulletImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.BulletImageArray, 0)).getWidth(), jnp(JArrays.get(this.BulletImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.BulletRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.LeftResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.LEFT]);
        let LeftImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.LeftResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.LeftImageArray = StaticArray.fromArray&lt;Image | null&gt;([LeftImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.LEFT_IMAGE_ARRAY_NAME, this.LeftImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.LeftImageArray, 0)).getWidth(), jnp(JArrays.get(this.LeftImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.LeftRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.RightResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.RIGHT]);
        let RightImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.RightResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.RightImageArray = StaticArray.fromArray&lt;Image | null&gt;([RightImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.RIGHT_IMAGE_ARRAY_NAME, this.RightImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.RightImageArray, 0)).getWidth(), jnp(JArrays.get(this.RightImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.RightRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.FireResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.FIRE]);
        let FireImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.FireResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.FireImageArray = StaticArray.fromArray&lt;Image | null&gt;([FireImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.FIRE_IMAGE_ARRAY_NAME, this.FireImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.FireImageArray, 0)).getWidth(), jnp(JArrays.get(this.FireImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.FireRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.ScoreTEXTRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.ScoreNUMRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.UFOResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.SPACESTATION_002]);
        let UFOImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.UFOResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.UFOImageArray = StaticArray.fromArray&lt;Image | null&gt;([UFOImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.UFO_IMAGE_ARRAY_NAME, this.UFOImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.UFOImageArray, 0)).getWidth(), jnp(JArrays.get(this.UFOImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.UFORectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.BombResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.BOMB]);
        let BombImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.BombResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.BombImageArray = StaticArray.fromArray&lt;Image | null&gt;([BombImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.BOMB_IMAGE_ARRAY_NAME, this.BombImageArray); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.BombImageArray, 0)).getWidth(), jnp(JArrays.get(this.BombImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.BombRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.CountRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.BombTextNUMRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.BaseResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.BASE]);
        let BaseImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.BaseResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.BaseImageArray = StaticArray.fromArray&lt;Image | null&gt;([BaseImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.BASE_IMAGE_ARRAY_NAME, this.BaseImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.BaseImageArray, 0)).getWidth(), jnp(JArrays.get(this.BaseImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.BaseRectangle = jt; }; if (JThrowable.pending !== null) return this;
        this.EnemyImageArrayList!.add(this.Invader1ImageArray); if (JThrowable.pending !== null) return this;
        this.EnemyImageArrayList!.add(this.Invader2ImageArray); if (JThrowable.pending !== null) return this;
        this.EnemyImageArrayList!.add(this.Invader3ImageArray); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    validateSprites(name: string | null, resourceArray: StaticArray&lt;string | null&gt; | null, imageArray: StaticArray&lt;Image | null&gt; | null): void {
        if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        let size: i32 = imageArray!.length;
        let image: Image | null = null;
        for (let index: i32 = 0; index &lt; size; index++) {
            image = JArrays.get(imageArray, index); if (JThrowable.pending !== null) return;
            if (image!.getWidth() &gt; image!.getHeight() &amp;&amp; jirem(&lt;i32&gt;(image!.getWidth()), &lt;i32&gt;(image!.getHeight())) != 0) { if (JThrowable.pending !== null) return;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.appendint(index)).append(name)).appendint(image!.getWidth())).append(commonSeps!.COLON)).appendint(image!.getHeight())), this, this.commonStrings!.PROCESS, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Image
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1SpecialAnimationResources
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.image.ImageCopyUtil
// import org.allbinary.media.image.ImageScaleUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.logic.NullUtil

//Layout name=Title
@global export class GD1SpecialAnimationImageResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationImageResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationImageResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationImageResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationImageResources.jclinitDone = true;
        GD1SpecialAnimationImageResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationImageResources.jclinit();
        return GD1SpecialAnimationImageResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationImageResources.jclinit();
        GD1SpecialAnimationImageResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationImageResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    imageCopyUtil: ImageCopyUtil | null = null;
    imageScaleUtil: ImageScaleUtil | null = null;
    imageCache: ImageCache | null = null;
    gdResources: GDResources | null = null;
    platformAssetManager: PlatformAssetManager | null = null;
    animationInterfaceFactoryInterfaceFactory: GD1SpecialAnimationResources | null = null;
    BackgroundRectangle: Rectangle | null = null;
    BackgroundImageArray: StaticArray&lt;Image | null&gt; | null = null;
    BackgroundResourceArray: StaticArray&lt;string | null&gt; | null = null;
    TitleRectangle: Rectangle | null = null;
    Instruction1Rectangle: Rectangle | null = null;
    Instruction2Rectangle: Rectangle | null = null;
    Instruction1bRectangle: Rectangle | null = null;

    jfields_GD1SpecialAnimationImageResources(): void {
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.imageScaleUtil = ImageScaleUtil.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.gdResources = GDResources.getInstance();
    this.platformAssetManager = PlatformAssetManager.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();
    
    
    
    
    
    
    
    }
    

    static getInstanceOrCreate(): GD1SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationImageResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationImageResources().jinit_GD1SpecialAnimationImageResources_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationImageResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationImageResources | null&gt;(GD1SpecialAnimationImageResources.instance);
    }
    

    static getInstance(): GD1SpecialAnimationImageResources | null {
        return changetype&lt;GD1SpecialAnimationImageResources | null&gt;(GD1SpecialAnimationImageResources.instance);
    }
    

    BackgroundWidth(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BackgroundImageArray, index)).getWidth();
    }
    

    BackgroundHeight(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.BackgroundImageArray, index)).getHeight();
    }
    

    jinit_GD1SpecialAnimationImageResources_0(): GD1SpecialAnimationImageResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.CONSTRUCTOR, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let pointFactory: PointFactory | null = PointFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let hashTable: ABHashtable | null = this.imageCache!.getHashtableP(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        let size: i32 = 0;
        this.BackgroundResourceArray = StaticArray.fromArray&lt;string | null&gt;([this.gdResources!.BG_2]);
        let BackgroundImage0: Image | null = this.imageCache!.getWithKey(JArrays.get(this.BackgroundResourceArray, 0)); if (JThrowable.pending !== null) return this;
        this.BackgroundImageArray = StaticArray.fromArray&lt;Image | null&gt;([BackgroundImage0]);
        hashTable!.put(this.animationInterfaceFactoryInterfaceFactory!.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray); if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, jnp(JArrays.get(this.BackgroundImageArray, 0)).getWidth(), jnp(JArrays.get(this.BackgroundImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return this; this.BackgroundRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.TitleRectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.Instruction1Rectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.Instruction2Rectangle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new Rectangle().jinit_Rectangle_3(pointFactory!.ZERO_ZERO, 0, 0); if (JThrowable.pending !== null) return this; this.Instruction1bRectangle = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    validateSprites(name: string | null, resourceArray: StaticArray&lt;string | null&gt; | null, imageArray: StaticArray&lt;Image | null&gt; | null): void {
        if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        let size: i32 = imageArray!.length;
        let image: Image | null = null;
        for (let index: i32 = 0; index &lt; size; index++) {
            image = JArrays.get(imageArray, index); if (JThrowable.pending !== null) return;
            if (image!.getWidth() &gt; image!.getHeight() &amp;&amp; jirem(&lt;i32&gt;(image!.getWidth()), &lt;i32&gt;(image!.getHeight())) != 0) { if (JThrowable.pending !== null) return;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.appendint(index)).append(name)).appendint(image!.getWidth())).append(commonSeps!.COLON)).appendint(image!.getHeight())), this, this.commonStrings!.PROCESS, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
