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
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDCustomGameLayerFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory;
import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory;
import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory;
import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.ScaleProperties;
import org.allbinary.game.layer.GDRotationBehaviorFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.layer.NullGDGameLayerFactory;
import org.allbinary.logic.NullUtil;

//LayoutGDResources name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationGDResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationGDResources getInstanceOrCreate() throws Exception {
        if (GD0SpecialAnimationGDResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationGDResources.instance = new GD0SpecialAnimationGDResources();
        }
        return ((GD0SpecialAnimationGDResources) GD0SpecialAnimationGDResources.instance);
    }

    public static GD0SpecialAnimationGDResources getInstance() {
        return ((GD0SpecialAnimationGDResources) GD0SpecialAnimationGDResources.instance);
    }

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0SpecialAnimationResources specialAnimationResources = GD0SpecialAnimationResources.getInstance();

    private final GD0GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory animationInterfaceFactoryInterfaceFactory = new GD0GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory();

    //objectsGroups - START
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerFactoryList = new BasicArrayListD();

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] UFOAnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] UFOProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle UFOLayerInfo;

    public final Rectangle[][] UFORectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleArrayOfArrays;

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = UFO as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory UFOGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    private GD0SpecialAnimationGDResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
        final float scale = GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().@scale);
        this.animationInterfaceFactoryInterfaceFactory.init(0);
        int colorAsInt = 0;
        BasicColor basicColor;
        int size = 0;
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite1 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER1_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite1 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER1_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INVADER1_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INVADER1_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite2 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER2_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite2 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER2_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INVADER2_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INVADER2_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite3 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER3_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite3 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INVADER3_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INVADER3_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INVADER3_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface, this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite4 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SHIP_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite4 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SHIP_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@SHIP_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@SHIP_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite5 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite5 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BACKGROUND_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BACKGROUND_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite6 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BULLET_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite6 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BULLET_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BULLET_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BULLET_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>BehaviorList = new BasicArrayListD();
        //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite7 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@LEFT_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite7 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@LEFT_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@LEFT_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@LEFT_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite8 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@RIGHT_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite8 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@RIGHT_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@RIGHT_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@RIGHT_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite9 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@FIRE_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite9 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@FIRE_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@FIRE_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@FIRE_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite10 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SCORETEXT_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite10 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SCORETEXT_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@SCORETEXT_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@SCORETEXT_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite11 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SCORENUM_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite11 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@SCORENUM_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@SCORENUM_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@SCORENUM_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite12 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@UFO_ANIMATION_NAME));
        this.@UFOAnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite12 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@UFO_PROCEDURAL_ANIMATION_NAME)));
        this.@UFOProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@UFOLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@UFO_RECTANGLE_NAME);
        this.@UFORectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@UFO_ANIMATION_NAME);
        final BasicArrayList UFOBehaviorList = new BasicArrayListD();
        //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside
        this.@UFOGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@UFOGDGameLayerList, this.globals.@UFOGDGameLayerDestroyedList, new Group[] {this.globals.@UFOGroupInterface}, UFOBehaviorList, this.UFOAnimationInterfaceFactoryInterfaceArray, this.UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.UFOLayerInfo, this.UFORectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite13 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BOMB_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite13 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BOMB_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BOMB_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BOMB_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite14 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@COUNT_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite14 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@COUNT_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@COUNT_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@COUNT_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite15 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BOMBTEXTNUM_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite15 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BOMBTEXTNUM_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BOMBTEXTNUM_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMBehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGroupInterface}, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMBehaviorList, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMLayerInfo, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite16 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BASE_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite16 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BASE_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BASE_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BASE_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //objectsGroups - START
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerFactory);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerFactory);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerFactory);
        //objectsGroups - END
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDCustomGameLayerFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory;
import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory;
import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory;
import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.ScaleProperties;
import org.allbinary.game.layer.GDRotationBehaviorFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.layer.NullGDGameLayerFactory;
import org.allbinary.logic.NullUtil;

//LayoutGDResources name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationGDResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationGDResources getInstanceOrCreate() throws Exception {
        if (GD1SpecialAnimationGDResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationGDResources.instance = new GD1SpecialAnimationGDResources();
        }
        return ((GD1SpecialAnimationGDResources) GD1SpecialAnimationGDResources.instance);
    }

    public static GD1SpecialAnimationGDResources getInstance() {
        return ((GD1SpecialAnimationGDResources) GD1SpecialAnimationGDResources.instance);
    }

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1SpecialAnimationResources specialAnimationResources = GD1SpecialAnimationResources.getInstance();

    private final GD1GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory animationInterfaceFactoryInterfaceFactory = new GD1GameGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory();

    //Animation Total: 1
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
    public final AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray;

    public final BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bProceduralAnimationInterfaceFactoryInterfaceArray;

    public final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo;

    public final Rectangle[][] </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleArrayOfArrays;

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
    public GDGameLayerFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

    private GD1SpecialAnimationGDResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
        final float scale = GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().@scale);
        this.animationInterfaceFactoryInterfaceFactory.init(1);
        int colorAsInt = 0;
        BasicColor basicColor;
        int size = 0;
        //Animation Total: 1
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite1 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite1 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@BACKGROUND_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@BACKGROUND_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@BACKGROUND_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BehaviorList = new BasicArrayListD();
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite2 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@TITLE_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite2 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@TITLE_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@TITLE_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@TITLE_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 178, 0, 0);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite3 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION1_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite3 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INSTRUCTION1_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INSTRUCTION1_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 250, 251, 133);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite4 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION2_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite4 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INSTRUCTION2_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INSTRUCTION2_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>BehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 145, 218, 76);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //Animation Total: 0
        final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite5 = ((AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION1B_ANIMATION_NAME));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray());
        final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite5 = (((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.@INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bProceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray());
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.@INSTRUCTION1B_RECTANGLE_NAME);
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.@INSTRUCTION1B_ANIMATION_NAME);
        final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bBehaviorList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 250, 251, 133);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        //TextObject::Text - set the layer size from the initial text
        final CustomTextAnimationFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCustomTextAnimationFactory = ((CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray[0]);
        </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCustomTextAnimationFactory.@basicColor = basicColor;
        this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo.setWidth(((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCustomTextAnimationFactory.getWidth() / scale)));
        this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo.setHeight(((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCustomTextAnimationFactory.getHeight())));
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList, this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerDestroyedList, new Group[] {this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGroupInterface}, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bBehaviorList, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bLayerInfo, this.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleArrayOfArrays, GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory.getInstance()) {
                private final PointFactory pointFactory = PointFactory.getInstance();

                @Override
                public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                    //this.logUtil.putF("CustomTextAnimation", this, "init");
                    final CustomTextAnimationFactory customTextAnimationFactory = ((CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0]);
                    gdObject.@width = ((int) (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCustomTextAnimationFactory.getWidth() / scale));
                    gdObject.@height = ((int) (customTextAnimationFactory.getHeight()));
                    final Rectangle rectangle = new Rectangle(this.pointFactory.@ZERO_ZERO, ((int) (this.layerInfo.getWidth())), ((int) (this.layerInfo.getHeight())));
                    return rectangle;
                }

            };
        //GameAreaBoxUtil.getInstance().addGameLayerFactories(animationInterfaceFactoryInterfaceFactory);
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
