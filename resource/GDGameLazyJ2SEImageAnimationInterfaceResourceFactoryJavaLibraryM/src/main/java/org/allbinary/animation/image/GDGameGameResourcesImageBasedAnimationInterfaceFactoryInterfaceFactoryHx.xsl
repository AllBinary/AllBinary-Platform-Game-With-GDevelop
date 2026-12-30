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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@:allow(org.allbinary.animation.image) class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    private final stringUtil : StringUtil;
    private final pointFactory : PointFactory;
    private final specialAnimationResources : GD0SpecialAnimationResources;
    private final scale : Float;
    private final halfScale : Float;
    private final scaleTouchButtons : Float = 1.0;
    private final animationScale : Int = 1;
    public function new() {
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
        this.stringUtil = StringUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.specialAnimationResources = GD0SpecialAnimationResources.getInstance();
        this.scale = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        this.halfScale = (this.scale) / 2.0;
        this.sequenceArray = haxe.ds.Vector.fromArrayCopy(([-1] : Array&lt;Int&gt;));
    }

    // throws Exception
    public override function init(level : Int) : Void {
        this.init_ImageCache_int(ImageCacheFactory.getInstance(), level);
    }

    // throws Exception
    public function init_ImageCache_int(imageCache : ImageCache, level : Int) : Void {
        if (this.isInitialized()) {
            return;
        }
        try {
            final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            this.addInvader1SpriteAnimations(imageCache);
            this.addInvader2SpriteAnimations(imageCache);
            this.addInvader3SpriteAnimations(imageCache);
            this.addShipSpriteAnimations(imageCache);
            this.addBackgroundSpriteAnimations(imageCache);
            this.addBulletSpriteAnimations(imageCache);
            this.addLeftSpriteAnimations(imageCache);
            this.addRightSpriteAnimations(imageCache);
            this.addFireSpriteAnimations(imageCache);
            this.addScoreTEXTTextObjectAnimations(imageCache);
            this.addScoreNUMTextObjectAnimations(imageCache);
            this.addUFOSpriteAnimations(imageCache);
            this.addBombSpriteAnimations(imageCache);
            this.addCountTextObjectAnimations(imageCache);
            this.addBombTextNUMTextObjectAnimations(imageCache);
            this.addBaseSpriteAnimations(imageCache);
            new GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    public final NaN : Int = 0;
    @:jshort private final angleIncrement : Int = 1;
    private final sequenceArray : haxe.ds.Vector&lt;Int&gt;;
    // throws Exception
    private function addInvader1SpriteAnimations(imageCache : ImageCache) : Void {
        final Invader1ImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.INVADER1_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (Invader1ImageArray == null) {
            throw new jre.lang.JavaException("Invader1ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("Invader1ImageArray found", this, this.commonStrings.INIT);
        }
        final Invader1AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 0, new AllBinaryJ2SEImageRotationAnimationFactory(Invader1ImageArray[0], Invader1ImageArray[0].getWidth(), Invader1ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(-1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final Invader1ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INVADER1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader1AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Invader1LayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Invader1ImageArray[0].getHeight(), Invader1ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.INVADER1_RECTANGLE_NAME, Invader1LayerInfo);
    }

    // throws Exception
    private function addInvader2SpriteAnimations(imageCache : ImageCache) : Void {
        final Invader2ImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.INVADER2_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (Invader2ImageArray == null) {
            throw new jre.lang.JavaException("Invader2ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("Invader2ImageArray found", this, this.commonStrings.INIT);
        }
        final Invader2AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 1, new AllBinaryJ2SEImageRotationAnimationFactory(Invader2ImageArray[0], Invader2ImageArray[0].getWidth(), Invader2ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final Invader2ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INVADER2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader2AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Invader2LayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Invader2ImageArray[0].getHeight(), Invader2ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.INVADER2_RECTANGLE_NAME, Invader2LayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Invader21CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((48 - 0) * hackScale)), jre.lang.JavaMath.d2i(((48 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Invader21CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addInvader3SpriteAnimations(imageCache : ImageCache) : Void {
        final Invader3ImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.INVADER3_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (Invader3ImageArray == null) {
            throw new jre.lang.JavaException("Invader3ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("Invader3ImageArray found", this, this.commonStrings.INIT);
        }
        final Invader3AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 2, new AllBinaryJ2SEImageRotationAnimationFactory(Invader3ImageArray[0], Invader3ImageArray[0].getWidth(), Invader3ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        final Invader3ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INVADER3_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader3AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Invader3LayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Invader3ImageArray[0].getHeight(), Invader3ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.INVADER3_RECTANGLE_NAME, Invader3LayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Invader31CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((48 - 0) * hackScale)), jre.lang.JavaMath.d2i(((48 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Invader31CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addShipSpriteAnimations(imageCache : ImageCache) : Void {
        final ShipImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.SHIP_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (ShipImageArray == null) {
            throw new jre.lang.JavaException("ShipImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("ShipImageArray found", this, this.commonStrings.INIT);
        }
        final ShipAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 3, new AllBinaryJ2SEImageRotationAnimationFactory(ShipImageArray[0], ShipImageArray[0].getWidth(), ShipImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final ShipProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.SHIP_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ShipAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ShipProceduralAnimationInterfaceFactoryInterfaceArray));
        final ShipLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), ShipImageArray[0].getWidth(), ShipImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.SHIP_RECTANGLE_NAME, ShipLayerInfo);
    }

    // throws Exception
    private function addBackgroundSpriteAnimations(imageCache : ImageCache) : Void {
        final BackgroundImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (BackgroundImageArray == null) {
            throw new jre.lang.JavaException("BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("BackgroundImageArray found", this, this.commonStrings.INIT);
        }
        final BackgroundAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new GD0GGRIBAIFIF_Anon_addBackground_01ygdmp(1, 4, new AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].getWidth(), BackgroundImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        final BackgroundLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), 1000, 600);
        this.addRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final autoScale : Float = 1.0;
        final newX : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(BackgroundLayerInfo.getWidth()) *1.44 - BackgroundLayerInfo.getWidth()), 2);
        final newY : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(BackgroundLayerInfo.getHeight()) *1.44 - BackgroundLayerInfo.getHeight()), 2);
        final BackgroundRotationCollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((newX * 3.0 * autoScale)), jre.lang.JavaMath.d2i((newY * 3.0 * autoScale))), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(BackgroundLayerInfo.getWidth() * 3) *autoScale)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(BackgroundLayerInfo.getHeight() * 3) *autoScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = BackgroundRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addBulletSpriteAnimations(imageCache : ImageCache) : Void {
        final BulletImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.BULLET_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (BulletImageArray == null) {
            throw new jre.lang.JavaException("BulletImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("BulletImageArray found", this, this.commonStrings.INIT);
        }
        final BulletAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 5, new AllBinaryJ2SEImageRotationAnimationFactory(BulletImageArray[0], BulletImageArray[0].getWidth(), BulletImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BulletProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BULLET_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BulletAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BulletProceduralAnimationInterfaceFactoryInterfaceArray));
        final BulletLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), BulletImageArray[0].getHeight(), BulletImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.BULLET_RECTANGLE_NAME, BulletLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Bullet1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((8 - 0) * hackScale)), jre.lang.JavaMath.d2i(((8 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Bullet1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.BULLET_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addLeftSpriteAnimations(imageCache : ImageCache) : Void {
        final LeftImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.LEFT_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (LeftImageArray == null) {
            throw new jre.lang.JavaException("LeftImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("LeftImageArray found", this, this.commonStrings.INIT);
        }
        final LeftAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 6, new AllBinaryJ2SEImageRotationAnimationFactory(LeftImageArray[0], LeftImageArray[0].getWidth(), LeftImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final LeftProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.LEFT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(LeftAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(LeftProceduralAnimationInterfaceFactoryInterfaceArray));
        final LeftLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.LEFT_RECTANGLE_NAME, LeftLayerInfo);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final autoScale : Float = 1.0;
        final newX : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(LeftLayerInfo.getWidth()) *1.44 - LeftLayerInfo.getWidth()), 2);
        final newY : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(LeftLayerInfo.getHeight()) *1.44 - LeftLayerInfo.getHeight()), 2);
        final LeftRotationCollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((newX * 3.0 * autoScale)), jre.lang.JavaMath.d2i((newY * 3.0 * autoScale))), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(LeftLayerInfo.getWidth() * 3) *autoScale)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(LeftLayerInfo.getHeight() * 3) *autoScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = LeftRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.LEFT_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addRightSpriteAnimations(imageCache : ImageCache) : Void {
        final RightImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.RIGHT_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (RightImageArray == null) {
            throw new jre.lang.JavaException("RightImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("RightImageArray found", this, this.commonStrings.INIT);
        }
        final RightAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 7, new AllBinaryJ2SEImageRotationAnimationFactory(RightImageArray[0], RightImageArray[0].getWidth(), RightImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final RightProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.RIGHT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(RightAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(RightProceduralAnimationInterfaceFactoryInterfaceArray));
        final RightLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.RIGHT_RECTANGLE_NAME, RightLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Right1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((512 - 0) * hackScale)), jre.lang.JavaMath.d2i(((512 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Right1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addFireSpriteAnimations(imageCache : ImageCache) : Void {
        final FireImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.FIRE_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (FireImageArray == null) {
            throw new jre.lang.JavaException("FireImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("FireImageArray found", this, this.commonStrings.INIT);
        }
        final FireAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 8, new AllBinaryJ2SEImageRotationAnimationFactory(FireImageArray[0], FireImageArray[0].getWidth(), FireImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final FireProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.FIRE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(FireAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(FireProceduralAnimationInterfaceFactoryInterfaceArray));
        final FireLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.FIRE_RECTANGLE_NAME, FireLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final autoScale : Float = 1.0;
        final newX : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(FireLayerInfo.getWidth()) *1.44 - FireLayerInfo.getWidth()), 2);
        final newY : Float = jre.lang.JavaNumber.divide((jre.lang.JavaNumber.toFloat(FireLayerInfo.getHeight()) *1.44 - FireLayerInfo.getHeight()), 2);
        final FireRotationCollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((newX * 3.0 * autoScale)), jre.lang.JavaMath.d2i((newY * 3.0 * autoScale))), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(FireLayerInfo.getWidth() * 3) *autoScale)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(FireLayerInfo.getHeight() * 3) *autoScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = FireRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.FIRE_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addScoreTEXTTextObjectAnimations(imageCache : ImageCache) : Void {
        final ScoreTEXTTextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final ScoreTEXTAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("SCORE:", ScoreTEXTTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ScoreTEXTAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray));
        final ScoreTEXTLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), ScoreTEXTTextAnimationSize * (12 - 1), ScoreTEXTTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo);
    }

    // throws Exception
    private function addScoreNUMTextObjectAnimations(imageCache : ImageCache) : Void {
        final ScoreNUMTextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final ScoreNUMAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("00000", ScoreNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.SCORENUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ScoreNUMAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        final ScoreNUMLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), ScoreNUMTextAnimationSize * (12 - 1), ScoreNUMTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo);
    }

    // throws Exception
    private function addUFOSpriteAnimations(imageCache : ImageCache) : Void {
        final UFOImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.UFO_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (UFOImageArray == null) {
            throw new jre.lang.JavaException("UFOImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("UFOImageArray found", this, this.commonStrings.INIT);
        }
        final UFOAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 11, new AllBinaryJ2SEImageRotationAnimationFactory(UFOImageArray[0], UFOImageArray[0].getWidth(), UFOImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final UFOProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.UFO_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(UFOAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(UFOProceduralAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        final UFOLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), UFOImageArray[0].getHeight(), UFOImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.UFO_RECTANGLE_NAME, UFOLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final UFO1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((64 - 0) * hackScale)), jre.lang.JavaMath.d2i(((64 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.UFO_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addBombSpriteAnimations(imageCache : ImageCache) : Void {
        final BombImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.BOMB_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (BombImageArray == null) {
            throw new jre.lang.JavaException("BombImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("BombImageArray found", this, this.commonStrings.INIT);
        }
        final BombAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 12, new AllBinaryJ2SEImageRotationAnimationFactory(BombImageArray[0], BombImageArray[0].getWidth(), BombImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BombProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BOMB_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BombAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BombProceduralAnimationInterfaceFactoryInterfaceArray));
        final BombLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), BombImageArray[0].getHeight(), BombImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.BOMB_RECTANGLE_NAME, BombLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Bomb1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((16 - 0) * hackScale)), jre.lang.JavaMath.d2i(((16 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Bomb1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.BOMB_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addCountTextObjectAnimations(imageCache : ImageCache) : Void {
        final CountTextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final CountAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("24", CountTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final CountProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.COUNT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(CountAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(CountProceduralAnimationInterfaceFactoryInterfaceArray));
        final CountLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), CountTextAnimationSize * (12 - 1), CountTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.COUNT_RECTANGLE_NAME, CountLayerInfo);
    }

    // throws Exception
    private function addBombTextNUMTextObjectAnimations(imageCache : ImageCache) : Void {
        final BombTextNUMTextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final BombTextNUMAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("Text", BombTextNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BombTextNUMAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        final BombTextNUMLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), BombTextNUMTextAnimationSize * (12 - 1), BombTextNUMTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo);
    }

    // throws Exception
    private function addBaseSpriteAnimations(imageCache : ImageCache) : Void {
        final BaseImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.BASE_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (BaseImageArray == null) {
            throw new jre.lang.JavaException("BaseImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("BaseImageArray found", this, this.commonStrings.INIT);
        }
        final BaseAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new LazyImageRotationAnimationFactory(1, 15, new AllBinaryJ2SEImageRotationAnimationFactory(BaseImageArray[0], BaseImageArray[0].getWidth(), BaseImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BaseProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BASE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BaseAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BaseProceduralAnimationInterfaceFactoryInterfaceArray));
        final BaseLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), BaseImageArray[0].getHeight(), BaseImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.BASE_RECTANGLE_NAME, BaseLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Base1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((5 - 0) * hackScale)), jre.lang.JavaMath.d2i(((8 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Base1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.BASE_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    public override function isLoadingLevel(level : Int) : Bool {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public override function isFeature() : Bool {
        var features : Features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    private function addRectangles() : Void {
    }

}
// GD_MODULE GD0GGRIBAIFIF_Anon_addBackground_01ygdmp
/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@:allow(org.allbinary.animation.image) class GD0GGRIBAIFIF_Anon_addBackground_01ygdmp extends LazyImageRotationAnimationFactory {
    public function new(jarg0 : Any, jarg1 : Any, jarg2 : Any) {
        super(jarg0, jarg1, jarg2);
    }

    public override function setInitialScale(scaleProperties : ScaleProperties) : Void {
        final scaleProperties1 : ScaleProperties = new ScaleProperties();
        scaleProperties1.shouldScale = scaleProperties.shouldScale;
        scaleProperties1.scaleX = jre.lang.JavaNumber.divide(scaleProperties.scaleX * 116, 100);
        scaleProperties1.scaleY = jre.lang.JavaNumber.divide(scaleProperties.scaleY * 116, 100);
        scaleProperties1.scaleWidth = jre.lang.JavaNumber.divide(scaleProperties.scaleWidth * 116, 100);
        scaleProperties1.scaleHeight = jre.lang.JavaNumber.divide(scaleProperties.scaleHeight * 116, 100);
        super.setInitialScale(scaleProperties1);
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1SpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@:allow(org.allbinary.animation.image) class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    private final stringUtil : StringUtil;
    private final pointFactory : PointFactory;
    private final specialAnimationResources : GD1SpecialAnimationResources;
    private final scale : Float;
    private final halfScale : Float;
    private final scaleTouchButtons : Float;
    private final animationScale : Int = 1;
    public function new() {
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
        this.stringUtil = StringUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.specialAnimationResources = GD1SpecialAnimationResources.getInstance();
        this.scale = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        this.sequenceArray = haxe.ds.Vector.fromArrayCopy(([-1] : Array&lt;Int&gt;));
    }

    // throws Exception
    public override function init(level : Int) : Void {
        this.init_ImageCache_int(ImageCacheFactory.getInstance(), level);
    }

    // throws Exception
    public function init_ImageCache_int(imageCache : ImageCache, level : Int) : Void {
        if (this.isInitialized()) {
            return;
        }
        try {
            final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            this.addBackgroundSpriteAnimations(imageCache);
            this.addTitleTextObjectAnimations(imageCache);
            this.addInstruction1TextObjectAnimations(imageCache);
            this.addInstruction2TextObjectAnimations(imageCache);
            this.addInstruction1bTextObjectAnimations(imageCache);
            new GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    public final NaN : Int = 0;
    @:jshort private final angleIncrement : Int = 1;
    private final sequenceArray : haxe.ds.Vector&lt;Int&gt;;
    // throws Exception
    private function addBackgroundSpriteAnimations(imageCache : ImageCache) : Void {
        final BackgroundImageArray : haxe.ds.Vector&lt;Image&gt; = (cast imageCache.getHashtableP().get(this.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME) : haxe.ds.Vector&lt;Image&gt;);
        if (BackgroundImageArray == null) {
            throw new jre.lang.JavaException("BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF("BackgroundImageArray found", this, this.commonStrings.INIT);
        }
        final BackgroundAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new GD1GGRIBAIFIF_Anon_addBackground_0x7wucu(2, 0, new AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].getWidth(), BackgroundImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        final BackgroundLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), 1077, 557);
        this.addRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
        final rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...360) null])]);
        final hackScale : Float = this.scale;
        final Background1CollisionMask : Rectangle = new Rectangle(this.pointFactory.createXY(jre.lang.JavaMath.d2i((0.0 * hackScale)), jre.lang.JavaMath.d2i((0.0 * hackScale))), jre.lang.JavaMath.d2i(((2250 - 0) * hackScale)), jre.lang.JavaMath.d2i(((1500 - 0) * hackScale)));
        for (index2 in 0...1) {
            for (index in 0...360) {
                rectangleArrayOfArrays[index2][index] = Background1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    // throws Exception
    private function addTitleTextObjectAnimations(imageCache : ImageCache) : Void {
        final TitleTextAnimationSize : Int = (Std.int(34 * 3 / 2));
        final TitleAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("Mini Space Invaders", TitleTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final TitleProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.TITLE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(TitleAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(TitleProceduralAnimationInterfaceFactoryInterfaceArray));
        final TitleLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), TitleTextAnimationSize * (12 - 1), TitleTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.TITLE_RECTANGLE_NAME, TitleLayerInfo);
    }

    // throws Exception
    private function addInstruction1TextObjectAnimations(imageCache : ImageCache) : Void {
        final Instruction1TextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final Instruction1AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction1AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Instruction1LayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Instruction1TextAnimationSize * (12 - 1), Instruction1TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo);
    }

    // throws Exception
    private function addInstruction2TextObjectAnimations(imageCache : ImageCache) : Void {
        final Instruction2TextAnimationSize : Int = (Std.int(28 * 3 / 2));
        final Instruction2AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("Touch or press any key to start.", Instruction2TextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        final Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction2AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Instruction2LayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Instruction2TextAnimationSize * (12 - 1), Instruction2TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo);
    }

    // throws Exception
    private function addInstruction1bTextObjectAnimations(imageCache : ImageCache) : Void {
        final Instruction1bTextAnimationSize : Int = (Std.int(20 * 3 / 2));
        final Instruction1bAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy(([new CustomTextAnimationFactory("Mobile - Use touch controls", Instruction1bTextAnimationSize, AnimationBehaviorFactory.getInstance())] : Array&lt;AnimationInterfaceFactoryInterface&gt;));
        final Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.add(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction1bAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray));
        final Instruction1bLayerInfo : Rectangle = new Rectangle(this.pointFactory.createXY(0, 0), Instruction1bTextAnimationSize * (12 - 1), Instruction1bTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo);
    }

    public override function isLoadingLevel(level : Int) : Bool {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public override function isFeature() : Bool {
        var features : Features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    private function addRectangles() : Void {
    }

}
// GD_MODULE GD1GGRIBAIFIF_Anon_addBackground_0x7wucu
/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1SpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@:allow(org.allbinary.animation.image) class GD1GGRIBAIFIF_Anon_addBackground_0x7wucu extends LazyImageRotationAnimationFactory {
    public function new(jarg0 : Any, jarg1 : Any, jarg2 : Any) {
        super(jarg0, jarg1, jarg2);
    }

    public override function setInitialScale(scaleProperties : ScaleProperties) : Void {
        final scaleProperties1 : ScaleProperties = new ScaleProperties();
        scaleProperties1.shouldScale = scaleProperties.shouldScale;
        scaleProperties1.scaleX = jre.lang.JavaNumber.divide(scaleProperties.scaleX * 116, 100);
        scaleProperties1.scaleY = jre.lang.JavaNumber.divide(scaleProperties.scaleY * 116, 100);
        scaleProperties1.scaleWidth = jre.lang.JavaNumber.divide(scaleProperties.scaleWidth * 116, 100);
        scaleProperties1.scaleHeight = jre.lang.JavaNumber.divide(scaleProperties.scaleHeight * 116, 100);
        super.setInitialScale(scaleProperties1);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
