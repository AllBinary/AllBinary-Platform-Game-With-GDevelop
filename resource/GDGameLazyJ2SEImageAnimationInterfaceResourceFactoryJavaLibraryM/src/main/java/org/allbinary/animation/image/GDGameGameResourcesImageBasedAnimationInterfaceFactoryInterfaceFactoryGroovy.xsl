<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM,Below:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory;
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

@groovy.transform.CompileStatic
public class GD0GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory {
    private final StringUtil stringUtil = StringUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GD0SpecialAnimationResources specialAnimationResources = GD0SpecialAnimationResources.getInstance();

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

    private final int animationScale = 1;

    public GD0GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory() {
        super('Game Image Animations', StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }

    public void init(int level) throws Exception {
        this.init(ImageCacheFactory.getInstance(), level);
    }

    protected void init(ImageCache imageCache, int level) throws Exception {
        if (this.isInitialized()) {
            return;
        }
        //  ProgressCanvasFactory.getInstance();
        try {
            final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = UFO as Sprite - //With tags  - //With variables  - //With effects 
            this.addUFOSpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>SpriteAnimations(imageCache);
            //objectsAssign - j2seAnimationFactoryCalls - END
            new GD0GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    //objectsAssign - j2seAnimationFactory - START
    @groovy.transform.PackageScope final int NaN = 0;

    private final short angleIncrement = ((short) (1));

    private final int[] sequenceArray = new int[] {-1};

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@INVADER1_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 0, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(-1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INVADER1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INVADER1_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@INVADER1_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@INVADER2_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 1, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INVADER2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INVADER2_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@INVADER2_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((48 - 0) * hackScale)))), ((int) (((float) ((48 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@INVADER2_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@INVADER3_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 2, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INVADER3_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INVADER3_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@INVADER3_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((48 - 0) * hackScale)))), ((int) (((float) ((48 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@INVADER3_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@SHIP_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 3, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@SHIP_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@SHIP_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@SHIP_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@BACKGROUND_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 4, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true)) {
                //Temp Hack for background
                public void setInitialScale(final ScaleProperties scaleProperties) {
                    final ScaleProperties scaleProperties1 = new ScaleProperties();
                    scaleProperties1.@shouldScale = scaleProperties.@shouldScale;
                    scaleProperties1.@scaleX = (float) (scaleProperties.@scaleX * 116 / 100.0f);
                    scaleProperties1.@scaleY = (float) (scaleProperties.@scaleY * 116 / 100.0f);
                    scaleProperties1.@scaleWidth = Math.divideExact(scaleProperties.@scaleWidth * 116, 100);
                    scaleProperties1.@scaleHeight = Math.divideExact(scaleProperties.@scaleHeight * 116, 100);
                    //scaleProperties1.scaleHeight = scaleProperties.scaleHeight * 58 / 100;
                    super.setInitialScale(scaleProperties1);
                }

            }};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BACKGROUND_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), 1000, 600);
        this.addRectangle(this.specialAnimationResources.@BACKGROUND_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //Auto generated CollisionMask for RotationAnimations
        final float autoScale = 1.0f;
        //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> autoScale: " + autoScale, this, this.commonStrings.INIT);
        final float newX = (float) ((</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getWidth() * 1.44f - </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getWidth()) / 2.0f);
        final float newY = (float) ((</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getHeight() * 1.44f - </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getHeight()) / 2.0f);
        final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RotationCollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (((float) (newX * 3)) * autoScale)))), ((int) (((float) (((float) (newY * 3)) * autoScale))))), ((int) (</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getWidth() * 3 * autoScale)), ((int) (</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo.getHeight() * 3 * autoScale)));
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@BULLET_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 5, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BULLET_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BULLET_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@BULLET_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((8 - 0) * hackScale)))), ((int) (((float) ((8 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@BULLET_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@LEFT_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 6, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@LEFT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@LEFT_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.@LEFT_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //Auto generated CollisionMask for RotationAnimations
        final float autoScale = 1.0f;
        //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> autoScale: " + autoScale, this, this.commonStrings.INIT);
        final float newX = (float) ((</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getWidth() * 1.44f - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getWidth()) / 2.0f);
        final float newY = (float) ((</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getHeight() * 1.44f - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getHeight()) / 2.0f);
        final Rectangle </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RotationCollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (((float) (newX * 3)) * autoScale)))), ((int) (((float) (((float) (newY * 3)) * autoScale))))), ((int) (</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getWidth() * 3 * autoScale)), ((int) (</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo.getHeight() * 3 * autoScale)));
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@LEFT_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@RIGHT_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 7, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@RIGHT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@RIGHT_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.@RIGHT_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((512 - 0) * hackScale)))), ((int) (((float) ((512 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@RIGHT_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@FIRE_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 8, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@FIRE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@FIRE_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), 128, 128);
        this.addRectangle(this.specialAnimationResources.@FIRE_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //Auto generated CollisionMask for RotationAnimations
        final float autoScale = 1.0f;
        //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> autoScale: " + autoScale, this, this.commonStrings.INIT);
        final float newX = (float) ((</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getWidth() * 1.44f - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getWidth()) / 2.0f);
        final float newY = (float) ((</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getHeight() * 1.44f - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getHeight()) / 2.0f);
        final Rectangle </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RotationCollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (((float) (newX * 3)) * autoScale)))), ((int) (((float) (((float) (newY * 3)) * autoScale))))), ((int) (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getWidth() * 3 * autoScale)), ((int) (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo.getHeight() * 3 * autoScale)));
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@FIRE_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('SCORE:', </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@SCORETEXT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@SCORETEXT_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@SCORETEXT_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('00000', </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@SCORENUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@SCORENUM_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@SCORENUM_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo);
    }

    //Object name = UFO as Sprite - //With tags  - //With variables  - //With effects 
    private void addUFOSpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] UFOImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@UFO_IMAGE_ARRAY_NAME));
        if (UFOImageArray == null) {
            throw new Exception('UFOImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('UFOImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] UFOAnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 11, new AllBinaryJ2SEImageRotationAnimationFactory(UFOImageArray[0], UFOImageArray[0].getWidth(), UFOImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] UFOProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@UFO_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(UFOAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@UFO_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(UFOProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle UFOLayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), UFOImageArray[0].getHeight(), UFOImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@UFO_RECTANGLE_NAME, UFOLayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle UFO1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((64 - 0) * hackScale)))), ((int) (((float) ((64 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + UFO1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@UFO_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@BOMB_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 12, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BOMB_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BOMB_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@BOMB_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((16 - 0) * hackScale)))), ((int) (((float) ((16 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@BOMB_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('24', </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@COUNT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@COUNT_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@COUNT_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('Text', </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BOMBTEXTNUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@BOMBTEXTNUM_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@BASE_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(1, 15, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BASE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BASE_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getHeight());
        this.addRectangle(this.specialAnimationResources.@BASE_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((5 - 0) * hackScale)))), ((int) (((float) ((8 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@BASE_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //objectsAssign - j2seAnimationFactory - END
    public boolean isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().@LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public boolean isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().@OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    private void addRectangles() throws Exception {
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b,
/* Generated Code Do Not Modify */
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory;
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

@groovy.transform.CompileStatic
public class GD1GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory {
    private final StringUtil stringUtil = StringUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GD1SpecialAnimationResources specialAnimationResources = GD1SpecialAnimationResources.getInstance();

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

    private final int animationScale = 1;

    public GD1GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory() {
        super('Game Image Animations', StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }

    public void init(int level) throws Exception {
        this.init(ImageCacheFactory.getInstance(), level);
    }

    protected void init(ImageCache imageCache, int level) throws Exception {
        if (this.isInitialized()) {
            return;
        }
        //  ProgressCanvasFactory.getInstance();
        try {
            final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>SpriteAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextObjectAnimations(imageCache);
            //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
            this.add</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextObjectAnimations(imageCache);
            //objectsAssign - j2seAnimationFactoryCalls - END
            new GD1GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    //objectsAssign - j2seAnimationFactory - START
    @groovy.transform.PackageScope final int NaN = 0;

    private final short angleIncrement = ((short) (1));

    private final int[] sequenceArray = new int[] {-1};

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>SpriteAnimations(final ImageCache imageCache) throws Exception {
        //Animation Total: 1
        final Image[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray = ((Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.@BACKGROUND_IMAGE_ARRAY_NAME));
        if (</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray == null) {
            throw new Exception('</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)');
        } else {
            this.@logUtil.putF('</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray found', this, this.@commonStrings.INIT);
        }
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new LazyImageRotationAnimationFactory(2, 0, new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true)) {
                //Temp Hack for background
                public void setInitialScale(final ScaleProperties scaleProperties) {
                    final ScaleProperties scaleProperties1 = new ScaleProperties();
                    scaleProperties1.@shouldScale = scaleProperties.@shouldScale;
                    scaleProperties1.@scaleX = (float) (scaleProperties.@scaleX * 116 / 100.0f);
                    scaleProperties1.@scaleY = (float) (scaleProperties.@scaleY * 116 / 100.0f);
                    scaleProperties1.@scaleWidth = Math.divideExact(scaleProperties.@scaleWidth * 116, 100);
                    scaleProperties1.@scaleHeight = Math.divideExact(scaleProperties.@scaleHeight * 116, 100);
                    //scaleProperties1.scaleHeight = scaleProperties.scaleHeight * 58 / 100;
                    super.setInitialScale(scaleProperties1);
                }

            }};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@BACKGROUND_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), 1077, 557);
        this.addRectangle(this.specialAnimationResources.@BACKGROUND_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo);
        //Not (Attack or Projectile) or Name Empty or Player
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[1][360];
        //non Player
        final float hackScale = this.scale;
        final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>1CollisionMask = new Rectangle(this.pointFactory.createXY(((int) (((float) (0 * hackScale)))), ((int) (((float) (0 * hackScale))))), ((int) (((float) ((2250 - 0) * hackScale)))), ((int) (((float) ((1500 - 0) * hackScale)))));
        //                this.logUtil.putF("Rectangle: " + </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>1CollisionMask, this, this.commonStrings.PROCESS);
        for (int index2 = 0; index2 &lt; 1; index2++) {
            for (int index = 0; index &lt; 360; index++) {
                rectangleArrayOfArrays[index2][index] = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextAnimationSize = (Math.divideExact(34 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('Mini Space Invaders', </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@TITLE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@TITLE_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@TITLE_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('Desktop - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> to move base, Ctrl or Space to </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>. ', </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INSTRUCTION1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@INSTRUCTION1_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextAnimationSize = (Math.divideExact(28 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('Touch or press any key to start.', </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INSTRUCTION2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>TextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@INSTRUCTION2_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo);
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
    private void add</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextObjectAnimations(final ImageCache imageCache) throws Exception {
        final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextAnimationSize = (Math.divideExact(20 * 3, 2));
        final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {new CustomTextAnimationFactory('Mobile - Use touch controls', </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextAnimationSize, AnimationBehaviorFactory.getInstance())};
        final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
        this.add(this.specialAnimationResources.@INSTRUCTION1B_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray));
        this.add(this.specialAnimationResources.@INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bProceduralAnimationInterfaceFactoryInterfaceArray));
        final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo = new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bTextAnimationSize);
        this.addRectangle(this.specialAnimationResources.@INSTRUCTION1B_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo);
    }

    //objectsAssign - j2seAnimationFactory - END
    public boolean isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().@LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public boolean isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().@OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    private void addRectangles() throws Exception {
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
