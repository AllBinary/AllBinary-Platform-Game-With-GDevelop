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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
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
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::BasicColorSetUtil::BasicColorSetUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDSpecialAnimation::GDSpecialAnimation;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
pub struct GDGlobalsSpecialAnimation {
    pub base: GDSpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
}

pub static GDGlobalsSpecialAnimation_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GDGlobalsSpecialAnimation&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GDGlobalsSpecialAnimation::new());

impl GDGlobalsSpecialAnimation {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalsSpecialAnimation&gt;&gt;&gt; {
        return GDGlobalsSpecialAnimation_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: GDSpecialAnimation::new_struct(),
            nullUtil: None,
            arrayUtil: None,
            pointFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
        };
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn process(&amp;mut self, mut timeDelta: i64) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut size: i32 = 0;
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
    }
}
impl std::ops::Deref for GDGlobalsSpecialAnimation {
    type Target = GDSpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGlobalsSpecialAnimation {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
