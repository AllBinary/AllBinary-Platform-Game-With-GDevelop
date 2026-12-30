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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.Font
// import org.allbinary.animation.AnimationBehaviorFactory
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.IndexedAnimationBehaviorFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.LazyImageRotationAnimationFactory
// import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
// import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0SpecialAnimationResources
// import org.allbinary.game.resource.ResourceLoadingLevelFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.math.PrimitiveIntUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.media.ScaleProperties
// import org.allbinary.logic.StdUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

@global export class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    stringUtil: StringUtil | null = null;
    pointFactory: PointFactory | null = null;
    specialAnimationResources: GD0SpecialAnimationResources | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;
    animationScale: i32 = 0;
    NaN: i32 = 0;
    angleIncrement: i16 = 0;
    sequenceArray: StaticArray&lt;i32&gt; | null = null;

    jfields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(): void {
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD0SpecialAnimationResources.getInstance();
    this.scale = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = (&lt;f32&gt;1.0);
    this.animationScale = 1;
    this.NaN = 0;
    this.angleIncrement = 1;
    this.sequenceArray = StaticArray.fromArray&lt;i32&gt;([-1]);
    }
    

    jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0(): GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable());
        this.jfields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init_1(level: i32): void {
        if (JThrowable.pending !== null) return;
        this.init_2(ImageCacheFactory.getInstance(), level); if (JThrowable.pending !== null) return;
    }
    

    init_2(imageCache: ImageCache | null, level: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.isInitialized()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        do {
            let gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = GameTickDisplayInfoSingleton.getInstance(); if (JThrowable.pending !== null) break;
            this.addInvader1SpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addInvader2SpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addInvader3SpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addShipSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addBackgroundSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addBulletSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addLeftSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addRightSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addFireSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addScoreTEXTTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addScoreNUMTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addUFOSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addBombSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addCountTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addBombTextNUMTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addBaseSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            jnn(new GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable())).init_1(-1); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.init(level); if (JThrowable.pending !== null) return;
    }
    

    addInvader1SpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Invader1ImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.INVADER1_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (Invader1ImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("Invader1ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("Invader1ImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let Invader1AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 0, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(Invader1ImageArray, 0), jnp(JArrays.get(Invader1ImageArray, 0)).getWidth(), jnp(JArrays.get(Invader1ImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(-1, 1000), true))]); if (JThrowable.pending !== null) return;
        let Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INVADER1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader1AnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INVADER1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Invader1LayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(Invader1ImageArray, 0)).getHeight(), jnp(JArrays.get(Invader1ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INVADER1_RECTANGLE_NAME, Invader1LayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addInvader2SpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Invader2ImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.INVADER2_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (Invader2ImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("Invader2ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            this.logUtil!.putF("Invader2ImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let Invader2AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 1, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(Invader2ImageArray, 0), jnp(JArrays.get(Invader2ImageArray, 0)).getWidth(), jnp(JArrays.get(Invader2ImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INVADER2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader2AnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INVADER2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Invader2LayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(Invader2ImageArray, 0)).getHeight(), jnp(JArrays.get(Invader2ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INVADER2_RECTANGLE_NAME, Invader2LayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Invader21CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((48 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((48 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Invader21CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addInvader3SpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Invader3ImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.INVADER3_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (Invader3ImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("Invader3ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("Invader3ImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let Invader3AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 2, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(Invader3ImageArray, 0), jnp(JArrays.get(Invader3ImageArray, 0)).getWidth(), jnp(JArrays.get(Invader3ImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INVADER3_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader3AnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INVADER3_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Invader3LayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(Invader3ImageArray, 0)).getHeight(), jnp(JArrays.get(Invader3ImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INVADER3_RECTANGLE_NAME, Invader3LayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Invader31CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((48 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((48 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Invader31CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addShipSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let ShipImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.SHIP_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (ShipImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("ShipImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("ShipImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let ShipAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 3, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(ShipImageArray, 0), jnp(JArrays.get(ShipImageArray, 0)).getWidth(), jnp(JArrays.get(ShipImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let ShipProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.SHIP_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ShipAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.SHIP_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ShipProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let ShipLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(ShipImageArray, 0)).getWidth(), jnp(JArrays.get(ShipImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.SHIP_RECTANGLE_NAME, ShipLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addBackgroundSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BackgroundImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.BACKGROUND_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (BackgroundImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("BackgroundImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("BackgroundImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let BackgroundAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1().jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(1, 4, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(BackgroundImageArray, 0), jnp(JArrays.get(BackgroundImageArray, 0)).getWidth(), jnp(JArrays.get(BackgroundImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BackgroundAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BackgroundLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), 1000, 600); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let autoScale: f32 = (&lt;f32&gt;1.0);
        let newX: f32 = ((&lt;f32&gt;((&lt;f32&gt;(BackgroundLayerInfo!.getWidth())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(BackgroundLayerInfo!.getWidth()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let newY: f32 = ((&lt;f32&gt;((&lt;f32&gt;(BackgroundLayerInfo!.getHeight())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(BackgroundLayerInfo!.getHeight()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let BackgroundRotationCollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt((newX * (&lt;f32&gt;3.0) * autoScale)), JMath.toInt((newY * (&lt;f32&gt;3.0) * autoScale))), JMath.toInt(((&lt;f32&gt;(BackgroundLayerInfo!.getWidth() * 3)) * autoScale)), JMath.toInt(((&lt;f32&gt;(BackgroundLayerInfo!.getHeight() * 3)) * autoScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, BackgroundRotationCollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addBulletSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BulletImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.BULLET_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (BulletImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("BulletImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("BulletImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let BulletAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 5, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(BulletImageArray, 0), jnp(JArrays.get(BulletImageArray, 0)).getWidth(), jnp(JArrays.get(BulletImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let BulletProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BULLET_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BulletAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BULLET_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BulletProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BulletLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(BulletImageArray, 0)).getHeight(), jnp(JArrays.get(BulletImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BULLET_RECTANGLE_NAME, BulletLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Bullet1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((8 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((8 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Bullet1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.BULLET_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addLeftSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let LeftImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.LEFT_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (LeftImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("LeftImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("LeftImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let LeftAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 6, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(LeftImageArray, 0), jnp(JArrays.get(LeftImageArray, 0)).getWidth(), jnp(JArrays.get(LeftImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let LeftProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.LEFT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(LeftAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.LEFT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(LeftProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let LeftLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), 128, 128); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.LEFT_RECTANGLE_NAME, LeftLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let autoScale: f32 = (&lt;f32&gt;1.0);
        let newX: f32 = ((&lt;f32&gt;((&lt;f32&gt;(LeftLayerInfo!.getWidth())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(LeftLayerInfo!.getWidth()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let newY: f32 = ((&lt;f32&gt;((&lt;f32&gt;(LeftLayerInfo!.getHeight())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(LeftLayerInfo!.getHeight()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let LeftRotationCollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt((newX * (&lt;f32&gt;3.0) * autoScale)), JMath.toInt((newY * (&lt;f32&gt;3.0) * autoScale))), JMath.toInt(((&lt;f32&gt;(LeftLayerInfo!.getWidth() * 3)) * autoScale)), JMath.toInt(((&lt;f32&gt;(LeftLayerInfo!.getHeight() * 3)) * autoScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, LeftRotationCollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.LEFT_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addRightSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let RightImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.RIGHT_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        if (RightImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("RightImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("RightImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let RightAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 7, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(RightImageArray, 0), jnp(JArrays.get(RightImageArray, 0)).getWidth(), jnp(JArrays.get(RightImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let RightProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.RIGHT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(RightAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.RIGHT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(RightProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let RightLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), 128, 128); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.RIGHT_RECTANGLE_NAME, RightLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Right1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((512 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((512 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Right1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addFireSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let FireImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.FIRE_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (FireImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("FireImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("FireImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let FireAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 8, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(FireImageArray, 0), jnp(JArrays.get(FireImageArray, 0)).getWidth(), jnp(JArrays.get(FireImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let FireProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.FIRE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(FireAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.FIRE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(FireProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let FireLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), 128, 128); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.FIRE_RECTANGLE_NAME, FireLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let autoScale: f32 = (&lt;f32&gt;1.0);
        let newX: f32 = ((&lt;f32&gt;((&lt;f32&gt;(FireLayerInfo!.getWidth())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(FireLayerInfo!.getWidth()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let newY: f32 = ((&lt;f32&gt;((&lt;f32&gt;(FireLayerInfo!.getHeight())))) * (&lt;f32&gt;1.44) - (&lt;f32&gt;((&lt;f32&gt;(FireLayerInfo!.getHeight()))))) / (&lt;f32&gt;2.0); if (JThrowable.pending !== null) return;
        let FireRotationCollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt((newX * (&lt;f32&gt;3.0) * autoScale)), JMath.toInt((newY * (&lt;f32&gt;3.0) * autoScale))), JMath.toInt(((&lt;f32&gt;(FireLayerInfo!.getWidth() * 3)) * autoScale)), JMath.toInt(((&lt;f32&gt;(FireLayerInfo!.getHeight() * 3)) * autoScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, FireRotationCollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.FIRE_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addScoreTEXTTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let ScoreTEXTTextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let ScoreTEXTAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("SCORE:", ScoreTEXTTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.SCORETEXT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ScoreTEXTAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.SCORETEXT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let ScoreTEXTLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), ScoreTEXTTextAnimationSize * (12 - 1), ScoreTEXTTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addScoreNUMTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let ScoreNUMTextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let ScoreNUMAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("00000", ScoreNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.SCORENUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ScoreNUMAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.SCORENUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let ScoreNUMLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), ScoreNUMTextAnimationSize * (12 - 1), ScoreNUMTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addUFOSpriteAnimations(imageCache: ImageCache | null): void {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        if (JThrowable.pending !== null) return;
        let UFOImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.UFO_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (UFOImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("UFOImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("UFOImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let UFOAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 11, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(UFOImageArray, 0), jnp(JArrays.get(UFOImageArray, 0)).getWidth(), jnp(JArrays.get(UFOImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let UFOProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.UFO_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(UFOAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.UFO_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(UFOProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let UFOLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(UFOImageArray, 0)).getHeight(), jnp(JArrays.get(UFOImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.UFO_RECTANGLE_NAME, UFOLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let UFO1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((64 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((64 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, UFO1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.UFO_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addBombSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BombImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.BOMB_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (BombImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("BombImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("BombImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let BombAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 12, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(BombImageArray, 0), jnp(JArrays.get(BombImageArray, 0)).getWidth(), jnp(JArrays.get(BombImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let BombProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BOMB_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BombAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BOMB_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BombProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BombLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(BombImageArray, 0)).getHeight(), jnp(JArrays.get(BombImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BOMB_RECTANGLE_NAME, BombLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Bomb1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((16 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((16 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Bomb1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.BOMB_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addCountTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let CountTextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let CountAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("24", CountTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let CountProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.COUNT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(CountAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.COUNT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(CountProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let CountLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), CountTextAnimationSize * (12 - 1), CountTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.COUNT_RECTANGLE_NAME, CountLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addBombTextNUMTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BombTextNUMTextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let BombTextNUMAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Text", BombTextNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BOMBTEXTNUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BombTextNUMAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BombTextNUMLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), BombTextNUMTextAnimationSize * (12 - 1), BombTextNUMTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addBaseSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BaseImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.BASE_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        if (BaseImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("BaseImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("BaseImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let BaseAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 15, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(BaseImageArray, 0), jnp(JArrays.get(BaseImageArray, 0)).getWidth(), jnp(JArrays.get(BaseImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let BaseProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BASE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BaseAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BASE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BaseProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BaseLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), jnp(JArrays.get(BaseImageArray, 0)).getHeight(), jnp(JArrays.get(BaseImageArray, 0)).getHeight()); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BASE_RECTANGLE_NAME, BaseLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Base1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((5 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((8 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Base1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.BASE_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    isLoadingLevel(level: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (level == jnp(ResourceLoadingLevelFactory.getInstance()).LOAD_GAME!.getLevel()) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return super.isLoadingLevel(level);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    isFeature(): bool {
        if (JThrowable.pending !== null) return false;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return false;
        if (features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_GRAPHICS) &amp;&amp; features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features!.isDefault(jnp(OpenGLFeatureFactory.getInstance()).OPENGL)) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addRectangles(): void {
    }
}

@global export class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 extends LazyImageRotationAnimationFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1";
    }
        

        jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(jarg0: Object | null, jarg1: Object | null, jarg2: Object | null): GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_LazyImageRotationAnimationFactory_3(jarg0, jarg1, jarg2);
            return this;
        }
        

        setInitialScale(scaleProperties: ScaleProperties | null): void {
            if (JThrowable.pending !== null) return;
            let scaleProperties1: ScaleProperties | null = new ScaleProperties().jinit_ScaleProperties_0(); if (JThrowable.pending !== null) return;
            scaleProperties1!.shouldScale = scaleProperties!.shouldScale;
            scaleProperties1!.scaleX = scaleProperties!.scaleX * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleY = scaleProperties!.scaleY * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleWidth = scaleProperties!.scaleWidth * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleHeight = scaleProperties!.scaleHeight * 116 / 100; if (JThrowable.pending !== null) return;
            super.setInitialScale(scaleProperties1); if (JThrowable.pending !== null) return;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.Font
// import org.allbinary.animation.AnimationBehaviorFactory
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.IndexedAnimationBehaviorFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.LazyImageRotationAnimationFactory
// import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
// import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1SpecialAnimationResources
// import org.allbinary.game.resource.ResourceLoadingLevelFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.math.PrimitiveIntUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.media.ScaleProperties
// import org.allbinary.logic.StdUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

@global export class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    stringUtil: StringUtil | null = null;
    pointFactory: PointFactory | null = null;
    specialAnimationResources: GD1SpecialAnimationResources | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;
    animationScale: i32 = 0;
    NaN: i32 = 0;
    angleIncrement: i16 = 0;
    sequenceArray: StaticArray&lt;i32&gt; | null = null;

    jfields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(): void {
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD1SpecialAnimationResources.getInstance();
    this.scale = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    this.animationScale = 1;
    this.NaN = 0;
    this.angleIncrement = 1;
    this.sequenceArray = StaticArray.fromArray&lt;i32&gt;([-1]);
    }
    

    jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0(): GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable());
        this.jfields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init_1(level: i32): void {
        if (JThrowable.pending !== null) return;
        this.init_2(ImageCacheFactory.getInstance(), level); if (JThrowable.pending !== null) return;
    }
    

    init_2(imageCache: ImageCache | null, level: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.isInitialized()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        do {
            let gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = GameTickDisplayInfoSingleton.getInstance(); if (JThrowable.pending !== null) break;
            this.addBackgroundSpriteAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addTitleTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addInstruction1TextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addInstruction2TextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            this.addInstruction1bTextObjectAnimations(imageCache); if (JThrowable.pending !== null) break;
            jnn(new GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable())).init_1(-1); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.init(level); if (JThrowable.pending !== null) return;
    }
    

    addBackgroundSpriteAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let BackgroundImageArray: StaticArray&lt;Image | null&gt; | null = changetype&lt;StaticArray&lt;Image | null&gt; | null&gt;(jnp(imageCache!.getHashtableP()).get(this.specialAnimationResources!.BACKGROUND_IMAGE_ARRAY_NAME)); if (JThrowable.pending !== null) return;
        if (BackgroundImageArray == null) {
            { JThrowable.raise(new JException().jinit_JException_1("BackgroundImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            this.logUtil!.putF("BackgroundImageArray found", this, this.commonStrings!.INIT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let BackgroundAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1().jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(2, 0, new AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(JArrays.get(BackgroundImageArray, 0), jnp(JArrays.get(BackgroundImageArray, 0)).getWidth(), jnp(JArrays.get(BackgroundImageArray, 0)).getHeight(), this.angleIncrement, new IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))]); if (JThrowable.pending !== null) return;
        let BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BackgroundAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let BackgroundLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), 1077, 557); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo); if (JThrowable.pending !== null) return;
        let rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = JArrays.new2&lt;Rectangle | null&gt;(1, 360);
        let hackScale: f32 = this.scale;
        let Background1CollisionMask: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(JMath.toInt(((&lt;f32&gt;0.0) * hackScale)), JMath.toInt(((&lt;f32&gt;0.0) * hackScale))), JMath.toInt(((&lt;f32&gt;((2250 - 0))) * hackScale)), JMath.toInt(((&lt;f32&gt;((1500 - 0))) * hackScale))); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 &lt; 1; index2++) {
            for (let index: i32 = 0; index &lt; 360; index++) {
                JArrays.put(JArrays.get(rectangleArrayOfArrays, index2), index, Background1CollisionMask); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addRectangleArrayOfArrays(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays); if (JThrowable.pending !== null) return;
    }
    

    addTitleTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let TitleTextAnimationSize: i32 = (34 * 3 / 2); if (JThrowable.pending !== null) return;
        let TitleAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Mini Space Invaders", TitleTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        let TitleProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.TITLE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(TitleAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.TITLE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(TitleProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let TitleLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), TitleTextAnimationSize * (12 - 1), TitleTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.TITLE_RECTANGLE_NAME, TitleLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addInstruction1TextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Instruction1TextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let Instruction1AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INSTRUCTION1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction1AnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Instruction1LayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), Instruction1TextAnimationSize * (12 - 1), Instruction1TextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addInstruction2TextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Instruction2TextAnimationSize: i32 = (28 * 3 / 2); if (JThrowable.pending !== null) return;
        let Instruction2AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Touch or press any key to start.", Instruction2TextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INSTRUCTION2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction2AnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Instruction2LayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), Instruction2TextAnimationSize * (12 - 1), Instruction2TextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo); if (JThrowable.pending !== null) return;
    }
    

    addInstruction1bTextObjectAnimations(imageCache: ImageCache | null): void {
        if (JThrowable.pending !== null) return;
        let Instruction1bTextAnimationSize: i32 = (20 * 3 / 2); if (JThrowable.pending !== null) return;
        let Instruction1bAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = StaticArray.fromArray&lt;AnimationInterfaceFactoryInterface | null&gt;([new CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Mobile - Use touch controls", Instruction1bTextAnimationSize, AnimationBehaviorFactory.getInstance())]); if (JThrowable.pending !== null) return;
        let Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = new StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt;(0);
        this.add(this.specialAnimationResources!.INSTRUCTION1B_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction1bAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        this.add(this.specialAnimationResources!.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray)); if (JThrowable.pending !== null) return;
        let Instruction1bLayerInfo: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(0, 0), Instruction1bTextAnimationSize * (12 - 1), Instruction1bTextAnimationSize); if (JThrowable.pending !== null) return;
        this.addRectangle(this.specialAnimationResources!.INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo); if (JThrowable.pending !== null) return;
    }
    

    isLoadingLevel(level: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (level == jnp(ResourceLoadingLevelFactory.getInstance()).LOAD_GAME!.getLevel()) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return super.isLoadingLevel(level);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    isFeature(): bool {
        if (JThrowable.pending !== null) return false;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return false;
        if (features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_GRAPHICS) &amp;&amp; features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features!.isDefault(jnp(OpenGLFeatureFactory.getInstance()).OPENGL)) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addRectangles(): void {
    }
}

@global export class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 extends LazyImageRotationAnimationFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1";
    }
        

        jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(jarg0: Object | null, jarg1: Object | null, jarg2: Object | null): GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_LazyImageRotationAnimationFactory_3(jarg0, jarg1, jarg2);
            return this;
        }
        

        setInitialScale(scaleProperties: ScaleProperties | null): void {
            if (JThrowable.pending !== null) return;
            let scaleProperties1: ScaleProperties | null = new ScaleProperties().jinit_ScaleProperties_0(); if (JThrowable.pending !== null) return;
            scaleProperties1!.shouldScale = scaleProperties!.shouldScale;
            scaleProperties1!.scaleX = scaleProperties!.scaleX * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleY = scaleProperties!.scaleY * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleWidth = scaleProperties!.scaleWidth * 116 / 100; if (JThrowable.pending !== null) return;
            scaleProperties1!.scaleHeight = scaleProperties!.scaleHeight * 116 / 100; if (JThrowable.pending !== null) return;
            super.setInitialScale(scaleProperties1); if (JThrowable.pending !== null) return;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
