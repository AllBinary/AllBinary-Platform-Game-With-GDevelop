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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

//LayoutGDResources name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationGDResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    // throws Exception
    public static function getInstanceOrCreate() : GD0SpecialAnimationGDResources {
        if (GD0SpecialAnimationGDResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationGDResources.instance = new GD0SpecialAnimationGDResources();
        }
        return (cast GD0SpecialAnimationGDResources.instance : GD0SpecialAnimationGDResources);
    }

    public static function getInstance() : GD0SpecialAnimationGDResources {
        return (cast GD0SpecialAnimationGDResources.instance : GD0SpecialAnimationGDResources);
    }

    private final pointFactory : PointFactory;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final specialAnimationResources : GD0SpecialAnimationResources;
    private final animationInterfaceFactoryInterfaceFactory : GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    public final EnemyGDGameLayerFactoryList : BasicArrayList;
    public final Invader1AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Invader1ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Invader1LayerInfo : Rectangle;
    public final Invader1RectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final Invader2AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Invader2ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Invader2LayerInfo : Rectangle;
    public final Invader2RectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final Invader3AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Invader3ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Invader3LayerInfo : Rectangle;
    public final Invader3RectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final ShipAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final ShipProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final ShipLayerInfo : Rectangle;
    public final ShipRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final BackgroundAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BackgroundLayerInfo : Rectangle;
    public final BackgroundRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final BulletAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BulletProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BulletLayerInfo : Rectangle;
    public final BulletRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final LeftAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final LeftProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final LeftLayerInfo : Rectangle;
    public final LeftRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final RightAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final RightProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final RightLayerInfo : Rectangle;
    public final RightRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final FireAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final FireProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final FireLayerInfo : Rectangle;
    public final FireRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final ScoreTEXTAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final ScoreTEXTLayerInfo : Rectangle;
    public final ScoreTEXTRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final ScoreNUMAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final ScoreNUMLayerInfo : Rectangle;
    public final ScoreNUMRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final UFOAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final UFOProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final UFOLayerInfo : Rectangle;
    public final UFORectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final BombAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BombProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BombLayerInfo : Rectangle;
    public final BombRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final CountAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final CountProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    public final CountLayerInfo : Rectangle;
    public final CountRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final BombTextNUMAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BombTextNUMLayerInfo : Rectangle;
    public final BombTextNUMRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final BaseAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BaseProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BaseLayerInfo : Rectangle;
    public final BaseRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public var Invader1GDGameLayerFactory : GDGameLayerFactory;
    public var Invader2GDGameLayerFactory : GDGameLayerFactory;
    public var Invader3GDGameLayerFactory : GDGameLayerFactory;
    public var ShipGDGameLayerFactory : GDGameLayerFactory;
    public var BackgroundGDGameLayerFactory : GDGameLayerFactory;
    public var BulletGDGameLayerFactory : GDGameLayerFactory;
    public var LeftGDGameLayerFactory : GDGameLayerFactory;
    public var RightGDGameLayerFactory : GDGameLayerFactory;
    public var FireGDGameLayerFactory : GDGameLayerFactory;
    public var ScoreTEXTGDGameLayerFactory : GDGameLayerFactory;
    public var ScoreNUMGDGameLayerFactory : GDGameLayerFactory;
    public var UFOGDGameLayerFactory : GDGameLayerFactory;
    public var BombGDGameLayerFactory : GDGameLayerFactory;
    public var CountGDGameLayerFactory : GDGameLayerFactory;
    public var BombTextNUMGDGameLayerFactory : GDGameLayerFactory;
    public var BaseGDGameLayerFactory : GDGameLayerFactory;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.pointFactory = PointFactory.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.specialAnimationResources = GD0SpecialAnimationResources.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = new GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        this.EnemyGDGameLayerFactoryList = new BasicArrayListD();
        this.Invader1GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.Invader2GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.Invader3GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.ShipGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.BackgroundGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.BulletGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.LeftGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.RightGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.FireGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.ScoreTEXTGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.ScoreNUMGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.UFOGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.BombGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.CountGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.BombTextNUMGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.BaseGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final scale : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().scale));
        this.animationInterfaceFactoryInterfaceFactory.init(0);
        var colorAsInt : Int = 0;
        var basicColor : BasicColor = null;
        var size : Int = 0;
        final animationInterfaceFactoryInterfaceComposite1 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER1_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Invader1AnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite1 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Invader1LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER1_RECTANGLE_NAME);
        this.Invader1RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER1_ANIMATION_NAME);
        final Invader1BehaviorList : BasicArrayList = new BasicArrayListD();
        this.Invader1GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.Invader1GDGameLayerList, this.globals.Invader1GDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.EnemyGroupInterface, this.globals.Invader1GroupInterface] : Array&lt;Group&gt;)), Invader1BehaviorList, this.Invader1AnimationInterfaceFactoryInterfaceArray, this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader1LayerInfo, this.Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite2 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER2_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Invader2AnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite2 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Invader2LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER2_RECTANGLE_NAME);
        this.Invader2RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER2_ANIMATION_NAME);
        final Invader2BehaviorList : BasicArrayList = new BasicArrayListD();
        this.Invader2GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.Invader2GDGameLayerList, this.globals.Invader2GDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.EnemyGroupInterface, this.globals.Invader2GroupInterface] : Array&lt;Group&gt;)), Invader2BehaviorList, this.Invader2AnimationInterfaceFactoryInterfaceArray, this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader2LayerInfo, this.Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite3 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER3_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Invader3AnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite3 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Invader3LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER3_RECTANGLE_NAME);
        this.Invader3RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER3_ANIMATION_NAME);
        final Invader3BehaviorList : BasicArrayList = new BasicArrayListD();
        this.Invader3GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.Invader3GDGameLayerList, this.globals.Invader3GDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.EnemyGroupInterface, this.globals.Invader3GroupInterface] : Array&lt;Group&gt;)), Invader3BehaviorList, this.Invader3AnimationInterfaceFactoryInterfaceArray, this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader3LayerInfo, this.Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite4 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SHIP_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.ShipAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        final baseAnimationInterfaceFactoryInterfaceComposite4 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.ShipProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.ShipLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SHIP_RECTANGLE_NAME);
        this.ShipRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SHIP_ANIMATION_NAME);
        final ShipBehaviorList : BasicArrayList = new BasicArrayListD();
        this.ShipGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.ShipGDGameLayerList, this.globals.ShipGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.ShipGroupInterface] : Array&lt;Group&gt;)), ShipBehaviorList, this.ShipAnimationInterfaceFactoryInterfaceArray, this.ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.ShipLayerInfo, this.ShipRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite5 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite5 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BackgroundLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME);
        this.BackgroundRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        final BackgroundBehaviorList : BasicArrayList = new BasicArrayListD();
        this.BackgroundGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.BackgroundGDGameLayerList, this.globals.BackgroundGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BackgroundGroupInterface] : Array&lt;Group&gt;)), BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite6 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BULLET_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BulletAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite6 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BulletProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BulletLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BULLET_RECTANGLE_NAME);
        this.BulletRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BULLET_ANIMATION_NAME);
        final BulletBehaviorList : BasicArrayList = new BasicArrayListD();
        this.BulletGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.BulletGDGameLayerList, this.globals.BulletGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BulletGroupInterface] : Array&lt;Group&gt;)), BulletBehaviorList, this.BulletAnimationInterfaceFactoryInterfaceArray, this.BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.BulletLayerInfo, this.BulletRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite7 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.LEFT_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.LeftAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite7 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.LeftProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.LeftLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.LEFT_RECTANGLE_NAME);
        this.LeftRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.LEFT_ANIMATION_NAME);
        final LeftBehaviorList : BasicArrayList = new BasicArrayListD();
        this.LeftGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.LeftGDGameLayerList, this.globals.LeftGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.LeftGroupInterface] : Array&lt;Group&gt;)), LeftBehaviorList, this.LeftAnimationInterfaceFactoryInterfaceArray, this.LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.LeftLayerInfo, this.LeftRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite8 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.RIGHT_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.RightAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite8 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.RightProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.RightLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.RIGHT_RECTANGLE_NAME);
        this.RightRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.RIGHT_ANIMATION_NAME);
        final RightBehaviorList : BasicArrayList = new BasicArrayListD();
        this.RightGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.RightGDGameLayerList, this.globals.RightGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.RightGroupInterface] : Array&lt;Group&gt;)), RightBehaviorList, this.RightAnimationInterfaceFactoryInterfaceArray, this.RightProceduralAnimationInterfaceFactoryInterfaceArray, this.RightLayerInfo, this.RightRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite9 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.FIRE_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.FireAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite9 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.FireProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.FireLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.FIRE_RECTANGLE_NAME);
        this.FireRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.FIRE_ANIMATION_NAME);
        final FireBehaviorList : BasicArrayList = new BasicArrayListD();
        this.FireGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.FireGDGameLayerList, this.globals.FireGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.FireGroupInterface] : Array&lt;Group&gt;)), FireBehaviorList, this.FireAnimationInterfaceFactoryInterfaceArray, this.FireProceduralAnimationInterfaceFactoryInterfaceArray, this.FireLayerInfo, this.FireRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        final animationInterfaceFactoryInterfaceComposite10 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite10 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.ScoreTEXTLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SCORETEXT_RECTANGLE_NAME);
        this.ScoreTEXTRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME);
        final ScoreTEXTBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final ScoreTEXTCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        ScoreTEXTCustomTextAnimationFactory.basicColor = basicColor;
        this.ScoreTEXTLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(ScoreTEXTCustomTextAnimationFactory.getWidth()) /scale)));
        this.ScoreTEXTLayerInfo.setHeight(jre.lang.JavaNumber.toInt((ScoreTEXTCustomTextAnimationFactory.getHeight())));
        this.ScoreTEXTGDGameLayerFactory = new GD0SAGDR_Anon_init_1_0ufb2nd(NullAnimationFactory.getFactoryInstance(), this.globals.ScoreTEXTGDGameLayerList, this.globals.ScoreTEXTGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.ScoreTEXTGroupInterface] : Array&lt;Group&gt;)), ScoreTEXTBehaviorList, this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTLayerInfo, this.ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), ScoreTEXTCustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite11 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORENUM_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.ScoreNUMAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite11 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.ScoreNUMLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SCORENUM_RECTANGLE_NAME);
        this.ScoreNUMRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SCORENUM_ANIMATION_NAME);
        final ScoreNUMBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final ScoreNUMCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.ScoreNUMAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        ScoreNUMCustomTextAnimationFactory.basicColor = basicColor;
        this.ScoreNUMLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(ScoreNUMCustomTextAnimationFactory.getWidth()) /scale)));
        this.ScoreNUMLayerInfo.setHeight(jre.lang.JavaNumber.toInt((ScoreNUMCustomTextAnimationFactory.getHeight())));
        this.ScoreNUMGDGameLayerFactory = new GD0SAGDR_Anon_init_2_1vw2iz7(NullAnimationFactory.getFactoryInstance(), this.globals.ScoreNUMGDGameLayerList, this.globals.ScoreNUMGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.ScoreNUMGroupInterface] : Array&lt;Group&gt;)), ScoreNUMBehaviorList, this.ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMLayerInfo, this.ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), ScoreNUMCustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite12 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.UFO_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.UFOAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite12 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.UFOProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.UFOLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.UFO_RECTANGLE_NAME);
        this.UFORectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.UFO_ANIMATION_NAME);
        final UFOBehaviorList : BasicArrayList = new BasicArrayListD();
        this.UFOGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.UFOGDGameLayerList, this.globals.UFOGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.UFOGroupInterface] : Array&lt;Group&gt;)), UFOBehaviorList, this.UFOAnimationInterfaceFactoryInterfaceArray, this.UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.UFOLayerInfo, this.UFORectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite13 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMB_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BombAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite13 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BombProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BombLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BOMB_RECTANGLE_NAME);
        this.BombRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BOMB_ANIMATION_NAME);
        final BombBehaviorList : BasicArrayList = new BasicArrayListD();
        this.BombGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.BombGDGameLayerList, this.globals.BombGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BombGroupInterface] : Array&lt;Group&gt;)), BombBehaviorList, this.BombAnimationInterfaceFactoryInterfaceArray, this.BombProceduralAnimationInterfaceFactoryInterfaceArray, this.BombLayerInfo, this.BombRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        final animationInterfaceFactoryInterfaceComposite14 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.COUNT_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.CountAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite14 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.CountProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.CountLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.COUNT_RECTANGLE_NAME);
        this.CountRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.COUNT_ANIMATION_NAME);
        final CountBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final CountCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.CountAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        CountCustomTextAnimationFactory.basicColor = basicColor;
        this.CountLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(CountCustomTextAnimationFactory.getWidth()) /scale)));
        this.CountLayerInfo.setHeight(jre.lang.JavaNumber.toInt((CountCustomTextAnimationFactory.getHeight())));
        this.CountGDGameLayerFactory = new GD0SAGDR_Anon_init_3_10j5gxx(NullAnimationFactory.getFactoryInstance(), this.globals.CountGDGameLayerList, this.globals.CountGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.CountGroupInterface] : Array&lt;Group&gt;)), CountBehaviorList, this.CountAnimationInterfaceFactoryInterfaceArray, this.CountProceduralAnimationInterfaceFactoryInterfaceArray, this.CountLayerInfo, this.CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), CountCustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite15 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BombTextNUMAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite15 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BombTextNUMLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME);
        this.BombTextNUMRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME);
        final BombTextNUMBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final BombTextNUMCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.BombTextNUMAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        BombTextNUMCustomTextAnimationFactory.basicColor = basicColor;
        this.BombTextNUMLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(BombTextNUMCustomTextAnimationFactory.getWidth()) /scale)));
        this.BombTextNUMLayerInfo.setHeight(jre.lang.JavaNumber.toInt((BombTextNUMCustomTextAnimationFactory.getHeight())));
        this.BombTextNUMGDGameLayerFactory = new GD0SAGDR_Anon_init_4_089ovc6(NullAnimationFactory.getFactoryInstance(), this.globals.BombTextNUMGDGameLayerList, this.globals.BombTextNUMGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BombTextNUMGroupInterface] : Array&lt;Group&gt;)), BombTextNUMBehaviorList, this.BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMLayerInfo, this.BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), BombTextNUMCustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite16 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BASE_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BaseAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite16 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BaseProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BaseLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BASE_RECTANGLE_NAME);
        this.BaseRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BASE_ANIMATION_NAME);
        final BaseBehaviorList : BasicArrayList = new BasicArrayListD();
        this.BaseGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.BaseGDGameLayerList, this.globals.BaseGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BaseGroupInterface] : Array&lt;Group&gt;)), BaseBehaviorList, this.BaseAnimationInterfaceFactoryInterfaceArray, this.BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.BaseLayerInfo, this.BaseRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
        this.EnemyGDGameLayerFactoryList.add(this.Invader1GDGameLayerFactory);
        this.EnemyGDGameLayerFactoryList.add(this.Invader2GDGameLayerFactory);
        this.EnemyGDGameLayerFactoryList.add(this.Invader3GDGameLayerFactory);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

}
// GD_MODULE GD0SAGDR_Anon_init_1_0ufb2nd
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SAGDR_Anon_init_1_0ufb2nd extends GDCustomGameLayerFactory {
    public var ScoreTEXTCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, ScoreTEXTCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.ScoreTEXTCustomTextAnimationFactory = ScoreTEXTCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(ScoreTEXTCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD0SAGDR_Anon_init_2_1vw2iz7
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SAGDR_Anon_init_2_1vw2iz7 extends GDCustomGameLayerFactory {
    public var ScoreNUMCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, ScoreNUMCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.ScoreNUMCustomTextAnimationFactory = ScoreNUMCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(ScoreNUMCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD0SAGDR_Anon_init_3_10j5gxx
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SAGDR_Anon_init_3_10j5gxx extends GDCustomGameLayerFactory {
    public var CountCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, CountCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.CountCustomTextAnimationFactory = CountCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(CountCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD0SAGDR_Anon_init_4_089ovc6
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>import org.allbinary.animation.special.SpecialAnimation;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SAGDR_Anon_init_4_089ovc6 extends GDCustomGameLayerFactory {
    public var BombTextNUMCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, BombTextNUMCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.BombTextNUMCustomTextAnimationFactory = BombTextNUMCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(BombTextNUMCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

//LayoutGDResources name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationGDResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    // throws Exception
    public static function getInstanceOrCreate() : GD1SpecialAnimationGDResources {
        if (GD1SpecialAnimationGDResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationGDResources.instance = new GD1SpecialAnimationGDResources();
        }
        return (cast GD1SpecialAnimationGDResources.instance : GD1SpecialAnimationGDResources);
    }

    public static function getInstance() : GD1SpecialAnimationGDResources {
        return (cast GD1SpecialAnimationGDResources.instance : GD1SpecialAnimationGDResources);
    }

    private final pointFactory : PointFactory;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final specialAnimationResources : GD1SpecialAnimationResources;
    private final animationInterfaceFactoryInterfaceFactory : GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    public final BackgroundAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final BackgroundLayerInfo : Rectangle;
    public final BackgroundRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final TitleAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final TitleProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final TitleLayerInfo : Rectangle;
    public final TitleRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final Instruction1AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Instruction1LayerInfo : Rectangle;
    public final Instruction1RectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final Instruction2AnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Instruction2LayerInfo : Rectangle;
    public final Instruction2RectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public final Instruction1bAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;;
    public final Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;;
    public final Instruction1bLayerInfo : Rectangle;
    public final Instruction1bRectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;;
    public var BackgroundGDGameLayerFactory : GDGameLayerFactory;
    public var TitleGDGameLayerFactory : GDGameLayerFactory;
    public var Instruction1GDGameLayerFactory : GDGameLayerFactory;
    public var Instruction2GDGameLayerFactory : GDGameLayerFactory;
    public var Instruction1bGDGameLayerFactory : GDGameLayerFactory;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.pointFactory = PointFactory.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.specialAnimationResources = GD1SpecialAnimationResources.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = new GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        this.BackgroundGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.TitleGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.Instruction1GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.Instruction2GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.Instruction1bGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final scale : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().scale));
        this.animationInterfaceFactoryInterfaceFactory.init(1);
        var colorAsInt : Int = 0;
        var basicColor : BasicColor = null;
        var size : Int = 0;
        final animationInterfaceFactoryInterfaceComposite1 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite1 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.BackgroundLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME);
        this.BackgroundRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        final BackgroundBehaviorList : BasicArrayList = new BasicArrayListD();
        this.BackgroundGDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.BackgroundGDGameLayerList, this.globals.BackgroundGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.BackgroundGroupInterface] : Array&lt;Group&gt;)), BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance());
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        final animationInterfaceFactoryInterfaceComposite2 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.TITLE_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.TitleAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite2 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.TitleProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.TitleLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.TITLE_RECTANGLE_NAME);
        this.TitleRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.TITLE_ANIMATION_NAME);
        final TitleBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 178, 0, 0);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final TitleCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.TitleAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        TitleCustomTextAnimationFactory.basicColor = basicColor;
        this.TitleLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(TitleCustomTextAnimationFactory.getWidth()) /scale)));
        this.TitleLayerInfo.setHeight(jre.lang.JavaNumber.toInt((TitleCustomTextAnimationFactory.getHeight())));
        this.TitleGDGameLayerFactory = new GD1SAGDR_Anon_init_1_1i2o8ku(NullAnimationFactory.getFactoryInstance(), this.globals.TitleGDGameLayerList, this.globals.TitleGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.TitleGroupInterface] : Array&lt;Group&gt;)), TitleBehaviorList, this.TitleAnimationInterfaceFactoryInterfaceArray, this.TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.TitleLayerInfo, this.TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), TitleCustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite3 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Instruction1AnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite3 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Instruction1LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME);
        this.Instruction1RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME);
        final Instruction1BehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 250, 251, 133);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final Instruction1CustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.Instruction1AnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        Instruction1CustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction1LayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction1CustomTextAnimationFactory.getWidth()) /scale)));
        this.Instruction1LayerInfo.setHeight(jre.lang.JavaNumber.toInt((Instruction1CustomTextAnimationFactory.getHeight())));
        this.Instruction1GDGameLayerFactory = new GD1SAGDR_Anon_init_2_0pi45hw(NullAnimationFactory.getFactoryInstance(), this.globals.Instruction1GDGameLayerList, this.globals.Instruction1GDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.Instruction1GroupInterface] : Array&lt;Group&gt;)), Instruction1BehaviorList, this.Instruction1AnimationInterfaceFactoryInterfaceArray, this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1LayerInfo, this.Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction1CustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite4 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Instruction2AnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite4 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Instruction2LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME);
        this.Instruction2RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME);
        final Instruction2BehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 145, 218, 76);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final Instruction2CustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.Instruction2AnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        Instruction2CustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction2LayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction2CustomTextAnimationFactory.getWidth()) /scale)));
        this.Instruction2LayerInfo.setHeight(jre.lang.JavaNumber.toInt((Instruction2CustomTextAnimationFactory.getHeight())));
        this.Instruction2GDGameLayerFactory = new GD1SAGDR_Anon_init_3_0cgrpky(NullAnimationFactory.getFactoryInstance(), this.globals.Instruction2GDGameLayerList, this.globals.Instruction2GDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.Instruction2GroupInterface] : Array&lt;Group&gt;)), Instruction2BehaviorList, this.Instruction2AnimationInterfaceFactoryInterfaceArray, this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction2LayerInfo, this.Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction2CustomTextAnimationFactory, scale);
        final animationInterfaceFactoryInterfaceComposite5 : AnimationInterfaceFactoryInterfaceComposite = (cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME) : AnimationInterfaceFactoryInterfaceComposite);
        this.Instruction1bAnimationInterfaceFactoryInterfaceArray = (cast animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;);
        final baseAnimationInterfaceFactoryInterfaceComposite5 : BaseAnimationInterfaceFactoryInterfaceComposite = ((cast this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME) : BaseAnimationInterfaceFactoryInterfaceComposite));
        this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = (cast baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray() : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;);
        this.Instruction1bLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME);
        this.Instruction1bRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME);
        final Instruction1bBehaviorList : BasicArrayList = new BasicArrayListD();
        colorAsInt = this.basicColorUtil.getARGB(255, 250, 251, 133);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);
        final Instruction1bCustomTextAnimationFactory : CustomTextAnimationFactory = (cast this.Instruction1bAnimationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        Instruction1bCustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction1bLayerInfo.setWidth(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction1bCustomTextAnimationFactory.getWidth()) /scale)));
        this.Instruction1bLayerInfo.setHeight(jre.lang.JavaNumber.toInt((Instruction1bCustomTextAnimationFactory.getHeight())));
        this.Instruction1bGDGameLayerFactory = new GD1SAGDR_Anon_init_4_1djdhb5(NullAnimationFactory.getFactoryInstance(), this.globals.Instruction1bGDGameLayerList, this.globals.Instruction1bGDGameLayerDestroyedList, haxe.ds.Vector.fromArrayCopy(([this.globals.Instruction1bGroupInterface] : Array&lt;Group&gt;)), Instruction1bBehaviorList, this.Instruction1bAnimationInterfaceFactoryInterfaceArray, this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1bLayerInfo, this.Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction1bCustomTextAnimationFactory, scale);
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

}
// GD_MODULE GD1SAGDR_Anon_init_1_1i2o8ku
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD1SAGDR_Anon_init_1_1i2o8ku extends GDCustomGameLayerFactory {
    public var TitleCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, TitleCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.TitleCustomTextAnimationFactory = TitleCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(TitleCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD1SAGDR_Anon_init_2_0pi45hw
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD1SAGDR_Anon_init_2_0pi45hw extends GDCustomGameLayerFactory {
    public var Instruction1CustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, Instruction1CustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.Instruction1CustomTextAnimationFactory = Instruction1CustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction1CustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD1SAGDR_Anon_init_3_0cgrpky
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDCustomGameLayerFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory;
import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory;
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD1SAGDR_Anon_init_3_0cgrpky extends GDCustomGameLayerFactory {
    public var Instruction2CustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, Instruction2CustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.Instruction2CustomTextAnimationFactory = Instruction2CustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction2CustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}
// GD_MODULE GD1SAGDR_Anon_init_4_1djdhb5
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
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
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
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

@:allow(org.allbinary.game.canvas) class GD1SAGDR_Anon_init_4_1djdhb5 extends GDCustomGameLayerFactory {
    public var Instruction1bCustomTextAnimationFactory : CustomTextAnimationFactory;
    public var scale : Float;
    public function new(jarg0 : AnimationInterfaceFactoryInterface, jarg1 : BasicArrayList, jarg2 : BasicArrayList, jarg3 : haxe.ds.Vector&lt;Group&gt;, jarg4 : BasicArrayList, jarg5 : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, jarg6 : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, jarg7 : Rectangle, jarg8 : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, jarg9 : GDAnimationBehaviorBaseFactory, Instruction1bCustomTextAnimationFactory : CustomTextAnimationFactory, scale : Float) {
        super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
        this.Instruction1bCustomTextAnimationFactory = Instruction1bCustomTextAnimationFactory;
        this.scale = scale;
        this.pointFactory = PointFactory.getInstance();
    }

    private final pointFactory : PointFactory;
    public override function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        final customTextAnimationFactory : CustomTextAnimationFactory = (cast this.animationInterfaceFactoryInterfaceArray[0] : CustomTextAnimationFactory);
        gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(Instruction1bCustomTextAnimationFactory.getWidth()) /scale));
        gdObject.height = jre.lang.JavaNumber.toInt((customTextAnimationFactory.getHeight()));
        final rectangle : Rectangle = new Rectangle(this.pointFactory.ZERO_ZERO, jre.lang.JavaNumber.toInt((this.layerInfo.getWidth())), jre.lang.JavaNumber.toInt((this.layerInfo.getHeight())));
        return rectangle;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
