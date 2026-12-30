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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Phase1
pub struct GD0SpecialAnimationExternalActionGDNodes {
    pub base: SpecialAnimation,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
}

pub static mut GD0SpecialAnimationExternalActionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimationExternalActionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalActionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationExternalActionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationExternalActionGDNodes_instance = crate::java_into_object(GD0SpecialAnimationExternalActionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationExternalActionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalActionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            abeClientInformation: None,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.abeClientInformation = (unsafe { GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone() /* as AbeClientInformationInterface */;
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD0SpecialAnimationExternalActionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationExternalActionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layer::behavior::PathFindingBehavior::PathFindingBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalAction name=Title
pub struct GD1SpecialAnimationExternalActionGDNodes {
    pub base: SpecialAnimation,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationExternalActionGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimationExternalActionGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalActionGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationExternalActionGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationExternalActionGDNodes_instance = crate::java_into_object(GD1SpecialAnimationExternalActionGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationExternalActionGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalActionGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            abeClientInformation: None,
        };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.abeClientInformation = (unsafe { GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION.clone() }).clone() /* as AbeClientInformationInterface */;
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD1SpecialAnimationExternalActionGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationExternalActionGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
