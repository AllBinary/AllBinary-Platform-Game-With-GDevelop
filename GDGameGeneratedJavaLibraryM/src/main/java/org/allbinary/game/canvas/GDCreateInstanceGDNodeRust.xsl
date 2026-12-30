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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Ship;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game0CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game0CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game0CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game0CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game0CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game0CreateInstance_instance = crate::java_into_object(GD0Game0CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game0CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game0CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).ShipRectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).ShipRectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ShipX: i32 = ((tempX) as i32);
                let mut ShipY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ShipGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SHIP_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Ship).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ShipX.clone(), ShipY.clone(), 201);
                jcall!(Ship).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).ShipGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SHIP_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Ship.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(ShipGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).add(ShipGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field })).add(ShipGDGameLayer.clone());
                jcall!(ShipGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ShipGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Left;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game1CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game1CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game1CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game1CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game1CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game1CreateInstance_instance = crate::java_into_object(GD0Game1CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game1CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game1CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut LeftX: i32 = ((tempX) as i32);
                let mut LeftY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Left: Option&lt;Rc&lt;RefCell&lt;Left&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).LeftGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).LEFT_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Left).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), LeftX.clone(), LeftY.clone(), 604);
                jcall!(Left).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut LeftGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).LeftGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).LEFT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Left.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(LeftGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).add(LeftGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field })).add(LeftGDGameLayer.clone());
                jcall!(LeftGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(LeftGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Right;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game2CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game2CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game2CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game2CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game2CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game2CreateInstance_instance = crate::java_into_object(GD0Game2CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game2CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game2CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut RightX: i32 = ((tempX) as i32);
                let mut RightY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Right: Option&lt;Rc&lt;RefCell&lt;Right&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).RightGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).RIGHT_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Right).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), RightX.clone(), RightY.clone(), 604);
                jcall!(Right).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut RightGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).RightGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).RIGHT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Right.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(RightGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).add(RightGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field })).add(RightGDGameLayer.clone());
                jcall!(RightGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(RightGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Fire;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game3CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game3CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game3CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game3CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game3CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game3CreateInstance_instance = crate::java_into_object(GD0Game3CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game3CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game3CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut FireX: i32 = ((tempX) as i32);
                let mut FireY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Fire: Option&lt;Rc&lt;RefCell&lt;Fire&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).FireGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).FIRE_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Fire).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), FireX.clone(), FireY.clone(), 604);
                jcall!(Fire).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut FireGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).FireGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).FIRE_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Fire.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(FireGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).add(FireGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field })).add(FireGDGameLayer.clone());
                jcall!(FireGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(FireGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Count;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game4CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game4CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game4CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game4CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game4CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game4CreateInstance_instance = crate::java_into_object(GD0Game4CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game4CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game4CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).CountRectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).CountRectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut CountX: i32 = ((tempX) as i32);
                let mut CountY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Count: Option&lt;Rc&lt;RefCell&lt;Count&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).CountGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).COUNT_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Count).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), CountX.clone(), CountY.clone(), 202);
                jcall!(Count).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut CountGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).CountGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).COUNT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Count.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(CountGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).add(CountGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field })).add(CountGDGameLayer.clone());
                jcall!(CountGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(CountGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::ScoreNUM;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game5CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game5CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game5CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game5CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game5CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game5CreateInstance_instance = crate::java_into_object(GD0Game5CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game5CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game5CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 89;
                let mut height: i32 = 20;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ScoreNUMX: i32 = ((tempX) as i32);
                let mut ScoreNUMY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut ScoreNUM: Option&lt;Rc&lt;RefCell&lt;ScoreNUM&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ScoreNUMGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SCORENUM_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(ScoreNUM).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ScoreNUMX.clone(), ScoreNUMY.clone(), 202);
                jcall!(ScoreNUM).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ScoreNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).ScoreNUMGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SCORENUM_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), ScoreNUM.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(ScoreNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).add(ScoreNUMGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field })).add(ScoreNUMGDGameLayer.clone());
                jcall!(ScoreNUMGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ScoreNUMGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::ScoreTEXT;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game6CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game6CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game6CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game6CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game6CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game6CreateInstance_instance = crate::java_into_object(GD0Game6CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game6CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game6CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).ScoreTEXTRectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).ScoreTEXTRectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ScoreTEXTX: i32 = ((tempX) as i32);
                let mut ScoreTEXTY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut ScoreTEXT: Option&lt;Rc&lt;RefCell&lt;ScoreTEXT&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ScoreTEXTGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SCORETEXT_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(ScoreTEXT).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ScoreTEXTX.clone(), ScoreTEXTY.clone(), 202);
                jcall!(ScoreTEXT).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ScoreTEXTGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).ScoreTEXTGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SCORETEXT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), ScoreTEXT.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(ScoreTEXTGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).add(ScoreTEXTGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field })).add(ScoreTEXTGDGameLayer.clone());
                jcall!(ScoreTEXTGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ScoreTEXTGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::BombTextNUM;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game7CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game7CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game7CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game7CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game7CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game7CreateInstance_instance = crate::java_into_object(GD0Game7CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game7CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game7CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).BombTextNUMRectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).BombTextNUMRectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut BombTextNUMX: i32 = ((tempX) as i32);
                let mut BombTextNUMY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut BombTextNUM: Option&lt;Rc&lt;RefCell&lt;BombTextNUM&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BombTextNUMGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BOMBTEXTNUM_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(BombTextNUM).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BombTextNUMX.clone(), BombTextNUMY.clone(), 202);
                jcall!(BombTextNUM).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BombTextNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).BombTextNUMGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BOMBTEXTNUM_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), BombTextNUM.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(BombTextNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).add(BombTextNUMGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field })).add(BombTextNUMGDGameLayer.clone());
                jcall!(BombTextNUMGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BombTextNUMGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Background;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0Game8CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD0Game8CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0Game8CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game8CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game8CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game8CreateInstance_instance = crate::java_into_object(GD0Game8CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0Game8CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game8CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 1000;
                let mut height: i32 = 600;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = ((-35) as f32) * baseLayerScale;
                let mut tempY: f32 = ((-32) as f32) * baseLayerScale;
                let mut BackgroundX: i32 = ((tempX) as i32);
                let mut BackgroundY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Background: Option&lt;Rc&lt;RefCell&lt;Background&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BackgroundGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Background).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BackgroundX.clone(), BackgroundY.clone(), 0);
                jcall!(Background).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).BackgroundGDGameLayerFactory.clone(); java_field })).create(0, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Background.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).add(BackgroundGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).add(BackgroundGDGameLayer.clone());
                jcall!(BackgroundGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BackgroundGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Title;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Title
pub struct GD1Game0CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD1Game0CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1Game0CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game0CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game0CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game0CreateInstance_instance = crate::java_into_object(GD1Game0CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD1Game0CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1Game0CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 339;
                let mut height: i32 = 40;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut TitleX: i32 = ((tempX) as i32);
                let mut TitleY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Title: Option&lt;Rc&lt;RefCell&lt;Title&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).TitleGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).TITLE_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Title).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), TitleX.clone(), TitleY.clone(), 201);
                jcall!(Title).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut TitleGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).TitleGDGameLayerFactory.clone(); java_field })).create(1, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).TITLE_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Title.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(TitleGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).add(TitleGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field })).add(TitleGDGameLayer.clone());
                jcall!(TitleGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(TitleGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction2;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Title
pub struct GD1Game1CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD1Game1CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1Game1CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game1CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game1CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game1CreateInstance_instance = crate::java_into_object(GD1Game1CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD1Game1CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1Game1CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction2Rectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction2Rectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction2X: i32 = ((tempX) as i32);
                let mut Instruction2Y: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction2: Option&lt;Rc&lt;RefCell&lt;Instruction2&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction2GDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION2_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Instruction2).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction2X.clone(), Instruction2Y.clone(), 202);
                jcall!(Instruction2).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).Instruction2GDGameLayerFactory.clone(); java_field })).create(1, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION2_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Instruction2.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(Instruction2GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).add(Instruction2GDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field })).add(Instruction2GDGameLayer.clone());
                jcall!(Instruction2GDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction2GDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Background;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Title
pub struct GD1Game2CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD1Game2CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1Game2CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game2CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game2CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game2CreateInstance_instance = crate::java_into_object(GD1Game2CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD1Game2CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1Game2CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 1077;
                let mut height: i32 = 557;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = ((-15) as f32) * baseLayerScale;
                let mut tempY: f32 = ((-14) as f32) * baseLayerScale;
                let mut BackgroundX: i32 = ((tempX) as i32);
                let mut BackgroundY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Background: Option&lt;Rc&lt;RefCell&lt;Background&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BackgroundGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Background).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BackgroundX.clone(), BackgroundY.clone(), 197);
                jcall!(Background).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).BackgroundGDGameLayerFactory.clone(); java_field })).create(1, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Background.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).add(BackgroundGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })).add(BackgroundGDGameLayer.clone());
                jcall!(BackgroundGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BackgroundGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction1;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Title
pub struct GD1Game3CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD1Game3CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1Game3CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game3CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game3CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game3CreateInstance_instance = crate::java_into_object(GD1Game3CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD1Game3CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1Game3CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction1Rectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction1Rectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction1X: i32 = ((tempX) as i32);
                let mut Instruction1Y: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction1: Option&lt;Rc&lt;RefCell&lt;Instruction1&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction1GDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION1_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Instruction1).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction1X.clone(), Instruction1Y.clone(), 204);
                jcall!(Instruction1).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).Instruction1GDGameLayerFactory.clone(); java_field })).create(1, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION1_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Instruction1.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(Instruction1GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).add(Instruction1GDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field })).add(Instruction1GDGameLayer.clone());
                jcall!(Instruction1GDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction1GDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            }
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::ABToGBUtil::ABToGBUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::Instruction1b;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Title
pub struct GD1Game4CreateInstance {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}

pub static mut GD1Game4CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1Game4CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game4CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game4CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game4CreateInstance_instance = crate::java_into_object(GD1Game4CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD1Game4CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1Game4CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction1bRectangle.clone(); java_field })).getWidth()) as i32);
                let mut height: i32 = ((jcall!(({ let java_field = jcall!(imageResources).Instruction1bRectangle.clone(); java_field })).getHeight()) as i32);
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction1bX: i32 = ((tempX) as i32);
                let mut Instruction1bY: i32 = ((tempY) as i32);
                if match (&amp;({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).objectArray.clone(); java_field }), &amp;({ let java_field = jcall!(self.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction1b: Option&lt;Rc&lt;RefCell&lt;Instruction1b&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction1bGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION1B_OBJECT_NAME.clone(); java_field }).clone())).clone();
                jcall!(Instruction1b).set(({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction1bX.clone(), Instruction1bY.clone(), 205);
                jcall!(Instruction1b).customScale = customScale.clone();
                let mut index: i32 = jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).size();
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction1bGDGameLayer: Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; = jcall!(({ let java_field = jcall!(resources).Instruction1bGDGameLayerFactory.clone(); java_field })).create(1, jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION1B_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(), Instruction1b.clone(), scale.clone(), scale.clone(), unsafe { crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.clone() }.clone());
                jcall!(Instruction1bGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).add(Instruction1bGDGameLayer.clone());
                jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field })).add(Instruction1bGDGameLayer.clone());
                jcall!(Instruction1bGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction1bGDGameLayer.clone());
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            }
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
