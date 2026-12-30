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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//layoutName=Phase1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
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

pub static mut GD0SpecialAnimation_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimation {
    

    // throws Exception
    pub fn getInstance2(mut abCanvas: Option&lt;Rc&lt;RefCell&lt;MyCanvas&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; {
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        jcall!(abToGBUtil).abCanvas = abCanvas.clone();
        jcall!(abToGBUtil).allBinaryGameLayerManager = allBinaryGameLayerManager.clone();
        if match (&amp;unsafe { GD0SpecialAnimation_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimation_instance = crate::java_into_object(GD0SpecialAnimation::new()) };
        } else {
            let mut myInstance: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; = { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
            jcall!(myInstance).reinitInstances();
        }
        return { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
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
        };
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
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        jcall!(this.gdNodeStatsFactory).reset();
        this.globals = { let java_value = (GD0SpecialAnimationGlobals::getInstanceOrCreate()).clone(); java_value };
        GD0GDObjectsFactory::getInstanceOrCreate();
        this.builder = GD0SpecialAnimationBuilder::new();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            jcall!(jcall!(this).gdNodeStatsFactory).log(jcall!(this).stringBuilder.clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()));
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }
    

    // throws Exception
    pub fn processMotionEvents(&amp;mut self) {
        let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone() /* as BasicArrayList */;
        let mut motionEventSize: i32 = jcall!(motionEventList).size();
        let mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt; = None;
        let mut motionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt; = None;
        let mut pressedAlready: bool = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ((jcall!(motionEventList).get(index.clone())).clone() /* as MotionGestureEvent */).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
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
        let mut scrollingMotionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone() /* as BasicArrayList */;
        motionEventSize = { let java_value = (jcall!(scrollingMotionEventList).size()).clone(); java_value };
        pressedAlready = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ((jcall!(scrollingMotionEventList).get(index.clone())).clone() /* as MotionGestureEvent */).clone(); java_value };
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20699.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20722.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20805.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20877.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20991.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21014.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21072.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21095.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21172.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21241.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21267.clone(); java_field })) as usize]).process();
            let mut size: i32 = 0;
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                let mut removeList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                for index in (0..size) {
                    if jcall!(({ let java_field = jcall!(self.globals).destroyOutsideBehavior.clone(); java_field })).process(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone(), index.clone(), ({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()) {
                        jcall!(removeList).add(jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).get(index.clone()));
                    }
                }
                let mut gdGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..{ let java_bound = jcall!(removeList).size(); java_bound }) {
                    gdGameLayer = { let java_value = ((jcall!(removeList).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                    jcall!(gdGameLayer).setDestroyed(true);
                }
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                let mut removeList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                for index in (0..size) {
                    if jcall!(({ let java_field = jcall!(self.globals).destroyOutsideBehavior.clone(); java_field })).process(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone(), index.clone(), ({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()) {
                        jcall!(removeList).add(jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).get(index.clone()));
                    }
                }
                let mut gdGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..{ let java_bound = jcall!(removeList).size(); java_bound }) {
                    gdGameLayer = { let java_value = ((jcall!(removeList).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                    jcall!(gdGameLayer).setDestroyed(true);
                }
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).lastStartTime = { let java_value = (({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field })).clone(); java_value }.clone();
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
            }
        }
    }
    

    pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;, mut x: i32, mut y: i32) {
        let mut basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorSetUtil&gt;&gt;&gt; = BasicColorSetUtil::getInstance();
        jcall!(basicColorUtil).setBasicColorP3(graphics.clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(), ((({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field })).unwrap() as i32));
        self.textObjectText5(x.clone(), y.clone());
        self.textObjectText6(x.clone(), y.clone());
        self.textObjectText7(x.clone(), y.clone());
        self.textObjectText8(x.clone(), y.clone());
    }
    

    pub fn textObjectText5(&amp;mut self, mut x: i32, mut y: i32) {
        let mut CountSize: i32 = jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field })).size();
        if CountSize != 0 {
            let mut CountGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut CountGDobject: Option&lt;Rc&lt;RefCell&lt;Count&gt;&gt;&gt; = (({ let java_field = jcall!(CountGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut CountX: i32 = x + ({ let java_field = jcall!(CountGDobject).xP.clone(); java_field });
            let mut CountY: i32 = y + ({ let java_field = jcall!(CountGDobject).yP.clone(); java_field });
            let mut CountRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(CountX.clone(), CountY.clone()), jcall!(CountGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(CountGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field })).add(CountRectangle.clone());
        }
    }
    

    pub fn textObjectText6(&amp;mut self, mut x: i32, mut y: i32) {
        let mut ScoreNUMSize: i32 = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field })).size();
        if ScoreNUMSize != 0 {
            let mut ScoreNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut ScoreNUMGDobject: Option&lt;Rc&lt;RefCell&lt;ScoreNUM&gt;&gt;&gt; = (({ let java_field = jcall!(ScoreNUMGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut ScoreNUMX: i32 = x + ({ let java_field = jcall!(ScoreNUMGDobject).xP.clone(); java_field });
            let mut ScoreNUMY: i32 = y + ({ let java_field = jcall!(ScoreNUMGDobject).yP.clone(); java_field });
            let mut ScoreNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(ScoreNUMX.clone(), ScoreNUMY.clone()), jcall!(ScoreNUMGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(ScoreNUMGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field })).add(ScoreNUMRectangle.clone());
        }
    }
    

    pub fn textObjectText7(&amp;mut self, mut x: i32, mut y: i32) {
        let mut ScoreTEXTSize: i32 = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field })).size();
        if ScoreTEXTSize != 0 {
            let mut ScoreTEXTGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut ScoreTEXTGDobject: Option&lt;Rc&lt;RefCell&lt;ScoreTEXT&gt;&gt;&gt; = (({ let java_field = jcall!(ScoreTEXTGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut ScoreTEXTX: i32 = x + ({ let java_field = jcall!(ScoreTEXTGDobject).xP.clone(); java_field });
            let mut ScoreTEXTY: i32 = y + ({ let java_field = jcall!(ScoreTEXTGDobject).yP.clone(); java_field });
            let mut ScoreTEXTRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(ScoreTEXTX.clone(), ScoreTEXTY.clone()), jcall!(ScoreTEXTGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(ScoreTEXTGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field })).add(ScoreTEXTRectangle.clone());
        }
    }
    

    pub fn textObjectText8(&amp;mut self, mut x: i32, mut y: i32) {
        let mut BombTextNUMSize: i32 = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field })).size();
        if BombTextNUMSize != 0 {
            let mut BombTextNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut BombTextNUMGDobject: Option&lt;Rc&lt;RefCell&lt;BombTextNUM&gt;&gt;&gt; = (({ let java_field = jcall!(BombTextNUMGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut BombTextNUMX: i32 = x + ({ let java_field = jcall!(BombTextNUMGDobject).xP.clone(); java_field });
            let mut BombTextNUMY: i32 = y + ({ let java_field = jcall!(BombTextNUMGDobject).yP.clone(); java_field });
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            let mut BombTextNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(BombTextNUMX.clone(), BombTextNUMY.clone()), jcall!(BombTextNUMGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(BombTextNUMGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field })).add(BombTextNUMRectangle.clone());
        }
    }
    

    pub fn open(&amp;mut self) {
        jcall!(BasicMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(MovedMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(ScrolledMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(GDFormInputProcessor::getInstance()).open();
    }
    

    pub fn close(&amp;mut self) {
        jcall!(GDFormInputProcessor::getInstance()).close();
        jcall!(MovedMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(BasicMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(ScrolledMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        let mut motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).motionEventListOfList.clone(); java_field }).clone();
        let mut size: i32 = (motionEventListOfList.len() as i32).clone();
        for index in (0..size) {
            let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = motionEventListOfList[(index) as usize].clone();
            jcall!(motionEventList).clear();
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
        let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
        let mut size: i32 = 0;
        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field }).clone());
        jcall!(self.builder).build();
        jcall!(self.logUtil).putF(String::from("This layout should not be the highscore layout"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
        jcall!(self.globals).highscoreSubmissionComplete = false;
        self.clear = false;
    }
    

    pub fn reset(&amp;mut self) {
        self.clear = true;
        jcall!(GDFormInputProcessor::getInstance()).reset();
        jcall!(({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Invader1CacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Invader2CacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Invader3CacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ShipCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BackgroundCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BulletCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).LeftCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).RightCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).FireCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreNUMRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).ScoreNUMCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).UFOCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BombCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).CountRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).CountCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BombTextNUMRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BombTextNUMCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BaseCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(self.gdNodes).clear();
    }
    

    pub fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDSceneGlobals&gt;&gt;&gt; {
        return self.globals.clone();
    }
}
impl std::ops::Deref for GD0SpecialAnimation {
    type Target = GDSpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimation {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>//layoutName=Title
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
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

pub static mut GD1SpecialAnimation_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimation {
    

    // throws Exception
    pub fn getInstance2(mut abCanvas: Option&lt;Rc&lt;RefCell&lt;MyCanvas&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; {
        let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
        jcall!(abToGBUtil).abCanvas = abCanvas.clone();
        jcall!(abToGBUtil).allBinaryGameLayerManager = allBinaryGameLayerManager.clone();
        if match (&amp;unsafe { GD1SpecialAnimation_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimation_instance = crate::java_into_object(GD1SpecialAnimation::new()) };
        } else {
            let mut myInstance: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; = { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
            jcall!(myInstance).reinitInstances();
        }
        return { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimation_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimation&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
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
        };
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
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        jcall!(this.gdNodeStatsFactory).reset();
        this.globals = { let java_value = (GD1SpecialAnimationGlobals::getInstanceOrCreate()).clone(); java_value };
        GD1GDObjectsFactory::getInstanceOrCreate();
        this.builder = GD1SpecialAnimationBuilder::new();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            jcall!(jcall!(this).gdNodeStatsFactory).log(jcall!(this).stringBuilder.clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()));
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }
    

    // throws Exception
    pub fn processMotionEvents(&amp;mut self) {
        let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone() /* as BasicArrayList */;
        let mut motionEventSize: i32 = jcall!(motionEventList).size();
        let mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt; = None;
        let mut motionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt; = None;
        let mut pressedAlready: bool = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ((jcall!(motionEventList).get(index.clone())).clone() /* as MotionGestureEvent */).clone(); java_value };
            motionGestureInput = { let java_value = (jcall!(motionGestureEvent).getMotionGesture()).clone(); java_value };
            if match (&amp;motionGestureInput, &amp;({ let java_field = jcall!(self.touchMotionGestureFactory).PRESSED.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                jcall!(self.globals).lastMotionGestureInput = motionGestureInput.clone();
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
        let mut scrollingMotionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).processingMotionEventListIndex.clone(); java_field })) as usize]).clone() /* as BasicArrayList */;
        motionEventSize = { let java_value = (jcall!(scrollingMotionEventList).size()).clone(); java_value };
        pressedAlready = false;
        for index in (0..motionEventSize) {
            motionGestureEvent = { let java_value = ((jcall!(scrollingMotionEventList).get(index.clone())).clone() /* as MotionGestureEvent */).clone(); java_value };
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
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            if !match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
                for index in (0..size) {
                    gameLayer = { let java_value = (((jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */)).clone(); java_value };
                    jcall!(gameLayer).process(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    jcall!(gameLayer).animate(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                }
            }
            jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).lastStartTime = { let java_value = (({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field })).clone(); java_value }.clone();
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
            }
        }
    }
    

    pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;, mut x: i32, mut y: i32) {
        let mut basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorSetUtil&gt;&gt;&gt; = BasicColorSetUtil::getInstance();
        jcall!(basicColorUtil).setBasicColorP3(graphics.clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(), ((({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field })).unwrap() as i32));
        self.textObjectText1(x.clone(), y.clone());
        self.textObjectText2(x.clone(), y.clone());
        self.textObjectText4(x.clone(), y.clone());
        self.textObjectText5(x.clone(), y.clone());
    }
    

    pub fn textObjectText1(&amp;mut self, mut x: i32, mut y: i32) {
        let mut TitleSize: i32 = jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field })).size();
        if TitleSize != 0 {
            let mut TitleGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut TitleGDobject: Option&lt;Rc&lt;RefCell&lt;Title&gt;&gt;&gt; = (({ let java_field = jcall!(TitleGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut TitleX: i32 = x + ({ let java_field = jcall!(TitleGDobject).xP.clone(); java_field });
            let mut TitleY: i32 = y + ({ let java_field = jcall!(TitleGDobject).yP.clone(); java_field });
            let mut TitleRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(TitleX.clone(), TitleY.clone()), jcall!(TitleGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(TitleGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field })).add(TitleRectangle.clone());
        }
    }
    

    pub fn textObjectText2(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction2Size: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field })).size();
        if Instruction2Size != 0 {
            let mut Instruction2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut Instruction2GDobject: Option&lt;Rc&lt;RefCell&lt;Instruction2&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction2GDGameLayer).gdObject.clone(); java_field })).clone();
            let mut Instruction2X: i32 = x + ({ let java_field = jcall!(Instruction2GDobject).xP.clone(); java_field });
            let mut Instruction2Y: i32 = y + ({ let java_field = jcall!(Instruction2GDobject).yP.clone(); java_field });
            let mut Instruction2Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(Instruction2X.clone(), Instruction2Y.clone()), jcall!(Instruction2GDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(Instruction2GDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field })).add(Instruction2Rectangle.clone());
        }
    }
    

    pub fn textObjectText4(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction1Size: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field })).size();
        if Instruction1Size != 0 {
            let mut Instruction1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut Instruction1GDobject: Option&lt;Rc&lt;RefCell&lt;Instruction1&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction1GDGameLayer).gdObject.clone(); java_field })).clone();
            let mut Instruction1X: i32 = x + ({ let java_field = jcall!(Instruction1GDobject).xP.clone(); java_field });
            let mut Instruction1Y: i32 = y + ({ let java_field = jcall!(Instruction1GDobject).yP.clone(); java_field });
            let mut Instruction1Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(Instruction1X.clone(), Instruction1Y.clone()), jcall!(Instruction1GDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(Instruction1GDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field })).add(Instruction1Rectangle.clone());
        }
    }
    

    pub fn textObjectText5(&amp;mut self, mut x: i32, mut y: i32) {
        let mut Instruction1bSize: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field })).size();
        if Instruction1bSize != 0 {
            let mut Instruction1bGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).get(0)).clone() /* as GDGameLayer */;
            let mut Instruction1bGDobject: Option&lt;Rc&lt;RefCell&lt;Instruction1b&gt;&gt;&gt; = (({ let java_field = jcall!(Instruction1bGDGameLayer).gdObject.clone(); java_field })).clone();
            let mut Instruction1bX: i32 = x + ({ let java_field = jcall!(Instruction1bGDobject).xP.clone(); java_field });
            let mut Instruction1bY: i32 = y + ({ let java_field = jcall!(Instruction1bGDobject).yP.clone(); java_field });
            let mut Instruction1bRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(jcall!(self.pointFactory).createXY(Instruction1bX.clone(), Instruction1bY.clone()), jcall!(Instruction1bGDobject).Width(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()), jcall!(Instruction1bGDobject).Height(({ let java_field = jcall!(self.globals).graphics.clone(); java_field }).clone()));
            jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field })).add(Instruction1bRectangle.clone());
        }
    }
    

    pub fn open(&amp;mut self) {
        jcall!(BasicMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        jcall!(MovedMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(ScrolledMotionGesturesHandler::getInstance()).addListenerInterface(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(GDFormInputProcessor::getInstance()).open();
    }
    

    pub fn close(&amp;mut self) {
        jcall!(GDFormInputProcessor::getInstance()).close();
        jcall!(MovedMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(BasicMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        jcall!(ScrolledMotionGesturesHandler::getInstance()).removeListener(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field }).clone());
        let mut motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).motionEventListOfList.clone(); java_field }).clone();
        let mut size: i32 = (motionEventListOfList.len() as i32).clone();
        for index in (0..size) {
            let mut motionEventList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = motionEventListOfList[(index) as usize].clone();
            jcall!(motionEventList).clear();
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
        let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
        let mut size: i32 = 0;
        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field }).clone());
        size = { let java_value = (jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field })).size()).clone(); java_value };
        for index in (0..size) {
            gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
            jcall!(jcall!(jcall!(gameLayer).getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer.clone());
            jcall!(({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field })).reset();
            jcall!(gameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
            jcall!(allBinaryGameLayerManager).insert(gameLayer.clone());
        }
        jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).addAllList(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field }).clone());
        jcall!(self.builder).build();
        jcall!(self.logUtil).putF(String::from("This layout should not be the highscore layout"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
        jcall!(self.globals).highscoreSubmissionComplete = false;
        self.clear = false;
    }
    

    pub fn reset(&amp;mut self) {
        self.clear = true;
        jcall!(GDFormInputProcessor::getInstance()).reset();
        jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).BackgroundCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).TitleRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).TitleCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1RectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1CacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction2RectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction2CacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1bRectangleList.clone(); java_field })).clear();
        jcall!(({ let java_field = jcall!(self.globals).Instruction1bCacheGDGameLayerList.clone(); java_field })).clear();
        jcall!(self.gdNodes).clear();
    }
    

    pub fn getGlobals(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDSceneGlobals&gt;&gt;&gt; {
        return self.globals.clone();
    }
}
impl std::ops::Deref for GD1SpecialAnimation {
    type Target = GDSpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimation {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
