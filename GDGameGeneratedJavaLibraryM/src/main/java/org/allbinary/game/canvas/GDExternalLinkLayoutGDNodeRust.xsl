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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalEvent name=Phase1
pub struct GD0Game0ExternalLinkLayoutGDNode {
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

pub static mut GD0Game0ExternalLinkLayoutGDNode_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game0ExternalLinkLayoutGDNode {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game0ExternalLinkLayoutGDNode&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game0ExternalLinkLayoutGDNode_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game0ExternalLinkLayoutGDNode_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game0ExternalLinkLayoutGDNode::new()) };
        }
        return { let java_object = (unsafe { GD0Game0ExternalLinkLayoutGDNode_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game0ExternalLinkLayoutGDNode&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_106.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("106"))));
            }
            let mut NODE_106: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0Game0ExternalLinkLayoutGDNodeAnonymous1::new(self as *const Self as *mut Self, None).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_106.clone(); java_field })) as usize] = NODE_106.clone();
            jcall!(self.globals).LandscapeBasesGDNode = NODE_106.clone();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game0ExternalLinkLayoutGDNode ");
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

pub struct GD0Game0ExternalLinkLayoutGDNodeAnonymous1 {
    pub base: GDNode,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub EVENT_AS_STRING_106: String,
    pub jouter: *mut GD0Game0ExternalLinkLayoutGDNode,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game0ExternalLinkLayoutGDNode&gt;&gt;&gt;,
}


impl GD0Game0ExternalLinkLayoutGDNodeAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0Game0ExternalLinkLayoutGDNode, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game0ExternalLinkLayoutGDNode&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(106);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_106 = String::from("Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0Game0ExternalLinkLayoutGDNode, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game0ExternalLinkLayoutGDNode&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            jcall!(self.logUtil).putF(format!("{}{}", self.EVENT_AS_STRING_106, String::from("LandscapeBases")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(GD0GameExternal0CreateInstance::GD0GameExternal0CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal1CreateInstance::GD0GameExternal1CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal2CreateInstance::GD0GameExternal2CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal3CreateInstance::GD0GameExternal3CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal4CreateInstance::GD0GameExternal4CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal5CreateInstance::GD0GameExternal5CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal6CreateInstance::GD0GameExternal6CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal7CreateInstance::GD0GameExternal7CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal8CreateInstance::GD0GameExternal8CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal9CreateInstance::GD0GameExternal9CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal10CreateInstance::GD0GameExternal10CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal11CreateInstance::GD0GameExternal11CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal12CreateInstance::GD0GameExternal12CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal13CreateInstance::GD0GameExternal13CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal14CreateInstance::GD0GameExternal14CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal15CreateInstance::GD0GameExternal15CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal16CreateInstance::GD0GameExternal16CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal17CreateInstance::GD0GameExternal17CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal18CreateInstance::GD0GameExternal18CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal19CreateInstance::GD0GameExternal19CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal20CreateInstance::GD0GameExternal20CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal21CreateInstance::GD0GameExternal21CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal22CreateInstance::GD0GameExternal22CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal23CreateInstance::GD0GameExternal23CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal24CreateInstance::GD0GameExternal24CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal25CreateInstance::GD0GameExternal25CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal26CreateInstance::GD0GameExternal26CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal27CreateInstance::GD0GameExternal27CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal28CreateInstance::GD0GameExternal28CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal29CreateInstance::GD0GameExternal29CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal30CreateInstance::GD0GameExternal30CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal31CreateInstance::GD0GameExternal31CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal32CreateInstance::GD0GameExternal32CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal33CreateInstance::GD0GameExternal33CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal34CreateInstance::GD0GameExternal34CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal35CreateInstance::GD0GameExternal35CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal36CreateInstance::GD0GameExternal36CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal37CreateInstance::GD0GameExternal37CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal38CreateInstance::GD0GameExternal38CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal39CreateInstance::GD0GameExternal39CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal40CreateInstance::GD0GameExternal40CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal41CreateInstance::GD0GameExternal41CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal42CreateInstance::GD0GameExternal42CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal43CreateInstance::GD0GameExternal43CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal44CreateInstance::GD0GameExternal44CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal45CreateInstance::GD0GameExternal45CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal46CreateInstance::GD0GameExternal46CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal47CreateInstance::GD0GameExternal47CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal48CreateInstance::GD0GameExternal48CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal49CreateInstance::GD0GameExternal49CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal50CreateInstance::GD0GameExternal50CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal51CreateInstance::GD0GameExternal51CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal52CreateInstance::GD0GameExternal52CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal53CreateInstance::GD0GameExternal53CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal54CreateInstance::GD0GameExternal54CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal55CreateInstance::GD0GameExternal55CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal56CreateInstance::GD0GameExternal56CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal57CreateInstance::GD0GameExternal57CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal58CreateInstance::GD0GameExternal58CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal59CreateInstance::GD0GameExternal59CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal60CreateInstance::GD0GameExternal60CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal61CreateInstance::GD0GameExternal61CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            jcall!(GD0GameExternal62CreateInstance::GD0GameExternal62CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal63CreateInstance::GD0GameExternal63CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal64CreateInstance::GD0GameExternal64CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal65CreateInstance::GD0GameExternal65CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal66CreateInstance::GD0GameExternal66CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal67CreateInstance::GD0GameExternal67CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal68CreateInstance::GD0GameExternal68CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal69CreateInstance::GD0GameExternal69CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal70CreateInstance::GD0GameExternal70CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal71CreateInstance::GD0GameExternal71CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal72CreateInstance::GD0GameExternal72CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal73CreateInstance::GD0GameExternal73CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal74CreateInstance::GD0GameExternal74CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal75CreateInstance::GD0GameExternal75CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal76CreateInstance::GD0GameExternal76CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal77CreateInstance::GD0GameExternal77CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal78CreateInstance::GD0GameExternal78CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal79CreateInstance::GD0GameExternal79CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal80CreateInstance::GD0GameExternal80CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal81CreateInstance::GD0GameExternal81CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal82CreateInstance::GD0GameExternal82CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal83CreateInstance::GD0GameExternal83CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal84CreateInstance::GD0GameExternal84CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal85CreateInstance::GD0GameExternal85CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal86CreateInstance::GD0GameExternal86CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal87CreateInstance::GD0GameExternal87CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal88CreateInstance::GD0GameExternal88CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal89CreateInstance::GD0GameExternal89CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal90CreateInstance::GD0GameExternal90CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal91CreateInstance::GD0GameExternal91CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal92CreateInstance::GD0GameExternal92CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal93CreateInstance::GD0GameExternal93CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal94CreateInstance::GD0GameExternal94CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal95CreateInstance::GD0GameExternal95CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal96CreateInstance::GD0GameExternal96CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal97CreateInstance::GD0GameExternal97CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal98CreateInstance::GD0GameExternal98CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal99CreateInstance::GD0GameExternal99CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal100CreateInstance::GD0GameExternal100CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal101CreateInstance::GD0GameExternal101CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal102CreateInstance::GD0GameExternal102CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal103CreateInstance::GD0GameExternal103CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal104CreateInstance::GD0GameExternal104CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal105CreateInstance::GD0GameExternal105CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal106CreateInstance::GD0GameExternal106CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal107CreateInstance::GD0GameExternal107CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal108CreateInstance::GD0GameExternal108CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal109CreateInstance::GD0GameExternal109CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal110CreateInstance::GD0GameExternal110CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal111CreateInstance::GD0GameExternal111CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal112CreateInstance::GD0GameExternal112CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal113CreateInstance::GD0GameExternal113CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal114CreateInstance::GD0GameExternal114CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal115CreateInstance::GD0GameExternal115CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal116CreateInstance::GD0GameExternal116CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal117CreateInstance::GD0GameExternal117CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal118CreateInstance::GD0GameExternal118CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal119CreateInstance::GD0GameExternal119CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal120CreateInstance::GD0GameExternal120CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal121CreateInstance::GD0GameExternal121CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal122CreateInstance::GD0GameExternal122CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal123CreateInstance::GD0GameExternal123CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal124CreateInstance::GD0GameExternal124CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal125CreateInstance::GD0GameExternal125CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal126CreateInstance::GD0GameExternal126CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal127CreateInstance::GD0GameExternal127CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal128CreateInstance::GD0GameExternal128CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal129CreateInstance::GD0GameExternal129CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal130CreateInstance::GD0GameExternal130CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            jcall!(GD0GameExternal131CreateInstance::GD0GameExternal131CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal132CreateInstance::GD0GameExternal132CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal133CreateInstance::GD0GameExternal133CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal134CreateInstance::GD0GameExternal134CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal135CreateInstance::GD0GameExternal135CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal136CreateInstance::GD0GameExternal136CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal137CreateInstance::GD0GameExternal137CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal138CreateInstance::GD0GameExternal138CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal139CreateInstance::GD0GameExternal139CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal140CreateInstance::GD0GameExternal140CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal141CreateInstance::GD0GameExternal141CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal142CreateInstance::GD0GameExternal142CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal143CreateInstance::GD0GameExternal143CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal144CreateInstance::GD0GameExternal144CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal145CreateInstance::GD0GameExternal145CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal146CreateInstance::GD0GameExternal146CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal147CreateInstance::GD0GameExternal147CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal148CreateInstance::GD0GameExternal148CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal149CreateInstance::GD0GameExternal149CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal150CreateInstance::GD0GameExternal150CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal151CreateInstance::GD0GameExternal151CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal152CreateInstance::GD0GameExternal152CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal153CreateInstance::GD0GameExternal153CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal154CreateInstance::GD0GameExternal154CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal155CreateInstance::GD0GameExternal155CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal156CreateInstance::GD0GameExternal156CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal157CreateInstance::GD0GameExternal157CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal158CreateInstance::GD0GameExternal158CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal159CreateInstance::GD0GameExternal159CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal160CreateInstance::GD0GameExternal160CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal161CreateInstance::GD0GameExternal161CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal162CreateInstance::GD0GameExternal162CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal163CreateInstance::GD0GameExternal163CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal164CreateInstance::GD0GameExternal164CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal165CreateInstance::GD0GameExternal165CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal166CreateInstance::GD0GameExternal166CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal167CreateInstance::GD0GameExternal167CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal168CreateInstance::GD0GameExternal168CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal169CreateInstance::GD0GameExternal169CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal170CreateInstance::GD0GameExternal170CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal171CreateInstance::GD0GameExternal171CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal172CreateInstance::GD0GameExternal172CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal173CreateInstance::GD0GameExternal173CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal174CreateInstance::GD0GameExternal174CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal175CreateInstance::GD0GameExternal175CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal176CreateInstance::GD0GameExternal176CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal177CreateInstance::GD0GameExternal177CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal178CreateInstance::GD0GameExternal178CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal179CreateInstance::GD0GameExternal179CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal180CreateInstance::GD0GameExternal180CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal181CreateInstance::GD0GameExternal181CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal182CreateInstance::GD0GameExternal182CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal183CreateInstance::GD0GameExternal183CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal184CreateInstance::GD0GameExternal184CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal185CreateInstance::GD0GameExternal185CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal186CreateInstance::GD0GameExternal186CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal187CreateInstance::GD0GameExternal187CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal188CreateInstance::GD0GameExternal188CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal189CreateInstance::GD0GameExternal189CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal190CreateInstance::GD0GameExternal190CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal191CreateInstance::GD0GameExternal191CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal192CreateInstance::GD0GameExternal192CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal193CreateInstance::GD0GameExternal193CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal194CreateInstance::GD0GameExternal194CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal195CreateInstance::GD0GameExternal195CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal196CreateInstance::GD0GameExternal196CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal197CreateInstance::GD0GameExternal197CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal198CreateInstance::GD0GameExternal198CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal199CreateInstance::GD0GameExternal199CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            jcall!(GD0GameExternal200CreateInstance::GD0GameExternal200CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal201CreateInstance::GD0GameExternal201CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal202CreateInstance::GD0GameExternal202CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal203CreateInstance::GD0GameExternal203CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal204CreateInstance::GD0GameExternal204CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal205CreateInstance::GD0GameExternal205CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal206CreateInstance::GD0GameExternal206CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal207CreateInstance::GD0GameExternal207CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal208CreateInstance::GD0GameExternal208CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal209CreateInstance::GD0GameExternal209CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal210CreateInstance::GD0GameExternal210CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal211CreateInstance::GD0GameExternal211CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal212CreateInstance::GD0GameExternal212CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal213CreateInstance::GD0GameExternal213CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal214CreateInstance::GD0GameExternal214CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal215CreateInstance::GD0GameExternal215CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game0ExternalLinkLayoutGDNodeAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game0ExternalLinkLayoutGDNodeAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            imageResources: None,
            resources: None,
            EVENT_AS_STRING_106: String::new(),
        }
    }
}
impl std::ops::Deref for GD0Game0ExternalLinkLayoutGDNodeAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0Game0ExternalLinkLayoutGDNodeAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0Game0ExternalLinkLayoutGDNodeAnonymous1 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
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
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalEvent name=Phase1
pub struct GD0Game1ExternalLinkLayoutGDNode {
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

pub static mut GD0Game1ExternalLinkLayoutGDNode_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0Game1ExternalLinkLayoutGDNode {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0Game1ExternalLinkLayoutGDNode&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0Game1ExternalLinkLayoutGDNode_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0Game1ExternalLinkLayoutGDNode_instance = crate::java::lang::JavaSelf::java_box_reference(GD0Game1ExternalLinkLayoutGDNode::new()) };
        }
        return { let java_object = (unsafe { GD0Game1ExternalLinkLayoutGDNode_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0Game1ExternalLinkLayoutGDNode&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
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
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self, mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;, mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            if !crate::java::lang::JavaSelf::java_is_null(&amp;(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_7074.clone(); java_field })) as usize])) {
                panic!("{:?}", format!("{}: {:?}", "RuntimeException", (String::from("7074"))));
            }
            let mut NODE_7074: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt; = GD0Game1ExternalLinkLayoutGDNodeAnonymous1::new(self as *const Self as *mut Self, None).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;);
            jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_7074.clone(); java_field })) as usize] = NODE_7074.clone();
            jcall!(self.globals).PortraitBasesGDNode = NODE_7074.clone();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game1ExternalLinkLayoutGDNode ");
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

pub struct GD0Game1ExternalLinkLayoutGDNodeAnonymous1 {
    pub base: GDNode,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt;,
    pub EVENT_AS_STRING_7074: String,
    pub jouter: *mut GD0Game1ExternalLinkLayoutGDNode,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game1ExternalLinkLayoutGDNode&gt;&gt;&gt;,
}


impl GD0Game1ExternalLinkLayoutGDNodeAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0Game1ExternalLinkLayoutGDNode, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game1ExternalLinkLayoutGDNode&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(7074);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this.resources = GD0SpecialAnimationGDResources::getInstance();
        this.EVENT_AS_STRING_7074 = String::from("Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0Game1ExternalLinkLayoutGDNode, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0Game1ExternalLinkLayoutGDNode&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            jcall!(self.logUtil).putF(format!("{}{}", self.EVENT_AS_STRING_7074, String::from("PortraitBases")), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(GD0GameExternal0CreateInstance::GD0GameExternal0CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal1CreateInstance::GD0GameExternal1CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal2CreateInstance::GD0GameExternal2CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal3CreateInstance::GD0GameExternal3CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal4CreateInstance::GD0GameExternal4CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal5CreateInstance::GD0GameExternal5CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal6CreateInstance::GD0GameExternal6CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal7CreateInstance::GD0GameExternal7CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal8CreateInstance::GD0GameExternal8CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal9CreateInstance::GD0GameExternal9CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal10CreateInstance::GD0GameExternal10CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal11CreateInstance::GD0GameExternal11CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal12CreateInstance::GD0GameExternal12CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal13CreateInstance::GD0GameExternal13CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal14CreateInstance::GD0GameExternal14CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal15CreateInstance::GD0GameExternal15CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal16CreateInstance::GD0GameExternal16CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal17CreateInstance::GD0GameExternal17CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal18CreateInstance::GD0GameExternal18CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal19CreateInstance::GD0GameExternal19CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal20CreateInstance::GD0GameExternal20CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal21CreateInstance::GD0GameExternal21CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal22CreateInstance::GD0GameExternal22CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal23CreateInstance::GD0GameExternal23CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal24CreateInstance::GD0GameExternal24CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal25CreateInstance::GD0GameExternal25CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal26CreateInstance::GD0GameExternal26CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal27CreateInstance::GD0GameExternal27CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal28CreateInstance::GD0GameExternal28CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal29CreateInstance::GD0GameExternal29CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal30CreateInstance::GD0GameExternal30CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal31CreateInstance::GD0GameExternal31CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal32CreateInstance::GD0GameExternal32CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal33CreateInstance::GD0GameExternal33CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal34CreateInstance::GD0GameExternal34CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal35CreateInstance::GD0GameExternal35CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal36CreateInstance::GD0GameExternal36CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal37CreateInstance::GD0GameExternal37CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal38CreateInstance::GD0GameExternal38CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal39CreateInstance::GD0GameExternal39CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal40CreateInstance::GD0GameExternal40CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal41CreateInstance::GD0GameExternal41CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal42CreateInstance::GD0GameExternal42CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal43CreateInstance::GD0GameExternal43CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal44CreateInstance::GD0GameExternal44CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal45CreateInstance::GD0GameExternal45CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal46CreateInstance::GD0GameExternal46CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal47CreateInstance::GD0GameExternal47CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal48CreateInstance::GD0GameExternal48CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal49CreateInstance::GD0GameExternal49CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal50CreateInstance::GD0GameExternal50CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal51CreateInstance::GD0GameExternal51CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal52CreateInstance::GD0GameExternal52CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal53CreateInstance::GD0GameExternal53CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal54CreateInstance::GD0GameExternal54CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal55CreateInstance::GD0GameExternal55CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal56CreateInstance::GD0GameExternal56CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal57CreateInstance::GD0GameExternal57CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal58CreateInstance::GD0GameExternal58CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal59CreateInstance::GD0GameExternal59CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal60CreateInstance::GD0GameExternal60CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal61CreateInstance::GD0GameExternal61CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jcall!(GD0GameExternal62CreateInstance::GD0GameExternal62CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal63CreateInstance::GD0GameExternal63CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal64CreateInstance::GD0GameExternal64CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal65CreateInstance::GD0GameExternal65CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal66CreateInstance::GD0GameExternal66CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal67CreateInstance::GD0GameExternal67CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal68CreateInstance::GD0GameExternal68CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal69CreateInstance::GD0GameExternal69CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal70CreateInstance::GD0GameExternal70CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal71CreateInstance::GD0GameExternal71CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal72CreateInstance::GD0GameExternal72CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal73CreateInstance::GD0GameExternal73CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal74CreateInstance::GD0GameExternal74CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal75CreateInstance::GD0GameExternal75CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal76CreateInstance::GD0GameExternal76CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal77CreateInstance::GD0GameExternal77CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal78CreateInstance::GD0GameExternal78CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal79CreateInstance::GD0GameExternal79CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal80CreateInstance::GD0GameExternal80CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal81CreateInstance::GD0GameExternal81CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal82CreateInstance::GD0GameExternal82CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal83CreateInstance::GD0GameExternal83CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal84CreateInstance::GD0GameExternal84CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal85CreateInstance::GD0GameExternal85CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal86CreateInstance::GD0GameExternal86CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal87CreateInstance::GD0GameExternal87CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal88CreateInstance::GD0GameExternal88CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal89CreateInstance::GD0GameExternal89CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal90CreateInstance::GD0GameExternal90CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal91CreateInstance::GD0GameExternal91CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal92CreateInstance::GD0GameExternal92CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal93CreateInstance::GD0GameExternal93CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal94CreateInstance::GD0GameExternal94CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal95CreateInstance::GD0GameExternal95CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal96CreateInstance::GD0GameExternal96CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal97CreateInstance::GD0GameExternal97CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal98CreateInstance::GD0GameExternal98CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal99CreateInstance::GD0GameExternal99CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal100CreateInstance::GD0GameExternal100CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal101CreateInstance::GD0GameExternal101CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal102CreateInstance::GD0GameExternal102CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal103CreateInstance::GD0GameExternal103CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal104CreateInstance::GD0GameExternal104CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal105CreateInstance::GD0GameExternal105CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal106CreateInstance::GD0GameExternal106CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal107CreateInstance::GD0GameExternal107CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal108CreateInstance::GD0GameExternal108CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal109CreateInstance::GD0GameExternal109CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal110CreateInstance::GD0GameExternal110CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal111CreateInstance::GD0GameExternal111CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal112CreateInstance::GD0GameExternal112CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal113CreateInstance::GD0GameExternal113CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal114CreateInstance::GD0GameExternal114CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal115CreateInstance::GD0GameExternal115CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal116CreateInstance::GD0GameExternal116CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal117CreateInstance::GD0GameExternal117CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal118CreateInstance::GD0GameExternal118CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal119CreateInstance::GD0GameExternal119CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal120CreateInstance::GD0GameExternal120CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal121CreateInstance::GD0GameExternal121CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal122CreateInstance::GD0GameExternal122CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal123CreateInstance::GD0GameExternal123CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal124CreateInstance::GD0GameExternal124CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal125CreateInstance::GD0GameExternal125CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal126CreateInstance::GD0GameExternal126CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal127CreateInstance::GD0GameExternal127CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal128CreateInstance::GD0GameExternal128CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal129CreateInstance::GD0GameExternal129CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal130CreateInstance::GD0GameExternal130CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            jcall!(GD0GameExternal131CreateInstance::GD0GameExternal131CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal132CreateInstance::GD0GameExternal132CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal133CreateInstance::GD0GameExternal133CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal134CreateInstance::GD0GameExternal134CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal135CreateInstance::GD0GameExternal135CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal136CreateInstance::GD0GameExternal136CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal137CreateInstance::GD0GameExternal137CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal138CreateInstance::GD0GameExternal138CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal139CreateInstance::GD0GameExternal139CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal140CreateInstance::GD0GameExternal140CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal141CreateInstance::GD0GameExternal141CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal142CreateInstance::GD0GameExternal142CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal143CreateInstance::GD0GameExternal143CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal144CreateInstance::GD0GameExternal144CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal145CreateInstance::GD0GameExternal145CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal146CreateInstance::GD0GameExternal146CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal147CreateInstance::GD0GameExternal147CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal148CreateInstance::GD0GameExternal148CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal149CreateInstance::GD0GameExternal149CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal150CreateInstance::GD0GameExternal150CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal151CreateInstance::GD0GameExternal151CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal152CreateInstance::GD0GameExternal152CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal153CreateInstance::GD0GameExternal153CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal154CreateInstance::GD0GameExternal154CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal155CreateInstance::GD0GameExternal155CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal156CreateInstance::GD0GameExternal156CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal157CreateInstance::GD0GameExternal157CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal158CreateInstance::GD0GameExternal158CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal159CreateInstance::GD0GameExternal159CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal160CreateInstance::GD0GameExternal160CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal161CreateInstance::GD0GameExternal161CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal162CreateInstance::GD0GameExternal162CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal163CreateInstance::GD0GameExternal163CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal164CreateInstance::GD0GameExternal164CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal165CreateInstance::GD0GameExternal165CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal166CreateInstance::GD0GameExternal166CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal167CreateInstance::GD0GameExternal167CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal168CreateInstance::GD0GameExternal168CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal169CreateInstance::GD0GameExternal169CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal170CreateInstance::GD0GameExternal170CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal171CreateInstance::GD0GameExternal171CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal172CreateInstance::GD0GameExternal172CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal173CreateInstance::GD0GameExternal173CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal174CreateInstance::GD0GameExternal174CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal175CreateInstance::GD0GameExternal175CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal176CreateInstance::GD0GameExternal176CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal177CreateInstance::GD0GameExternal177CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal178CreateInstance::GD0GameExternal178CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal179CreateInstance::GD0GameExternal179CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal180CreateInstance::GD0GameExternal180CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal181CreateInstance::GD0GameExternal181CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal182CreateInstance::GD0GameExternal182CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal183CreateInstance::GD0GameExternal183CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal184CreateInstance::GD0GameExternal184CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal185CreateInstance::GD0GameExternal185CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal186CreateInstance::GD0GameExternal186CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal187CreateInstance::GD0GameExternal187CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal188CreateInstance::GD0GameExternal188CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal189CreateInstance::GD0GameExternal189CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal190CreateInstance::GD0GameExternal190CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal191CreateInstance::GD0GameExternal191CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal192CreateInstance::GD0GameExternal192CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal193CreateInstance::GD0GameExternal193CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal194CreateInstance::GD0GameExternal194CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal195CreateInstance::GD0GameExternal195CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal196CreateInstance::GD0GameExternal196CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal197CreateInstance::GD0GameExternal197CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal198CreateInstance::GD0GameExternal198CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal199CreateInstance::GD0GameExternal199CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            jcall!(GD0GameExternal200CreateInstance::GD0GameExternal200CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal201CreateInstance::GD0GameExternal201CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal202CreateInstance::GD0GameExternal202CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal203CreateInstance::GD0GameExternal203CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal204CreateInstance::GD0GameExternal204CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal205CreateInstance::GD0GameExternal205CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal206CreateInstance::GD0GameExternal206CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal207CreateInstance::GD0GameExternal207CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal208CreateInstance::GD0GameExternal208CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal209CreateInstance::GD0GameExternal209CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal210CreateInstance::GD0GameExternal210CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal211CreateInstance::GD0GameExternal211CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal212CreateInstance::GD0GameExternal212CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal213CreateInstance::GD0GameExternal213CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal214CreateInstance::GD0GameExternal214CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            jcall!(GD0GameExternal215CreateInstance::GD0GameExternal215CreateInstance::getInstance()).init(self.imageResources.clone(), self.resources.clone());
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game1ExternalLinkLayoutGDNodeAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0Game1ExternalLinkLayoutGDNodeAnonymous1 GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            imageResources: None,
            resources: None,
            EVENT_AS_STRING_7074: String::new(),
        }
    }
}
impl std::ops::Deref for GD0Game1ExternalLinkLayoutGDNodeAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0Game1ExternalLinkLayoutGDNodeAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD0Game1ExternalLinkLayoutGDNodeAnonymous1 {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
