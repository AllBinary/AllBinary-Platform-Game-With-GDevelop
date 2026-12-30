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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
        Some(Rc::new(RefCell::new(Self::new_struct())))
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


impl Enemy {
        

        pub fn new_struct(jouter: *mut GDGlobalsGDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), r#type.clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            stringUtil: None,
            tsUtil: None,
            };
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GDGlobalsGDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name, r#type))))
        }
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
}
impl std::ops::Deref for Enemy {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Enemy {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
