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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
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
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGlobalsGDObjectsFactory {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGlobalsGDObjectsFactory
impl crate::java::lang::JavaCycles::JavaTrace for GDGlobalsGDObjectsFactory {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdBehaviorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gameGlobals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdExtensionGDNodes, visit);
    }
    fn java_clear(&amp;mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdBehaviorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gameGlobals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdExtensionGDNodes);
    }
}

pub static GDGlobalsGDObjectsFactory_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GDGlobalsGDObjectsFactory::new());

impl GDGlobalsGDObjectsFactory {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt; {
        return GDGlobalsGDObjectsFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt; {
        return GDGlobalsGDObjectsFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            stringUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            stringUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
        }
    }
}

//ObjectsGroups - GDObject
pub struct Enemy {
    pub base: GDObject,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GDGlobalsGDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;,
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
        

        pub fn new_struct(jouter: *mut GDGlobalsGDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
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

        pub fn new(jouter: *mut GDGlobalsGDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            stringUtil: None,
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


</xsl:text>
</xsl:template>
</xsl:stylesheet>
