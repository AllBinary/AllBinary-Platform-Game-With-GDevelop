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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//externalLayouts - externalLayoutsGDNodes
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
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Base;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//CreateInstance name=Phase1
pub struct GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance
impl crate::java::lang::JavaCycles::JavaTrace for GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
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

pub static mut GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_instance = crate::java::lang::JavaSelf::java_box_reference(GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance::new()) };
        }
        return { let java_object = (unsafe { GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
                let mut width: i32 = jcall!(({ let java_field = jcall!(imageResources).BaseRectangle.clone(); java_field })).getWidth();
                let mut height: i32 = jcall!(({ let java_field = jcall!(imageResources).BaseRectangle.clone(); java_field })).getHeight();
                let mut customScale: f32 = 1.0_f32;
                let mut tempX: f32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0_f32 * baseLayerScale;
                let mut tempY: f32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0_f32 * baseLayerScale;
                let mut BaseX: i32 = ((tempX) as i32);
                let mut BaseY: i32 = ((tempY) as i32);
                if (({ let java_field = jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).as_BasicArrayList_mut().objectArray.clone(); java_field })).is_empty() {
                    jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })).ensureCapacity(1);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                }
                let mut Base: Option&lt;Rc&lt;RefCell&lt;Base&gt;&gt;&gt; = (jcall!(({ let java_field = jcall!(self.gdObjectsFactory).BaseGDObjectFactory.clone(); java_field })).get(width.clone(), height.clone(), ({ let java_field = jcall!(self.globals).BASE_OBJECT_NAME.clone(); java_field }).clone())).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;Base&gt;() }, "ClassCastException: not a Base"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;Base&gt;) } });
                { let java_receiver = Base.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), BaseX.clone(), BaseY.clone(), 201,); jcall!(java_receiver).set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                jcall!(Base).customScale = customScale.clone();
                let mut index: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }))) };
                let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
                let mut BaseGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = { let java_receiver = ({ let java_field = jcall!(resources).BaseGDGameLayerFactory.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(stringBuilder).append(({ let java_field = jcall!(self.globals).BASE_OBJECT_NAME.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).UNDERSCORE.clone(); java_field }).clone()).appendint(index.clone()).toString(); java_argument }, Base.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;), scale.clone(), scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result };
                jcall!(BaseGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager.clone());
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BaseGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(BaseGDGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.globals).BaseGDInstanceGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(BaseGDGameLayer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.gdUtil).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                jcall!(allBinaryGameLayerManager).insert(BaseGDGameLayer.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance ");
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
