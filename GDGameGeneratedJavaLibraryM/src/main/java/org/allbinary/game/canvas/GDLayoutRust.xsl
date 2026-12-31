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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//layoutName=Phase1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::input::event::RawKeyEventHandler::RawKeyEventHandler;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::form::GDFormInputProcessor::GDFormInputProcessor;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::BasicColorSetUtil::BasicColorSetUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler::BasicMotionGesturesHandler;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler::MovedMotionGesturesHandler;
use crate::org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler::ScrolledMotionGesturesHandler;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::math::RectangleCollisionUtil::RectangleCollisionUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;
use super::GDSpecialAnimation::GDSpecialAnimation;
use super::ABToGBUtil::ABToGBUtil;
use super::GDGameGlobals::GDGameGlobals;
use super::GDGlobalsSpecialAnimation::GDGlobalsSpecialAnimation;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0SpecialAnimationBuilder::GD0SpecialAnimationBuilder;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Count;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::ScoreNUM;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::ScoreTEXT;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::BombTextNUM;
use super::GDSceneGlobals::GDSceneGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Phase1
pub struct GD0SpecialAnimation {
    pub base: GDSpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub gdNodes: Option&lt;Rc&lt;RefCell&lt;GDNodes&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdGlobalsSpecialAnimation: Option&lt;Rc&lt;RefCell&lt;GDGlobalsSpecialAnimation&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub builder: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub clear: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimation
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimation {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.pointFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringBuilder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdGlobalsSpecialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.builder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.pointFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringBuilder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdGlobalsSpecialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.builder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
    }
}

pub static mut GD0SpecialAnimation_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD0SpecialAnimation {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD0SpecialAnimation {
    fn reset(&amp;mut self) { Self::reset(self) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD0SpecialAnimation {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD0SpecialAnimation {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD0SpecialAnimation {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD0SpecialAnimation {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD0SpecialAnimation {
    

    // throws Exception
    pub fn getInstance2(mut abCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; {
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        jcall!(abToGBUtil).abCanvas = abCanvas.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;);
        jcall!(abToGBUtil).allBinaryGameLayerManager = allBinaryGameLayerManager.clone();
        if match (&amp;unsafe { GD0SpecialAnimation_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimation_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimation::new()) };
        } else {
            let mut myInstance: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; = { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
            jcall!(myInstance).reinitInstances();
        }
        return { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = GDSpecialAnimation::new_struct();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.stringBuilder = StringMaker::new();
        this.gdNodes = jcall!(GDNodeUtil::getInstance()).getOrCreateInstance(0);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.clear = false;
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(this.gdNodeStatsFactory)) };
        this.globals = { let java_value = (GD0SpecialAnimationGlobals::getInstanceOrCreate()).clone(); java_value };
        super::GD0GDObjectsFactory::GD0GDObjectsFactory::getInstanceOrCreate();
        this.builder = GD0SpecialAnimationBuilder::new();
        jcall!(this.gdNodeStatsFactory).log(this.stringBuilder.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimation::GD0SpecialAnimation&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))));
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    // throws Exception
    pub fn processMotionEvents(&amp;mut self) {
        let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let reference = (jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn, _&gt;(&amp;reference).expect("ClassCastException: BasicArrayList")) };
        let mut motionEventSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(motionEventList)) };
        let mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt; = None;
        let mut motionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt; = None;
        let mut pressedAlready: bool = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(motionEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;MotionGestureEvent, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) }).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
                pressedAlready = true;
            } else if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if pressedAlready {
                    motionEventSize = index.clone();
                    break;
                }
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
            }
            jcall!(({ let java_field = jcall!(self.globals).lastPointGDNode.clone(); java_field })).processMotion(motionGestureEvent.clone(), ({ let java_field = jcall!(self.globals).lastMotionGestureInput.clone(); java_field }).clone());
            jcall!(({ let java_field = jcall!(self.globals).mouseButtonGDNode_19564.clone(); java_field })).processMotion(motionGestureEvent.clone(), ({ let java_field = jcall!(self.globals).lastMotionGestureInput.clone(); java_field }).clone());
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(({ let java_field = jcall!(self.globals).mouseButtonGDNode_19564.clone(); java_field })).processReleased();
            }
        }
        for index in (0..motionEventSize) {
            jcall!(motionEventList).removeAt(0);
        }
        let mut scrollingMotionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let reference = (jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn, _&gt;(&amp;reference).expect("ClassCastException: BasicArrayList")) };
        motionEventSize = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(scrollingMotionEventList)) }).clone(); java_value };
        pressedAlready = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(scrollingMotionEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;MotionGestureEvent, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) }).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
                pressedAlready = true;
            } else if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if pressedAlready {
                    motionEventSize = index.clone();
                    break;
                }
                jcall!(self.globals).lastScrollingMotionGestureInput = motionGestureInput.clone();
            }
        }
        for index in (0..motionEventSize) {
            jcall!(scrollingMotionEventList).removeAt(0);
        }
    }
    

    pub fn process(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).r#loop();
            if ({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field }) == 0 {
                jcall!(self.globals).processingMotionEventListIndex = 1;
                jcall!(self.globals).inUseMotionEventListIndex = 0;
            } else {
                jcall!(self.globals).processingMotionEventListIndex = 0;
                jcall!(self.globals).inUseMotionEventListIndex = 1;
            }
            if ({ let java_field = jcall!(self.globals).processingScrollingMotionEventListIndex.clone(); java_field }) == 0 {
                jcall!(self.globals).processingScrollingMotionEventListIndex = 1;
                jcall!(self.globals).inUseScrollingMotionEventListIndex = 0;
            } else {
                jcall!(self.globals).processingScrollingMotionEventListIndex = 0;
                jcall!(self.globals).inUseScrollingMotionEventListIndex = 1;
            }
            self.processMotionEvents();
            jcall!(self.gdNodes).process();
            jcall!(self.gdGlobalsSpecialAnimation).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18188.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18241.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18301.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18375.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19236.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19296.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19356.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19416.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19476.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19559.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19883.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19906.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19968.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20030.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20121.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20144.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20258.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20354.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20432.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20497.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20520.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20603.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20699.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20722.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20805.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20877.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20991.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21014.clone(); java_field })) as usize]).process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21072.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21095.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21172.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21241.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21267.clone(); java_field })) as usize]).process();
            let mut size: i32 = 0;
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                let mut removeList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                for index in (0..size) {
                    if { let java_arguments = (({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone(), index.clone(), ({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn::process(jcall!(({ let java_field = jcall!(self.globals).destroyOutsideBehavior.clone(); java_field })), java_arguments.0, java_arguments.1, java_arguments.2) } {
                        { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })), java_arguments.0) }); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(removeList), java_arguments.0) };
                    }
                }
                let mut gdGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(removeList)) }; java_bound }) {
                    gdGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(removeList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                    jcall!(gdGameLayer).setDestroyed(true);
                }
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                let mut removeList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                for index in (0..size) {
                    if { let java_arguments = (({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone(), index.clone(), ({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn::process(jcall!(({ let java_field = jcall!(self.globals).destroyOutsideBehavior.clone(); java_field })), java_arguments.0, java_arguments.1, java_arguments.2) } {
                        { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })), java_arguments.0) }); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(removeList), java_arguments.0) };
                    }
                }
                let mut gdGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(removeList)) }; java_bound }) {
                    gdGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(removeList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                    jcall!(gdGameLayer).setDestroyed(true);
                }
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).lastStartTime = ({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }).clone();
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
        let mut basicColorUtil: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::color::BasicColorSetUtil::BasicColorSetUtilDyn&gt;&gt;&gt; = BasicColorSetUtil::getInstance();
        { let java_receiver = basicColorUtil.clone(); let java_arguments = (graphics.clone(), { let java_argument = ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(); java_argument }, jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field })).intValue(),); jcall!(java_receiver).setBasicColorP3(java_arguments.0, java_arguments.1, java_arguments.2); };
        self.textObjectText5(x.clone(), y.clone());
        self.textObjectText6(x.clone(), y.clone());
        self.textObjectText7(x.clone(), y.clone());
        self.textObjectText8(x.clone(), y.clone());
    }
    

    pub fn textObjectText5(&amp;mut self, mut x: i32, mut y: i32) {
        let mut CountSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field }))) };
        if CountSize != 0 {
            let mut CountGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut CountGDobject: Option&lt;Rc&lt;RefCell&lt;Count&gt;&gt;&gt; = (({ let java_field = jcall!(CountGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Count&gt;() }, "ClassCastException: not a Count"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Count&gt;) } });
            let mut CountX: i32 = x + ({ let java_field = jcall!(CountGDobject).xP.clone(); java_field });
            let mut CountY: i32 = y + ({ let java_field = jcall!(CountGDobject).yP.clone(); java_field });
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            let mut CountRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(CountX.clone(), CountY.clone()); java_argument }, { let java_argument = jcall!(CountGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(CountGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(CountRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn textObjectText6(&amp;mut self, mut x: i32, mut y: i32) {
        let mut ScoreNUMSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field }))) };
        if ScoreNUMSize != 0 {
            let mut ScoreNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut ScoreNUMGDobject: Option&lt;Rc&lt;RefCell&lt;ScoreNUM&gt;&gt;&gt; = (({ let java_field = jcall!(ScoreNUMGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;ScoreNUM&gt;() }, "ClassCastException: not a ScoreNUM"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;ScoreNUM&gt;) } });
            let mut ScoreNUMX: i32 = x + ({ let java_field = jcall!(ScoreNUMGDobject).xP.clone(); java_field });
            let mut ScoreNUMY: i32 = y + ({ let java_field = jcall!(ScoreNUMGDobject).yP.clone(); java_field });
            let mut ScoreNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(ScoreNUMX.clone(), ScoreNUMY.clone()); java_argument }, { let java_argument = jcall!(ScoreNUMGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(ScoreNUMGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreNUMRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn textObjectText7(&amp;mut self, mut x: i32, mut y: i32) {
        let mut ScoreTEXTSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field }))) };
        if ScoreTEXTSize != 0 {
            let mut ScoreTEXTGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut ScoreTEXTGDobject: Option&lt;Rc&lt;RefCell&lt;ScoreTEXT&gt;&gt;&gt; = (({ let java_field = jcall!(ScoreTEXTGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;ScoreTEXT&gt;() }, "ClassCastException: not a ScoreTEXT"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;ScoreTEXT&gt;) } });
            let mut ScoreTEXTX: i32 = x + ({ let java_field = jcall!(ScoreTEXTGDobject).xP.clone(); java_field });
            let mut ScoreTEXTY: i32 = y + ({ let java_field = jcall!(ScoreTEXTGDobject).yP.clone(); java_field });
            let mut ScoreTEXTRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(ScoreTEXTX.clone(), ScoreTEXTY.clone()); java_argument }, { let java_argument = jcall!(ScoreTEXTGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(ScoreTEXTGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreTEXTRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn textObjectText8(&amp;mut self, mut x: i32, mut y: i32) {
        let mut BombTextNUMSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field }))) };
        if BombTextNUMSize != 0 {
            let mut BombTextNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut BombTextNUMGDobject: Option&lt;Rc&lt;RefCell&lt;BombTextNUM&gt;&gt;&gt; = (({ let java_field = jcall!(BombTextNUMGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;BombTextNUM&gt;() }, "ClassCastException: not a BombTextNUM"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;BombTextNUM&gt;) } });
            let mut BombTextNUMX: i32 = x + ({ let java_field = jcall!(BombTextNUMGDobject).xP.clone(); java_field });
            let mut BombTextNUMY: i32 = y + ({ let java_field = jcall!(BombTextNUMGDobject).yP.clone(); java_field });
            let mut BombTextNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(BombTextNUMX.clone(), BombTextNUMY.clone()); java_argument }, { let java_argument = jcall!(BombTextNUMGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(BombTextNUMGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BombTextNUMRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn open(&amp;mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(BasicMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(MovedMotionGesturesHandler::getInstance()), java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(ScrolledMotionGesturesHandler::getInstance()), java_arguments.0) };
        jcall!(GDFormInputProcessor::getInstance()).open();
    }
    

    pub fn close(&amp;mut self) {
        jcall!(GDFormInputProcessor::getInstance()).close();
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(MovedMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(BasicMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(ScrolledMotionGesturesHandler::getInstance()), java_arguments.0) };
        let mut motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).motionEventListOfList.clone(); java_field }).clone();
        let mut size: i32 = (motionEventListOfList.len() as i32).clone();
        for index in (0..size) {
            let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = motionEventListOfList[(index) as usize].clone();
            { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(motionEventList)) };
        }
        jcall!(self.globals).lastMotionGestureInput = { let java_value = (({ let java_field = jcall!(self.touchMotionGestureFactory).NO_MOTION.clone(); java_field })).clone(); java_value }.clone();
    }
    

    // throws Exception
    pub fn reinitInstances(&amp;mut self) {
        if !self.clear {
            return;
        }
        jcall!(self.globals).reset();
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
        let mut size: i32 = 0;
        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field }).clone());
        jcall!(self.builder).build();
        jcall!(self.logUtil).putF(String::from("This layout should not be the highscore layout"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
        jcall!(self.globals).highscoreSubmissionComplete = false;
        self.clear = false;
    }
    

    pub fn reset(&amp;mut self) {
        self.clear = true;
        jcall!(GDFormInputProcessor::getInstance()).reset();
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader1CacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader2CacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Invader3CacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ShipCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BackgroundCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BulletCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).LeftCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).RightCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).FireCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).UFOCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BombCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).CountCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }))) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BaseCacheGDGameLayerList.clone(); java_field }))) };
        jcall!(self.gdNodes).clear();
    }
    

    pub fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt; {
        return self.globals.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;);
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDSpecialAnimation::new_struct(),
            nullUtil: None,
            arrayUtil: None,
            pointFactory: None,
            rectangleCollisionUtil: None,
            gameTickTimeDelayHelper: None,
            gdNodeStatsFactory: None,
            stringBuilder: None,
            gdNodes: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdGlobalsSpecialAnimation: None,
            globals: None,
            builder: None,
            touchMotionGestureFactory: None,
            clear: false,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimation {
    type Target = GDSpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimation {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn for GD0SpecialAnimation {
    fn as_GDSpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimation { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    fn as_GDSpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimation { &amp;mut self.base }
    fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt; { Self::getGlobals(self) }
}
impl crate::org::allbinary::animation::Animation::AnimationDyn for GD0SpecialAnimation {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD0SpecialAnimation {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD0SpecialAnimation {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base.base }
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
    fn process(&amp;mut self) { Self::process(self) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD0SpecialAnimation {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>//layoutName=Title
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::input::event::RawKeyEventHandler::RawKeyEventHandler;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::form::GDFormInputProcessor::GDFormInputProcessor;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::BasicColorSetUtil::BasicColorSetUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler::BasicMotionGesturesHandler;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler::MovedMotionGesturesHandler;
use crate::org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler::ScrolledMotionGesturesHandler;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::math::RectangleCollisionUtil::RectangleCollisionUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;
use super::GDSpecialAnimation::GDSpecialAnimation;
use super::ABToGBUtil::ABToGBUtil;
use super::GDGameGlobals::GDGameGlobals;
use super::GDGlobalsSpecialAnimation::GDGlobalsSpecialAnimation;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1SpecialAnimationBuilder::GD1SpecialAnimationBuilder;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Title;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction2;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction1;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction1b;
use super::GDSceneGlobals::GDSceneGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Title
pub struct GD1SpecialAnimation {
    pub base: GDSpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub rectangleCollisionUtil: Option&lt;Rc&lt;RefCell&lt;RectangleCollisionUtil&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub gdNodes: Option&lt;Rc&lt;RefCell&lt;GDNodes&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdGlobalsSpecialAnimation: Option&lt;Rc&lt;RefCell&lt;GDGlobalsSpecialAnimation&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub builder: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub clear: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimation
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimation {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.pointFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.rectangleCollisionUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringBuilder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdGlobalsSpecialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.builder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.touchMotionGestureFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.pointFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.rectangleCollisionUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringBuilder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdGlobalsSpecialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.builder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.touchMotionGestureFactory);
    }
}

pub static mut GD1SpecialAnimation_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD1SpecialAnimation {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD1SpecialAnimation {
    fn reset(&amp;mut self) { Self::reset(self) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD1SpecialAnimation {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD1SpecialAnimation {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD1SpecialAnimation {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD1SpecialAnimation {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD1SpecialAnimation {
    

    // throws Exception
    pub fn getInstance2(mut abCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; {
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        jcall!(abToGBUtil).abCanvas = abCanvas.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;);
        jcall!(abToGBUtil).allBinaryGameLayerManager = allBinaryGameLayerManager.clone();
        if match (&amp;unsafe { GD1SpecialAnimation_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimation_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimation::new()) };
        } else {
            let mut myInstance: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; = { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
            jcall!(myInstance).reinitInstances();
        }
        return { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimation, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = GDSpecialAnimation::new_struct();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.stringBuilder = StringMaker::new();
        this.gdNodes = jcall!(GDNodeUtil::getInstance()).getOrCreateInstance(1);
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.clear = false;
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(this.gdNodeStatsFactory)) };
        this.globals = { let java_value = (GD1SpecialAnimationGlobals::getInstanceOrCreate()).clone(); java_value };
        super::GD1GDObjectsFactory::GD1GDObjectsFactory::getInstanceOrCreate();
        this.builder = GD1SpecialAnimationBuilder::new();
        jcall!(this.gdNodeStatsFactory).log(this.stringBuilder.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimation::GD1SpecialAnimation&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))));
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    // throws Exception
    pub fn processMotionEvents(&amp;mut self) {
        let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let reference = (jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn, _&gt;(&amp;reference).expect("ClassCastException: BasicArrayList")) };
        let mut motionEventSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(motionEventList)) };
        let mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt; = None;
        let mut motionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt; = None;
        let mut pressedAlready: bool = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(motionEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;MotionGestureEvent, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) }).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
                pressedAlready = true;
            } else if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if pressedAlready {
                    motionEventSize = index.clone();
                    break;
                }
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
            }
            jcall!(({ let java_field = jcall!(self.globals).lastPointGDNode.clone(); java_field })).processMotion(motionGestureEvent.clone(), ({ let java_field = jcall!(self.globals).lastMotionGestureInput.clone(); java_field }).clone());
            jcall!(({ let java_field = jcall!(self.globals).mouseButtonGDNode_22392.clone(); java_field })).processMotion(motionGestureEvent.clone(), ({ let java_field = jcall!(self.globals).lastMotionGestureInput.clone(); java_field }).clone());
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(({ let java_field = jcall!(self.globals).mouseButtonGDNode_22392.clone(); java_field })).processReleased();
            }
        }
        for index in (0..motionEventSize) {
            jcall!(motionEventList).removeAt(0);
        }
        let mut scrollingMotionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let reference = (jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn, _&gt;(&amp;reference).expect("ClassCastException: BasicArrayList")) };
        motionEventSize = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(scrollingMotionEventList)) }).clone(); java_value };
        pressedAlready = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(scrollingMotionEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;MotionGestureEvent, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) }).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
                pressedAlready = true;
            } else if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).RELEASED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if pressedAlready {
                    motionEventSize = index.clone();
                    break;
                }
                jcall!(self.globals).lastScrollingMotionGestureInput = motionGestureInput.clone();
            }
        }
        for index in (0..motionEventSize) {
            jcall!(scrollingMotionEventList).removeAt(0);
        }
    }
    

    pub fn process(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).r#loop();
            if ({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field }) == 0 {
                jcall!(self.globals).processingMotionEventListIndex = 1;
                jcall!(self.globals).inUseMotionEventListIndex = 0;
            } else {
                jcall!(self.globals).processingMotionEventListIndex = 0;
                jcall!(self.globals).inUseMotionEventListIndex = 1;
            }
            if ({ let java_field = jcall!(self.globals).processingScrollingMotionEventListIndex.clone(); java_field }) == 0 {
                jcall!(self.globals).processingScrollingMotionEventListIndex = 1;
                jcall!(self.globals).inUseScrollingMotionEventListIndex = 0;
            } else {
                jcall!(self.globals).processingScrollingMotionEventListIndex = 0;
                jcall!(self.globals).inUseScrollingMotionEventListIndex = 1;
            }
            self.processMotionEvents();
            jcall!(self.gdNodes).process();
            jcall!(self.gdGlobalsSpecialAnimation).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22250.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22387.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22424.clone(); java_field })) as usize]).process();
            let mut size: i32 = 0;
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !(({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) })).clone(); java_value };
                    { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::process(jcall!(gameLayer), java_arguments.0) };
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).lastStartTime = ({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }).clone();
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, mut x: i32, mut y: i32) {
        let mut basicColorUtil: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::color::BasicColorSetUtil::BasicColorSetUtilDyn&gt;&gt;&gt; = BasicColorSetUtil::getInstance();
        { let java_receiver = basicColorUtil.clone(); let java_arguments = (graphics.clone(), { let java_argument = ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(); java_argument }, jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field })).intValue(),); jcall!(java_receiver).setBasicColorP3(java_arguments.0, java_arguments.1, java_arguments.2); };
        self.textObjectText1(x.clone(), y.clone());
        self.textObjectText2(x.clone(), y.clone());
        self.textObjectText4(x.clone(), y.clone());
        self.textObjectText5(x.clone(), y.clone());
    }
    

    pub fn textObjectText1(&amp;mut self, mut x: i32, mut y: i32) {
        let mut TitleSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field }))) };
        if TitleSize != 0 {
            let mut TitleGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut TitleGDobject: Option&lt;Rc&lt;RefCell&lt;Title&gt;&gt;&gt; = (({ let java_field = jcall!(TitleGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Title&gt;() }, "ClassCastException: not a Title"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Title&gt;) } });
            let mut TitleX: i32 = x + ({ let java_field = jcall!(TitleGDobject).xP.clone(); java_field });
            let mut TitleY: i32 = y + ({ let java_field = jcall!(TitleGDobject).yP.clone(); java_field });
            let mut TitleRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(TitleX.clone(), TitleY.clone()); java_argument }, { let java_argument = jcall!(TitleGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(TitleGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(TitleRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field })), java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        }
    }
    

    pub fn textObjectText2(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction2Size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field }))) };
        if Instruction2Size != 0 {
            let mut Instruction2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut Instruction2GDobject: Option&lt;Rc&lt;RefCell&lt;Instruction2&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction2GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction2&gt;() }, "ClassCastException: not a Instruction2"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction2&gt;) } });
            let mut Instruction2X: i32 = x + ({ let java_field = jcall!(Instruction2GDobject).xP.clone(); java_field });
            let mut Instruction2Y: i32 = y + ({ let java_field = jcall!(Instruction2GDobject).yP.clone(); java_field });
            let mut Instruction2Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(Instruction2X.clone(), Instruction2Y.clone()); java_argument }, { let java_argument = jcall!(Instruction2GDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(Instruction2GDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction2Rectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn textObjectText4(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction1Size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field }))) };
        if Instruction1Size != 0 {
            let mut Instruction1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut Instruction1GDobject: Option&lt;Rc&lt;RefCell&lt;Instruction1&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction1GDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction1&gt;() }, "ClassCastException: not a Instruction1"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction1&gt;) } });
            let mut Instruction1X: i32 = x + ({ let java_field = jcall!(Instruction1GDobject).xP.clone(); java_field });
            let mut Instruction1Y: i32 = y + ({ let java_field = jcall!(Instruction1GDobject).yP.clone(); java_field });
            let mut Instruction1Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(Instruction1X.clone(), Instruction1Y.clone()); java_argument }, { let java_argument = jcall!(Instruction1GDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(Instruction1GDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1Rectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn textObjectText5(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction1bSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field }))) };
        if Instruction1bSize != 0 {
            let mut Instruction1bGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) };
            let mut Instruction1bGDobject: Option&lt;Rc&lt;RefCell&lt;Instruction1b&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction1bGDGameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction1b&gt;() }, "ClassCastException: not a Instruction1b"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction1b&gt;) } });
            let mut Instruction1bX: i32 = x + ({ let java_field = jcall!(Instruction1bGDobject).xP.clone(); java_field });
            let mut Instruction1bY: i32 = y + ({ let java_field = jcall!(Instruction1bGDobject).yP.clone(); java_field });
            let mut Instruction1bRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(Instruction1bX.clone(), Instruction1bY.clone()); java_argument }, { let java_argument = jcall!(Instruction1bGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(Instruction1bGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()); java_argument });
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1bRectangle.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn open(&amp;mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(BasicMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(MovedMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(ScrolledMotionGesturesHandler::getInstance()), java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>        jcall!(GDFormInputProcessor::getInstance()).open();
    }
    

    pub fn close(&amp;mut self) {
        jcall!(GDFormInputProcessor::getInstance()).close();
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(MovedMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(BasicMotionGesturesHandler::getInstance()), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(ScrolledMotionGesturesHandler::getInstance()), java_arguments.0) };
        let mut motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).motionEventListOfList.clone(); java_field }).clone();
        let mut size: i32 = (motionEventListOfList.len() as i32).clone();
        for index in (0..size) {
            let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = motionEventListOfList[(index) as usize].clone();
            { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(motionEventList)) };
        }
        jcall!(self.globals).lastMotionGestureInput = { let java_value = (({ let java_field = jcall!(self.touchMotionGestureFactory).NO_MOTION.clone(); java_field })).clone(); java_value }.clone();
    }
    

    // throws Exception
    pub fn reinitInstances(&amp;mut self) {
        if !self.clear {
            return;
        }
        jcall!(self.globals).reset();
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
        let mut size: i32 = 0;
        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field }))) }).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
            { let java_arguments = (gameLayer.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!({ let receiver = jcall!({ let receiver = jcall!(gameLayer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }), java_arguments.0) };
            { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::reset(jcall!(({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }))) };
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field }).clone());
        jcall!(self.builder).build();
        jcall!(self.logUtil).putF(String::from("This layout should not be the highscore layout"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
        jcall!(self.globals).highscoreSubmissionComplete = false;
        self.clear = false;
    }
    

    pub fn reset(&amp;mut self) {
        self.clear = true;
        jcall!(GDFormInputProcessor::getInstance()).reset();
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).BackgroundCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).TitleCacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1CacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction2CacheGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field }))) };
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(({ let java_field = jcall!(self.globals).Instruction1bCacheGDGameLayerList.clone(); java_field }))) };
        jcall!(self.gdNodes).clear();
    }
    

    pub fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt; {
        return self.globals.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;);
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimation GDSpecialAnimation SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDSpecialAnimation::new_struct(),
            nullUtil: None,
            arrayUtil: None,
            pointFactory: None,
            rectangleCollisionUtil: None,
            gameTickTimeDelayHelper: None,
            gdNodeStatsFactory: None,
            stringBuilder: None,
            gdNodes: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdGlobalsSpecialAnimation: None,
            globals: None,
            builder: None,
            touchMotionGestureFactory: None,
            clear: false,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimation {
    type Target = GDSpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimation {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn for GD1SpecialAnimation {
    fn as_GDSpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimation { &amp;self.base }
    fn as_GDSpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimation { &amp;mut self.base }
    fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt; { Self::getGlobals(self) }
}
impl crate::org::allbinary::animation::Animation::AnimationDyn for GD1SpecialAnimation {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD1SpecialAnimation {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD1SpecialAnimation {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base.base }
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
    fn process(&amp;mut self) { Self::process(self) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD1SpecialAnimation {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
