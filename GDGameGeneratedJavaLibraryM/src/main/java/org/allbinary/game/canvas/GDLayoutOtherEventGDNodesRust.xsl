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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes::GD0BuiltIn0GDNodes;
use crate::org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes::GD0BuiltIn1GDNodes;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutOtherEvent name=Phase1
pub struct GD0SpecialAnimationOtherEventGDNodes {
    pub base: SpecialAnimation,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0SpecialAnimationOtherEventGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD0SpecialAnimationOtherEventGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickDisplayInfoSingleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.objectStrings, visit);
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
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickDisplayInfoSingleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.objectStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
    }
}

pub static mut GD0SpecialAnimationOtherEventGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD0SpecialAnimationOtherEventGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationOtherEventGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationOtherEventGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationOtherEventGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimationOtherEventGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationOtherEventGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationOtherEventGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationOtherEventGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.objectStrings = GDObjectStrings::getInstance();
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
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17688.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17688"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17688.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_17688.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17722.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17722"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17722.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_17722.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17773.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17773"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17773.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_17773.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17831.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17831"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17831.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_17831.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17859.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17859"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17859.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_17859.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17910.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17910"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17910.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_17910.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17956.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17956"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17956.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_17956.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17979.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17979"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_17979.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_17979.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18127.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18127"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18127.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18127.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18188.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18188"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18188.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18188.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18241.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18241"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18241.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18241.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18301.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18301"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18301.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18301.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18375.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18375"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18375.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18375.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18397.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18397"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18397.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18397.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18456.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18456"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18456.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18456.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18551.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18551"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18551.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18551.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18610.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18610"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18610.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18610.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18701.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18701"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18701.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18701.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18711.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18711"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18711.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18711.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18770.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18770"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18770.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18770.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18890.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18890"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18890.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18890.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18965.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18965"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18965.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_18965.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18970.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18970"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_18970.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_18970.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19029.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19029"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19029.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19029.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19072.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19072"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19072.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_19072.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19166.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19166"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19166.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19166.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19236.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19236"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19236.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19236.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19296.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19296"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19296.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19296.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19356.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19356"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19356.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19356.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19416.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19416"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19416.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19416.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19476.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19476"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19476.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19476.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19559.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19559"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19559.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19559.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19652.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19652"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19652.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_19652.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19676.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19676"))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19676.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19676.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19719.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19719"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19719.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19719.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19743.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19743"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19743.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_19743.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19786.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19786"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19786.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19786.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19810.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19810"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19810.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_19810.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19883.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19883"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19883.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_19883.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19906.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19906"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19906.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19906.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19925.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19925"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19925.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19925.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19968.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19968"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19968.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19968.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19987.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19987"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_19987.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_19987.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20030.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20030"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20030.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20030.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20049.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20049"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20049.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20049.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20121.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20121"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20121.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20121.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20144.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20144"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20144.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20144.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20258.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20258"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20258.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20258.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20354.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20354"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20354.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20354.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20432.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20432"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20432.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20432.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20455.clone(); java_field })) as usize])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20455"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20455.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20455.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20497.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20497"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20497.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20497.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20520.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20520"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20520.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20520.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20543.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20543"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20543.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20543.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20603.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20603"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20603.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20603.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20699.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20699"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20699.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20699.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20722.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20722"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20722.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20722.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20744.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20744"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20744.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20744.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20805.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20805"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20805.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20805.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20828.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20828"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20828.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20828.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20877.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20877"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20877.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_20877.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20991.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20991"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_20991.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_20991.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21014.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21014"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21014.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_21014.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21072.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21072"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21072.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_21072.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21095.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21095"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21095.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_21095.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21172.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21172"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21172.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_21172.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21241.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21241"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21241.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn0GDNodes::getInstance()).NODE_21241.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21267.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21267"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_21267.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD0BuiltIn1GDNodes::getInstance()).NODE_21267.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            objectStrings: None,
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
impl std::ops::Deref for GD0SpecialAnimationOtherEventGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationOtherEventGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD0SpecialAnimationOtherEventGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD0SpecialAnimationOtherEventGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD0SpecialAnimationOtherEventGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD0SpecialAnimationOtherEventGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes::GD1BuiltIn0GDNodes;
use crate::org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes::GD1BuiltIn1GDNodes;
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

//LayoutOtherEvent name=Title
pub struct GD1SpecialAnimationOtherEventGDNodes {
    pub base: SpecialAnimation,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1SpecialAnimationOtherEventGDNodes
impl crate::java::lang::JavaCycles::JavaTrace for GD1SpecialAnimationOtherEventGDNodes {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameTickDisplayInfoSingleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.objectStrings, visit);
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
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameTickDisplayInfoSingleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.objectStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.resources);
    }
}

pub static mut GD1SpecialAnimationOtherEventGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD1SpecialAnimationOtherEventGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationOtherEventGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationOtherEventGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationOtherEventGDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimationOtherEventGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationOtherEventGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationOtherEventGDNodes, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationOtherEventGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.objectStrings = GDObjectStrings::getInstance();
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
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22250.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22250"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22250.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1BuiltIn0GDNodes::getInstance()).NODE_22250.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22387.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22387"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22387.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1BuiltIn1GDNodes::getInstance()).NODE_22387.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22424.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22424"))));
            }
            jcall!(this.gameGlobals).nodeArray[(({ let java_field = jcall!(this.gameGlobals).NODE_22424.clone(); java_field })) as usize] = (({ let java_field = jcall!(GD1BuiltIn0GDNodes::getInstance()).NODE_22424.clone(); java_field })).map(|node| node as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).clone();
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationOtherEventGDNodes SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            objectStrings: None,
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
impl std::ops::Deref for GD1SpecialAnimationOtherEventGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationOtherEventGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD1SpecialAnimationOtherEventGDNodes {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD1SpecialAnimationOtherEventGDNodes {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD1SpecialAnimationOtherEventGDNodes {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD1SpecialAnimationOtherEventGDNodes {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
