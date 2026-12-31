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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/><xsl:call-template name="fragment54"/><xsl:call-template name="fragment55"/><xsl:call-template name="fragment56"/><xsl:call-template name="fragment57"/><xsl:call-template name="fragment58"/><xsl:call-template name="fragment59"/><xsl:call-template name="fragment60"/><xsl:call-template name="fragment61"/><xsl:call-template name="fragment62"/><xsl:call-template name="fragment63"/><xsl:call-template name="fragment64"/><xsl:call-template name="fragment65"/><xsl:call-template name="fragment66"/><xsl:call-template name="fragment67"/><xsl:call-template name="fragment68"/><xsl:call-template name="fragment69"/><xsl:call-template name="fragment70"/><xsl:call-template name="fragment71"/><xsl:call-template name="fragment72"/><xsl:call-template name="fragment73"/><xsl:call-template name="fragment74"/><xsl:call-template name="fragment75"/><xsl:call-template name="fragment76"/><xsl:call-template name="fragment77"/><xsl:call-template name="fragment78"/><xsl:call-template name="fragment79"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment80"/><xsl:call-template name="fragment81"/><xsl:call-template name="fragment82"/><xsl:call-template name="fragment83"/><xsl:call-template name="fragment84"/><xsl:call-template name="fragment85"/><xsl:call-template name="fragment86"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor;
use crate::org::allbinary::game::score::HighScore::HighScore;
use crate::org::allbinary::game::score::HighScores::HighScores;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::screen::DisplayPointScalar::DisplayPointScalar;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::input::motion::button::TouchScreenFactory::TouchScreenFactory;
use crate::org::allbinary::math::LayerDistanceUtil::LayerDistanceUtil;
use crate::org::allbinary::math::RectangleCollisionUtil::RectangleCollisionUtil;
use crate::org::allbinary::thread::NullRunnable::NullRunnable;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::logic::system::os::GenericOperatingSystem::GenericOperatingSystem;
use crate::org::allbinary::logic::system::os::OperatingSystemFactory::OperatingSystemFactory;
use crate::org::allbinary::thread::ABRunnable::ABRunnable;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Ship;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Bomb;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Bullet;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::UFO;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Base;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Invader3;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Invader2;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Invader1;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutCondition name=Phase1
pub struct GD0SpecialAnimationConditionGDNodes {
    pub base: SpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub touchScreenFactory: Option&lt;Rc&lt;RefCell&lt;TouchScreenFactory&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdNodes: Option&lt;Rc&lt;RefCell&lt;GDNodes&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchScreenFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobalsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.objectStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickDisplayInfoSingleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdBehaviorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.imageResources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.resources, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchScreenFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobalsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.objectStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickDisplayInfoSingleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdBehaviorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
    }
}

pub static mut GD0SpecialAnimationConditionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD0SpecialAnimationConditionGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD0SpecialAnimationConditionGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD0SpecialAnimationConditionGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD0SpecialAnimationConditionGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD0SpecialAnimationConditionGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD0SpecialAnimationConditionGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD0SpecialAnimationConditionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationConditionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationConditionGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimationConditionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationConditionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationConditionGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = SpecialAnimation::new_struct({ let java_argument = AnimationBehavior::getInstance(); java_argument });
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.touchScreenFactory = TouchScreenFactory::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdNodes = jcall!(GDNodeUtil::getInstance()).getOrCreateInstance(0);
        this.objectStrings = GDObjectStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous60::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone();
            let mut NODE_17961: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous59::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17961.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17961"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17961.clone(); java_field })) as usize] = NODE_17961.clone();
            let mut NODE_17981: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous58::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17981.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17981"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17981.clone(); java_field })) as usize] = NODE_17981.clone();
            let mut NODE_18246: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous57::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18246.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18246"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18246.clone(); java_field })) as usize] = NODE_18246.clone();
            let mut NODE_18306: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous56::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18306.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18306"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18306.clone(); java_field })) as usize] = NODE_18306.clone();
            let mut NODE_18380: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous55::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18380.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18380"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18380.clone(); java_field })) as usize] = NODE_18380.clone();
            let mut NODE_18461: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous54::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18461.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18461"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18461.clone(); java_field })) as usize] = NODE_18461.clone();
            let mut NODE_18463: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous53::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18463.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18463"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18463.clone(); java_field })) as usize] = NODE_18463.clone();
            let mut NODE_18481: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous52::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18481.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18481"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18481.clone(); java_field })) as usize] = NODE_18481.clone();
            let mut NODE_18615: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous51::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18615.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18615"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18615.clone(); java_field })) as usize] = NODE_18615.clone();
            let mut NODE_18617: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous50::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18617.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18617"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18617.clone(); java_field })) as usize] = NODE_18617.clone();
            let mut NODE_18635: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous49::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18635.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18635"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18635.clone(); java_field })) as usize] = NODE_18635.clone();
            let mut NODE_18775: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous48::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18775.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18775"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18775.clone(); java_field })) as usize] = NODE_18775.clone();
            let mut NODE_18777: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous47::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18777.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18777"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18777.clone(); java_field })) as usize] = NODE_18777.clone();
            let mut NODE_18795: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous46::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18795.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18795"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18795.clone(); java_field })) as usize] = NODE_18795.clone();
            let mut NODE_18975: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous45::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18975.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18975"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18975.clone(); java_field })) as usize] = NODE_18975.clone();
            let mut NODE_19034: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous44::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19034.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19034"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19034.clone(); java_field })) as usize] = NODE_19034.clone();
            let mut NODE_19077: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous43::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19077.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19077"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19077.clone(); java_field })) as usize] = NODE_19077.clone();
            let mut NODE_19171: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous42::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19171.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19171"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19171.clone(); java_field })) as usize] = NODE_19171.clone();
            let mut NODE_19241: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous41::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19241.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19241"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19241.clone(); java_field })) as usize] = NODE_19241.clone();
            let mut NODE_19301: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous40::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19301.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19301"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19301.clone(); java_field })) as usize] = NODE_19301.clone();
            let mut NODE_19361: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous39::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19361.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19361"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19361.clone(); java_field })) as usize] = NODE_19361.clone();
            let mut NODE_19421: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous38::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19421.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19421"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19421.clone(); java_field })) as usize] = NODE_19421.clone();
            let mut NODE_19481: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous37::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19481.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19481"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19481.clone(); java_field })) as usize] = NODE_19481.clone();
            let mut NODE_19564: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous36::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19564.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19564"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19564.clone(); java_field })) as usize] = NODE_19564.clone();
            let mut NODE_19657: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous35::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19657.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19657"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19657.clone(); java_field })) as usize] = NODE_19657.clone();
            { let java_arguments = (crate::java_into_object(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19657.clone(); java_field })) as usize].clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(this.gdNodes).runnableList.clone(); java_field })), java_arguments.0) };
            let mut NODE_19681: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous33::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19681.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19681"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19681.clone(); java_field })) as usize] = NODE_19681.clone();
            let mut NODE_19724: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous32::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19724.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19724"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19724.clone(); java_field })) as usize] = NODE_19724.clone();
            { let java_arguments = (crate::java_into_object(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19724.clone(); java_field })) as usize].clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(this.gdNodes).runnableList.clone(); java_field })), java_arguments.0) };
            let mut NODE_19748: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous30::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19748.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19748"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19748.clone(); java_field })) as usize] = NODE_19748.clone();
            let mut NODE_19791: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous29::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19791.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19791"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19791.clone(); java_field })) as usize] = NODE_19791.clone();
            { let java_arguments = (crate::java_into_object(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19791.clone(); java_field })) as usize].clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(this.gdNodes).runnableList.clone(); java_field })), java_arguments.0) };
            let mut NODE_19815: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous27::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19815.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19815"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19815.clone(); java_field })) as usize] = NODE_19815.clone();
            let mut NODE_19911: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous26::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19911.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19911"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19911.clone(); java_field })) as usize] = NODE_19911.clone();
            let mut NODE_19930: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous23::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19930.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19930"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19930.clone(); java_field })) as usize] = NODE_19930.clone();
            let mut NODE_19973: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous22::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19973.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19973"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19973.clone(); java_field })) as usize] = NODE_19973.clone();
            let mut NODE_19992: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous19::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19992.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19992"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19992.clone(); java_field })) as usize] = NODE_19992.clone();
            let mut NODE_20035: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous18::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20035.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20035"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20035.clone(); java_field })) as usize] = NODE_20035.clone();
            let mut NODE_20054: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous15::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20054.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20054"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20054.clone(); java_field })) as usize] = NODE_20054.clone();
            let mut NODE_20149: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous14::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20149.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20149"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20149.clone(); java_field })) as usize] = NODE_20149.clone();
            let mut NODE_20263: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous13::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20263.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20263"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20263.clone(); java_field })) as usize] = NODE_20263.clone();
            let mut NODE_20359: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous12::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20359.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20359"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20359.clone(); java_field })) as usize] = NODE_20359.clone();
            let mut NODE_20460: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous11::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20460.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20460"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20460.clone(); java_field })) as usize] = NODE_20460.clone();
            let mut NODE_20548: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous10::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20548.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20548"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20548.clone(); java_field })) as usize] = NODE_20548.clone();
            let mut NODE_20608: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous9::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20608.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20608"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20608.clone(); java_field })) as usize] = NODE_20608.clone();
            let mut NODE_20727: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous8::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20727.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20727"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20727.clone(); java_field })) as usize] = NODE_20727.clone();
            let mut NODE_20749: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous7::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20749.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20749"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20749.clone(); java_field })) as usize] = NODE_20749.clone();
            let mut NODE_20833: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous6::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20833.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20833"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20833.clone(); java_field })) as usize] = NODE_20833.clone();
            let mut NODE_20882: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous5::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20882.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20882"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20882.clone(); java_field })) as usize] = NODE_20882.clone();
            let mut NODE_21019: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous4::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21019.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21019"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21019.clone(); java_field })) as usize] = NODE_21019.clone();
            let mut NODE_21177: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous3::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21177.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21177"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21177.clone(); java_field })) as usize] = NODE_21177.clone();
            let mut NODE_21179: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous2::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21179.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21179"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21179.clone(); java_field })) as usize] = NODE_21179.clone();
            let mut NODE_21198: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous1::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21198.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21198"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21198.clone(); java_field })) as usize] = NODE_21198.clone();
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            nullUtil: None,
            arrayUtil: None,
            stringUtil: None,
            EMPTY_STRING: String::new(),
            touchScreenFactory: None,
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            smallIntegerSingletonFactory: None,
            groupLayerManagerListener: None,
            gameGlobalsFactory: None,
            gdNodes: None,
            objectStrings: None,
            gdNodeStatsFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodes {
    type Target = SpecialAnimation;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD0SpecialAnimationConditionGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD0SpecialAnimationConditionGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD0SpecialAnimationConditionGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD0SpecialAnimationConditionGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous1 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_21198: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21198);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21198 = String::from("Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    index2 -= 1;
                }
                index2 += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut ShipGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(ShipGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(ShipGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Ship&gt;() }, "ClassCastException: not a Ship"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Ship&gt;) } });
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BombGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BombGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bomb25: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bomb&gt;() }, "ClassCastException: not a Bomb"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bomb&gt;) } });
                if { let java_arguments = (BombGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), ShipGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BombGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BombGDGameLayer25)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return Some(result.clone());
                    }
                    gameLayerArray[(7) as usize] = ShipGDGameLayer.clone();
                    gameLayerArray[(41) as usize] = BombGDGameLayer25.clone();
                    result = true;
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21198), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21198: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous2 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_21179: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous2
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21179);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21179 = String::from("Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                let mut index2: i32 = 0;
                while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    let mut index: i32 = 0;
                    while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                        if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                        index2 -= 1;
                    }
                    index2 += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut ShipGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(ShipGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(ShipGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Ship&gt;() }, "ClassCastException: not a Ship"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Ship&gt;) } });
                let mut sizeG25: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
                for indexG25 in (0..sizeG25) {
                    let mut EnemyGDGameLayerList25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (indexG25.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) };
                    if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(EnemyGDGameLayerList25)) }) == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(EnemyGDGameLayerList25), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    let mut Enemy25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                    if { let java_arguments = (EnemyGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), ShipGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(EnemyGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(EnemyGDGameLayer25)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return Some(result.clone());
                        }
                        gameLayerArray[(7) as usize] = ShipGDGameLayer.clone();
                        gameLayerArray[(25) as usize] = EnemyGDGameLayer25.clone();
                        result = true;
                    }
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21179), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous2 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous2 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21179: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous3 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_21177: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous3
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21177);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21177 = String::from("Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21179.clone(); java_field })) as usize]).process() {
                result = true;
            }
            if result {
                self.processSub();
                return result.clone();
            }
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21198.clone(); java_field })) as usize]).process() {
                result = true;
            }
            if result {
                self.processSub();
                return result.clone();
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21179.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                self.processMotionSub(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                return true;
            }
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21198.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                self.processMotionSub(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                return true;
            }
            return false;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21179.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                self.processArraySub(gameLayerArray.clone());
                return true;
            }
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21198.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                self.processArraySub(gameLayerArray.clone());
                return true;
            }
            return false;
        }
        

        // throws Exception
        pub fn processSub(&amp;mut self) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21224.clone(); java_field })) as usize]).process();
        }
        

        // throws Exception
        pub fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21224.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
        }
        

        // throws Exception
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21224.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous3 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous3 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21177: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processSub(&amp;mut self) { Self::processSub(self) }
    fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) { Self::processMotionSub(self, motionGestureEvent, lastMotionGestureInput) }
    fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) { Self::processArraySub(self, gameLayerArray) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous4 {
    pub base: GDNode,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_21019: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous4
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21019);
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21019 = String::from("Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = self.processC();
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21019), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        // throws Exception
        pub fn processC(&amp;mut self) -&gt; bool {
            let mut size: i32 = jcall!(self.groupLayerManagerListener).getGroupSize(({ let java_field = jcall!(self.globals).EnemyGroupInterface.clone(); java_field }).clone());
            if size == 0 {
                return true;
            } else {
                return false;
            }
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous4 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous4 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21019: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processC(&amp;mut self) -&gt; bool { Self::processC(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous5 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20882: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous5
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous5 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20882);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20882 = String::from("Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(15) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(34) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    index2 -= 1;
                }
                index2 += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(15) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(34) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BulletGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BulletGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bullet25: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bullet&gt;() }, "ClassCastException: not a Bullet"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bullet&gt;) } });
                let mut UFOGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(UFOGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut UFOGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(UFOGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                let mut UFO: Option&lt;Rc&lt;RefCell&lt;UFO&gt;&gt;&gt; = (({ let java_field = jcall!(UFOGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;UFO&gt;() }, "ClassCastException: not a UFO"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;UFO&gt;) } });
                if { let java_arguments = (BulletGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), UFOGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BulletGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BulletGDGameLayer25)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return Some(result.clone());
                    }
                    gameLayerArray[(15) as usize] = UFOGDGameLayer.clone();
                    gameLayerArray[(34) as usize] = BulletGDGameLayer25.clone();
                    result = true;
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20882), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous5 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous5 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20882: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous6 {
    pub base: GDNode,
    pub CONDITION_AS_STRING_20833: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous6
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous6 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20833);
        this.CONDITION_AS_STRING_20833 = String::from("Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20833), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous6 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous6 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            CONDITION_AS_STRING_20833: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous7 {
    pub base: GDNode,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20749: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous7
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous7 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20749);
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20749 = String::from("Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = self.processC();
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20749), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        // throws Exception
        pub fn processC(&amp;mut self) -&gt; bool {
            let mut size: i32 = jcall!(self.groupLayerManagerListener).getGroupSize(({ let java_field = jcall!(self.globals).UFOGroupInterface.clone(); java_field }).clone());
            if size &lt; 1 {
                return true;
            } else {
                return false;
            }
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous7 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous7 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20749: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processC(&amp;mut self) -&gt; bool { Self::processC(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous8 {
    pub base: GDNode,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20722: String,
    pub CONDITION_AS_STRING_20727: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous8
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.resources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous8 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20727);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_20722 = String::from("Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=");
        this.CONDITION_AS_STRING_20727 = String::from("Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(({ let java_field = jcall!(self.globals).UFOTimerTimeDelayHelper.clone(); java_field })).as_TimeDelayHelper_mut().delay = (1000 * 15);
            if jcall!(({ let java_field = jcall!(self.globals).UFOTimerTimeDelayHelper.clone(); java_field })).isTime(({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }).clone()) {
                return true;
            } else {
                return false;
            }
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20727), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous8 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous8 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            resources: None,
            EVENT_AS_STRING_20722: String::new(),
            CONDITION_AS_STRING_20727: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous9 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20608: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous9
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous9 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20608);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20608 = String::from("Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(16) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    index2 -= 1;
                }
                index2 += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(16) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BombGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BombGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                let mut Bomb: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bomb&gt;() }, "ClassCastException: not a Bomb"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bomb&gt;) } });
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BaseGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BaseGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Base&gt;() }, "ClassCastException: not a Base"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Base&gt;) } });
                if { let java_arguments = (BaseGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), BombGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BaseGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BaseGDGameLayer25)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return Some(result.clone());
                    }
                    gameLayerArray[(16) as usize] = BombGDGameLayer.clone();
                    gameLayerArray[(44) as usize] = BaseGDGameLayer25.clone();
                    result = true;
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20608), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous9 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous9 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20608: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous10 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20548: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous10
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous10 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20548);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20548 = String::from("Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BombGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(16) as usize].clone();
                let mut Bomb: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bomb&gt;() }, "ClassCastException: not a Bomb"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bomb&gt;) } });
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(BombGDGameLayer)) }; java_value }) &gt; jcall!(self.gdUtil).SceneWindowHeight() {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20548), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous10 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous10 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_20548: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous11 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20460: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous11
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous11 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20460);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20460 = String::from("Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(9) as usize].clone();
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bullet&gt;() }, "ClassCastException: not a Bullet"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bullet&gt;) } });
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(BulletGDGameLayer)) }; java_value }) &lt; -jcall!(Bullet).Height(None) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20460), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous11 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous11 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_20460: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous12 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20359: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous12
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous12 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous12 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20359);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20359 = String::from("Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    index2 -= 1;
                }
                index2 += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BulletGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BulletGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bullet&gt;() }, "ClassCastException: not a Bullet"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bullet&gt;) } });
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BaseGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BaseGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Base&gt;() }, "ClassCastException: not a Base"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Base&gt;) } });
                if { let java_arguments = (BaseGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), BulletGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BaseGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BaseGDGameLayer25)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return Some(result.clone());
                    }
                    gameLayerArray[(9) as usize] = BulletGDGameLayer.clone();
                    gameLayerArray[(44) as usize] = BaseGDGameLayer25.clone();
                    result = true;
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20359), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous12 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous12 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20359: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous12 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous12 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous12 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous13 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20263: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous13
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous13 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20263);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20263 = String::from("Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    index2 -= 1;
                }
                index2 += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BulletGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BulletGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bullet&gt;() }, "ClassCastException: not a Bullet"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bullet&gt;) } });
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BombGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BombGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bomb25: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bomb&gt;() }, "ClassCastException: not a Bomb"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bomb&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                if { let java_arguments = (BombGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), BulletGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BombGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BombGDGameLayer25)) } {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return Some(result.clone());
                    }
                    gameLayerArray[(9) as usize] = BulletGDGameLayer.clone();
                    gameLayerArray[(41) as usize] = BombGDGameLayer25.clone();
                    result = true;
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20263), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous13 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous13 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20263: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous14 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20149: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous14
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous14 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20149);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20149 = String::from("Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
                let mut index2: i32 = 0;
                while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    let mut index: i32 = 0;
                    while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                        if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                        index2 -= 1;
                    }
                    index2 += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BulletGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BulletGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Bullet&gt;() }, "ClassCastException: not a Bullet"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Bullet&gt;) } });
                let mut sizeG25: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
                for indexG25 in (0..sizeG25) {
                    let mut EnemyGDGameLayerList25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (indexG25.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) };
                    if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(EnemyGDGameLayerList25)) }) == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(EnemyGDGameLayerList25), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    let mut Enemy25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                    if { let java_arguments = (EnemyGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), BulletGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(EnemyGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(EnemyGDGameLayer25)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return Some(result.clone());
                        }
                        gameLayerArray[(9) as usize] = BulletGDGameLayer.clone();
                        gameLayerArray[(25) as usize] = EnemyGDGameLayer25.clone();
                        result = true;
                    }
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20149), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous14 GDNode ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous14 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20149: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous15 {
    pub base: GDNode,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20054: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous15
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous15 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20054);
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20054 = String::from("Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = self.processC();
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20054), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        // throws Exception
        pub fn processC(&amp;mut self) -&gt; bool {
            let mut size: i32 = jcall!(self.groupLayerManagerListener).getGroupSize(({ let java_field = jcall!(self.globals).BulletGroupInterface.clone(); java_field }).clone());
            if size &lt; 1 {
                return true;
            } else {
                return false;
            }
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous15 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous15 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20054: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processC(&amp;mut self) -&gt; bool { Self::processC(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous18 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_20035: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous18
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous18 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20035);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20035 = String::from("Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_20035.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.with(Clone::clone)) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous17::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous18&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
                if index != crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.with(Clone::clone) {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous16::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous18&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize] = GDNode::new(20035).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20035), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous18 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous18 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20035: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous16 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous16
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous16 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::process(self, allbinaryLayerManager, keyAsInteger) }
    fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::processReleased(self, allbinaryLayerManager, keyAsInteger) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous17 {
    pub base: GDRGameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous17
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous17 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous17 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDRGameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).processReleased();
                jcall!(self.releasedGameInputProcessor).processReleasedEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous17 {
    type Target = GDRGameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous17 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous17 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
}
impl crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous17 {
    fn as_GDRGameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;self.base }
    fn as_GDRGameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;mut self.base }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous19 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19992: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous19
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous19 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19992);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19992 = String::from("Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ShipGDGameLayer)) }; java_value }) &lt; jcall!(self.gdUtil).SceneWindowWidth() - 50 {
                    return true;
                }
            }
            self.base.processStatsE();
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19992), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous19 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous19 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19992: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous22 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19973: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous22
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous22 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19973);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19973 = String::from("Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_19973.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.with(Clone::clone)) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous21::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous22&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                if index != crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.with(Clone::clone) {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous20::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous22&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize] = GDNode::new(19973).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19973), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous22 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous22 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19973: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous20 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous20
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous20 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::process(self, allbinaryLayerManager, keyAsInteger) }
    fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::processReleased(self, allbinaryLayerManager, keyAsInteger) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous21 {
    pub base: GDRGameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous21
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous21 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous21 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDRGameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).processReleased();
                jcall!(self.releasedGameInputProcessor).processReleasedEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous21 {
    type Target = GDRGameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous21 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous21 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
}
impl crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous21 {
    fn as_GDRGameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;self.base }
    fn as_GDRGameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;mut self.base }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous23 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19930: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous23
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous23 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19930);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19930 = String::from("Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ShipGDGameLayer)) }) &gt; 50 {
                    return true;
                }
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19930), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous23 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous23 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19930: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous26 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19911: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous26
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous26 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19911);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19911 = String::from("Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_19911.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.with(Clone::clone)) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous25::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous26&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
                if index != crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.with(Clone::clone) {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous24::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous26&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize] = GDNode::new(19911).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19911), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous26 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous26 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19911: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous24 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous24
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous24 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous24 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous24 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous24 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous24 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::process(self, allbinaryLayerManager, keyAsInteger) }
    fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::processReleased(self, allbinaryLayerManager, keyAsInteger) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous25 {
    pub base: GDRGameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous25
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous25 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous25 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDRGameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            hasPressed: false,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.hasPressed = false;
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).processReleased();
                jcall!(self.releasedGameInputProcessor).processReleasedEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous25 {
    type Target = GDRGameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous25 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous25 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base.base }
    fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processEvent(self, allbinaryLayerManager, gameKeyEvent) }
    fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) { Self::processReleasedEvent(self, allbinaryLayerManager, gameKeyEvent) }
}
impl crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn for GD0SpecialAnimationConditionGDNodesAnonymous25 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>    fn as_GDRGameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;self.base }
    fn as_GDRGameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;mut self.base }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous27 {
    pub base: GDNode,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19815: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous27
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous27 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19815);
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19815 = String::from("Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = self.processC();
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19815), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        // throws Exception
        pub fn processC(&amp;mut self) -&gt; bool {
            let mut size: i32 = jcall!(self.groupLayerManagerListener).getGroupSize(({ let java_field = jcall!(self.globals).BulletGroupInterface.clone(); java_field }).clone());
            if size &lt; 1 {
                return true;
            } else {
                return false;
            }
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous27 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous27 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19815: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processC(&amp;mut self) -&gt; bool { Self::processC(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous29 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19791: String,
    pub runnable: Option&lt;Rc&lt;RefCell&lt;dyn Runnable&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous29
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.runnable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.runnable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous29 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19791);
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19791 = String::from("Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,");
        this.runnable = GD0SpecialAnimationConditionGDNodesAnonymous28::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous29&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.currentRunnable = self.runnable.clone();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }))) };
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                let mut point: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::GPoint::GPointDyn&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(gameLayer)) }) - 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(gameLayer)) }) + 2; java_argument }, { let java_argument = jcall!(point).getX(); java_argument }, { let java_argument = jcall!(point).getY(); java_argument },); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
                    if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        return self.process();
                    } else if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        self.processReleased();
                    }
                } else {
                    self.processReleased();
                }
            }
            return false;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if !match (&amp;self.currentRunnable, &amp;NullRunnable::getInstance()) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value }.map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19791), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous29 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous29 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19791: String::new(),
            runnable: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous28 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous29,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous29&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous28
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}

impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn isRunning(&amp;mut self) -&gt; bool { crate::org::allbinary::thread::ABRunnable::ABRunnable::isRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self)) }
    fn setRunning(&amp;mut self, p1: bool) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
    fn setThread(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::java::lang::Thread::Thread&gt;&gt;&gt;) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setThread(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
}
impl Runnable for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GD0SpecialAnimationConditionGDNodesAnonymous28 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous29, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous29&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: ABRunnable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            logUtil: None,
            commonStrings: None,
            gdNodeStatsFactory: None,
            gdUtil: None,
            gameGlobals: None,
        };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous29, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous29&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            pub fn run(&amp;mut self) {
                match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    jcall!(self.gdNodeStatsFactory).push(0, 19791);
                    jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).process();
                    jcall!(self.gdNodeStatsFactory).push(1, 19791);
                })) {
                    Ok(_) =&gt; {}
                    Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                    }
                }
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    type Target = ABRunnable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::thread::ABRunnable::ABRunnableDyn for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn as_ABRunnable(&amp;self) -&gt; &amp;crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;self.base }
    fn as_ABRunnable_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;mut self.base }
    fn run(&amp;mut self) { Self::run(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous30 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19748: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous30
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous30 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19748);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19748 = String::from("Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ShipGDGameLayer)) }; java_value }) &lt; jcall!(self.gdUtil).SceneWindowWidth() {
                    return true;
                }
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19748), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous30 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous30 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19748: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous32 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19724: String,
    pub runnable: Option&lt;Rc&lt;RefCell&lt;dyn Runnable&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous32
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.runnable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.runnable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous32 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19724);
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19724 = String::from("Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,");
        this.runnable = GD0SpecialAnimationConditionGDNodesAnonymous31::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous32&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.currentRunnable = self.runnable.clone();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }))) };
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                let mut point: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::GPoint::GPointDyn&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(gameLayer)) }) - 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(gameLayer)) }) + 2; java_argument }, { let java_argument = jcall!(point).getX(); java_argument }, { let java_argument = jcall!(point).getY(); java_argument },); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
                    if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        return self.process();
                    } else if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        self.processReleased();
                    }
                } else {
                    self.processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>                }
            }
            return false;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if !match (&amp;self.currentRunnable, &amp;NullRunnable::getInstance()) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value }.map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19724), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous32 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous32 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19724: String::new(),
            runnable: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous31 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous32,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous32&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous31
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}

impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    fn isRunning(&amp;mut self) -&gt; bool { crate::org::allbinary::thread::ABRunnable::ABRunnable::isRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self)) }
    fn setRunning(&amp;mut self, p1: bool) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
    fn setThread(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::java::lang::Thread::Thread&gt;&gt;&gt;) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setThread(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
}
impl Runnable for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GD0SpecialAnimationConditionGDNodesAnonymous31 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous32, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous32&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: ABRunnable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            logUtil: None,
            commonStrings: None,
            gdNodeStatsFactory: None,
            gdUtil: None,
            gameGlobals: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>        };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous32, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous32&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            pub fn run(&amp;mut self) {
                match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    jcall!(self.gdNodeStatsFactory).push(0, 19724);
                    jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).process();
                    jcall!(self.gdNodeStatsFactory).push(1, 19724);
                })) {
                    Ok(_) =&gt; {}
                    Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                    }
                }
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    type Target = ABRunnable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::thread::ABRunnable::ABRunnableDyn for GD0SpecialAnimationConditionGDNodesAnonymous31 {
    fn as_ABRunnable(&amp;self) -&gt; &amp;crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;self.base }
    fn as_ABRunnable_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;mut self.base }
    fn run(&amp;mut self) { Self::run(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous33 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19681: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous33
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous33 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19681);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19681 = String::from("Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ShipGDGameLayer)) }) &gt; 50 {
                    return true;
                }
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19681), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous33 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous33 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19681: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous35 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19657: String,
    pub runnable: Option&lt;Rc&lt;RefCell&lt;dyn Runnable&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous35
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.runnable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.runnable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous35 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19657);
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19657 = String::from("Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,");
        this.runnable = GD0SpecialAnimationConditionGDNodesAnonymous34::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodesAnonymous35&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.currentRunnable = self.runnable.clone();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }))) };
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                let mut point: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::GPoint::GPointDyn&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(gameLayer)) }) - 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(gameLayer)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(gameLayer)) }) + 2; java_argument }, { let java_argument = jcall!(point).getX(); java_argument }, { let java_argument = jcall!(point).getY(); java_argument },); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
                    if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        return self.process();
                    } else if match (&amp;lastMotionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                        self.processReleased();
                    }
                } else {
                    self.processReleased();
                }
            }
            return false;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if !match (&amp;self.currentRunnable, &amp;NullRunnable::getInstance()) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value }.map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19657), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous35 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous35 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19657: String::new(),
            runnable: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous34 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous35,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous35&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous34
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}

impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    fn isRunning(&amp;mut self) -&gt; bool { crate::org::allbinary::thread::ABRunnable::ABRunnable::isRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self)) }
    fn setRunning(&amp;mut self, p1: bool) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setRunning(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
    fn setThread(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::java::lang::Thread::Thread&gt;&gt;&gt;) { crate::org::allbinary::thread::ABRunnable::ABRunnable::setThread(crate::org::allbinary::thread::ABRunnable::ABRunnableDyn::as_ABRunnable_mut(self), p1) }
}
impl Runnable for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GD0SpecialAnimationConditionGDNodesAnonymous34 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous35, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous35&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: ABRunnable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            logUtil: None,
            commonStrings: None,
            gdNodeStatsFactory: None,
            gdUtil: None,
            gameGlobals: None,
        };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous35, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous35&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            pub fn run(&amp;mut self) {
                match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    jcall!(self.gdNodeStatsFactory).push(0, 19657);
                    jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).process();
                    jcall!(self.gdNodeStatsFactory).push(1, 19657);
                })) {
                    Ok(_) =&gt; {}
                    Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                    }
                }
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    type Target = ABRunnable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::thread::ABRunnable::ABRunnableDyn for GD0SpecialAnimationConditionGDNodesAnonymous34 {
    fn as_ABRunnable(&amp;self) -&gt; &amp;crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;self.base }
    fn as_ABRunnable_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::thread::ABRunnable::ABRunnable { &amp;mut self.base }
    fn run(&amp;mut self) { Self::run(self) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous36 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19564: String,
    pub released: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous36
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous36 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19564);
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19564 = String::from("Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,");
        this.released = true;
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if match (&amp;jcall!(motionGestureEvent).getMotionGesture(), &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.released = true;
                return false;
            }
            if match (&amp;jcall!(motionGestureEvent).getMotionGesture(), &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.released = false;
            }
            if self.released {
                return false;
            }
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).processReleased();
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19564), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous36 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous36 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19564: String::new(),
            released: false,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous37 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19481: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous37
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous37 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous37 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19481);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19481 = String::from("Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 23 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 23 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19481), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous37 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous37 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19481: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous37 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous37 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous37 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous38 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19421: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous38
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous38 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19421);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19421 = String::from("Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment54">
<xsl:text>            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 18 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 18 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19421), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous38 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous38 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19421: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous39 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19361: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous39
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous39 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19361);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19361 = String::from("Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
</xsl:text>
</xsl:template>

<xsl:template name="fragment55">
<xsl:text>        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 12 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 12 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19361), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous39 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous39 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19361: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous40 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19301: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous40
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous40 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19301);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19301 = String::from("Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 7 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment56">
<xsl:text>            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 7 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19301), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous40 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous40 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19301: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous41 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19241: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous41
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous41 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19241);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19241 = String::from("Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 3 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 3 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
</xsl:text>
</xsl:template>

<xsl:template name="fragment57">
<xsl:text>                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19241), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous41 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous41 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19241: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous42 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19171: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous42
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous42 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19171);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19171 = String::from("Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut EnemySize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for EnemyIndex2 in (0..EnemySize2) {
                let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                let mut index2: i32 = 0;
                while index2 &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                    let mut initialSize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) };
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment58">
<xsl:text>                    let mut index: i32 = 0;
                    while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                        if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList2)) } {
                        index2 -= 1;
                    }
                    index2 += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut EnemySize2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for EnemyIndex2 in (0..EnemySize2) {
                let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let erased = ({ let java_arguments = (EnemyIndex2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) });
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList2), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut index: i32 = 0;
                while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    if { let java_arguments = (gameLayer2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(gameLayer2)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(gameLayer2)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                        index -= 1;
                    }
                    index += 1;
                }
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment59">
<xsl:text>                if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(BaseGDGameLayerList)) }) == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(BaseGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Base&gt;() }, "ClassCastException: not a Base"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Base&gt;) } });
                let mut sizeG: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
                for indexG in (0..sizeG) {
                    let mut EnemyGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (indexG.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) };
                    if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(EnemyGDGameLayerList)) }) == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(EnemyGDGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
                    let mut Enemy: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                    if { let java_arguments = (BaseGDGameLayer25.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;), EnemyGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(BaseGDGameLayer25)) }), java_arguments.0, java_arguments.1) } {
                        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(BaseGDGameLayer25)) } {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" GD Collision not allowed is already destroyed")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return Some(result.clone());
                        }
                        gameLayerArray[(0) as usize] = EnemyGDGameLayer.clone();
                        gameLayerArray[(44) as usize] = BaseGDGameLayer25.clone();
                        result = true;
                    }
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19171), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous42 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous42 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19171: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment60">
<xsl:text>    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous43 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19077: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous43
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous43 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19077);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19077 = String::from("Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(EnemyGDGameLayer)) }; java_value }) &gt; jcall!(self.gdUtil).SceneWindowWidth() {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19077), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous43 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous43 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19077: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment61">
<xsl:text>    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous44 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_19034: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous44
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous44 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19034);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19034 = String::from("Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ((({ let java_field = jcall!(self.globals).delayNominator.clone(); java_field })) as f64) &gt; 0.1 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if ((({ let java_field = jcall!(self.globals).delayNominator.clone(); java_field })) as f64) &gt; 0.1 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19034), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous44 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous44 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19034: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment62">
<xsl:text>    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous45 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18975: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous45
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous45 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18975);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18975 = String::from("Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(EnemyGDGameLayer)) }) &lt; 60 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18975), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous45 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous45 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18975: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment63">
<xsl:text>    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous46 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18795: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous46
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous46 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous46 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18795);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18795 = String::from("Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader3GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(6) as usize].clone();
                let mut Invader3: Option&lt;Rc&lt;RefCell&lt;Invader3&gt;&gt;&gt; = (({ let java_field = jcall!(Invader3GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader3&gt;() }, "ClassCastException: not a Invader3"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader3&gt;) } });
                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18795), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous46 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous46 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18795: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous46 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous46 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment64">
<xsl:text>    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous46 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous47 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18777: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous47
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous47 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18777);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18777 = String::from("Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader3GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(6) as usize].clone();
                let mut Invader3: Option&lt;Rc&lt;RefCell&lt;Invader3&gt;&gt;&gt; = (({ let java_field = jcall!(Invader3GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader3&gt;() }, "ClassCastException: not a Invader3"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader3&gt;) } });
                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18777), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous47 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous47 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment65">
<xsl:text>            globals: None,
            CONDITION_AS_STRING_18777: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous48 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18775: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous48
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous48 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18775);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18775 = String::from("Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18777.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18795.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if result {
                self.processSub();
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18777.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18795.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if result {
                self.processMotionSub(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18777.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18795.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if result {
                self.processArraySub(gameLayerArray.clone());
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processSub(&amp;mut self) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18842.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18860.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18842.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18860.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18842.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18860.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment66">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous48 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous48 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18775: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processSub(&amp;mut self) { Self::processSub(self) }
    fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) { Self::processMotionSub(self, motionGestureEvent, lastMotionGestureInput) }
    fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) { Self::processArraySub(self, gameLayerArray) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous49 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18635: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous49
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous49 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18635);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18635 = String::from("Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(5) as usize].clone();
                let mut Invader2: Option&lt;Rc&lt;RefCell&lt;Invader2&gt;&gt;&gt; = (({ let java_field = jcall!(Invader2GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader2&gt;() }, "ClassCastException: not a Invader2"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader2&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment67">
<xsl:text>                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18635), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous49 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous49 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18635: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous50 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18617: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous50
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous50 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18617);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18617 = String::from("Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(5) as usize].clone();
                let mut Invader2: Option&lt;Rc&lt;RefCell&lt;Invader2&gt;&gt;&gt; = (({ let java_field = jcall!(Invader2GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader2&gt;() }, "ClassCastException: not a Invader2"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader2&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment68">
<xsl:text>                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18617), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous50 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous50 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18617: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous51 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18615: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous51
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous51 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18615);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18615 = String::from("Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18617.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18635.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if result {
                self.processSub();
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18617.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18635.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if result {
                self.processMotionSub(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return result.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment69">
<xsl:text>        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18617.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18635.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if result {
                self.processArraySub(gameLayerArray.clone());
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processSub(&amp;mut self) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18682.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18682.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18682.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous51 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous51 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18615: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processSub(&amp;mut self) { Self::processSub(self) }
    fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) { Self::processMotionSub(self, motionGestureEvent, lastMotionGestureInput) }
    fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) { Self::processArraySub(self, gameLayerArray) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous52 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18481: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous52
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous52 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18481);
        this.gdUtil = GDUtil::getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment70">
<xsl:text>        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18481 = String::from("Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(4) as usize].clone();
                let mut Invader1: Option&lt;Rc&lt;RefCell&lt;Invader1&gt;&gt;&gt; = (({ let java_field = jcall!(Invader1GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader1&gt;() }, "ClassCastException: not a Invader1"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader1&gt;) } });
                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18481), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous52 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous52 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18481: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous53 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18463: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous53
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous53 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
</xsl:text>
</xsl:template>

<xsl:template name="fragment71">
<xsl:text>            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18463);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18463 = String::from("Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = gameLayerArray[(4) as usize].clone();
                let mut Invader1: Option&lt;Rc&lt;RefCell&lt;Invader1&gt;&gt;&gt; = (({ let java_field = jcall!(Invader1GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Invader1&gt;() }, "ClassCastException: not a Invader1"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Invader1&gt;) } });
                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18463), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous53 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous53 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18463: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous54 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18461: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous54
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous54 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment72">
<xsl:text>        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18461);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18461 = String::from("Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18463.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18481.clone(); java_field })) as usize]).process() {
                result = false;
            }
            if result {
                self.processSub();
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18463.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18481.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                result = false;
            }
            if result {
                self.processMotionSub(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut result: bool = true;
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18463.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if !jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18481.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                result = false;
            }
            if result {
                self.processArraySub(gameLayerArray.clone());
            }
            return result.clone();
        }
        

        // throws Exception
        pub fn processSub(&amp;mut self) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous54 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous54 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18461: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment73">
<xsl:text>    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
    fn processSub(&amp;mut self) { Self::processSub(self) }
    fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) { Self::processMotionSub(self, motionGestureEvent, lastMotionGestureInput) }
    fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) { Self::processArraySub(self, gameLayerArray) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous55 {
    pub base: GDNode,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18375: String,
    pub CONDITION_AS_STRING_18380: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous55
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous55 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.resources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous55 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18380);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_18375 = String::from("Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=");
        this.CONDITION_AS_STRING_18380 = String::from("Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(({ let java_field = jcall!(self.globals).InvaderTimerTimeDelayHelper.clone(); java_field })).as_TimeDelayHelper_mut().delay = (({ let java_value = 1000 * jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).delayNominator.clone(); java_field }).clone()); java_value }) / jcall!(self.gdUtil).GlobalVariable_int(({ let java_field = jcall!(self.gameGlobals).defaultDenominator.clone(); java_field }).clone()));
            if jcall!(({ let java_field = jcall!(self.globals).InvaderTimerTimeDelayHelper.clone(); java_field })).isTime(({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }).clone()) {
                return true;
            } else {
                return false;
            }
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18380), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous55 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous55 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            resources: None,
            EVENT_AS_STRING_18375: String::new(),
            CONDITION_AS_STRING_18380: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous55 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment74">
<xsl:text>    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous55 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous55 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous56 {
    pub base: GDNode,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18306: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous56
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous56 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18306);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18306 = String::from("Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            if ({ let java_field = jcall!(self.gameGlobals).controlsTimeoutTime.clone(); java_field }) &lt; ({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }) - 3000_i64 {
                result = true;
            } else {
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index: i32) -&gt; bool {
            { let java_arguments = (index.clone(),); self.base.processIndexStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18306), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous56 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous56 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment75">
<xsl:text>    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18306: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index: i32) -&gt; bool { Self::processIndex(self, index) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous57 {
    pub base: GDNode,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18246: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous57
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous57 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18246);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18246 = String::from("Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            if ({ let java_field = jcall!(self.gameGlobals).controlsTimeoutTime.clone(); java_field }) == -1_i64 {
                result = true;
            } else {
            }
            self.base.processStatsE();
            return result.clone();
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index: i32) -&gt; bool {
            { let java_arguments = (index.clone(),); self.base.processIndexStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18246), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous57 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous57 GDNode ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment76">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18246: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index: i32) -&gt; bool { Self::processIndex(self, index) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous58 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_17981: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous58
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous58 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17981);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_17981 = String::from("Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_17981), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous58 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous58 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
</xsl:text>
</xsl:template>

<xsl:template name="fragment77">
<xsl:text>            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_17981: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous59 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_17961: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous59
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous59 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17961);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_17961 = String::from("Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                self.base.processStatsE();
                return true;
            }
            self.base.processStatsE();
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_17961), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous59 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous59 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_17961: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment78">
<xsl:text>    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD0SpecialAnimationConditionGDNodesAnonymous60 {
    pub base: GDNode,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationConditionGDNodesAnonymous60
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobalsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobalsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD0SpecialAnimationConditionGDNodesAnonymous60 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>);
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = String::from("Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.gameGlobalsFactory).newCanvas.clone(); java_field }) {
                jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                return true;
            }
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous60 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationConditionGDNodesAnonymous60 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameGlobalsFactory: None,
            CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment79">
<xsl:text>    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment80">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor;
use crate::org::allbinary::game::score::HighScore::HighScore;
use crate::org::allbinary::game::score::HighScores::HighScores;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::screen::DisplayPointScalar::DisplayPointScalar;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::input::motion::button::TouchScreenFactory::TouchScreenFactory;
use crate::org::allbinary::math::LayerDistanceUtil::LayerDistanceUtil;
use crate::org::allbinary::math::RectangleCollisionUtil::RectangleCollisionUtil;
use crate::org::allbinary::thread::NullRunnable::NullRunnable;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::logic::system::os::GenericOperatingSystem::GenericOperatingSystem;
use crate::org::allbinary::logic::system::os::OperatingSystemFactory::OperatingSystemFactory;
use crate::org::allbinary::thread::ABRunnable::ABRunnable;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutCondition name=Title
pub struct GD1SpecialAnimationConditionGDNodes {
    pub base: SpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub touchScreenFactory: Option&lt;Rc&lt;RefCell&lt;TouchScreenFactory&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub groupLayerManagerListener: Option&lt;Rc&lt;RefCell&lt;GroupLayerManagerListener&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdNodes: Option&lt;Rc&lt;RefCell&lt;GDNodes&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationConditionGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationConditionGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchScreenFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.groupLayerManagerListener, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobalsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.objectStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickDisplayInfoSingleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdBehaviorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.imageResources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.resources, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
</xsl:text>
</xsl:template>

<xsl:template name="fragment81">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchScreenFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.groupLayerManagerListener);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobalsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.objectStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickDisplayInfoSingleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdBehaviorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
    }
}

pub static mut GD1SpecialAnimationConditionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD1SpecialAnimationConditionGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD1SpecialAnimationConditionGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD1SpecialAnimationConditionGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD1SpecialAnimationConditionGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD1SpecialAnimationConditionGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD1SpecialAnimationConditionGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD1SpecialAnimationConditionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationConditionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationConditionGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimationConditionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationConditionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationConditionGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = SpecialAnimation::new_struct({ let java_argument = AnimationBehavior::getInstance(); java_argument });
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.touchScreenFactory = TouchScreenFactory::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdNodes = jcall!(GDNodeUtil::getInstance()).getOrCreateInstance(1);
        this.objectStrings = GDObjectStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this.imageResources = GD1SpecialAnimationImageResources::getInstance();
        this.resources = GD1SpecialAnimationGDResources::getInstance();
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut NODE_22255: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous4::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment82">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22255.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22255"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22255.clone(); java_field })) as usize] = NODE_22255.clone();
            let mut NODE_22392: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous3::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22392.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22392"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22392.clone(); java_field })) as usize] = NODE_22392.clone();
            let mut NODE_22429: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous2::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodes&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22429.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22429"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22429.clone(); java_field })) as usize] = NODE_22429.clone();
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment83">
<xsl:text>    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            nullUtil: None,
            arrayUtil: None,
            stringUtil: None,
            EMPTY_STRING: String::new(),
            touchScreenFactory: None,
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            smallIntegerSingletonFactory: None,
            groupLayerManagerListener: None,
            gameGlobalsFactory: None,
            gdNodes: None,
            objectStrings: None,
            gdNodeStatsFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD1SpecialAnimationConditionGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD1SpecialAnimationConditionGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD1SpecialAnimationConditionGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD1SpecialAnimationConditionGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


pub struct GD1SpecialAnimationConditionGDNodesAnonymous2 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_22429: String,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationConditionGDNodesAnonymous2
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD1SpecialAnimationConditionGDNodesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22429);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_22429 = String::from("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_22429.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).anyKeyProcessorArray[(0) as usize] = GD1SpecialAnimationConditionGDNodesAnonymous1::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodesAnonymous2&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn&gt;&gt;);
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize] = GDNode::new(22429).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22429), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous2 GDNode ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment84">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous2 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_22429: String::new(),
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD1SpecialAnimationConditionGDNodesAnonymous1 {
    pub base: GDRGameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodesAnonymous2,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodesAnonymous2&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationConditionGDNodesAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationConditionGDNodesAnonymous1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD1SpecialAnimationConditionGDNodesAnonymous1 {

    pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodesAnonymous2, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodesAnonymous2&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDRGameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodesAnonymous2, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodesAnonymous2&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
                jcall!(self.releasedGameInputProcessor).process(allbinaryLayerManager.clone(), keyAsInteger.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).processReleased();
                jcall!(self.releasedGameInputProcessor).processReleased(allbinaryLayerManager.clone(), keyAsInteger.clone());
            }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous1 {
    type Target = GDRGameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn for GD1SpecialAnimationConditionGDNodesAnonymous1 {
    fn as_GameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;self.base.base }
    fn as_GameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor { &amp;mut self.base.base }
    fn processReleasedEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor::processReleasedEvent(crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn::as_GDRGameInputProcessor_mut(self), p1, p2) }
    fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::process(self, allbinaryLayerManager, keyAsInteger) }
    fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) { Self::processReleased(self, allbinaryLayerManager, keyAsInteger) }
}
impl crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn for GD1SpecialAnimationConditionGDNodesAnonymous1 {
    fn as_GDRGameInputProcessor(&amp;self) -&gt; &amp;crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;self.base }
    fn as_GDRGameInputProcessor_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor { &amp;mut self.base }
}


pub struct GD1SpecialAnimationConditionGDNodesAnonymous3 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_22392: String,
    pub released: bool,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationConditionGDNodesAnonymous3
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment85">
<xsl:text>    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD1SpecialAnimationConditionGDNodesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22392);
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_22392 = String::from("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,");
        this.released = true;
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if match (&amp;jcall!(motionGestureEvent).getMotionGesture(), &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.released = true;
                return false;
            }
            if match (&amp;jcall!(motionGestureEvent).getMotionGesture(), &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.released = false;
            }
            if self.released {
                return false;
            }
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).processReleased();
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22392), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous3 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous3 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_22392: String::new(),
            released: false,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


pub struct GD1SpecialAnimationConditionGDNodesAnonymous4 {
    pub base: GDNode,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_22255: String,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationConditionGDNodesAnonymous4
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationConditionGDNodesAnonymous4 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment86">
<xsl:text>    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobalsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobalsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GD1SpecialAnimationConditionGDNodesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22255);
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.CONDITION_AS_STRING_22255 = String::from("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.gameGlobalsFactory).newCanvas.clone(); java_field }) {
                jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_22255.clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                return true;
            }
            return false;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22255), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous4 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationConditionGDNodesAnonymous4 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            gameGlobalsFactory: None,
            CONDITION_AS_STRING_22255: String::new(),
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous4 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD1SpecialAnimationConditionGDNodesAnonymous4 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
    fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDGameLayer(self, gameLayer, x, y) }
    fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) { Self::processGDObject(self, gdObject, x, y) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
