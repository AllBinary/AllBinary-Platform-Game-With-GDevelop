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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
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
use crate::org::allbinary::game::canvas::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::canvas::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use crate::org::allbinary::game::canvas::GDGlobalsGDResources::GDGlobalsGDResources;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::string::CommonPhoneStrings::CommonPhoneStrings;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Phase1
pub struct GD0ExternalAction0GDNodes {
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
}

pub static mut GD0ExternalAction0GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0ExternalAction0GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        };
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        this.scale = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = 1.0_f32;
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0ExternalAction0GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0ExternalAction0GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            unsafe { *GD0ExternalAction0GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0ExternalAction0GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0ExternalAction0GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0ExternalAction0GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>//objectsGroupsAsString=,,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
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
use crate::org::allbinary::game::canvas::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::canvas::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use crate::org::allbinary::game::canvas::GDGlobalsGDResources::GDGlobalsGDResources;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::string::CommonPhoneStrings::CommonPhoneStrings;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Phase1
pub struct GD0ExternalAction1GDNodes {
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
}

pub static mut GD0ExternalAction1GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0ExternalAction1GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        };
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        this.scale = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = 1.0_f32;
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0ExternalAction1GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0ExternalAction1GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            unsafe { *GD0ExternalAction1GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0ExternalAction1GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0ExternalAction1GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0ExternalAction1GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>//objectsGroupsAsString=,,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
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
use crate::org::allbinary::game::canvas::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::canvas::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use crate::org::allbinary::game::canvas::GDGlobalsGDResources::GDGlobalsGDResources;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::string::CommonPhoneStrings::CommonPhoneStrings;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Title
pub struct GD1ExternalAction0GDNodes {
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
}

pub static mut GD1ExternalAction0GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1ExternalAction0GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        };
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this.imageResources = GD1SpecialAnimationImageResources::getInstance();
        this.resources = GD1SpecialAnimationGDResources::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        this.scale = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1ExternalAction0GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1ExternalAction0GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            unsafe { *GD1ExternalAction0GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1ExternalAction0GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1ExternalAction0GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1ExternalAction0GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>//objectsGroupsAsString=,,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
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
use crate::org::allbinary::game::canvas::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::canvas::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use crate::org::allbinary::game::canvas::GDGlobalsGDResources::GDGlobalsGDResources;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::string::CommonPhoneStrings::CommonPhoneStrings;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Title
pub struct GD1ExternalAction1GDNodes {
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
}

pub static mut GD1ExternalAction1GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1ExternalAction1GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        };
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this.imageResources = GD1SpecialAnimationImageResources::getInstance();
        this.resources = GD1SpecialAnimationGDResources::getInstance();
        this.abeClientInformation = { let java_object = (unsafe { crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
        this.scale = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1ExternalAction1GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1ExternalAction1GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            unsafe { *GD1ExternalAction1GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1ExternalAction1GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1ExternalAction1GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1ExternalAction1GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            pointFactory: None,
            gameTickTimeDelayHelper: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdObjectsFactory: None,
            imageResources: None,
            resources: None,
            abeClientInformation: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
