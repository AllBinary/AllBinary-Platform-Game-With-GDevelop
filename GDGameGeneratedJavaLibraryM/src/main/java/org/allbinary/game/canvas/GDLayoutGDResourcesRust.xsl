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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::RotationAnimationFactory::RotationAnimationFactory;
use crate::org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::animation::compound::SliderAnimationInterfaceFactory::SliderAnimationInterfaceFactory;
use crate::org::allbinary::animation::NullAnimationFactory::NullAnimationFactory;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextAnimationFactory::CustomTextAnimationFactory;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::GDCustomGameLayerFactory::GDCustomGameLayerFactory;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDSingleAnimationBehaviorFactory::GDSingleAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::GDIndividualAnimationBehaviorFactory::GDIndividualAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use crate::org::allbinary::game::layer::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory::GDPrimitiveDrawingLinesOnlyAnimationFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDSoftJoystickAnimationBehaviorBaseFactory::GDSoftJoystickAnimationBehaviorBaseFactory;
use crate::org::allbinary::game::layer::form::GDSliderAnimationBehaviorFactory::GDSliderAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory::GDTextInputAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::game::layer::GDRotationBehaviorFactory::GDRotationBehaviorFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::Exception::*;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0SpecialAnimationResources::GD0SpecialAnimationResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDResources name=Phase1
pub struct GD0SpecialAnimationGDResources {
    pub base: SpecialAnimation,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;,
    pub EnemyGDGameLayerFactoryList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub Invader1AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader1LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader1RectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Invader2AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader2LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader2RectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Invader3AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Invader3LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader3RectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub ShipAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub ShipProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub ShipLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub ShipRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BackgroundAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BackgroundLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BackgroundRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BulletAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BulletProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BulletLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BulletRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub LeftAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub LeftProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub LeftLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub LeftRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub RightAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub RightProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub RightLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub RightRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub FireAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub FireProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub FireLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub FireRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub ScoreTEXTAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    pub ScoreTEXTLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub ScoreTEXTRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub ScoreNUMAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub ScoreNUMLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub ScoreNUMRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub UFOAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub UFOProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub UFOLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub UFORectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BombAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BombProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BombLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BombRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub CountAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub CountProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub CountLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub CountRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BombTextNUMAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BombTextNUMLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BombTextNUMRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BaseAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BaseProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BaseLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BaseRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Invader1GDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub Invader2GDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub Invader3GDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub ShipGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub BackgroundGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub BulletGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub LeftGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub RightGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub FireGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub ScoreTEXTGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub ScoreNUMGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub UFOGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub BombGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub CountGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub BombTextNUMGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub BaseGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
}

pub static mut GD0SpecialAnimationGDResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimationGDResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationGDResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationGDResources_instance = crate::java_into_object(GD0SpecialAnimationGDResources::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationGDResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimationGDResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            pointFactory: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            globals: None,
            specialAnimationResources: None,
            animationInterfaceFactoryInterfaceFactory: None,
            EnemyGDGameLayerFactoryList: None,
            Invader1AnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader1LayerInfo: None,
            Invader1RectangleArrayOfArrays: Vec::new(),
            Invader2AnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader2LayerInfo: None,
            Invader2RectangleArrayOfArrays: Vec::new(),
            Invader3AnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Invader3LayerInfo: None,
            Invader3RectangleArrayOfArrays: Vec::new(),
            ShipAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ShipProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ShipLayerInfo: None,
            ShipRectangleArrayOfArrays: Vec::new(),
            BackgroundAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BackgroundLayerInfo: None,
            BackgroundRectangleArrayOfArrays: Vec::new(),
            BulletAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BulletProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BulletLayerInfo: None,
            BulletRectangleArrayOfArrays: Vec::new(),
            LeftAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            LeftProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            LeftLayerInfo: None,
            LeftRectangleArrayOfArrays: Vec::new(),
            RightAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            RightProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            RightLayerInfo: None,
            RightRectangleArrayOfArrays: Vec::new(),
            FireAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            FireProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            FireLayerInfo: None,
            FireRectangleArrayOfArrays: Vec::new(),
            ScoreTEXTAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ScoreTEXTLayerInfo: None,
            ScoreTEXTRectangleArrayOfArrays: Vec::new(),
            ScoreNUMAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            ScoreNUMLayerInfo: None,
            ScoreNUMRectangleArrayOfArrays: Vec::new(),
            UFOAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            UFOProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            UFOLayerInfo: None,
            UFORectangleArrayOfArrays: Vec::new(),
            BombAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BombProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BombLayerInfo: None,
            BombRectangleArrayOfArrays: Vec::new(),
            CountAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            CountProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            CountLayerInfo: None,
            CountRectangleArrayOfArrays: Vec::new(),
            BombTextNUMAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BombTextNUMLayerInfo: None,
            BombTextNUMRectangleArrayOfArrays: Vec::new(),
            BaseAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BaseProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BaseLayerInfo: None,
            BaseRectangleArrayOfArrays: Vec::new(),
            Invader1GDGameLayerFactory: None,
            Invader2GDGameLayerFactory: None,
            Invader3GDGameLayerFactory: None,
            ShipGDGameLayerFactory: None,
            BackgroundGDGameLayerFactory: None,
            BulletGDGameLayerFactory: None,
            LeftGDGameLayerFactory: None,
            RightGDGameLayerFactory: None,
            FireGDGameLayerFactory: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            ScoreTEXTGDGameLayerFactory: None,
            ScoreNUMGDGameLayerFactory: None,
            UFOGDGameLayerFactory: None,
            BombGDGameLayerFactory: None,
            CountGDGameLayerFactory: None,
            BombTextNUMGDGameLayerFactory: None,
            BaseGDGameLayerFactory: None,
        };
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.specialAnimationResources = GD0SpecialAnimationResources::getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::new();
        this.EnemyGDGameLayerFactoryList = BasicArrayListD::new();
        this.Invader1GDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.Invader2GDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.Invader3GDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.ShipGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.BackgroundGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.BulletGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.LeftGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.RightGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.FireGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.ScoreTEXTGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.ScoreNUMGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.UFOGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.BombGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.CountGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.BombTextNUMGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.BaseGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone());
        jcall!(this.animationInterfaceFactoryInterfaceFactory).init(0);
        let mut colorAsInt: i32 = 0;
        let mut basicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = None;
        let mut size: i32 = 0;
        let mut animationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER1_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.Invader1AnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite1).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER1_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite1).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.Invader1LayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).INVADER1_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.Invader1RectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).INVADER1_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut Invader1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.Invader1GDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Invader1GDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader1GDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).EnemyGroupInterface.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader1GroupInterface.clone(); java_field }).clone()], Invader1BehaviorList.clone(), this.Invader1AnimationInterfaceFactoryInterfaceArray.clone(), this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Invader1LayerInfo.clone(), this.Invader1RectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER2_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.Invader2AnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite2).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER2_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite2).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.Invader2LayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).INVADER2_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.Invader2RectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).INVADER2_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut Invader2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.Invader2GDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Invader2GDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader2GDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).EnemyGroupInterface.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader2GroupInterface.clone(); java_field }).clone()], Invader2BehaviorList.clone(), this.Invader2AnimationInterfaceFactoryInterfaceArray.clone(), this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Invader2LayerInfo.clone(), this.Invader2RectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER3_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.Invader3AnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite3).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        let mut baseAnimationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).INVADER3_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite3).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.Invader3LayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).INVADER3_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.Invader3RectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).INVADER3_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut Invader3BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.Invader3GDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Invader3GDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader3GDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).EnemyGroupInterface.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Invader3GroupInterface.clone(); java_field }).clone()], Invader3BehaviorList.clone(), this.Invader3AnimationInterfaceFactoryInterfaceArray.clone(), this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Invader3LayerInfo.clone(), this.Invader3RectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).SHIP_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.ShipAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite4).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).SHIP_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.ShipProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite4).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.ShipLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).SHIP_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.ShipRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).SHIP_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut ShipBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.ShipGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).ShipGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).ShipGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).ShipGroupInterface.clone(); java_field }).clone()], ShipBehaviorList.clone(), this.ShipAnimationInterfaceFactoryInterfaceArray.clone(), this.ShipProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.ShipLayerInfo.clone(), this.ShipRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite5).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite5).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.BackgroundLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.BackgroundRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut BackgroundBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.BackgroundGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).BackgroundGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).BackgroundGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).BackgroundGroupInterface.clone(); java_field }).clone()], BackgroundBehaviorList.clone(), this.BackgroundAnimationInterfaceFactoryInterfaceArray.clone(), this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.BackgroundLayerInfo.clone(), this.BackgroundRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite6: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BULLET_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.BulletAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite6).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite6: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BULLET_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.BulletProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite6).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.BulletLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).BULLET_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.BulletRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).BULLET_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut BulletBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.BulletGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).BulletGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).BulletGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).BulletGroupInterface.clone(); java_field }).clone()], BulletBehaviorList.clone(), this.BulletAnimationInterfaceFactoryInterfaceArray.clone(), this.BulletProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.BulletLayerInfo.clone(), this.BulletRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite7: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).LEFT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.LeftAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite7).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite7: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).LEFT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.LeftProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite7).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.LeftLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).LEFT_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.LeftRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).LEFT_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut LeftBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.LeftGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).LeftGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).LeftGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).LeftGroupInterface.clone(); java_field }).clone()], LeftBehaviorList.clone(), this.LeftAnimationInterfaceFactoryInterfaceArray.clone(), this.LeftProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.LeftLayerInfo.clone(), this.LeftRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite8: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).RIGHT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.RightAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite8).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite8: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).RIGHT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.RightProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite8).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.RightLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).RIGHT_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.RightRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).RIGHT_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut RightBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.RightGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).RightGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).RightGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).RightGroupInterface.clone(); java_field }).clone()], RightBehaviorList.clone(), this.RightAnimationInterfaceFactoryInterfaceArray.clone(), this.RightProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.RightLayerInfo.clone(), this.RightRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite9: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).FIRE_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.FireAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite9).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite9: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).FIRE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.FireProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite9).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.FireLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).FIRE_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.FireRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).FIRE_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut FireBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.FireGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).FireGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).FireGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).FireGroupInterface.clone(); java_field }).clone()], FireBehaviorList.clone(), this.FireAnimationInterfaceFactoryInterfaceArray.clone(), this.FireProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.FireLayerInfo.clone(), this.FireRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite10: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).SCORETEXT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite10).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite10: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).SCORETEXT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite10).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.ScoreTEXTLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).SCORETEXT_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.ScoreTEXTRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).SCORETEXT_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut ScoreTEXTBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        colorAsInt = { let java_value = (jcall!(this.basicColorUtil).getARGB(255, 255, 255, 255)).clone(); java_value };
        basicColor = { let java_value = (jcall!(this.smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
        let mut ScoreTEXTCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
        jcall!(ScoreTEXTCustomTextAnimationFactory).basicColor = basicColor.clone();
        { let java_receiver = this.ScoreTEXTLayerInfo.clone(); let java_arguments = ((((jcall!(ScoreTEXTCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
        { let java_receiver = this.ScoreTEXTLayerInfo.clone(); let java_arguments = ((((jcall!(ScoreTEXTCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            let mut scale: f32 = jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone());
            let mut colorAsInt: i32 = 0;
            let mut basicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = None;
            let mut size: i32 = 0;
            let mut animationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER1_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER1_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut Invader1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER2_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER2_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut Invader2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER3_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INVADER3_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut Invader3BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SHIP_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SHIP_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut ShipBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut BackgroundBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite6: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BULLET_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite6: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BULLET_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut BulletBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite7: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).LEFT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite7: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).LEFT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut LeftBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite8: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).RIGHT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite8: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).RIGHT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut RightBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite9: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).FIRE_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite9: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).FIRE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut FireBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite10: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORETEXT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite10: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORETEXT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut ScoreTEXTBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut ScoreTEXTCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).ScoreTEXTAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(this).ScoreTEXTGDGameLayerFactory = GD0SpecialAnimationGDResourcesAnonymous4::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), ScoreTEXTCustomTextAnimationFactory.clone(), scale.clone(), ScoreTEXTBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            let mut animationInterfaceFactoryInterfaceComposite11: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORENUM_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).ScoreNUMAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite11).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite11: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORENUM_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite11).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).ScoreNUMLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORENUM_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).ScoreNUMRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).SCORENUM_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut ScoreNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 255, 255, 255)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut ScoreNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).ScoreNUMAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(ScoreNUMCustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).ScoreNUMLayerInfo.clone(); let java_arguments = ((((jcall!(ScoreNUMCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).ScoreNUMLayerInfo.clone(); let java_arguments = ((((jcall!(ScoreNUMCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).ScoreNUMGDGameLayerFactory = GD0SpecialAnimationGDResourcesAnonymous3::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), ScoreNUMCustomTextAnimationFactory.clone(), scale.clone(), ScoreNUMBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite12: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).UFO_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).UFOAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite12).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite12: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).UFO_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).UFOProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite12).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).UFOLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).UFO_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).UFORectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).UFO_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut UFOBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            jcall!(this).UFOGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(jcall!(this).globals).UFOGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(jcall!(this).globals).UFOGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(jcall!(this).globals).UFOGroupInterface.clone(); java_field }).clone()], UFOBehaviorList.clone(), jcall!(this).UFOAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).UFOProceduralAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).UFOLayerInfo.clone(), jcall!(this).UFORectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
            let mut animationInterfaceFactoryInterfaceComposite13: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMB_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).BombAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite13).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite13: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMB_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).BombProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite13).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).BombLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMB_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).BombRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMB_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut BombBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            jcall!(this).BombGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(jcall!(this).globals).BombGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(jcall!(this).globals).BombGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(jcall!(this).globals).BombGroupInterface.clone(); java_field }).clone()], BombBehaviorList.clone(), jcall!(this).BombAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).BombProceduralAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).BombLayerInfo.clone(), jcall!(this).BombRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
            let mut animationInterfaceFactoryInterfaceComposite14: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).COUNT_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).CountAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite14).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite14: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).COUNT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).CountProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite14).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).CountLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).COUNT_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jcall!(this).CountRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).COUNT_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut CountBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 255, 255, 255)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut CountCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).CountAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(CountCustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).CountLayerInfo.clone(); let java_arguments = ((((jcall!(CountCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).CountLayerInfo.clone(); let java_arguments = ((((jcall!(CountCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).CountGDGameLayerFactory = GD0SpecialAnimationGDResourcesAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), CountCustomTextAnimationFactory.clone(), scale.clone(), CountBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite15: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMBTEXTNUM_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).BombTextNUMAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite15).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite15: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite15).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).BombTextNUMLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMBTEXTNUM_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).BombTextNUMRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BOMBTEXTNUM_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut BombTextNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 255, 255, 255)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut BombTextNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).BombTextNUMAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(BombTextNUMCustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).BombTextNUMLayerInfo.clone(); let java_arguments = ((((jcall!(BombTextNUMCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).BombTextNUMLayerInfo.clone(); let java_arguments = ((((jcall!(BombTextNUMCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).BombTextNUMGDGameLayerFactory = GD0SpecialAnimationGDResourcesAnonymous1::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), BombTextNUMCustomTextAnimationFactory.clone(), scale.clone(), BombTextNUMBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite16: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BASE_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).BaseAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite16).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite16: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BASE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).BaseProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite16).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).BaseLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BASE_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).BaseRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BASE_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut BaseBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            jcall!(this).BaseGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(jcall!(this).globals).BaseGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(jcall!(this).globals).BaseGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(jcall!(this).globals).BaseGroupInterface.clone(); java_field }).clone()], BaseBehaviorList.clone(), jcall!(this).BaseAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).BaseProceduralAnimationInterfaceFactoryInterfaceArray.clone(), jcall!(this).BaseLayerInfo.clone(), jcall!(this).BaseRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
            jcall!(jcall!(this).EnemyGDGameLayerFactoryList).add(jcall!(this).Invader1GDGameLayerFactory.clone());
            jcall!(jcall!(this).EnemyGDGameLayerFactoryList).add(jcall!(this).Invader2GDGameLayerFactory.clone());
            jcall!(jcall!(this).EnemyGDGameLayerFactoryList).add(jcall!(this).Invader3GDGameLayerFactory.clone());
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }
}
impl std::ops::Deref for GD0SpecialAnimationGDResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGDResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationGDResourcesAnonymous1 {
    pub base: GDCustomGameLayerFactory,
    pub BombTextNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub BombTextNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD0SpecialAnimationGDResourcesAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut BombTextNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut BombTextNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).BombTextNUMGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).BombTextNUMGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).BombTextNUMGroupInterface.clone(); java_field }).clone()], BombTextNUMBehaviorList.clone(), this.BombTextNUMAnimationInterfaceFactoryInterfaceArray.clone(), this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.BombTextNUMLayerInfo.clone(), this.BombTextNUMRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            BombTextNUMCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            BombTextNUMBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.BombTextNUMCustomTextAnimationFactory = BombTextNUMCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.BombTextNUMBehaviorList = BombTextNUMBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut BombTextNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut BombTextNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), BombTextNUMCustomTextAnimationFactory, scale, BombTextNUMBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.BombTextNUMCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD0SpecialAnimationGDResourcesAnonymous1 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGDResourcesAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationGDResourcesAnonymous2 {
    pub base: GDCustomGameLayerFactory,
    pub CountCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub CountBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD0SpecialAnimationGDResourcesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut CountCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut CountBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).CountGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).CountGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).CountGroupInterface.clone(); java_field }).clone()], CountBehaviorList.clone(), this.CountAnimationInterfaceFactoryInterfaceArray.clone(), this.CountProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.CountLayerInfo.clone(), this.CountRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            CountCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            CountBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.CountCustomTextAnimationFactory = CountCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.CountBehaviorList = CountBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut CountCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut CountBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), CountCustomTextAnimationFactory, scale, CountBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.CountCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD0SpecialAnimationGDResourcesAnonymous2 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGDResourcesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationGDResourcesAnonymous3 {
    pub base: GDCustomGameLayerFactory,
    pub ScoreNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub ScoreNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD0SpecialAnimationGDResourcesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut ScoreNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut ScoreNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).ScoreNUMGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).ScoreNUMGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).ScoreNUMGroupInterface.clone(); java_field }).clone()], ScoreNUMBehaviorList.clone(), this.ScoreNUMAnimationInterfaceFactoryInterfaceArray.clone(), this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.ScoreNUMLayerInfo.clone(), this.ScoreNUMRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            ScoreNUMCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            ScoreNUMBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.ScoreNUMCustomTextAnimationFactory = ScoreNUMCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.ScoreNUMBehaviorList = ScoreNUMBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut ScoreNUMCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut ScoreNUMBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), ScoreNUMCustomTextAnimationFactory, scale, ScoreNUMBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.ScoreNUMCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD0SpecialAnimationGDResourcesAnonymous3 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGDResourcesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationGDResourcesAnonymous4 {
    pub base: GDCustomGameLayerFactory,
    pub ScoreTEXTCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub ScoreTEXTBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD0SpecialAnimationGDResourcesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut ScoreTEXTCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut ScoreTEXTBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).ScoreTEXTGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).ScoreTEXTGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).ScoreTEXTGroupInterface.clone(); java_field }).clone()], ScoreTEXTBehaviorList.clone(), this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray.clone(), this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.ScoreTEXTLayerInfo.clone(), this.ScoreTEXTRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            ScoreTEXTCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            ScoreTEXTBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.ScoreTEXTCustomTextAnimationFactory = ScoreTEXTCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.ScoreTEXTBehaviorList = ScoreTEXTBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;, mut ScoreTEXTCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut ScoreTEXTBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), ScoreTEXTCustomTextAnimationFactory, scale, ScoreTEXTBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.ScoreTEXTCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD0SpecialAnimationGDResourcesAnonymous4 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGDResourcesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::RotationAnimationFactory::RotationAnimationFactory;
use crate::org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::animation::compound::SliderAnimationInterfaceFactory::SliderAnimationInterfaceFactory;
use crate::org::allbinary::animation::NullAnimationFactory::NullAnimationFactory;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextAnimationFactory::CustomTextAnimationFactory;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::GDCustomGameLayerFactory::GDCustomGameLayerFactory;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDSingleAnimationBehaviorFactory::GDSingleAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::GDIndividualAnimationBehaviorFactory::GDIndividualAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use crate::org::allbinary::game::layer::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory::GDPrimitiveDrawingLinesOnlyAnimationFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDSoftJoystickAnimationBehaviorBaseFactory::GDSoftJoystickAnimationBehaviorBaseFactory;
use crate::org::allbinary::game::layer::form::GDSliderAnimationBehaviorFactory::GDSliderAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory::GDTextInputAnimationBehaviorFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::game::layer::GDRotationBehaviorFactory::GDRotationBehaviorFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::Exception::*;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1SpecialAnimationResources::GD1SpecialAnimationResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDResources name=Title
pub struct GD1SpecialAnimationGDResources {
    pub base: SpecialAnimation,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;,
    pub BackgroundAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub BackgroundLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BackgroundRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub TitleAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub TitleProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub TitleLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub TitleRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Instruction1AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction1LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction1RectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Instruction2AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction2LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction2RectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub Instruction1bAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;,
    pub Instruction1bLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction1bRectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;,
    pub BackgroundGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub TitleGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub Instruction1GDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub Instruction2GDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
    pub Instruction1bGDGameLayerFactory: Option&lt;Rc&lt;RefCell&lt;GDGameLayerFactory&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationGDResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimationGDResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationGDResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationGDResources_instance = crate::java_into_object(GD1SpecialAnimationGDResources::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationGDResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimationGDResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            pointFactory: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            globals: None,
            specialAnimationResources: None,
            animationInterfaceFactoryInterfaceFactory: None,
            BackgroundAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            BackgroundLayerInfo: None,
            BackgroundRectangleArrayOfArrays: Vec::new(),
            TitleAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            TitleProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            TitleLayerInfo: None,
            TitleRectangleArrayOfArrays: Vec::new(),
            Instruction1AnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction1LayerInfo: None,
            Instruction1RectangleArrayOfArrays: Vec::new(),
            Instruction2AnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction2LayerInfo: None,
            Instruction2RectangleArrayOfArrays: Vec::new(),
            Instruction1bAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            Instruction1bLayerInfo: None,
            Instruction1bRectangleArrayOfArrays: Vec::new(),
            BackgroundGDGameLayerFactory: None,
            TitleGDGameLayerFactory: None,
            Instruction1GDGameLayerFactory: None,
            Instruction2GDGameLayerFactory: None,
            Instruction1bGDGameLayerFactory: None,
        };
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.specialAnimationResources = GD1SpecialAnimationResources::getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::new();
        this.BackgroundGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.TitleGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.Instruction1GDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.Instruction2GDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        this.Instruction1bGDGameLayerFactory = unsafe { crate::org::allbinary::game::layer::NullGDGameLayerFactory::NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY.clone() }.clone();
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone());
        jcall!(this.animationInterfaceFactoryInterfaceFactory).init(1);
        let mut colorAsInt: i32 = 0;
        let mut basicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = None;
        let mut size: i32 = 0;
        let mut animationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite1).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite1).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.BackgroundLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.BackgroundRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut BackgroundBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        this.BackgroundGDGameLayerFactory = { let java_value = (GDCustomGameLayerFactory::new(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).BackgroundGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).BackgroundGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).BackgroundGroupInterface.clone(); java_field }).clone()], BackgroundBehaviorList.clone(), this.BackgroundAnimationInterfaceFactoryInterfaceArray.clone(), this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.BackgroundLayerInfo.clone(), this.BackgroundRectangleArrayOfArrays.clone(), GDRotationBehaviorFactory::getInstance()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)))).clone(); java_value };
        let mut animationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).TITLE_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
        this.TitleAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite2).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        let mut baseAnimationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(this.animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(this.specialAnimationResources).TITLE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
        this.TitleProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite2).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
        this.TitleLayerInfo = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(this.specialAnimationResources).TITLE_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.TitleRectangleArrayOfArrays = { let java_value = (jcall!(this.animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(this.specialAnimationResources).TITLE_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut TitleBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
        colorAsInt = { let java_value = (jcall!(this.basicColorUtil).getARGB(255, 178, 0, 0)).clone(); java_value };
        basicColor = { let java_value = (jcall!(this.smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
        let mut TitleCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (this.TitleAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
        jcall!(TitleCustomTextAnimationFactory).basicColor = basicColor.clone();
        { let java_receiver = this.TitleLayerInfo.clone(); let java_arguments = ((((jcall!(TitleCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
        { let java_receiver = this.TitleLayerInfo.clone(); let java_arguments = ((((jcall!(TitleCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            let mut scale: f32 = jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone());
            let mut colorAsInt: i32 = 0;
            let mut basicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = None;
            let mut size: i32 = 0;
            let mut animationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite1: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            let mut BackgroundBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut animationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).TITLE_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            let mut baseAnimationInterfaceFactoryInterfaceComposite2: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).TITLE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            let mut TitleBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut TitleCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).TitleAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(this).TitleGDGameLayerFactory = GD1SpecialAnimationGDResourcesAnonymous4::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), TitleCustomTextAnimationFactory.clone(), scale.clone(), TitleBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).Instruction1AnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite3).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite3: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite3).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).Instruction1LayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).Instruction1RectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut Instruction1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 250, 251, 133)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut Instruction1CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).Instruction1AnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(Instruction1CustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).Instruction1LayerInfo.clone(); let java_arguments = ((((jcall!(Instruction1CustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).Instruction1LayerInfo.clone(); let java_arguments = ((((jcall!(Instruction1CustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).Instruction1GDGameLayerFactory = GD1SpecialAnimationGDResourcesAnonymous3::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), Instruction1CustomTextAnimationFactory.clone(), scale.clone(), Instruction1BehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION2_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).Instruction2AnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite4).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite4: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION2_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite4).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).Instruction2LayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION2_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).Instruction2RectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION2_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
            let mut Instruction2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 145, 218, 76)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut Instruction2CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).Instruction2AnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(Instruction2CustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).Instruction2LayerInfo.clone(); let java_arguments = ((((jcall!(Instruction2CustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).Instruction2LayerInfo.clone(); let java_arguments = ((((jcall!(Instruction2CustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).Instruction2GDGameLayerFactory = GD1SpecialAnimationGDResourcesAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), Instruction2CustomTextAnimationFactory.clone(), scale.clone(), Instruction2BehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            let mut animationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;AnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1B_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as AnimationInterfaceFactoryInterfaceComposite */;
            jcall!(this).Instruction1bAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(animationInterfaceFactoryInterfaceComposite5).getAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            let mut baseAnimationInterfaceFactoryInterfaceComposite5: Option&lt;Rc&lt;RefCell&lt;BaseAnimationInterfaceFactoryInterfaceComposite&gt;&gt;&gt; = ((jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getBasicAnimationInterfaceFactoryInstance(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone())).clone() /* as BaseAnimationInterfaceFactoryInterfaceComposite */);
            jcall!(this).Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = { let java_value = (jcall!(baseAnimationInterfaceFactoryInterfaceComposite5).getBasicAnimationInterfaceFactoryInterfaceArray()).clone(); java_value };
            jcall!(this).Instruction1bLayerInfo = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangle(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1B_RECTANGLE_NAME.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this).Instruction1bRectangleArrayOfArrays = { let java_value = (jcall!(jcall!(this).animationInterfaceFactoryInterfaceFactory).getRectangleArrayOfArrays(({ let java_field = jcall!(jcall!(this).specialAnimationResources).INSTRUCTION1B_ANIMATION_NAME.clone(); java_field }).clone())).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            let mut Instruction1bBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            colorAsInt = { let java_value = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 250, 251, 133)).clone(); java_value };
            basicColor = { let java_value = (jcall!(jcall!(this).smallBasicColorCacheFactory).getAndOrCreate(colorAsInt.clone())).clone(); java_value };
            let mut Instruction1bCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (jcall!(this).Instruction1bAnimationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(Instruction1bCustomTextAnimationFactory).basicColor = basicColor.clone();
            { let java_receiver = jcall!(this).Instruction1bLayerInfo.clone(); let java_arguments = ((((jcall!(Instruction1bCustomTextAnimationFactory).getWidth() / scale)) as i32),); jcall!(java_receiver).setWidth(java_arguments.0); };
            { let java_receiver = jcall!(this).Instruction1bLayerInfo.clone(); let java_arguments = ((((jcall!(Instruction1bCustomTextAnimationFactory).getHeight())) as i32),); jcall!(java_receiver).setHeight(java_arguments.0); };
            jcall!(this).Instruction1bGDGameLayerFactory = GD1SpecialAnimationGDResourcesAnonymous1::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone(), Instruction1bCustomTextAnimationFactory.clone(), scale.clone(), Instruction1bBehaviorList.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }
}
impl std::ops::Deref for GD1SpecialAnimationGDResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGDResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationGDResourcesAnonymous1 {
    pub base: GDCustomGameLayerFactory,
    pub Instruction1bCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub Instruction1bBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD1SpecialAnimationGDResourcesAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction1bCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction1bBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Instruction1bGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Instruction1bGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).Instruction1bGroupInterface.clone(); java_field }).clone()], Instruction1bBehaviorList.clone(), this.Instruction1bAnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction1bLayerInfo.clone(), this.Instruction1bRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            Instruction1bCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            Instruction1bBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.Instruction1bCustomTextAnimationFactory = Instruction1bCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.Instruction1bBehaviorList = Instruction1bBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction1bCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction1bBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), Instruction1bCustomTextAnimationFactory, scale, Instruction1bBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.Instruction1bCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD1SpecialAnimationGDResourcesAnonymous1 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGDResourcesAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationGDResourcesAnonymous2 {
    pub base: GDCustomGameLayerFactory,
    pub Instruction2CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub Instruction2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD1SpecialAnimationGDResourcesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction2CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Instruction2GDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Instruction2GDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).Instruction2GroupInterface.clone(); java_field }).clone()], Instruction2BehaviorList.clone(), this.Instruction2AnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction2LayerInfo.clone(), this.Instruction2RectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            Instruction2CustomTextAnimationFactory: None,
            scale: 0.0_f32,
            Instruction2BehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.Instruction2CustomTextAnimationFactory = Instruction2CustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.Instruction2BehaviorList = Instruction2BehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction2CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction2BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), Instruction2CustomTextAnimationFactory, scale, Instruction2BehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.Instruction2CustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD1SpecialAnimationGDResourcesAnonymous2 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGDResourcesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationGDResourcesAnonymous3 {
    pub base: GDCustomGameLayerFactory,
    pub Instruction1CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    pub scale: f32,
    pub Instruction1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD1SpecialAnimationGDResourcesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction1CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).Instruction1GDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).Instruction1GDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).Instruction1GroupInterface.clone(); java_field }).clone()], Instruction1BehaviorList.clone(), this.Instruction1AnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.Instruction1LayerInfo.clone(), this.Instruction1RectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            Instruction1CustomTextAnimationFactory: None,
            scale: 0.0_f32,
            Instruction1BehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.Instruction1CustomTextAnimationFactory = Instruction1CustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.Instruction1BehaviorList = Instruction1BehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut Instruction1CustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut Instruction1BehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), Instruction1CustomTextAnimationFactory, scale, Instruction1BehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.Instruction1CustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD1SpecialAnimationGDResourcesAnonymous3 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGDResourcesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationGDResourcesAnonymous4 {
    pub base: GDCustomGameLayerFactory,
    pub TitleCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;,
    pub scale: f32,
    pub TitleBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationGDResources,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}


impl GD1SpecialAnimationGDResourcesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut TitleCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut TitleBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDCustomGameLayerFactory::new_struct(NullAnimationFactory::getFactoryInstance(), ({ let java_field = jcall!(this.globals).TitleGDGameLayerList.clone(); java_field }).clone(), ({ let java_field = jcall!(this.globals).TitleGDGameLayerDestroyedList.clone(); java_field }).clone(), vec![({ let java_field = jcall!(this.globals).TitleGroupInterface.clone(); java_field }).clone()], TitleBehaviorList.clone(), this.TitleAnimationInterfaceFactoryInterfaceArray.clone(), this.TitleProceduralAnimationInterfaceFactoryInterfaceArray.clone(), this.TitleLayerInfo.clone(), this.TitleRectangleArrayOfArrays.clone(), GDAnimationBehaviorBaseFactory::getInstance()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            TitleCustomTextAnimationFactory: None,
            scale: 0.0_f32,
            TitleBehaviorList: None,
            pointFactory: None,
            };
        this.pointFactory = PointFactory::getInstance();
            // super(...) is in the struct literal above
            this.TitleCustomTextAnimationFactory = TitleCustomTextAnimationFactory.clone();
            this.scale = scale.clone();
            this.TitleBehaviorList = TitleBehaviorList.clone();
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationGDResources, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;, mut TitleCustomTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt;, mut scale: f32, mut TitleBehaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), TitleCustomTextAnimationFactory, scale, TitleBehaviorList))))
        }
        

        pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
            let mut customTextAnimationFactory: Option&lt;Rc&lt;RefCell&lt;CustomTextAnimationFactory&gt;&gt;&gt; = (self.animationInterfaceFactoryInterfaceArray[(0) as usize]).clone() /* as CustomTextAnimationFactory */;
            jcall!(gdObject).width = (((jcall!(self.TitleCustomTextAnimationFactory).getWidth() / self.scale)) as i32);
            jcall!(gdObject).height = (((jcall!(customTextAnimationFactory).getHeight())) as i32);
            let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(self.pointFactory).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth())) as i32), (((jcall!(self.layerInfo).getHeight())) as i32));
            return rectangle.clone();
        }
}
impl std::ops::Deref for GD1SpecialAnimationGDResourcesAnonymous4 {
    type Target = GDCustomGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGDResourcesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
