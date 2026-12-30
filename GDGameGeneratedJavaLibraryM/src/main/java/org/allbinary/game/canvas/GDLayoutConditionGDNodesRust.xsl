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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/></xsl:when>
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
// use crate::javax::microedition::lcdui::Canvas::Canvas;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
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

pub static mut GD0SpecialAnimationConditionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimationConditionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationConditionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationConditionGDNodes_instance = crate::java_into_object(GD0SpecialAnimationConditionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationConditionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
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
        };
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.touchScreenFactory = TouchScreenFactory::getInstance();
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
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous60::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone();
            let mut NODE_17961: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous59::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_17961.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17961"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_17961.clone(); java_field })) as usize] = NODE_17961.clone();
            let mut NODE_17981: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous58::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_17981.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("17981"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_17981.clone(); java_field })) as usize] = NODE_17981.clone();
            let mut NODE_18246: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous57::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18246.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18246"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18246.clone(); java_field })) as usize] = NODE_18246.clone();
            let mut NODE_18306: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous56::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18306.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18306"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18306.clone(); java_field })) as usize] = NODE_18306.clone();
            let mut NODE_18380: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous55::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18380.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18380"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18380.clone(); java_field })) as usize] = NODE_18380.clone();
            let mut NODE_18461: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous54::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18461.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18461"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18461.clone(); java_field })) as usize] = NODE_18461.clone();
            let mut NODE_18463: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous53::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18463.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18463"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18463.clone(); java_field })) as usize] = NODE_18463.clone();
            let mut NODE_18481: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous52::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18481.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18481"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18481.clone(); java_field })) as usize] = NODE_18481.clone();
            let mut NODE_18615: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous51::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18615.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18615"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18615.clone(); java_field })) as usize] = NODE_18615.clone();
            let mut NODE_18617: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous50::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18617.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18617"))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18617.clone(); java_field })) as usize] = NODE_18617.clone();
            let mut NODE_18635: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous49::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18635.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18635"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18635.clone(); java_field })) as usize] = NODE_18635.clone();
            let mut NODE_18775: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous48::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18775.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18775"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18775.clone(); java_field })) as usize] = NODE_18775.clone();
            let mut NODE_18777: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous47::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18777.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18777"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18777.clone(); java_field })) as usize] = NODE_18777.clone();
            let mut NODE_18795: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous46::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18795.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18795"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18795.clone(); java_field })) as usize] = NODE_18795.clone();
            let mut NODE_18975: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous45::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18975.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("18975"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_18975.clone(); java_field })) as usize] = NODE_18975.clone();
            let mut NODE_19034: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous44::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19034.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19034"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19034.clone(); java_field })) as usize] = NODE_19034.clone();
            let mut NODE_19077: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous43::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19077.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19077"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19077.clone(); java_field })) as usize] = NODE_19077.clone();
            let mut NODE_19171: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous42::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19171.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19171"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19171.clone(); java_field })) as usize] = NODE_19171.clone();
            let mut NODE_19241: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous41::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19241.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19241"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19241.clone(); java_field })) as usize] = NODE_19241.clone();
            let mut NODE_19301: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous40::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19301.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19301"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19301.clone(); java_field })) as usize] = NODE_19301.clone();
            let mut NODE_19361: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous39::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19361.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19361"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19361.clone(); java_field })) as usize] = NODE_19361.clone();
            let mut NODE_19421: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous38::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19421.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19421"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19421.clone(); java_field })) as usize] = NODE_19421.clone();
            let mut NODE_19481: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous37::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19481.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19481"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19481.clone(); java_field })) as usize] = NODE_19481.clone();
            let mut NODE_19564: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous36::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19564.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19564"))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19564.clone(); java_field })) as usize] = NODE_19564.clone();
            let mut NODE_19657: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous35::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19657.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19657"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19657.clone(); java_field })) as usize] = NODE_19657.clone();
            jcall!(({ let java_field = jcall!(jcall!(this).gdNodes).runnableList.clone(); java_field })).add(jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19657.clone(); java_field })) as usize].clone());
            let mut NODE_19681: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous33::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19681.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19681"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19681.clone(); java_field })) as usize] = NODE_19681.clone();
            let mut NODE_19724: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous32::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19724.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19724"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19724.clone(); java_field })) as usize] = NODE_19724.clone();
            jcall!(({ let java_field = jcall!(jcall!(this).gdNodes).runnableList.clone(); java_field })).add(jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19724.clone(); java_field })) as usize].clone());
            let mut NODE_19748: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous30::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19748.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19748"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19748.clone(); java_field })) as usize] = NODE_19748.clone();
            let mut NODE_19791: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous29::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19791.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19791"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19791.clone(); java_field })) as usize] = NODE_19791.clone();
            jcall!(({ let java_field = jcall!(jcall!(this).gdNodes).runnableList.clone(); java_field })).add(jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19791.clone(); java_field })) as usize].clone());
            let mut NODE_19815: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous27::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19815.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19815"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19815.clone(); java_field })) as usize] = NODE_19815.clone();
            let mut NODE_19911: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous26::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19911.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19911"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19911.clone(); java_field })) as usize] = NODE_19911.clone();
            let mut NODE_19930: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous23::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19930.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19930"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19930.clone(); java_field })) as usize] = NODE_19930.clone();
            let mut NODE_19973: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous22::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19973.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19973"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19973.clone(); java_field })) as usize] = NODE_19973.clone();
            let mut NODE_19992: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous19::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19992.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("19992"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_19992.clone(); java_field })) as usize] = NODE_19992.clone();
            let mut NODE_20035: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous18::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20035.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20035"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20035.clone(); java_field })) as usize] = NODE_20035.clone();
            let mut NODE_20054: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous15::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20054.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20054"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20054.clone(); java_field })) as usize] = NODE_20054.clone();
            let mut NODE_20149: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous14::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20149.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20149"))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20149.clone(); java_field })) as usize] = NODE_20149.clone();
            let mut NODE_20263: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous13::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20263.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20263"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20263.clone(); java_field })) as usize] = NODE_20263.clone();
            let mut NODE_20359: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous12::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20359.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20359"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20359.clone(); java_field })) as usize] = NODE_20359.clone();
            let mut NODE_20460: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous11::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20460.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20460"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20460.clone(); java_field })) as usize] = NODE_20460.clone();
            let mut NODE_20548: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous10::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20548.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20548"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20548.clone(); java_field })) as usize] = NODE_20548.clone();
            let mut NODE_20608: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous9::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20608.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20608"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20608.clone(); java_field })) as usize] = NODE_20608.clone();
            let mut NODE_20727: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous8::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20727.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20727"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20727.clone(); java_field })) as usize] = NODE_20727.clone();
            let mut NODE_20749: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous7::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20749.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20749"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20749.clone(); java_field })) as usize] = NODE_20749.clone();
            let mut NODE_20833: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous6::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20833.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20833"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20833.clone(); java_field })) as usize] = NODE_20833.clone();
            let mut NODE_20882: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous5::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20882.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("20882"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_20882.clone(); java_field })) as usize] = NODE_20882.clone();
            let mut NODE_21019: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous4::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21019.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21019"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21019.clone(); java_field })) as usize] = NODE_21019.clone();
            let mut NODE_21177: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous3::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21177.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21177"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21177.clone(); java_field })) as usize] = NODE_21177.clone();
            let mut NODE_21179: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21179.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21179"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21179.clone(); java_field })) as usize] = NODE_21179.clone();
            let mut NODE_21198: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD0SpecialAnimationConditionGDNodesAnonymous1::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21198.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("21198"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_21198.clone(); java_field })) as usize] = NODE_21198.clone();
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(jcall!(this).logUtil).put(({ let java_field = jcall!(jcall!(this).commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            }
        }
        this
    }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(21198),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21198: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21198 = String::from("Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; jcall!(gdGameLayerList2).size() {
                let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
            let mut index: i32 = 0;
            while index &lt; jcall!(gdGameLayerList).size() {
                let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                    if jcall!(gameLayer2).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut ShipGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
                if jcall!(ShipGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(ShipGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BombGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BombGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bomb25: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer25).gdObject.clone(); java_field })).clone();
                if jcall!(jcall!(BombGDGameLayer25).getCollidableInferface()).isCollision(BombGDGameLayer25.clone(), ShipGDGameLayer.clone()) {
                    if jcall!(BombGDGameLayer25).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21198, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21198), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(21179),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21179: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21179 = String::from("Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex3.clone())).clone() /* as BasicArrayList */);
                let mut index2: i32 = 0;
                while index2 &lt; jcall!(gdGameLayerList2).size() {
                    let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                    let mut index: i32 = 0;
                    while index &lt; jcall!(gdGameLayerList).size() {
                        let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                        if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                            if jcall!(gameLayer2).isDestroyed() {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; jcall!(gdGameLayerList).size() {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex3.clone())).clone() /* as BasicArrayList */);
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut ShipGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
                if jcall!(ShipGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(ShipGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut sizeG25: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
                for indexG25 in (0..sizeG25) {
                    let mut EnemyGDGameLayerList25: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(indexG25.clone())).clone() /* as BasicArrayList */;
                    if jcall!(EnemyGDGameLayerList25).size() == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(EnemyGDGameLayerList25).get(0)).clone() /* as GDGameLayer */;
                    let mut Enemy25: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer25).gdObject.clone(); java_field })).clone();
                    if jcall!(jcall!(EnemyGDGameLayer25).getCollidableInferface()).isCollision(EnemyGDGameLayer25.clone(), ShipGDGameLayer.clone()) {
                        if jcall!(EnemyGDGameLayer25).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_21179, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return Some(result.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                        }
                        gameLayerArray[(7) as usize] = ShipGDGameLayer.clone();
                        gameLayerArray[(25) as usize] = EnemyGDGameLayer25.clone();
                        result = true;
                    }
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21179), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(21177),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21177: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21177 = String::from("Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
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
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21224.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(21019),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_21019: String::new(),
            };
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_21019 = String::from("Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_21019), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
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
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous5 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20882),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20882: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20882 = String::from("Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; jcall!(gdGameLayerList2).size() {
                let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(15) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(34) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
            let mut index: i32 = 0;
            while index &lt; jcall!(gdGameLayerList).size() {
                let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                    if jcall!(gameLayer2).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(15) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(34) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BulletGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BulletGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bullet25: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer25).gdObject.clone(); java_field })).clone();
                let mut UFOGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                if jcall!(UFOGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut UFOGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(UFOGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut UFO: Option&lt;Rc&lt;RefCell&lt;UFO&gt;&gt;&gt; = (({ let java_field = jcall!(UFOGDGameLayer).gdObject.clone(); java_field })).clone();
                if jcall!(jcall!(BulletGDGameLayer25).getCollidableInferface()).isCollision(BulletGDGameLayer25.clone(), UFOGDGameLayer.clone()) {
                    if jcall!(BulletGDGameLayer25).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20882, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20882), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous5 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous6 {
    pub base: GDNode,
    pub CONDITION_AS_STRING_20833: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}


impl GD0SpecialAnimationConditionGDNodesAnonymous6 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20833),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            CONDITION_AS_STRING_20833: String::new(),
            };
        this.CONDITION_AS_STRING_20833 = String::from("Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20833), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous6 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous7 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20749),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20749: String::new(),
            };
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20749 = String::from("Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20749), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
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
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous7 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous8 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20727),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            resources: None,
            EVENT_AS_STRING_20722: String::new(),
            CONDITION_AS_STRING_20727: String::new(),
            };
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_20722 = String::from("Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=");
        this.CONDITION_AS_STRING_20727 = String::from("Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(({ let java_field = jcall!(self.globals).UFOTimerTimeDelayHelper.clone(); java_field })).delay = (1000 * 15);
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20727), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous8 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous9 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20608),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20608: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20608 = String::from("Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; jcall!(gdGameLayerList2).size() {
                let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(16) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
            let mut index: i32 = 0;
            while index &lt; jcall!(gdGameLayerList).size() {
                let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                    if jcall!(gameLayer2).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(16) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BombGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BombGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bomb: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BaseGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BaseGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).gdObject.clone(); java_field })).clone();
                if jcall!(jcall!(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25.clone(), BombGDGameLayer.clone()) {
                    if jcall!(BaseGDGameLayer25).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20608, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20608), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous9 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous10 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20548),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_20548: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20548 = String::from("Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BombGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(16) as usize].clone();
                let mut Bomb: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer).gdObject.clone(); java_field })).clone();
                if jcall!(BombGDGameLayer).getYP() &gt; jcall!(self.gdUtil).SceneWindowHeight() {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20548), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous10 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous11 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20460),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_20460: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20460 = String::from("Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(9) as usize].clone();
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).gdObject.clone(); java_field })).clone();
                if jcall!(BulletGDGameLayer).getYP() &lt; -jcall!(Bullet).Height(None) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20460), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous11 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous12 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20359),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20359: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20359 = String::from("Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; jcall!(gdGameLayerList2).size() {
                let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
            let mut index: i32 = 0;
            while index &lt; jcall!(gdGameLayerList).size() {
                let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    if jcall!(gameLayer2).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BulletGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BulletGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BaseGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BaseGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).gdObject.clone(); java_field })).clone();
                if jcall!(jcall!(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25.clone(), BulletGDGameLayer.clone()) {
                    if jcall!(BaseGDGameLayer25).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20359, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20359), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous12 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous12 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous13 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20263),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20263: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20263 = String::from("Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut index2: i32 = 0;
            while index2 &lt; jcall!(gdGameLayerList2).size() {
                let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
                        index -= 1;
                    }
                    index += 1;
                }
                if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
            let mut index: i32 = 0;
            while index &lt; jcall!(gdGameLayerList).size() {
                let mut initialSize: i32 = jcall!(gdGameLayerList).size();
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                    if jcall!(gameLayer2).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                        return result.clone();
                    }
                    jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                    jcall!(self.gameGlobals).tempGameLayerArray[(41) as usize] = gameLayer.clone();
                    result = true;
                }
                if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BulletGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BulletGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BombGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BombGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BombGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bomb25: Option&lt;Rc&lt;RefCell&lt;Bomb&gt;&gt;&gt; = (({ let java_field = jcall!(BombGDGameLayer25).gdObject.clone(); java_field })).clone();
                if jcall!(jcall!(BombGDGameLayer25).getCollidableInferface()).isCollision(BombGDGameLayer25.clone(), BulletGDGameLayer.clone()) {
                    if jcall!(BombGDGameLayer25).isDestroyed() {
                        jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20263, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20263), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous13 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous14 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20149),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20149: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20149 = String::from("Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            let mut EnemySize3: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex3.clone())).clone() /* as BasicArrayList */);
                let mut index2: i32 = 0;
                while index2 &lt; jcall!(gdGameLayerList2).size() {
                    let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                    let mut index: i32 = 0;
                    while index &lt; jcall!(gdGameLayerList).size() {
                        let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                        if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                            if jcall!(gameLayer2).isDestroyed() {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; jcall!(gdGameLayerList).size() {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            let mut EnemySize3: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex3 in (0..EnemySize3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex3.clone())).clone() /* as BasicArrayList */);
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(25) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BulletGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BulletGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Bullet: Option&lt;Rc&lt;RefCell&lt;Bullet&gt;&gt;&gt; = (({ let java_field = jcall!(BulletGDGameLayer).gdObject.clone(); java_field })).clone();
                let mut sizeG25: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
                for indexG25 in (0..sizeG25) {
                    let mut EnemyGDGameLayerList25: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(indexG25.clone())).clone() /* as BasicArrayList */;
                    if jcall!(EnemyGDGameLayerList25).size() == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(EnemyGDGameLayerList25).get(0)).clone() /* as GDGameLayer */;
                    let mut Enemy25: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer25).gdObject.clone(); java_field })).clone();
                    if jcall!(jcall!(EnemyGDGameLayer25).getCollidableInferface()).isCollision(EnemyGDGameLayer25.clone(), BulletGDGameLayer.clone()) {
                        if jcall!(EnemyGDGameLayer25).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_20149, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20149), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous14 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous15 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20054),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20054: String::new(),
            };
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20054 = String::from("Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20054), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        // throws Exception
        pub fn processC(&amp;mut self) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            let mut size: i32 = jcall!(self.groupLayerManagerListener).getGroupSize(({ let java_field = jcall!(self.globals).BulletGroupInterface.clone(); java_field }).clone());
            if size &lt; 1 {
                return true;
            } else {
                return false;
            }
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous15 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous18 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(20035),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_20035: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_20035 = String::from("Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_20035.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.clone() }) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous17::new(self as *const Self as *mut Self, None);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
                if index != unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.clone() } {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous16::new(self as *const Self as *mut Self, None);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize] = GDNode::new(20035);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_20035), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous18 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous16 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous18,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous18&gt;&gt;&gt;,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous16 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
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


impl GD0SpecialAnimationConditionGDNodesAnonymous19 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19992),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19992: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19992 = String::from("Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size();
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone(); java_value }.clone();
                if jcall!(ShipGDGameLayer).getXP() &lt; jcall!(self.gdUtil).SceneWindowWidth() - 50 {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19992), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous19 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous22 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19973),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19973: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19973 = String::from("Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_19973.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.clone() }) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous21::new(self as *const Self as *mut Self, None);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
                if index != unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.clone() } {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous20::new(self as *const Self as *mut Self, None);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize] = GDNode::new(19973);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19973), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous22 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous20 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous22,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous22&gt;&gt;&gt;,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous20 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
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


impl GD0SpecialAnimationConditionGDNodesAnonymous23 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19930),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19930: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19930 = String::from("Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size();
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone(); java_value }.clone();
                if jcall!(ShipGDGameLayer).getXP() &gt; 50 {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19930), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous23 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous26 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19911),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19911: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19911 = String::from("Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_19911.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).inputProcessorArray[(unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.clone() }) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous25::new(self as *const Self as *mut Self, None);
            let mut size: i32 = ({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field }).clone();
            for index in (0..size) {
                if index != unsafe { crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.clone() } {
                    jcall!(self.globals).unmappedInputProcessorArray[(index) as usize] = GD0SpecialAnimationConditionGDNodesAnonymous24::new(self as *const Self as *mut Self, None);
                }
            }
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize] = GDNode::new(19911);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19911), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous26 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous24 {
    pub base: GameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub hasPressed: bool,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
            }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous24 {
    type Target = GameInputProcessor;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous24 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous25 {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous26, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous26&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDRGameInputProcessor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            gameGlobals: None,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn processEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
                jcall!(self.releasedGameInputProcessor).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleasedEvent(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut gameKeyEvent: Option&lt;Rc&lt;RefCell&lt;GameKeyEvent&gt;&gt;&gt;) {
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


impl GD0SpecialAnimationConditionGDNodesAnonymous27 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19815),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            groupLayerManagerListener: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19815: String::new(),
            };
        this.groupLayerManagerListener = GroupLayerManagerListener::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19815 = String::from("Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19815), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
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
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous27 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous29 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19791),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19791: String::new(),
            runnable: None,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19791 = String::from("Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))));
            jcall!(this).runnable = GD0SpecialAnimationConditionGDNodesAnonymous28::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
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
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).size();
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                let mut point: Option&lt;Rc&lt;RefCell&lt;GPoint&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = (jcall!(gameLayer).getXP(), jcall!(gameLayer).getYP() - 2, jcall!(gameLayer).getX2(), jcall!(gameLayer).getY2() + 2, jcall!(point).getX(), jcall!(point).getY(),); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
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
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value };
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19791), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous29 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous28 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous29,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous29&gt;&gt;&gt;,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), e.clone());
                    }
                }
            }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    type Target = ABRunnable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous28 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous30 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19748),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19748: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19748 = String::from("Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size();
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone(); java_value }.clone();
                if jcall!(ShipGDGameLayer).getXP() &lt; jcall!(self.gdUtil).SceneWindowWidth() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19748), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous30 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous32 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19724),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19724: String::new(),
            runnable: None,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19724 = String::from("Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))));
            jcall!(this).runnable = GD0SpecialAnimationConditionGDNodesAnonymous31::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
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
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).size();
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                let mut point: Option&lt;Rc&lt;RefCell&lt;GPoint&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = (jcall!(gameLayer).getXP(), jcall!(gameLayer).getYP() - 2, jcall!(gameLayer).getX2(), jcall!(gameLayer).getY2() + 2, jcall!(point).getX(), jcall!(point).getY(),); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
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
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value };
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19724), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous32 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous31 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous32,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous32&gt;&gt;&gt;,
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

<xsl:template name="fragment23">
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), e.clone());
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


impl GD0SpecialAnimationConditionGDNodesAnonymous33 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19681),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19681: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19681 = String::from("Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size();
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            let mut Ship: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = None;
            for index in (0..size) {
                ShipGDGameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
                Ship = { let java_value = (({ let java_field = jcall!(ShipGDGameLayer).gdObject.clone(); java_field })).clone(); java_value }.clone();
                if jcall!(ShipGDGameLayer).getXP() &gt; 50 {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if true {
                    panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                }
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19681), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous33 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous35 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19657),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            rectangleCollisionUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19657: String::new(),
            runnable: None,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19657 = String::from("Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))));
            jcall!(this).runnable = GD0SpecialAnimationConditionGDNodesAnonymous34::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;);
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
            let mut size: i32 = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).size();
            let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = None;
            for index in (0..size) {
                gameLayer = { let java_value = ((jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).get(index.clone())).clone() /* as GDGameLayer */).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                let mut point: Option&lt;Rc&lt;RefCell&lt;GPoint&gt;&gt;&gt; = jcall!(motionGestureEvent).getCurrentPoint();
                if { let java_receiver = self.rectangleCollisionUtil.clone(); let java_arguments = (jcall!(gameLayer).getXP(), jcall!(gameLayer).getYP() - 2, jcall!(gameLayer).getX2(), jcall!(gameLayer).getY2() + 2, jcall!(point).getX(), jcall!(point).getY(),); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result } {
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
                self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value };
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).processReleased();
            } else {
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19657), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous35 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous34 {
    pub base: ABRunnable,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodesAnonymous35,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodesAnonymous35&gt;&gt;&gt;,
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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

                    jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("Runnable")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), e.clone());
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


impl GD0SpecialAnimationConditionGDNodesAnonymous36 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19564),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19564: String::new(),
            released: false,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19564 = String::from("Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,");
        this.released = true;
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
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
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19564), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous36 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous37 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19481),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19481: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19481 = String::from("Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 23 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19481), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous37 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous37 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous38 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19421),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19421: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19421 = String::from("Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 18 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19421), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous38 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous39 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19361),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19361: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19361 = String::from("Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 12 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19361), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous39 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous40 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19301),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19301: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19301 = String::from("Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ");
            // super(...) is in the struct literal above
            this
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 7 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19301), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous40 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous41 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19241),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19241: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19241 = String::from("Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).enemyCount.clone(); java_field }) &lt; 3 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19241), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous41 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous42 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19171),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19171: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19171 = String::from("Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut result: bool = false;
            let mut EnemySize2: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex2 in (0..EnemySize2) {
                let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex2.clone())).clone() /* as BasicArrayList */);
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                let mut index2: i32 = 0;
                while index2 &lt; jcall!(gdGameLayerList2).size() {
                    let mut initialSize2: i32 = jcall!(gdGameLayerList2).size();
                    let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index2.clone())).clone() /* as GDGameLayer */;
                    let mut index: i32 = 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                    while index &lt; jcall!(gdGameLayerList).size() {
                        let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                        if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                            if jcall!(gameLayer2).isDestroyed() {
                                jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                                return result.clone();
                            }
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                            jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                            result = true;
                        }
                        if initialSize &gt; jcall!(gdGameLayerList).size() {
                            index -= 1;
                        }
                        index += 1;
                    }
                    if initialSize2 &gt; jcall!(gdGameLayerList2).size() {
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
            let mut EnemySize2: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
            for EnemyIndex2 in (0..EnemySize2) {
                let mut gdGameLayerList2: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ((jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(EnemyIndex2.clone())).clone() /* as BasicArrayList */);
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                let mut gameLayer2: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList2).get(index3.clone())).clone() /* as GDGameLayer */;
                let mut index: i32 = 0;
                while index &lt; jcall!(gdGameLayerList).size() {
                    let mut initialSize: i32 = jcall!(gdGameLayerList).size();
                    let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(gdGameLayerList).get(index.clone())).clone() /* as GDGameLayer */;
                    if jcall!(jcall!(gameLayer2).getCollidableInferface()).isCollision(gameLayer2.clone(), gameLayer.clone()) {
                        if jcall!(gameLayer2).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                            return result.clone();
                        }
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(1) as usize] = gameLayer.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = gameLayer2.clone();
                        jcall!(self.gameGlobals).tempGameLayerArray[(44) as usize] = gameLayer.clone();
                        result = true;
                    }
                    if initialSize &gt; jcall!(gdGameLayerList).size() {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let mut result: bool = false;
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
                if jcall!(BaseGDGameLayerList).size() == 0 {
                    return Some(false);
                }
                let mut BaseGDGameLayer25: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(BaseGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                let mut Base25: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (({ let java_field = jcall!(BaseGDGameLayer25).gdObject.clone(); java_field })).clone();
                let mut sizeG: i32 = jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).size();
                for indexG in (0..sizeG) {
                    let mut EnemyGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })).get(indexG.clone())).clone() /* as BasicArrayList */;
                    if jcall!(EnemyGDGameLayerList).size() == 0 {
                        return Some(false);
                    }
                    let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = (jcall!(EnemyGDGameLayerList).get(0)).clone() /* as GDGameLayer */;
                    let mut Enemy: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).gdObject.clone(); java_field })).clone();
                    if jcall!(jcall!(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25.clone(), EnemyGDGameLayer.clone()) {
                        if jcall!(BaseGDGameLayer25).isDestroyed() {
                            jcall!(self.logUtil).putF(format!("{}{}", self.CONDITION_AS_STRING_19171, String::from(" GD Collision not allowed is already destroyed")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19171), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return result.clone();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous42 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous43 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19077),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_19077: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19077 = String::from("Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),");
            // super(...) is in the struct literal above
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).gdObject.clone(); java_field })).clone();
                if jcall!(EnemyGDGameLayer).getXP() &gt; jcall!(self.gdUtil).SceneWindowWidth() {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19077), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous43 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous44 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(19034),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_19034: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_19034 = String::from("Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).gdObject.clone(); java_field })).clone();
                if ((({ let java_field = jcall!(self.globals).delayNominator.clone(); java_field })) as f64) &gt; 0.1 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_19034), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous44 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous45 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18975),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18975: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18975 = String::from("Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(0) as usize].clone();
                let mut Enemy: Option&lt;Rc&lt;RefCell&lt;Enemy&gt;&gt;&gt; = (({ let java_field = jcall!(EnemyGDGameLayer).gdObject.clone(); java_field })).clone();
                if jcall!(EnemyGDGameLayer).getXP() &lt; 60 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18975), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous45 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous46 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18795),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18795: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18795 = String::from("Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader3GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(6) as usize].clone();
                let mut Invader3: Option&lt;Rc&lt;RefCell&lt;Invader3&gt;&gt;&gt; = (({ let java_field = jcall!(Invader3GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18795), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous46 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous46 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous47 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18777),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18777: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18777 = String::from("Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader3GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(6) as usize].clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                let mut Invader3: Option&lt;Rc&lt;RefCell&lt;Invader3&gt;&gt;&gt; = (({ let java_field = jcall!(Invader3GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18777), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous47 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous48 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18775),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18775: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18775 = String::from("Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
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
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18842.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18860.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous48 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous49 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_18635: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>}


impl GD0SpecialAnimationConditionGDNodesAnonymous49 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18635),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18635: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18635 = String::from("Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(5) as usize].clone();
                let mut Invader2: Option&lt;Rc&lt;RefCell&lt;Invader2&gt;&gt;&gt; = (({ let java_field = jcall!(Invader2GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18635), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous49 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous50 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18617),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18617: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18617 = String::from("Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(5) as usize].clone();
                let mut Invader2: Option&lt;Rc&lt;RefCell&lt;Invader2&gt;&gt;&gt; = (({ let java_field = jcall!(Invader2GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18617), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous50 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous51 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18615),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18615: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18615 = String::from("Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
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
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18682.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18660.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous51 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous52 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18481),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18481: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18481 = String::from("Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(4) as usize].clone();
                let mut Invader1: Option&lt;Rc&lt;RefCell&lt;Invader1&gt;&gt;&gt; = (({ let java_field = jcall!(Invader1GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).randomValue.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).bombFrequency.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18481), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous52 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous53 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18463),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18463: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18463 = String::from("Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut Invader1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = gameLayerArray[(4) as usize].clone();
                let mut Invader1: Option&lt;Rc&lt;RefCell&lt;Invader1&gt;&gt;&gt; = (({ let java_field = jcall!(Invader1GDGameLayer).gdObject.clone(); java_field })).clone();
                if ({ let java_field = jcall!(self.globals).bombCount.clone(); java_field }) &lt; jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).BOMB_MAX.clone(); java_field }).clone()) {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18463), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous53 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous54 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18461),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_18461: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18461 = String::from("Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processMotionSub(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processCreate();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        // throws Exception
        pub fn processArraySub(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) {
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18528.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18506.clone(); java_field })) as usize]).processEnd();
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous54 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous55 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18380),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            resources: None,
            EVENT_AS_STRING_18375: String::new(),
            CONDITION_AS_STRING_18380: String::new(),
            };
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_18375 = String::from("Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=");
        this.CONDITION_AS_STRING_18380 = String::from("Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(({ let java_field = jcall!(self.globals).InvaderTimerTimeDelayHelper.clone(); java_field })).delay = (((1000 * jcall!(self.gdUtil).Variable(({ let java_field = jcall!(self.globals).delayNominator.clone(); java_field }).clone()) / jcall!(self.gdUtil).GlobalVariable(({ let java_field = jcall!(self.gameGlobals).defaultDenominator.clone(); java_field }).clone()))) as i32);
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18380), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous55 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous55 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous56 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18306),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18306: String::new(),
            };
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18306 = String::from("Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>            self.base.processStats();
            let mut result: bool = false;
            if ({ let java_field = jcall!(self.gameGlobals).controlsTimeoutTime.clone(); java_field }) &lt; ({ let java_field = jcall!(self.gameTickTimeDelayHelper).startTime.clone(); java_field }) - 3000 {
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18306), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous56 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous57 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(18246),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameTickTimeDelayHelper: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            CONDITION_AS_STRING_18246: String::new(),
            };
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_18246 = String::from("Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_18246), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous57 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous58 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(17981),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_17981: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_17981 = String::from("Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_17981), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous58 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD0SpecialAnimationConditionGDNodesAnonymous59 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(17961),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_17961: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_17961 = String::from("Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_field = jcall!(self.globals).invader1Count.clone(); java_field }) &lt; 9 {
                    return Some(true);
                }None
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_17961), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return false;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous59 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationConditionGDNodesAnonymous60 {
    pub base: GDNode,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: String,
    pub jouter: *mut GD0SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}


impl GD0SpecialAnimationConditionGDNodesAnonymous60 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameGlobalsFactory: None,
            CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: String::new(),
            };
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = String::from("Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.gameGlobalsFactory).newCanvas.clone(); java_field }) {
                jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationConditionGDNodesAnonymous60 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Canvas::Canvas;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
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

pub static mut GD1SpecialAnimationConditionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimationConditionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationConditionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationConditionGDNodes_instance = crate::java_into_object(GD1SpecialAnimationConditionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationConditionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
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
        };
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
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
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut NODE_22255: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous4::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22255.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22255"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22255.clone(); java_field })) as usize] = NODE_22255.clone();
            let mut NODE_22392: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous3::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22392.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22392"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22392.clone(); java_field })) as usize] = NODE_22392.clone();
            let mut NODE_22429: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = GD1SpecialAnimationConditionGDNodesAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            if jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22429.clone(); java_field })) as usize].is_some() {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("22429"))));
            }
            jcall!(jcall!(this).gameGlobals).nodeArray[(({ let java_field = jcall!(jcall!(this).gameGlobals).NODE_22429.clone(); java_field })) as usize] = NODE_22429.clone();
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(jcall!(this).logUtil).put(({ let java_field = jcall!(jcall!(this).commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        this
    }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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


impl GD1SpecialAnimationConditionGDNodesAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(22429),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_22429: String::new(),
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_22429 = String::from("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_22429.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.globals).anyKeyProcessorArray[(0) as usize] = GD1SpecialAnimationConditionGDNodesAnonymous1::new(self as *const Self as *mut Self, None);
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize] = GDNode::new(22429);
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22429), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationConditionGDNodesAnonymous1 {
    pub base: GDRGameInputProcessor,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodesAnonymous2,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodesAnonymous2&gt;&gt;&gt;,
}


impl GD1SpecialAnimationConditionGDNodesAnonymous1 {

    pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodesAnonymous2, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodesAnonymous2&gt;&gt;&gt;) -&gt; Self {
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>        let mut this = Self {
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
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            // throws Exception
            pub fn process(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
                jcall!(self.releasedGameInputProcessor).process(allbinaryLayerManager.clone(), keyAsInteger.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).process();
            }
            

            // throws Exception
            pub fn processReleased(&amp;mut self, mut allbinaryLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryLayerManager&gt;&gt;&gt;, mut keyAsInteger: Option&lt;i32&gt;) {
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


impl GD1SpecialAnimationConditionGDNodesAnonymous3 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(22392),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            CONDITION_AS_STRING_22392: String::new(),
            released: false,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.CONDITION_AS_STRING_22392 = String::from("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,");
        this.released = true;
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22392), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationConditionGDNodesAnonymous4 {
    pub base: GDNode,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub CONDITION_AS_STRING_22255: String,
    pub jouter: *mut GD1SpecialAnimationConditionGDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;,
}


impl GD1SpecialAnimationConditionGDNodesAnonymous4 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(22255),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameGlobalsFactory: None,
            CONDITION_AS_STRING_22255: String::new(),
            };
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.CONDITION_AS_STRING_22255 = String::from("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,");
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationConditionGDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if ({ let java_field = jcall!(self.gameGlobalsFactory).newCanvas.clone(); java_field }) {
                jcall!(self.logUtil).putF(self.CONDITION_AS_STRING_22255.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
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
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>                return Some(self.process());
            })) {
                Ok(java_return) =&gt; java_return,
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), self.CONDITION_AS_STRING_22255), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }
            return true;
        }
        

        pub fn processGDGameLayer(&amp;mut self, mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            let mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; = ({ let java_field = jcall!(gameLayer).gdObject.clone(); java_field }).clone();
            self.processGDObject(gdObject.clone(), x.clone(), y.clone());
        }
        

        pub fn processGDObject(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut x: i32, mut y: i32) {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
}
impl std::ops::Deref for GD1SpecialAnimationConditionGDNodesAnonymous4 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationConditionGDNodesAnonymous4 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
