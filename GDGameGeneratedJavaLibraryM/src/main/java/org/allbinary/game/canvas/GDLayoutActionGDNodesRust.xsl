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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::commands::GameCommandsFactory::GameCommandsFactory;
use crate::org::allbinary::game::GDGameCommandFactory::GDGameCommandFactory;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory::GDPrimitiveDrawingLinesOnlyAnimationFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::physics::velocity::DragVelocityBehavior::DragVelocityBehavior;
use crate::org::allbinary::game::physics::velocity::NoDragVelocityBehavior::NoDragVelocityBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::score::HighScore::HighScore;
use crate::org::allbinary::game::score::HighScoreNamePersistanceSingleton::HighScoreNamePersistanceSingleton;
use crate::org::allbinary::game::score::HighScores::HighScores;
use crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBase;
use crate::org::allbinary::game::score::HighScoresResultsListener::HighScoresResultsListener;
use crate::org::allbinary::game::score::displayable::HighScoreUtil::HighScoreUtil;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::input::event::VirtualKeyboardEventHandler::VirtualKeyboardEventHandler;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::math::NoDecimalTrigTable::NoDecimalTrigTable;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::thread::SecondaryThreadPool::SecondaryThreadPool;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::node::action::GD0Action0GDNodes::GD0Action0GDNodes;
use crate::org::allbinary::game::canvas::node::action::GD0Action1GDNodes::GD0Action1GDNodes;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GDGlobalSpecialAnimationImageResources::GDGlobalSpecialAnimationImageResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutAction name=Phase1
pub struct GD0SpecialAnimationActionGDNodes {
    pub base: SpecialAnimation,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationActionGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationActionGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.abeClientInformation, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.abeClientInformation);
    }
}

pub static mut GD0SpecialAnimationActionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD0SpecialAnimationActionGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD0SpecialAnimationActionGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD0SpecialAnimationActionGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD0SpecialAnimationActionGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD0SpecialAnimationActionGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD0SpecialAnimationActionGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD0SpecialAnimationActionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationActionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationActionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationActionGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimationActionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationActionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationActionGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationActionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut globalImageResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; = GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17634.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17634"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17634.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_17634.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17699.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17699"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17699.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17699.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17727.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17727"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17727.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17727.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17748.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17748"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17748.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17748.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17778.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17778"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17778.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17778.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17864.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17864"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17864.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_17864.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17885.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17885"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17885.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17885.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17915.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17915"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17915.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_17915.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17933.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17933"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17933.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_17933.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18027.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18027"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18027.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18027.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18045.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18045"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18045.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18045.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18067.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18067"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18067.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18067.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18085.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18085"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18085.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18085.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18107.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18107"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18107.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18107.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18132.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18132"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18132.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18132.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18150.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18150"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18150.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18150.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18168.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18168"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18168.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18168.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18264.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18264"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18264.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18264.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18282.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18282"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18282.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18282.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18324.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18324"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18324.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18324.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18338.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18338"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18338.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18338.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18350.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18350"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18350.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18350.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18362.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18362"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18362.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18362.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18402.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18402"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18402.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18402.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18420.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18420"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18420.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18420.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18438.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18438"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18438.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18438.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18506.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18506"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18506.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18506.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18528.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18528"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18528.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18528.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18574.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18574"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18574.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18574.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18592.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18592"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18592.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18592.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18660.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18660"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18660.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18660.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18682.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18682"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18682.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18682.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18716.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18716"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18716.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18716.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18734.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18734"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18734.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18734.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18752.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18752"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18752.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18752.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18842.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18842"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18842.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18842.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18860.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18860"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18860.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18860.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18895.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18895"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18895.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18895.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18909.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18909"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18909.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_18909.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18993.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18993"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18993.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_18993.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19011.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19011"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19011.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19011.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19052.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19052"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19052.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19052.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19095.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19095"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19095.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19095.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19113.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19113"))));
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19113.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19113.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19190.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19190"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19190.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19190.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19259.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19259"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19259.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19259.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19277.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19277"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19277.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19277.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19319.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19319"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19319.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19319.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19337.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19337"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19337.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19337.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19379.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19379"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19379.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19379.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19397.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19397"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19397.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19397.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19439.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19439"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19439.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19439.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19457.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19457"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19457.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19457.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19499.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19499"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19499.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19499.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19517.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19517"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19517.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19517.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19578.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19578"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19578.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19578.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19592.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19592"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19592.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19592.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19606.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19606"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19606.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19606.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19620.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19620"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19620.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19620.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19634.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19634"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19634.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19634.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19699.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19699"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19699.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19699.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19833.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19833"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19833.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_19833.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19855.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19855"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19855.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19855.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19948.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19948"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19948.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_19948.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20010.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20010"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20010.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20010.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20072.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20072"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20072.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20072.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20094.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20094"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20094.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20094.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20168.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20168"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20168.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20168.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20182.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20182"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20182.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20182.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20196.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20196"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20196.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20196.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20232.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20232"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20232.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20232.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20282.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20282"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20282.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20282.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20296.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20296"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20296.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20296.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20328.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20328"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20328.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20328.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20378.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20378"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20378.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20378.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20392.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20392"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20392.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20392.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20406.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20406"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20406.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20406.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20437.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20437"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20437.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20437.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20478.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20478"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20478.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20478.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20525.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20525"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20525.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20525.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20566.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20566"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20566.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20566.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20580.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20580"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20580.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20580.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20627.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20627"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20627.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20627.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20641.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20641"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20641.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20641.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20655.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20655"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20655.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20655.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20673.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20673"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20673.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20673.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20767.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20767"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20767.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20767.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20789.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20789"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20789.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20789.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20810.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20810"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20810.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20810.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20847.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20847"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20847.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20847.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20901.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20901"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20901.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_20901.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20915.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20915"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20915.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20915.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20929.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20929"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20929.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20929.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20947.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20947"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20947.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20947.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20965.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20965"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20965.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_20965.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21037.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21037"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21037.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action1GDNodes::getInstance()).NODE_21037.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21100.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21100"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21100.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_21100.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21224.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21224"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21224.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_21224.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21272.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21272"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21272.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_21272.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21290.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21290"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21290.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0Action0GDNodes::getInstance()).NODE_21290.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            abeClientInformation: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationActionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationActionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD0SpecialAnimationActionGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD0SpecialAnimationActionGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD0SpecialAnimationActionGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD0SpecialAnimationActionGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::commands::GameCommandsFactory::GameCommandsFactory;
use crate::org::allbinary::game::GDGameCommandFactory::GDGameCommandFactory;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory::GDPrimitiveDrawingLinesOnlyAnimationFactory;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory;
use crate::org::allbinary::game::physics::velocity::DragVelocityBehavior::DragVelocityBehavior;
use crate::org::allbinary::game::physics::velocity::NoDragVelocityBehavior::NoDragVelocityBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::score::HighScore::HighScore;
use crate::org::allbinary::game::score::HighScoreNamePersistanceSingleton::HighScoreNamePersistanceSingleton;
use crate::org::allbinary::game::score::HighScores::HighScores;
use crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBase;
use crate::org::allbinary::game::score::HighScoresResultsListener::HighScoresResultsListener;
use crate::org::allbinary::game::score::displayable::HighScoreUtil::HighScoreUtil;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::input::event::VirtualKeyboardEventHandler::VirtualKeyboardEventHandler;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::math::NoDecimalTrigTable::NoDecimalTrigTable;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::thread::SecondaryThreadPool::SecondaryThreadPool;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::node::action::GD1Action1GDNodes::GD1Action1GDNodes;
use crate::org::allbinary::game::canvas::node::action::GD1Action0GDNodes::GD1Action0GDNodes;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GDGlobalSpecialAnimationImageResources::GDGlobalSpecialAnimationImageResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutAction name=Title
pub struct GD1SpecialAnimationActionGDNodes {
    pub base: SpecialAnimation,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationActionGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationActionGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.abeClientInformation, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.abeClientInformation);
    }
}

pub static mut GD1SpecialAnimationActionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD1SpecialAnimationActionGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD1SpecialAnimationActionGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD1SpecialAnimationActionGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD1SpecialAnimationActionGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD1SpecialAnimationActionGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD1SpecialAnimationActionGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD1SpecialAnimationActionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationActionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationActionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationActionGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimationActionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationActionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationActionGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationActionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut globalImageResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; = GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22266.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22266"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22266.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action1GDNodes::getInstance()).NODE_22266.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22284.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22284"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22284.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action0GDNodes::getInstance()).NODE_22284.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22302.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22302"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22302.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action0GDNodes::getInstance()).NODE_22302.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22320.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22320"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22320.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action0GDNodes::getInstance()).NODE_22320.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22338.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22338"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22338.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action1GDNodes::getInstance()).NODE_22338.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22406.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22406"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22406.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action1GDNodes::getInstance()).NODE_22406.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22440.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22440"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22440.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1Action0GDNodes::getInstance()).NODE_22440.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            }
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationActionGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            abeClientInformation: None,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationActionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationActionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD1SpecialAnimationActionGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD1SpecialAnimationActionGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD1SpecialAnimationActionGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD1SpecialAnimationActionGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
