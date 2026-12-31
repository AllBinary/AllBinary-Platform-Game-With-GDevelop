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
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game0CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game0CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game0CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game0CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game0CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game0CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game0CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game0CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).ShipRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).ShipRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ShipX: i32 = ((tempX) as i32);
                let mut ShipY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Ship: Option&lt;Rc&lt;RefCell&lt;Ship&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ShipGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SHIP_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Ship&gt;() }, "ClassCastException: not a Ship"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Ship&gt;) } });
                { let java_receiver = Ship.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ShipX.clone(), ShipY.clone(), 201,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                jcall!(Ship).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).ShipGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SHIP_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Ship.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(ShipGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ShipGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ShipGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ShipGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(ShipGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ShipGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game0CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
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
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game1CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game1CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game1CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game1CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game1CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game1CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game1CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game1CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut LeftX: i32 = ((tempX) as i32);
                let mut LeftY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Left: Option&lt;Rc&lt;RefCell&lt;Left&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).LeftGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).LEFT_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Left&gt;() }, "ClassCastException: not a Left"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Left&gt;) } });
                { let java_receiver = Left.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), LeftX.clone(), LeftY.clone(), 604,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jcall!(Left).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut LeftGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).LeftGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).LEFT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Left.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(LeftGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(LeftGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(LeftGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).LeftGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(LeftGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(LeftGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game1CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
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
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game2CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game2CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game2CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game2CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game2CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game2CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game2CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game2CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut RightX: i32 = ((tempX) as i32);
                let mut RightY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Right: Option&lt;Rc&lt;RefCell&lt;Right&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).RightGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).RIGHT_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Right&gt;() }, "ClassCastException: not a Right"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Right&gt;) } });
                { let java_receiver = Right.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), RightX.clone(), RightY.clone(), 604,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                jcall!(Right).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut RightGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).RightGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).RIGHT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Right.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(RightGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(RightGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(RightGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).RightGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(RightGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(RightGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game2CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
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
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game3CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game3CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game3CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game3CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game3CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game3CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game3CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game3CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 128;
                let mut height: i32 = 128;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut FireX: i32 = ((tempX) as i32);
                let mut FireY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Fire: Option&lt;Rc&lt;RefCell&lt;Fire&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).FireGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).FIRE_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Fire&gt;() }, "ClassCastException: not a Fire"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Fire&gt;) } });
                { let java_receiver = Fire.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), FireX.clone(), FireY.clone(), 604,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                jcall!(Fire).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut FireGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).FireGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).FIRE_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Fire.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(FireGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(FireGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(FireGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).FireGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(FireGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(FireGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game3CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game4CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game4CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game4CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game4CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game4CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game4CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game4CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game4CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).CountRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).CountRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut CountX: i32 = ((tempX) as i32);
                let mut CountY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Count: Option&lt;Rc&lt;RefCell&lt;Count&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).CountGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).COUNT_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Count&gt;() }, "ClassCastException: not a Count"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Count&gt;) } });
                { let java_receiver = Count.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), CountX.clone(), CountY.clone(), 202,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                jcall!(Count).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut CountGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).CountGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).COUNT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Count.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(CountGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(CountGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).CountGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(CountGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).CountGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(CountGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(CountGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game4CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game5CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game5CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game5CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game5CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game5CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game5CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game5CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game5CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 89;
                let mut height: i32 = 20;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ScoreNUMX: i32 = ((tempX) as i32);
                let mut ScoreNUMY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut ScoreNUM: Option&lt;Rc&lt;RefCell&lt;ScoreNUM&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ScoreNUMGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SCORENUM_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;ScoreNUM&gt;() }, "ClassCastException: not a ScoreNUM"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;ScoreNUM&gt;) } });
                { let java_receiver = ScoreNUM.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ScoreNUMX.clone(), ScoreNUMY.clone(), 202,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                jcall!(ScoreNUM).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ScoreNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).ScoreNUMGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SCORENUM_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, ScoreNUM.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(ScoreNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreNUMGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreNUMGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreNUMGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(ScoreNUMGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ScoreNUMGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game5CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game6CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game6CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game6CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game6CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game6CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game6CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game6CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game6CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).ScoreTEXTRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).ScoreTEXTRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut ScoreTEXTX: i32 = ((tempX) as i32);
                let mut ScoreTEXTY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut ScoreTEXT: Option&lt;Rc&lt;RefCell&lt;ScoreTEXT&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).ScoreTEXTGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).SCORETEXT_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;ScoreTEXT&gt;() }, "ClassCastException: not a ScoreTEXT"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;ScoreTEXT&gt;) } });
                { let java_receiver = ScoreTEXT.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), ScoreTEXTX.clone(), ScoreTEXTY.clone(), 202,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                jcall!(ScoreTEXT).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut ScoreTEXTGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).ScoreTEXTGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).SCORETEXT_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, ScoreTEXT.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(ScoreTEXTGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreTEXTGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(ScoreTEXTGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).ScoreTEXTGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(ScoreTEXTGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(ScoreTEXTGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game6CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game7CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game7CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game7CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game7CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game7CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game7CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game7CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game7CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).BombTextNUMRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).BombTextNUMRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut BombTextNUMX: i32 = ((tempX) as i32);
                let mut BombTextNUMY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut BombTextNUM: Option&lt;Rc&lt;RefCell&lt;BombTextNUM&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BombTextNUMGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BOMBTEXTNUM_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;BombTextNUM&gt;() }, "ClassCastException: not a BombTextNUM"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;BombTextNUM&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                { let java_receiver = BombTextNUM.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BombTextNUMX.clone(), BombTextNUMY.clone(), 202,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                jcall!(BombTextNUM).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BombTextNUMGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).BombTextNUMGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BOMBTEXTNUM_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, BombTextNUM.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(BombTextNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BombTextNUMGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BombTextNUMGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BombTextNUMGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(BombTextNUMGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BombTextNUMGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game7CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>//layoutIndex=0
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0Game8CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0Game8CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD0Game8CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game8CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game8CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game8CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game8CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game8CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 1000;
                let mut height: i32 = 600;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = ((-35) as f32) * baseLayerScale;
                let mut tempY: f32 = ((-32) as f32) * baseLayerScale;
                let mut BackgroundX: i32 = ((tempX) as i32);
                let mut BackgroundY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Background: Option&lt;Rc&lt;RefCell&lt;Background&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BackgroundGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Background&gt;() }, "ClassCastException: not a Background"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Background&gt;) } });
                { let java_receiver = Background.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BackgroundX.clone(), BackgroundY.clone(), 0,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                jcall!(Background).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).BackgroundGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Background.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BackgroundGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BackgroundGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(BackgroundGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BackgroundGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game8CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1Game0CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD1Game0CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD1Game0CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1Game0CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game0CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game0CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game0CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD1Game0CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 339;
                let mut height: i32 = 40;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut TitleX: i32 = ((tempX) as i32);
                let mut TitleY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Title: Option&lt;Rc&lt;RefCell&lt;Title&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).TitleGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).TITLE_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Title&gt;() }, "ClassCastException: not a Title"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Title&gt;) } });
                { let java_receiver = Title.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), TitleX.clone(), TitleY.clone(), 201,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                jcall!(Title).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut TitleGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).TitleGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (1, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).TITLE_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Title.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(TitleGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(TitleGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).TitleGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(TitleGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).TitleGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(TitleGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(TitleGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1Game0CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1Game1CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD1Game1CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD1Game1CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1Game1CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game1CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game1CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game1CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD1Game1CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction2Rectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction2Rectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction2X: i32 = ((tempX) as i32);
                let mut Instruction2Y: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction2: Option&lt;Rc&lt;RefCell&lt;Instruction2&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction2GDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION2_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction2&gt;() }, "ClassCastException: not a Instruction2"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction2&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                { let java_receiver = Instruction2.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction2X.clone(), Instruction2Y.clone(), 202,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                jcall!(Instruction2).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).Instruction2GDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (1, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION2_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Instruction2.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(Instruction2GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction2GDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction2GDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction2GDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(Instruction2GDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction2GDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1Game1CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1Game2CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD1Game2CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD1Game2CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1Game2CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game2CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game2CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game2CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD1Game2CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = 1077;
                let mut height: i32 = 557;
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = ((-15) as f32) * baseLayerScale;
                let mut tempY: f32 = ((-14) as f32) * baseLayerScale;
                let mut BackgroundX: i32 = ((tempX) as i32);
                let mut BackgroundY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Background: Option&lt;Rc&lt;RefCell&lt;Background&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BackgroundGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Background&gt;() }, "ClassCastException: not a Background"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Background&gt;) } });
                { let java_receiver = Background.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BackgroundX.clone(), BackgroundY.clone(), 197,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                jcall!(Background).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).BackgroundGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (1, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BACKGROUND_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Background.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BackgroundGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BackgroundGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BackgroundGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(BackgroundGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BackgroundGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1Game2CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1Game3CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD1Game3CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD1Game3CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1Game3CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game3CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game3CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game3CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD1Game3CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction1Rectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction1Rectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction1X: i32 = ((tempX) as i32);
                let mut Instruction1Y: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction1: Option&lt;Rc&lt;RefCell&lt;Instruction1&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction1GDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION1_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction1&gt;() }, "ClassCastException: not a Instruction1"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction1&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                { let java_receiver = Instruction1.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction1X.clone(), Instruction1Y.clone(), 204,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                jcall!(Instruction1).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).Instruction1GDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (1, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION1_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Instruction1.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(Instruction1GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1GDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1GDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1GDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(Instruction1GDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction1GDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1Game3CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>//layoutIndex=1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1Game4CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD1Game4CreateInstance {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdObjectsFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdObjectsFactory);
    }
}

pub static mut GD1Game4CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1Game4CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1Game4CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1Game4CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1Game4CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD1Game4CreateInstance::new()) };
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
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut baseLayerScale: f32 = scale.clone();
            let mut abToGBUtil: Option&lt;Rc&lt;RefCell&lt;ABToGBUtil&gt;&gt;&gt; = ABToGBUtil::getInstance();
            let mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = ({ let java_field = jcall!(abToGBUtil).allBinaryGameLayerManager.clone(); java_field }).clone();
            if true {
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction1bRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).Instruction1bRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut Instruction1bX: i32 = ((tempX) as i32);
                let mut Instruction1bY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })).ensureCapacity(1);
                }
                let mut Instruction1b: Option&lt;Rc&lt;RefCell&lt;Instruction1b&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).Instruction1bGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).INSTRUCTION1B_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Instruction1b&gt;() }, "ClassCastException: not a Instruction1b"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Instruction1b&gt;) } });
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                { let java_receiver = Instruction1b.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), Instruction1bX.clone(), Instruction1bY.clone(), 205,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                jcall!(Instruction1b).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut Instruction1bGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).Instruction1bGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (1, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).INSTRUCTION1B_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Instruction1b.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(Instruction1bGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1bGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Instruction1bGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).Instruction1bGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(Instruction1bGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(Instruction1bGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1Game4CreateInstance ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            nullUtil: None,
            arrayUtil: None,
            gdUtil: None,
            gameGlobals: None,
            globals: None,
            gdObjectsFactory: None,
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
