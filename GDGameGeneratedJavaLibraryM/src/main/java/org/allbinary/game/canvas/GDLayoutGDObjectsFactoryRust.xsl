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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDObjects name=Phase1
pub struct GD0GDObjectsFactory {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub Invader1GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub Invader2GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub Invader3GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub ShipGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub BackgroundGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub BulletGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub LeftGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub RightGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub FireGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub ScoreTEXTGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub ScoreNUMGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub UFOGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub BombGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub CountGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub BombTextNUMGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub BaseGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub EnemyGDObjectFactoryList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD0GDObjectsFactory
impl crate::java::lang::JavaCycles::JavaTrace for GD0GDObjectsFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.pointFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.basicColorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdBehaviorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Invader1GDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Invader2GDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Invader3GDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.ShipGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BackgroundGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BulletGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.LeftGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.RightGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.FireGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.ScoreTEXTGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.ScoreNUMGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.UFOGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BombGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.CountGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BombTextNUMGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BaseGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.EnemyGDObjectFactoryList, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.pointFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.basicColorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdBehaviorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Invader1GDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Invader2GDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Invader3GDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.ShipGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BackgroundGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BulletGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.LeftGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.RightGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.FireGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.ScoreTEXTGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.ScoreNUMGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.UFOGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BombGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.CountGDObjectFactory);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BombTextNUMGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BaseGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.EnemyGDObjectFactoryList);
    }
}

pub static mut GD0GDObjectsFactory_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0GDObjectsFactory {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0GDObjectsFactory_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0GDObjectsFactory_instance = crate::java::lang::JavaSelf::java_box_reference(GD0GDObjectsFactory::new()) };
        }
        return { let java_object = (unsafe { GD0GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.Invader1GDObjectFactory = Invader1GDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.Invader2GDObjectFactory = Invader2GDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.Invader3GDObjectFactory = Invader3GDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.ShipGDObjectFactory = ShipGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.BulletGDObjectFactory = BulletGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.LeftGDObjectFactory = LeftGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.RightGDObjectFactory = RightGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.FireGDObjectFactory = FireGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.ScoreTEXTGDObjectFactory = ScoreTEXTGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.ScoreNUMGDObjectFactory = ScoreNUMGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.UFOGDObjectFactory = UFOGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.BombGDObjectFactory = BombGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.CountGDObjectFactory = CountGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.BombTextNUMGDObjectFactory = BombTextNUMGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.BaseGDObjectFactory = BaseGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.EnemyGDObjectFactoryList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader1GDObjectFactory.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDObjectFactoryList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader2GDObjectFactory.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDObjectFactoryList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader3GDObjectFactory.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDObjectFactoryList), java_arguments.0) };
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn getEnemyIndex(&amp;mut self, mut name: String) -&gt; i32 {
        if name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }) {
            return 0;
        } else if name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }) {
            return 1;
        } else if name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }) {
            return 2;
        }
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", (format!("{}{}", String::from("Missing index for Name: "), name))));
    }
    

    pub fn getEnemyName(&amp;mut self, mut name: String) -&gt; String {
        if name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone();
        } else if name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone();
        } else if name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone();
        }
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", (format!("{}{}", String::from("Missing Name: "), name))));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0GDObjectsFactory ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            Invader1GDObjectFactory: None,
            Invader2GDObjectFactory: None,
            Invader3GDObjectFactory: None,
            ShipGDObjectFactory: None,
            BackgroundGDObjectFactory: None,
            BulletGDObjectFactory: None,
            LeftGDObjectFactory: None,
            RightGDObjectFactory: None,
            FireGDObjectFactory: None,
            ScoreTEXTGDObjectFactory: None,
            ScoreNUMGDObjectFactory: None,
            UFOGDObjectFactory: None,
            BombGDObjectFactory: None,
            CountGDObjectFactory: None,
            BombTextNUMGDObjectFactory: None,
            BaseGDObjectFactory: None,
            EnemyGDObjectFactoryList: None,
        }
    }
}

//ObjectsGroups - GDObject
pub struct Enemy {
    pub base: GDObject,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Enemy
impl crate::java::lang::JavaCycles::JavaTrace for Enemy {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Enemy {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name, r#type);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String, mut r#type: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), r#type.clone());
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name, r#type);
            this
        }
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Enemy {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Enemy {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

pub trait EnemyDyn: crate::org::allbinary::game::layout::GDObject::GDObjectDyn {
    fn as_Enemy(&amp;self) -&gt; &amp;Enemy;
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut Enemy;
}
impl EnemyDyn for Enemy {
    fn as_Enemy(&amp;self) -&gt; &amp;Enemy { self }
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut Enemy { self }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Enemy {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


//Generic GDObject
pub struct Invader1 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader1
impl crate::java::lang::JavaCycles::JavaTrace for Invader1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader1 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base = Enemy::new_struct(this.jouter, this.jouter_rc.clone(), width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![({ let java_field = jcall!(this.globals).INVADER.clone(); java_field }).clone()];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return self.ANIMATION_NAMES[(index) as usize].clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader1 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader1 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " Invader1 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: Enemy::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Invader1 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>}

impl crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn for Invader1 {
    fn as_Enemy(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;self.base }
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;mut self.base }
}
impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Invader1 {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy::reset(crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn::as_Enemy_mut(self)) }
}


pub struct Invader1GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader1GDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Invader1GDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader1GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Invader1::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader1GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader1GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Invader1GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader1GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Invader1GDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Invader2 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader2
impl crate::java::lang::JavaCycles::JavaTrace for Invader2 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader2 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base = Enemy::new_struct(this.jouter, this.jouter_rc.clone(), width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader2 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader2 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " Invader2 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: Enemy::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Invader2 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn for Invader2 {
    fn as_Enemy(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;self.base }
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;mut self.base }
}
impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Invader2 {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy::reset(crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn::as_Enemy_mut(self)) }
}


pub struct Invader2GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader2GDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Invader2GDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader2GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Invader2::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader2GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader2GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Invader2GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader2GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Invader2GDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Invader3 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader3
impl crate::java::lang::JavaCycles::JavaTrace for Invader3 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader3 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base = Enemy::new_struct(this.jouter, this.jouter_rc.clone(), width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader3 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader3 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " Invader3 Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: Enemy::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Invader3 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn for Invader3 {
    fn as_Enemy(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;self.base }
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy { &amp;mut self.base }
}
impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Invader3 {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { crate::org::allbinary::game::canvas::GD0GDObjectsFactory::Enemy::reset(crate::org::allbinary::game::canvas::GD0GDObjectsFactory::EnemyDyn::as_Enemy_mut(self)) }
}


pub struct Invader3GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Invader3GDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Invader3GDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Invader3GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Invader3::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Invader3GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Invader3GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Invader3GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader3GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Invader3GDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Ship {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Ship
impl crate::java::lang::JavaCycles::JavaTrace for Ship {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Ship {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![({ let java_field = jcall!(this.globals).SHIP.clone(); java_field }).clone()];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return self.ANIMATION_NAMES[(index) as usize].clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Ship GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Ship GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Ship {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Ship {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Ship {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct ShipGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ShipGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for ShipGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl ShipGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Ship::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ShipGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ShipGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for ShipGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ShipGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for ShipGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Background {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Background
impl crate::java::lang::JavaCycles::JavaTrace for Background {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Background {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Background GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Background GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Background {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Background {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Background {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BackgroundGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BackgroundGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BackgroundGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BackgroundGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Background::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BackgroundGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BackgroundGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BackgroundGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BackgroundGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BackgroundGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Bullet {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Bullet
impl crate::java::lang::JavaCycles::JavaTrace for Bullet {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Bullet {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Bullet GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Bullet GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Bullet {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Bullet {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Bullet {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BulletGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BulletGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BulletGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BulletGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Bullet::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BulletGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BulletGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BulletGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BulletGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BulletGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Left {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Left
impl crate::java::lang::JavaCycles::JavaTrace for Left {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Left {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Left GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Left GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Left {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Left {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Left {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct LeftGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of LeftGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for LeftGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl LeftGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Left::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " LeftGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " LeftGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for LeftGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for LeftGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for LeftGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Right {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Right
impl crate::java::lang::JavaCycles::JavaTrace for Right {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Right {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Right GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Right GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Right {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Right {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Right {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct RightGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of RightGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for RightGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl RightGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Right::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " RightGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " RightGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for RightGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for RightGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for RightGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Fire {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Fire
impl crate::java::lang::JavaCycles::JavaTrace for Fire {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Fire {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Fire GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Fire GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Fire {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Fire {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Fire {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct FireGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of FireGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for FireGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl FireGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Fire::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " FireGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " FireGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for FireGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for FireGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for FireGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct ScoreTEXT {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ScoreTEXT
impl crate::java::lang::JavaCycles::JavaTrace for ScoreTEXT {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl ScoreTEXT {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ScoreTEXT GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ScoreTEXT GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for ScoreTEXT {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreTEXT {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for ScoreTEXT {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct ScoreTEXTGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ScoreTEXTGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for ScoreTEXTGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl ScoreTEXTGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return ScoreTEXT::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ScoreTEXTGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ScoreTEXTGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for ScoreTEXTGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreTEXTGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for ScoreTEXTGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct ScoreNUM {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ScoreNUM
impl crate::java::lang::JavaCycles::JavaTrace for ScoreNUM {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl ScoreNUM {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ScoreNUM GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ScoreNUM GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for ScoreNUM {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreNUM {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for ScoreNUM {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct ScoreNUMGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ScoreNUMGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for ScoreNUMGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl ScoreNUMGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return ScoreNUM::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ScoreNUMGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ScoreNUMGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for ScoreNUMGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreNUMGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for ScoreNUMGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct UFO {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of UFO
impl crate::java::lang::JavaCycles::JavaTrace for UFO {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl UFO {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " UFO GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " UFO GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for UFO {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for UFO {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for UFO {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct UFOGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of UFOGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for UFOGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl UFOGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return UFO::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " UFOGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " UFOGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for UFOGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for UFOGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for UFOGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Bomb {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Bomb
impl crate::java::lang::JavaCycles::JavaTrace for Bomb {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Bomb {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Bomb GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Bomb GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Bomb {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Bomb {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Bomb {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BombGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BombGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BombGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BombGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Bomb::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BombGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BombGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BombGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BombGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Count {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Count
impl crate::java::lang::JavaCycles::JavaTrace for Count {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Count {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Count GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Count GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Count {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Count {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Count {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct CountGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of CountGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for CountGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl CountGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Count::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " CountGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " CountGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for CountGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for CountGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for CountGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct BombTextNUM {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BombTextNUM
impl crate::java::lang::JavaCycles::JavaTrace for BombTextNUM {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BombTextNUM {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BombTextNUM GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BombTextNUM GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for BombTextNUM {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombTextNUM {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for BombTextNUM {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BombTextNUMGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BombTextNUMGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BombTextNUMGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BombTextNUMGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return BombTextNUM::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BombTextNUMGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BombTextNUMGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BombTextNUMGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombTextNUMGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BombTextNUMGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Base {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Base
impl crate::java::lang::JavaCycles::JavaTrace for Base {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Base {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Base GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Base GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Base {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Base {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Base {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BaseGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BaseGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BaseGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BaseGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Base::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BaseGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BaseGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BaseGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BaseGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BaseGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDObjects name=Title
pub struct GD1GDObjectsFactory {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub BackgroundGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub TitleGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub Instruction1GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub Instruction2GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
    pub Instruction1bGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GD1GDObjectsFactory
impl crate::java::lang::JavaCycles::JavaTrace for GD1GDObjectsFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.commonStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.pointFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.basicColorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdBehaviorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.BackgroundGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.TitleGDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Instruction1GDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Instruction2GDObjectFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.Instruction1bGDObjectFactory, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.commonStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.pointFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.basicColorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdBehaviorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.BackgroundGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.TitleGDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Instruction1GDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Instruction2GDObjectFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.Instruction1bGDObjectFactory);
    }
}

pub static mut GD1GDObjectsFactory_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1GDObjectsFactory {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1GDObjectsFactory_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1GDObjectsFactory_instance = crate::java::lang::JavaSelf::java_box_reference(GD1GDObjectsFactory::new()) };
        }
        return { let java_object = (unsafe { GD1GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.TitleGDObjectFactory = TitleGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.Instruction1GDObjectFactory = Instruction1GDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        this.Instruction2GDObjectFactory = Instruction2GDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        this.Instruction1bGDObjectFactory = Instruction1bGDObjectClassGDObjectFactory::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;);
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1GDObjectsFactory ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            BackgroundGDObjectFactory: None,
            TitleGDObjectFactory: None,
            Instruction1GDObjectFactory: None,
            Instruction2GDObjectFactory: None,
            Instruction1bGDObjectFactory: None,
        }
    }
}

//ObjectsGroups - GDObject
pub struct Enemy {
    pub base: GDObject,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Enemy
impl crate::java::lang::JavaCycles::JavaTrace for Enemy {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Enemy {
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name, r#type);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String, mut r#type: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), r#type.clone());
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name, r#type);
            this
        }
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GD1GDObjectsFactory::EnemyDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GD1GDObjectsFactory::EnemyDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Enemy GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Enemy {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Enemy {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

pub trait EnemyDyn: crate::org::allbinary::game::layout::GDObject::GDObjectDyn {
    fn as_Enemy(&amp;self) -&gt; &amp;Enemy;
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut Enemy;
}
impl EnemyDyn for Enemy {
    fn as_Enemy(&amp;self) -&gt; &amp;Enemy { self }
    fn as_Enemy_mut(&amp;mut self) -&gt; &amp;mut Enemy { self }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Enemy {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


//Generic GDObject
pub struct Background {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Background
impl crate::java::lang::JavaCycles::JavaTrace for Background {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Background {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(GD1SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone(); java_argument });
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if ({ let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } }) == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Background GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Background GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
        }
    }
}
impl std::ops::Deref for Background {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Background {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Background {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String { Self::getAnimationFromIndex(self, index) }
    fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String { Self::getAnimation(self, animationName) }
    fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool { Self::setAnimation(self, animationName) }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct BackgroundGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of BackgroundGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for BackgroundGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl BackgroundGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Background::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " BackgroundGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " BackgroundGDObjectClassGDObjectFactory GDObjectFactory ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for BackgroundGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BackgroundGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for BackgroundGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Title {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Title
impl crate::java::lang::JavaCycles::JavaTrace for Title {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Title {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Title GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Title GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Title {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Title {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Title {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct TitleGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of TitleGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for TitleGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl TitleGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Title::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " TitleGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " TitleGDObjectClassGDObjectFactory GDObjectFactory ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for TitleGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for TitleGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for TitleGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Instruction1 {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction1
impl crate::java::lang::JavaCycles::JavaTrace for Instruction1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction1 {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1 GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1 GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Instruction1 {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Instruction1 {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct Instruction1GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction1GDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Instruction1GDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction1GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Instruction1::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1GDObjectClassGDObjectFactory GDObjectFactory ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Instruction1GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Instruction1GDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Instruction2 {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction2
impl crate::java::lang::JavaCycles::JavaTrace for Instruction2 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction2 {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction2 GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction2 GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Instruction2 {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Instruction2 {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct Instruction2GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction2GDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Instruction2GDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction2GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Instruction2::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction2GDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction2GDObjectClassGDObjectFactory GDObjectFactory ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Instruction2GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction2GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Instruction2GDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


//Generic GDObject
pub struct Instruction1b {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction1b
impl crate::java::lang::JavaCycles::JavaTrace for Instruction1b {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tsUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tsUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction1b {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(width, height, name);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut width: i32, mut height: i32, mut name: String) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(width.clone(), height.clone(), name.clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument });
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1b GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1b GDObject ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDObject::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            globals: None,
            stringUtil: None,
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for Instruction1b {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1b {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObject::GDObjectDyn for Instruction1b {
    fn as_GDObject(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObject::GDObject { &amp;self.base }
    fn as_GDObject_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObject::GDObject { &amp;mut self.base }
    fn reset(&amp;mut self) { Self::reset(self) }
}


pub struct Instruction1bGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Instruction1bGDObjectClassGDObjectFactory
impl crate::java::lang::JavaCycles::JavaTrace for Instruction1bGDObjectClassGDObjectFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl Instruction1bGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; {
            return Instruction1b::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1bGDObjectClassGDObjectFactory GDObjectFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Instruction1bGDObjectClassGDObjectFactory GDObjectFactory ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for Instruction1bGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1bGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn for Instruction1bGDObjectClassGDObjectFactory {
    fn as_GDObjectFactory(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;self.base }
    fn as_GDObjectFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory { &amp;mut self.base }
    fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt; { Self::get(self, width, height, name) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
