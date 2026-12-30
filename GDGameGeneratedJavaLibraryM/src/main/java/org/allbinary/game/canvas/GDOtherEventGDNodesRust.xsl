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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/><xsl:call-template name="fragment54"/><xsl:call-template name="fragment55"/><xsl:call-template name="fragment56"/><xsl:call-template name="fragment57"/><xsl:call-template name="fragment58"/><xsl:call-template name="fragment59"/><xsl:call-template name="fragment60"/><xsl:call-template name="fragment61"/><xsl:call-template name="fragment62"/><xsl:call-template name="fragment63"/><xsl:call-template name="fragment64"/><xsl:call-template name="fragment65"/><xsl:call-template name="fragment66"/><xsl:call-template name="fragment67"/><xsl:call-template name="fragment68"/><xsl:call-template name="fragment69"/><xsl:call-template name="fragment70"/><xsl:call-template name="fragment71"/><xsl:call-template name="fragment72"/><xsl:call-template name="fragment73"/><xsl:call-template name="fragment74"/><xsl:call-template name="fragment75"/><xsl:call-template name="fragment76"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment77"/><xsl:call-template name="fragment78"/><xsl:call-template name="fragment79"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment80"/><xsl:call-template name="fragment81"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDStrings::GDStrings;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//selectedNodeIdSet=1
pub struct GD0BuiltIn0GDNodes {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_17722: Option&lt;Rc&lt;RefCell&lt;GD17722GDNode&gt;&gt;&gt;,
    pub NODE_17773: Option&lt;Rc&lt;RefCell&lt;GD17773GDNode&gt;&gt;&gt;,
    pub NODE_17801: Option&lt;Rc&lt;RefCell&lt;GD17801GDNode&gt;&gt;&gt;,
    pub NODE_17831: Option&lt;Rc&lt;RefCell&lt;GD17831GDNode&gt;&gt;&gt;,
    pub NODE_17910: Option&lt;Rc&lt;RefCell&lt;GD17910GDNode&gt;&gt;&gt;,
    pub NODE_18211: Option&lt;Rc&lt;RefCell&lt;GD18211GDNode&gt;&gt;&gt;,
    pub NODE_18241: Option&lt;Rc&lt;RefCell&lt;GD18241GDNode&gt;&gt;&gt;,
    pub NODE_18301: Option&lt;Rc&lt;RefCell&lt;GD18301GDNode&gt;&gt;&gt;,
    pub NODE_18551: Option&lt;Rc&lt;RefCell&lt;GD18551GDNode&gt;&gt;&gt;,
    pub NODE_18610: Option&lt;Rc&lt;RefCell&lt;GD18610GDNode&gt;&gt;&gt;,
    pub NODE_18701: Option&lt;Rc&lt;RefCell&lt;GD18701GDNode&gt;&gt;&gt;,
    pub NODE_18711: Option&lt;Rc&lt;RefCell&lt;GD18711GDNode&gt;&gt;&gt;,
    pub NODE_18770: Option&lt;Rc&lt;RefCell&lt;GD18770GDNode&gt;&gt;&gt;,
    pub NODE_18890: Option&lt;Rc&lt;RefCell&lt;GD18890GDNode&gt;&gt;&gt;,
    pub NODE_18970: Option&lt;Rc&lt;RefCell&lt;GD18970GDNode&gt;&gt;&gt;,
    pub NODE_19072: Option&lt;Rc&lt;RefCell&lt;GD19072GDNode&gt;&gt;&gt;,
    pub NODE_19652: Option&lt;Rc&lt;RefCell&lt;GD19652GDNode&gt;&gt;&gt;,
    pub NODE_19743: Option&lt;Rc&lt;RefCell&lt;GD19743GDNode&gt;&gt;&gt;,
    pub NODE_19810: Option&lt;Rc&lt;RefCell&lt;GD19810GDNode&gt;&gt;&gt;,
    pub NODE_19883: Option&lt;Rc&lt;RefCell&lt;GD19883GDNode&gt;&gt;&gt;,
    pub NODE_20030: Option&lt;Rc&lt;RefCell&lt;GD20030GDNode&gt;&gt;&gt;,
    pub NODE_20121: Option&lt;Rc&lt;RefCell&lt;GD20121GDNode&gt;&gt;&gt;,
    pub NODE_20144: Option&lt;Rc&lt;RefCell&lt;GD20144GDNode&gt;&gt;&gt;,
    pub NODE_20354: Option&lt;Rc&lt;RefCell&lt;GD20354GDNode&gt;&gt;&gt;,
    pub NODE_20432: Option&lt;Rc&lt;RefCell&lt;GD20432GDNode&gt;&gt;&gt;,
    pub NODE_20520: Option&lt;Rc&lt;RefCell&lt;GD20520GDNode&gt;&gt;&gt;,
    pub NODE_20543: Option&lt;Rc&lt;RefCell&lt;GD20543GDNode&gt;&gt;&gt;,
    pub NODE_20603: Option&lt;Rc&lt;RefCell&lt;GD20603GDNode&gt;&gt;&gt;,
    pub NODE_20722: Option&lt;Rc&lt;RefCell&lt;GD20722GDNode&gt;&gt;&gt;,
    pub NODE_20744: Option&lt;Rc&lt;RefCell&lt;GD20744GDNode&gt;&gt;&gt;,
    pub NODE_20991: Option&lt;Rc&lt;RefCell&lt;GD20991GDNode&gt;&gt;&gt;,
    pub NODE_21014: Option&lt;Rc&lt;RefCell&lt;GD21014GDNode&gt;&gt;&gt;,
    pub NODE_21072: Option&lt;Rc&lt;RefCell&lt;GD21072GDNode&gt;&gt;&gt;,
    pub NODE_21142: Option&lt;Rc&lt;RefCell&lt;GD21142GDNode&gt;&gt;&gt;,
    pub NODE_21172: Option&lt;Rc&lt;RefCell&lt;GD21172GDNode&gt;&gt;&gt;,
    pub NODE_21241: Option&lt;Rc&lt;RefCell&lt;GD21241GDNode&gt;&gt;&gt;,
}

pub static mut GD0BuiltIn0GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0BuiltIn0GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0BuiltIn0GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0BuiltIn0GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0BuiltIn0GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0BuiltIn0GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: None,
            NODE_17722: None,
            NODE_17773: None,
            NODE_17801: None,
            NODE_17831: None,
            NODE_17910: None,
            NODE_18211: None,
            NODE_18241: None,
            NODE_18301: None,
            NODE_18551: None,
            NODE_18610: None,
            NODE_18701: None,
            NODE_18711: None,
            NODE_18770: None,
            NODE_18890: None,
            NODE_18970: None,
            NODE_19072: None,
            NODE_19652: None,
            NODE_19743: None,
            NODE_19810: None,
            NODE_19883: None,
            NODE_20030: None,
            NODE_20121: None,
            NODE_20144: None,
            NODE_20354: None,
            NODE_20432: None,
            NODE_20520: None,
            NODE_20543: None,
            NODE_20603: None,
            NODE_20722: None,
            NODE_20744: None,
            NODE_20991: None,
            NODE_21014: None,
            NODE_21072: None,
            NODE_21142: None,
            NODE_21172: None,
            NODE_21241: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17722 = GD17722GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17773 = GD17773GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17801 = GD17801GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17831 = GD17831GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17910 = GD17910GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18211 = GD18211GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18241 = GD18241GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18301 = GD18301GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18551 = GD18551GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18610 = GD18610GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18701 = GD18701GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18711 = GD18711GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18770 = GD18770GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18890 = GD18890GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18970 = GD18970GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19072 = GD19072GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19652 = GD19652GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19743 = GD19743GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19810 = GD19810GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19883 = GD19883GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20030 = GD20030GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20121 = GD20121GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20144 = GD20144GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20354 = GD20354GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20432 = GD20432GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20520 = GD20520GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20543 = GD20543GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20603 = GD20603GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20722 = GD20722GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20744 = GD20744GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20991 = GD20991GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21014 = GD21014GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21072 = GD21072GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21142 = GD21142GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21172 = GD21172GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21241 = GD21241GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: None,
            NODE_17722: None,
            NODE_17773: None,
            NODE_17801: None,
            NODE_17831: None,
            NODE_17910: None,
            NODE_18211: None,
            NODE_18241: None,
            NODE_18301: None,
            NODE_18551: None,
            NODE_18610: None,
            NODE_18701: None,
            NODE_18711: None,
            NODE_18770: None,
            NODE_18890: None,
            NODE_18970: None,
            NODE_19072: None,
            NODE_19652: None,
            NODE_19743: None,
            NODE_19810: None,
            NODE_19883: None,
            NODE_20030: None,
            NODE_20121: None,
            NODE_20144: None,
            NODE_20354: None,
            NODE_20432: None,
            NODE_20520: None,
            NODE_20543: None,
            NODE_20603: None,
            NODE_20722: None,
            NODE_20744: None,
            NODE_20991: None,
            NODE_21014: None,
            NODE_21072: None,
            NODE_21142: None,
            NODE_21172: None,
            NODE_21241: None,
        }
    }
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = String::from("Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = String::from("Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize]).process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17688.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17831.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17956.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18127.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17688.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17831.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17956.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18127.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17688.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17831.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17956.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18127.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17688.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17831.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17956.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18127.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17688.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17831.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17956.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18127.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = String::from("Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).RightGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut RightGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                RightGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jcall!(self.gameGlobals).tempGameLayerArray[(11) as usize] = RightGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = String::from("Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).ShipGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut ShipGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                ShipGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(7) as usize] = ShipGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17722GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17722: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD17722GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17722);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17722 = String::from("Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BackgroundGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(8) as usize] = BackgroundGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17727.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17748.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17722GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17722GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17722: String::new(),
        }
    }
}
impl std::ops::Deref for GD17722GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17722GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17722GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17773GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17773: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD17773GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17773);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17773 = String::from("Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BaseGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BaseGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(19) as usize] = BaseGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17778.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17773GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17773GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17773: String::new(),
        }
    }
}
impl std::ops::Deref for GD17773GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17773GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17773GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17801GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD17801GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17801);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17801GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17801GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD17801GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17801GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17801GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17831GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17831: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD17831GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17831);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17831 = String::from("Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17859.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17910.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17859.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17910.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17859.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17910.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17859.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17910.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17859.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17910.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17831GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17831GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17831: String::new(),
        }
    }
}
impl std::ops::Deref for GD17831GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17831GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17831GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17910GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17910: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD17910GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17910);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17910 = String::from("Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BaseGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BaseGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BaseGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(19) as usize] = BaseGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17915.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17933.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17910GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17910GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17910: String::new(),
        }
    }
}
impl std::ops::Deref for GD17910GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17910GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17910GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18211GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18211GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18211);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18211GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18211GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD18211GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18211GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18211GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18241GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18241: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18241GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18241);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18241 = String::from("Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18246.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18264.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18282.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18246.clone(); java_field })) as usize]).processIndex(index3.clone()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18264.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18282.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18246.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18264.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18282.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18246.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18264.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18282.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18246.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18264.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18282.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18241GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18241GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18241: String::new(),
        }
    }
}
impl std::ops::Deref for GD18241GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18241GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18241GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18301GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18301: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18301GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18301);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18301 = String::from("Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18306.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18324.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18338.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18350.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18362.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18306.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18324.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18338.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18350.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18362.clone(); java_field })) as usize]).processIndex(index3.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18306.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18324.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18338.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18350.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18362.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18306.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18324.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18338.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18350.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18362.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18306.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18324.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18338.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18350.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18362.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18301GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18301GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18301: String::new(),
        }
    }
}
impl std::ops::Deref for GD18301GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18301GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18301GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18551GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18551: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18551GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18551);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18551 = String::from("Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader2GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut Invader2GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                Invader2GDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(5) as usize] = Invader2GDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18574.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18592.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18610.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18701.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18551GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18551GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18551: String::new(),
        }
    }
}
impl std::ops::Deref for GD18551GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18551GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18551GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18610GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18610: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18610GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18610);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18610 = String::from("Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18615.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18615.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18615.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18615.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18615.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18610GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18610GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18610: String::new(),
        }
    }
}
impl std::ops::Deref for GD18610GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18610GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18610GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18701GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18701: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18701GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18701);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18701 = String::from("Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18701GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18701GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18701: String::new(),
        }
    }
}
impl std::ops::Deref for GD18701GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18701GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18701GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18711GDNode {
    pub base: GDNode,
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18711: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18711GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18711);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18711 = String::from("Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader3GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut Invader3GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                Invader3GDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(6) as usize] = Invader3GDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18716.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18734.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18752.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18770.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18711GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18711GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18711: String::new(),
        }
    }
}
impl std::ops::Deref for GD18711GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18711GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18711GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18770GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18770: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18770GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18770);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18770 = String::from("Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18775.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18775.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18775.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18775.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18775.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18770GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18770GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18770: String::new(),
        }
    }
}
impl std::ops::Deref for GD18770GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18770GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18770GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18890GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18890: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18890GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18890);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18890 = String::from("Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18895.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18909.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18895.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18909.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18895.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18909.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18895.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18909.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18895.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18909.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18890GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18890GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18890: String::new(),
        }
    }
}
impl std::ops::Deref for GD18890GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18890GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18890GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18970GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18970: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD18970GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18970);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18970 = String::from("Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18975.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18993.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19011.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19029.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18975.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18993.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19011.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19029.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18975.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18993.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19011.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19029.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18975.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18993.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19011.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19029.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18975.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18993.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19011.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19029.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18970GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18970GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18970: String::new(),
        }
    }
}
impl std::ops::Deref for GD18970GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18970GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18970GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19072GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19072: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD19072GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19072);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19072 = String::from("Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19077.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19095.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19113.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19077.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19095.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19113.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19077.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19095.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19113.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19077.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19095.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19113.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19077.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19095.clone(); java_field })) as usize]).processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19113.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19072GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19072GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19072: String::new(),
        }
    }
}
impl std::ops::Deref for GD19072GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19072GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19072GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19652GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19652: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD19652GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19652);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19652 = String::from("Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19657.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19657.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19657.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19676.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19652GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19652GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19652: String::new(),
        }
    }
}
impl std::ops::Deref for GD19652GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19652GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19652GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19743GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19743: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD19743GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19743);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19743 = String::from("Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19748.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19748.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19748.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19748.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19748.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19743GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19743GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19743: String::new(),
        }
    }
}
impl std::ops::Deref for GD19743GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19743GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19743GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19810GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19810: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD19810GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19810);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19810 = String::from("Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19815.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19855.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19815.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19855.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19815.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19855.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19815.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19855.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19815.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19855.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19833.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19810GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19810GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19810: String::new(),
        }
    }
}
impl std::ops::Deref for GD19810GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19810GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19810GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19883GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19883: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD19883GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19883);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19883 = String::from("Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19883GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19883GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19883: String::new(),
        }
    }
}
impl std::ops::Deref for GD19883GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19883GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19883GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20030GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20030: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20030GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20030);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20030 = String::from("Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20049.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20030GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20030GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20030: String::new(),
        }
    }
}
impl std::ops::Deref for GD20030GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20030GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20030GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20121GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20121: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20121GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20121);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20121 = String::from("Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20121GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20121GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20121: String::new(),
        }
    }
}
impl std::ops::Deref for GD20121GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20121GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20121GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20144GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20144: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20144GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20144);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20144 = String::from("Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20149.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20168.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20182.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20196.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20232.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20149.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20168.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20182.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20196.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20232.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20149.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20168.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20182.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20196.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20232.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20149.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20168.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20182.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20196.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20232.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20149.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20168.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20182.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20196.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20232.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20144GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20144GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            jouter_rc: None,
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20144: String::new(),
        }
    }
}
impl std::ops::Deref for GD20144GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20144GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20144GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20354GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20354: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20354GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20354);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20354 = String::from("Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20359.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20378.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20392.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20406.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20359.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20378.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20392.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20406.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20359.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20378.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20392.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20406.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20359.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20378.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20392.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20406.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20359.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20378.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20392.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20406.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20354GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20354GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20354: String::new(),
        }
    }
}
impl std::ops::Deref for GD20354GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20354GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20354GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20432GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20432: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20432GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20432);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20432 = String::from("Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BulletGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BulletGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BulletGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(9) as usize] = BulletGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20437.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20455.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20432GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20432GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20432: String::new(),
        }
    }
}
impl std::ops::Deref for GD20432GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20432GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20432GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20520GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20520: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20520GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20520);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20520 = String::from("Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BombGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BombGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BombGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(16) as usize] = BombGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20525.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20543.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20520GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20520GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20520: String::new(),
        }
    }
}
impl std::ops::Deref for GD20520GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20520GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20520GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20543GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20543: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20543GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20543);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20543 = String::from("Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20548.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20566.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20580.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20548.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20566.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20580.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20548.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20566.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20580.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20548.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20566.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20580.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20548.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20566.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20580.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20543GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20543GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20543: String::new(),
        }
    }
}
impl std::ops::Deref for GD20543GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20543GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20543GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20603GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20603: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20603GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20603);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20603 = String::from("Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20608.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20627.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20641.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20655.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20673.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20608.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20627.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20641.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20655.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20673.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20608.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20627.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20641.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20655.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20673.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20608.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20627.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20641.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20655.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20673.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20608.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20627.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20641.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20655.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20673.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20603GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20603GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20603: String::new(),
        }
    }
}
impl std::ops::Deref for GD20603GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20603GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20603GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20722GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20722: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20722GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20722);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20722 = String::from("Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20727.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20744.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20727.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20744.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20727.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20744.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20727.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20744.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20727.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20744.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20722GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20722GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20722: String::new(),
        }
    }
}
impl std::ops::Deref for GD20722GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20722GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20722GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20744GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20744: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20744GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20744);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20744 = String::from("Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20749.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20789.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20749.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20789.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20749.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20789.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20749.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20789.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20749.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20789.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20767.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20744GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20744GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20744: String::new(),
        }
    }
}
impl std::ops::Deref for GD20744GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20744GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20744GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20991GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20991: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD20991GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20991);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20991 = String::from("Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20991GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20991GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20991: String::new(),
        }
    }
}
impl std::ops::Deref for GD20991GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20991GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20991GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21014GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21014: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD21014GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21014);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21014 = String::from("Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21019.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21037.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21019.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21037.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21019.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21037.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21019.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21037.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21019.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21037.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21014GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21014GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21014: String::new(),
        }
    }
}
impl std::ops::Deref for GD21014GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21014GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21014GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21072GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21072: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD21072GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21072);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21072 = String::from("Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21072GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21072GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21072: String::new(),
        }
    }
}
impl std::ops::Deref for GD21072GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21072GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21072GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21142GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD21142GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21142);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21142GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21142GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD21142GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21142GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21142GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21172GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21172: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD21172GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21172);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21172 = String::from("Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21177.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21177.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21177.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21177.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21177.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21172GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21172GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21172: String::new(),
        }
    }
}
impl std::ops::Deref for GD21172GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21172GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21172GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21241GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21241: String,
    pub jouter: *mut GD0BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD21241GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21241);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21241 = String::from("Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21241GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21241GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21241: String::new(),
        }
    }
}
impl std::ops::Deref for GD21241GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21241GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21241GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDStrings::GDStrings;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//selectedNodeIdSet=7
pub struct GD0BuiltIn1GDNodes {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_17658: Option&lt;Rc&lt;RefCell&lt;GD17658GDNode&gt;&gt;&gt;,
    pub NODE_17688: Option&lt;Rc&lt;RefCell&lt;GD17688GDNode&gt;&gt;&gt;,
    pub NODE_17859: Option&lt;Rc&lt;RefCell&lt;GD17859GDNode&gt;&gt;&gt;,
    pub NODE_17956: Option&lt;Rc&lt;RefCell&lt;GD17956GDNode&gt;&gt;&gt;,
    pub NODE_17979: Option&lt;Rc&lt;RefCell&lt;GD17979GDNode&gt;&gt;&gt;,
    pub NODE_18127: Option&lt;Rc&lt;RefCell&lt;GD18127GDNode&gt;&gt;&gt;,
    pub NODE_18188: Option&lt;Rc&lt;RefCell&lt;GD18188GDNode&gt;&gt;&gt;,
    pub NODE_18375: Option&lt;Rc&lt;RefCell&lt;GD18375GDNode&gt;&gt;&gt;,
    pub NODE_18397: Option&lt;Rc&lt;RefCell&lt;GD18397GDNode&gt;&gt;&gt;,
    pub NODE_18456: Option&lt;Rc&lt;RefCell&lt;GD18456GDNode&gt;&gt;&gt;,
    pub NODE_18935: Option&lt;Rc&lt;RefCell&lt;GD18935GDNode&gt;&gt;&gt;,
    pub NODE_18965: Option&lt;Rc&lt;RefCell&lt;GD18965GDNode&gt;&gt;&gt;,
    pub NODE_19029: Option&lt;Rc&lt;RefCell&lt;GD19029GDNode&gt;&gt;&gt;,
    pub NODE_19136: Option&lt;Rc&lt;RefCell&lt;GD19136GDNode&gt;&gt;&gt;,
    pub NODE_19166: Option&lt;Rc&lt;RefCell&lt;GD19166GDNode&gt;&gt;&gt;,
    pub NODE_19206: Option&lt;Rc&lt;RefCell&lt;GD19206GDNode&gt;&gt;&gt;,
    pub NODE_19236: Option&lt;Rc&lt;RefCell&lt;GD19236GDNode&gt;&gt;&gt;,
    pub NODE_19296: Option&lt;Rc&lt;RefCell&lt;GD19296GDNode&gt;&gt;&gt;,
    pub NODE_19356: Option&lt;Rc&lt;RefCell&lt;GD19356GDNode&gt;&gt;&gt;,
    pub NODE_19416: Option&lt;Rc&lt;RefCell&lt;GD19416GDNode&gt;&gt;&gt;,
    pub NODE_19476: Option&lt;Rc&lt;RefCell&lt;GD19476GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_19559: Option&lt;Rc&lt;RefCell&lt;GD19559GDNode&gt;&gt;&gt;,
    pub NODE_19676: Option&lt;Rc&lt;RefCell&lt;GD19676GDNode&gt;&gt;&gt;,
    pub NODE_19719: Option&lt;Rc&lt;RefCell&lt;GD19719GDNode&gt;&gt;&gt;,
    pub NODE_19786: Option&lt;Rc&lt;RefCell&lt;GD19786GDNode&gt;&gt;&gt;,
    pub NODE_19906: Option&lt;Rc&lt;RefCell&lt;GD19906GDNode&gt;&gt;&gt;,
    pub NODE_19925: Option&lt;Rc&lt;RefCell&lt;GD19925GDNode&gt;&gt;&gt;,
    pub NODE_19968: Option&lt;Rc&lt;RefCell&lt;GD19968GDNode&gt;&gt;&gt;,
    pub NODE_19987: Option&lt;Rc&lt;RefCell&lt;GD19987GDNode&gt;&gt;&gt;,
    pub NODE_20049: Option&lt;Rc&lt;RefCell&lt;GD20049GDNode&gt;&gt;&gt;,
    pub NODE_20258: Option&lt;Rc&lt;RefCell&lt;GD20258GDNode&gt;&gt;&gt;,
    pub NODE_20455: Option&lt;Rc&lt;RefCell&lt;GD20455GDNode&gt;&gt;&gt;,
    pub NODE_20497: Option&lt;Rc&lt;RefCell&lt;GD20497GDNode&gt;&gt;&gt;,
    pub NODE_20699: Option&lt;Rc&lt;RefCell&lt;GD20699GDNode&gt;&gt;&gt;,
    pub NODE_20805: Option&lt;Rc&lt;RefCell&lt;GD20805GDNode&gt;&gt;&gt;,
    pub NODE_20828: Option&lt;Rc&lt;RefCell&lt;GD20828GDNode&gt;&gt;&gt;,
    pub NODE_20877: Option&lt;Rc&lt;RefCell&lt;GD20877GDNode&gt;&gt;&gt;,
    pub NODE_21095: Option&lt;Rc&lt;RefCell&lt;GD21095GDNode&gt;&gt;&gt;,
    pub NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: Option&lt;Rc&lt;RefCell&lt;GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode&gt;&gt;&gt;,
    pub NODE_21267: Option&lt;Rc&lt;RefCell&lt;GD21267GDNode&gt;&gt;&gt;,
}

pub static mut GD0BuiltIn1GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0BuiltIn1GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0BuiltIn1GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0BuiltIn1GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD0BuiltIn1GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0BuiltIn1GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: None,
            NODE_17658: None,
            NODE_17688: None,
            NODE_17859: None,
            NODE_17956: None,
            NODE_17979: None,
            NODE_18127: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>            NODE_18188: None,
            NODE_18375: None,
            NODE_18397: None,
            NODE_18456: None,
            NODE_18935: None,
            NODE_18965: None,
            NODE_19029: None,
            NODE_19136: None,
            NODE_19166: None,
            NODE_19206: None,
            NODE_19236: None,
            NODE_19296: None,
            NODE_19356: None,
            NODE_19416: None,
            NODE_19476: None,
            NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: None,
            NODE_19559: None,
            NODE_19676: None,
            NODE_19719: None,
            NODE_19786: None,
            NODE_19906: None,
            NODE_19925: None,
            NODE_19968: None,
            NODE_19987: None,
            NODE_20049: None,
            NODE_20258: None,
            NODE_20455: None,
            NODE_20497: None,
            NODE_20699: None,
            NODE_20805: None,
            NODE_20828: None,
            NODE_20877: None,
            NODE_21095: None,
            NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: None,
            NODE_21267: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.imageResources = GD0SpecialAnimationImageResources::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17658 = GD17658GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17688 = GD17688GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17859 = GD17859GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17956 = GD17956GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_17979 = GD17979GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18127 = GD18127GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18188 = GD18188GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18375 = GD18375GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18397 = GD18397GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18456 = GD18456GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18935 = GD18935GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_18965 = GD18965GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19029 = GD19029GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19136 = GD19136GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19166 = GD19166GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19206 = GD19206GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19236 = GD19236GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19296 = GD19296GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19356 = GD19356GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19416 = GD19416GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19476 = GD19476GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19559 = GD19559GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19676 = GD19676GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19719 = GD19719GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19786 = GD19786GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19906 = GD19906GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19925 = GD19925GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19968 = GD19968GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_19987 = GD19987GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20049 = GD20049GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20258 = GD20258GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20455 = GD20455GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20497 = GD20497GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20699 = GD20699GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20805 = GD20805GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20828 = GD20828GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_20877 = GD20877GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21095 = GD21095GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_21267 = GD21267GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: None,
            NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: None,
            NODE_17658: None,
            NODE_17688: None,
            NODE_17859: None,
            NODE_17956: None,
            NODE_17979: None,
            NODE_18127: None,
            NODE_18188: None,
            NODE_18375: None,
            NODE_18397: None,
            NODE_18456: None,
            NODE_18935: None,
            NODE_18965: None,
            NODE_19029: None,
            NODE_19136: None,
            NODE_19166: None,
            NODE_19206: None,
            NODE_19236: None,
            NODE_19296: None,
            NODE_19356: None,
            NODE_19416: None,
            NODE_19476: None,
            NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: None,
            NODE_19559: None,
            NODE_19676: None,
            NODE_19719: None,
            NODE_19786: None,
            NODE_19906: None,
            NODE_19925: None,
            NODE_19968: None,
            NODE_19987: None,
            NODE_20049: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            NODE_20258: None,
            NODE_20455: None,
            NODE_20497: None,
            NODE_20699: None,
            NODE_20805: None,
            NODE_20828: None,
            NODE_20877: None,
            NODE_21095: None,
            NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: None,
            NODE_21267: None,
        }
    }
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>pub struct GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = String::from("Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).LeftGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut LeftGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                LeftGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(10) as usize] = LeftGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: String,
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = String::from("Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).FireGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut FireGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                FireGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(12) as usize] = FireGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = String::from("Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17658GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD17658GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17658);
        this.nullUtil = NullUtil::getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17658GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17658GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD17658GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17658GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17658GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17688GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17688: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD17688GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17688);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17688 = String::from("Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17688GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17688GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17688: String::new(),
        }
    }
}
impl std::ops::Deref for GD17688GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17688GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17688GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17859GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17859: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD17859GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17859);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17859 = String::from("Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).BackgroundGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut BackgroundGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                BackgroundGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(8) as usize] = BackgroundGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17864.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17885.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17859GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17859GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17859: String::new(),
        }
    }
}
impl std::ops::Deref for GD17859GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17859GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17859GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17956GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17956: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD17956GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17956);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_17956 = String::from("Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17961.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17979.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17961.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17979.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17961.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17979.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17961.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17979.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17961.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17979.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17956GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17956GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_17956: String::new(),
        }
    }
}
impl std::ops::Deref for GD17956GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17956GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17956GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD17979GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdStrings: Option&lt;Rc&lt;RefCell&lt;GDStrings&gt;&gt;&gt;,
    pub EVENT_AS_STRING_17979: String,
    pub iterationTotal: i64,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD17979GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(17979);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdStrings = GDStrings::getInstance();
        this.EVENT_AS_STRING_17979 = String::from("Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            self.iterationTotal = 0_i64;
            while jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17981.clone(); java_field })) as usize]).process() {
                self.iterationTotal += 1;
                if self.iterationTotal % 10000_i64 == 0_i64 {
                    jcall!(self.logUtil).putF(format!("{}{}", format!("{}{}", self.EVENT_AS_STRING_17979, ({ let java_field = jcall!(self.gdStrings).LONG_RUNNING_WHILE_LOOP.clone(); java_field })), { match (self.iterationTotal).clone() { Some(java_reference) =&gt; java_reference.borrow_mut().toString(), None =&gt; String::from("null") } }), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                }
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18027.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18067.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18107.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            self.iterationTotal = 0_i64;
            while jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17981.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                self.iterationTotal += 1;
                if self.iterationTotal % 10000_i64 == 0_i64 {
                    jcall!(self.logUtil).putF(format!("{}{}", format!("{}{}", self.EVENT_AS_STRING_17979, ({ let java_field = jcall!(self.gdStrings).LONG_RUNNING_WHILE_LOOP.clone(); java_field })), { match (self.iterationTotal).clone() { Some(java_reference) =&gt; java_reference.borrow_mut().toString(), None =&gt; String::from("null") } }), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>                }
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18027.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18067.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18107.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            self.iterationTotal = 0_i64;
            while jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17981.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                self.iterationTotal += 1;
                if self.iterationTotal % 10000_i64 == 0_i64 {
                    jcall!(self.logUtil).putF(format!("{}{}", format!("{}{}", self.EVENT_AS_STRING_17979, ({ let java_field = jcall!(self.gdStrings).LONG_RUNNING_WHILE_LOOP.clone(); java_field })), { match (self.iterationTotal).clone() { Some(java_reference) =&gt; java_reference.borrow_mut().toString(), None =&gt; String::from("null") } }), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                }
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18027.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18067.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18107.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            self.iterationTotal = 0_i64;
            while jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_17981.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                self.iterationTotal += 1;
                if self.iterationTotal % 10000_i64 == 0_i64 {
                    jcall!(self.logUtil).putF(format!("{}{}", format!("{}{}", self.EVENT_AS_STRING_17979, ({ let java_field = jcall!(self.gdStrings).LONG_RUNNING_WHILE_LOOP.clone(); java_field })), { match (self.iterationTotal).clone() { Some(java_reference) =&gt; java_reference.borrow_mut().toString(), None =&gt; String::from("null") } }), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
                }
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18027.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18067.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18107.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18045.clone(); java_field })) as usize]).processEnd();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18085.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD17979GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD17979GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdStrings: None,
            EVENT_AS_STRING_17979: String::new(),
            iterationTotal: 0_i64,
        }
    }
}
impl std::ops::Deref for GD17979GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD17979GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD17979GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18127GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18127: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18127GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18127);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18127 = String::from("Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18132.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18150.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18168.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18132.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18150.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18168.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18132.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18150.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18168.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18132.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18150.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18168.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18132.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18150.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18168.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18127GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18127GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18127: String::new(),
        }
    }
}
impl std::ops::Deref for GD18127GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18127GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18127GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18188GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18188: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18188GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18188);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18188 = String::from("Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18188GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18188GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18188: String::new(),
        }
    }
}
impl std::ops::Deref for GD18188GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18188GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18188GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18375GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18375: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18375GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18375);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18375 = String::from("Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18380.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18397.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18551.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18711.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18890.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18965.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19166.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18380.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18397.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18551.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18711.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18890.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18965.clone(); java_field })) as usize]).processIndex(index3.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19166.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18380.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18397.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18551.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18711.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18890.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18965.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19166.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18380.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18397.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18551.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18711.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18890.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18965.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19166.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18380.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18397.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18551.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18711.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18890.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18965.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19166.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18375GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18375GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18375: String::new(),
        }
    }
}
impl std::ops::Deref for GD18375GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18375GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18375GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18397GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18397: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18397GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18397);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18397 = String::from("Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).Invader1GDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut Invader1GDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                Invader1GDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(4) as usize] = Invader1GDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18402.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18420.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18438.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18456.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18397GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18397GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18397: String::new(),
        }
    }
}
impl std::ops::Deref for GD18397GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18397GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18397GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18456GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18456: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18456GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18456);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18456 = String::from("Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18461.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18461.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18461.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18461.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18461.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18456GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18456GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18456: String::new(),
        }
    }
}
impl std::ops::Deref for GD18456GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18456GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18456GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18935GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18935GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(18935);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18935GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18935GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD18935GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18935GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18935GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD18965GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_18965: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD18965GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>        this.base.init_struct(18965);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_18965 = String::from("Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut size3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for index3 in (0..size3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) };
                self.processList(gdGameLayerList.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut size3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field }))) };
            for index3 in (0..size3) {
                let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = { let erased = ({ let java_arguments = (index3.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(self.globals).EnemyGDGameLayerListOfList.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::BasicArrayList::BasicArrayList&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;) }) };
                self.processList(gdGameLayerList.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut EnemyGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                EnemyGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(0) as usize] = EnemyGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_18970.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19072.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD18965GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD18965GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_18965: String::new(),
        }
    }
}
impl std::ops::Deref for GD18965GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD18965GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD18965GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19029GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>    pub EVENT_AS_STRING_19029: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19029GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19029);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19029 = String::from("Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19034.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19052.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19034.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19052.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19034.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19052.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19034.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19052.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19034.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19052.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19029GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19029GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19029: String::new(),
        }
    }
}
impl std::ops::Deref for GD19029GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19029GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19029GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19136GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19136GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19136);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
</xsl:text>
</xsl:template>

<xsl:template name="fragment54">
<xsl:text>            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19136GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19136GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD19136GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19136GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19136GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19166GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19166: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19166GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19166);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19166 = String::from("Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19171.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19190.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19171.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19190.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19171.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19190.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19171.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19190.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19171.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19190.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19166GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19166GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19166: String::new(),
        }
    }
}
impl std::ops::Deref for GD19166GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19166GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19166GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment55">
<xsl:text>    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19206GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19206GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19206);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19206GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19206GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD19206GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19206GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19206GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19236GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19236: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19236GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19236);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19236 = String::from("Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19241.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19259.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19277.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19241.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19259.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19277.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19241.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19259.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19277.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19241.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19259.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19277.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment56">
<xsl:text>        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19241.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19259.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19277.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19236GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19236GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19236: String::new(),
        }
    }
}
impl std::ops::Deref for GD19236GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19236GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19236GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19296GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19296: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19296GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19296);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19296 = String::from("Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19301.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19319.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19337.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19301.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19319.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19337.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19301.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19319.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19337.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19301.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19319.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19337.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19301.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19319.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19337.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
</xsl:text>
</xsl:template>

<xsl:template name="fragment57">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19296GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19296GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19296: String::new(),
        }
    }
}
impl std::ops::Deref for GD19296GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19296GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19296GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19356GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19356: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19356GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19356);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19356 = String::from("Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19361.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19379.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19397.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19361.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19379.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19397.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19361.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19379.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19397.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19361.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19379.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19397.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19361.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19379.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19397.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19356GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19356GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment58">
<xsl:text>        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19356: String::new(),
        }
    }
}
impl std::ops::Deref for GD19356GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19356GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19356GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19416GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19416: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19416GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19416);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19416 = String::from("Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19421.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19439.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19457.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19421.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19439.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19457.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19421.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19439.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19457.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19421.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19439.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19457.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19421.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19439.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19457.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19416GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19416GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19416: String::new(),
        }
    }
}
impl std::ops::Deref for GD19416GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19416GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19416GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment59">
<xsl:text>    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19476GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19476: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19476GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19476);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19476 = String::from("Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19481.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19499.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19517.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19481.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19499.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19517.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19481.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19499.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19517.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19481.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19499.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19517.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19481.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19499.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19517.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19476GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19476GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19476: String::new(),
        }
    }
}
impl std::ops::Deref for GD19476GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19476GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19476GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
    pub base: GDNode,
</xsl:text>
</xsl:template>

<xsl:template name="fragment60">
<xsl:text>    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = String::from("Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19559GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19559: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19559GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19559);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19559 = String::from("Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19564.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment61">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19564.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19564.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19578.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19592.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19606.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19620.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19634.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19652.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19719.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19786.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19559GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19559GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19559: String::new(),
        }
    }
}
impl std::ops::Deref for GD19559GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19559GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19559GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19676GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19676: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19676GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19676);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19676 = String::from("Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
</xsl:text>
</xsl:template>

<xsl:template name="fragment62">
<xsl:text>            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19681.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19699.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19681.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19699.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19681.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19699.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19681.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19699.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19681.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19699.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19676GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19676GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19676: String::new(),
        }
    }
}
impl std::ops::Deref for GD19676GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19676GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19676GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19719GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19719: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19719GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19719);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19719 = String::from("Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19724.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19724.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment63">
<xsl:text>            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19724.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19743.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19719GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19719GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19719: String::new(),
        }
    }
}
impl std::ops::Deref for GD19719GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19719GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19719GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19786GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19786: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19786GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19786);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19786 = String::from("Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19791.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19791.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19791.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19810.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19786GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19786GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19786: String::new(),
        }
    }
}
impl std::ops::Deref for GD19786GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment64">
<xsl:text>    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19786GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19786GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19906GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19906: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19906GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19906);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19906 = String::from("Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19925.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19906GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19906GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19906: String::new(),
        }
    }
}
impl std::ops::Deref for GD19906GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19906GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19906GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19925GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19925: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19925GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment65">
<xsl:text>        this.base.init_struct(19925);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19925 = String::from("Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19930.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19948.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19930.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19948.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19930.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19948.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19930.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19948.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19930.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19948.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19925GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19925GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19925: String::new(),
        }
    }
}
impl std::ops::Deref for GD19925GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19925GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19925GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19968GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19968: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19968GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19968);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19968 = String::from("Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment66">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19987.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19968GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19968GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19968: String::new(),
        }
    }
}
impl std::ops::Deref for GD19968GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19968GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19968GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD19987GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_19987: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD19987GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(19987);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_19987 = String::from("Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19992.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20010.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19992.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20010.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19992.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20010.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19992.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20010.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19992.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20010.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
</xsl:text>
</xsl:template>

<xsl:template name="fragment67">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD19987GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD19987GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_19987: String::new(),
        }
    }
}
impl std::ops::Deref for GD19987GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD19987GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD19987GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20049GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20049: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20049GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20049);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20049 = String::from("Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20054.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20094.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20054.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20094.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20054.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processCreate();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20094.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20054.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20094.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processEnd();
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20054.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20094.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20072.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20049GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment68">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20049GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20049: String::new(),
        }
    }
}
impl std::ops::Deref for GD20049GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20049GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20049GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20258GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20258: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20258GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20258);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20258 = String::from("Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20263.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20282.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20296.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20328.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20263.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20282.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20296.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20328.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20263.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20282.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20296.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20328.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20263.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20282.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20296.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20328.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20263.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20282.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20296.clone(); java_field })) as usize]).processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment69">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20328.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20258GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20258GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20258: String::new(),
        }
    }
}
impl std::ops::Deref for GD20258GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20258GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20258GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20455GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20455: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20455GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20455);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20455 = String::from("Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20460.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20478.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20460.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20478.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20460.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20478.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20460.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20478.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20460.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20478.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20455GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20455GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment70">
<xsl:text>        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20455: String::new(),
        }
    }
}
impl std::ops::Deref for GD20455GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20455GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20455GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20497GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20497: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20497GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20497);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20497 = String::from("Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20497GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20497GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20497: String::new(),
        }
    }
}
impl std::ops::Deref for GD20497GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20497GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20497GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20699GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20699: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20699GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20699);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20699 = String::from("Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment71">
<xsl:text>            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20699GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20699GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20699: String::new(),
        }
    }
}
impl std::ops::Deref for GD20699GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20699GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20699GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20805GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20805: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20805GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20805);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20805 = String::from("Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return self.process();
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            let mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = ({ let java_field = jcall!(self.globals).UFOGDGameLayerList.clone(); java_field }).clone();
            self.processList(gdGameLayerList.clone());
            return true;
        }
        

        // throws Exception
        pub fn processList(&amp;mut self, mut gdGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;) {
            let mut UFOGDGameLayer: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt; = None;
            let mut index: i32 = 0;
            while index &lt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                let mut initialSize: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) };
                UFOGDGameLayer = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gdGameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;) }) }).clone(); java_value };
                jcall!(self.gameGlobals).tempGameLayerArray[(15) as usize] = UFOGDGameLayer.clone();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20810.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment72">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20828.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                if initialSize &gt; { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(gdGameLayerList)) } {
                    index -= 1;
                }
                index += 1;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20805GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20805GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20805: String::new(),
        }
    }
}
impl std::ops::Deref for GD20805GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20805GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20805GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20828GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20828: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20828GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20828);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20828 = String::from("Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20833.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20847.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20833.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20847.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20833.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20847.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20833.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20847.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20833.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20847.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20828GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20828GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment73">
<xsl:text>    pub fn default_struct() -&gt; Self {
        Self {
            base: GDNode::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20828: String::new(),
        }
    }
}
impl std::ops::Deref for GD20828GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20828GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20828GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD20877GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_20877: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD20877GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(20877);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_20877 = String::from("Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20882.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20901.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20915.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20929.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20947.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20965.clone(); java_field })) as usize]).processGD(({ let java_field = jcall!(self.gameGlobals).tempGameLayerArray.clone(); java_field }).clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20882.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20901.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20915.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20929.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20947.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20965.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20882.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20901.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20915.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20929.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20947.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20965.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20882.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20901.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20915.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20929.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20947.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20965.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20882.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20901.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20915.clone(); java_field })) as usize]).processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment74">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20929.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20947.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20965.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD20877GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD20877GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_20877: String::new(),
        }
    }
}
impl std::ops::Deref for GD20877GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD20877GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD20877GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21095GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21095: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD21095GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21095);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21095 = String::from("Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21100.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21100.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21100.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21100.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21100.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21095GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21095GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21095: String::new(),
        }
    }
}
impl std::ops::Deref for GD21095GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21095GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21095GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment75">
<xsl:text>    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = String::from("Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            return true;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: String::new(),
        }
    }
}
impl std::ops::Deref for GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD21267GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_21267: String,
    pub jouter: *mut GD0BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD21267GDNode {
        

        pub fn new_struct(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(21267);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_21267 = String::from("Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD0BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
</xsl:text>
</xsl:template>

<xsl:template name="fragment76">
<xsl:text>            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21272.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21290.clone(); java_field })) as usize]).process();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21272.clone(); java_field })) as usize]).processIndex(index3.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21290.clone(); java_field })) as usize]).processIndex(index3.clone());
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21272.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21290.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21272.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21290.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21272.clone(); java_field })) as usize]).processReleased();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_21290.clone(); java_field })) as usize]).processReleased();
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD21267GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD21267GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_21267: String::new(),
        }
    }
}
impl std::ops::Deref for GD21267GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD21267GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD21267GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment77">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDStrings::GDStrings;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//selectedNodeIdSet=4
pub struct GD1BuiltIn0GDNodes {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub NODE_22250: Option&lt;Rc&lt;RefCell&lt;GD22250GDNode&gt;&gt;&gt;,
    pub NODE_22424: Option&lt;Rc&lt;RefCell&lt;GD22424GDNode&gt;&gt;&gt;,
}

pub static mut GD1BuiltIn0GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1BuiltIn0GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1BuiltIn0GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1BuiltIn0GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1BuiltIn0GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1BuiltIn0GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_22250: None,
            NODE_22424: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.imageResources = GD1SpecialAnimationImageResources::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).NODE_22250 = GD22250GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_22424 = GD22424GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_22250: None,
            NODE_22424: None,
        }
    }
}

//BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD22250GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_22250: String,
    pub jouter: *mut GD1BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD22250GDNode {
        

        pub fn new_struct(jouter: *mut GD1BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22250);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_22250 = String::from("Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22255.clone(); java_field })) as usize]).process() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22266.clone(); java_field })) as usize]).process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment78">
<xsl:text>                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22284.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22302.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22320.clone(); java_field })) as usize]).process();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22338.clone(); java_field })) as usize]).process();
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22255.clone(); java_field })) as usize]).processIndex(index3.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22266.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22284.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22302.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22320.clone(); java_field })) as usize]).processIndex(index3.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22338.clone(); java_field })) as usize]).processIndex(index3.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22255.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22266.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22284.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22302.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22320.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22338.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22255.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22266.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22284.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22302.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22320.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22338.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22255.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22266.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22284.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22302.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22320.clone(); java_field })) as usize]).processReleased();
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22338.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD22250GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD22250GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_22250: String::new(),
        }
    }
}
impl std::ops::Deref for GD22250GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD22250GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD22250GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


//BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD22424GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_22424: String,
    pub jouter: *mut GD1BuiltIn0GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;,
}


impl GD22424GDNode {
        

        pub fn new_struct(jouter: *mut GD1BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
</xsl:text>
</xsl:template>

<xsl:template name="fragment79">
<xsl:text>        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22424);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_22424 = String::from("Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1BuiltIn0GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn0GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22440.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD22424GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD22424GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_22424: String::new(),
        }
    }
}
impl std::ops::Deref for GD22424GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD22424GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD22424GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment80">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDStrings::GDStrings;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//selectedNodeIdSet=7
pub struct GD1BuiltIn1GDNodes {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;,
    pub NODE_22357: Option&lt;Rc&lt;RefCell&lt;GD22357GDNode&gt;&gt;&gt;,
    pub NODE_22387: Option&lt;Rc&lt;RefCell&lt;GD22387GDNode&gt;&gt;&gt;,
}

pub static mut GD1BuiltIn1GDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1BuiltIn1GDNodes {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1BuiltIn1GDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1BuiltIn1GDNodes_instance = crate::java::lang::JavaSelf::java_box_reference(GD1BuiltIn1GDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1BuiltIn1GDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_22357: None,
            NODE_22387: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.imageResources = GD1SpecialAnimationImageResources::getInstance();
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).NODE_22357 = GD22357GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        jcall!(this).NODE_22387 = GD22387GDNode::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone());
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            nullUtil: None,
            arrayUtil: None,
            smallIntegerSingletonFactory: None,
            gameTickDisplayInfoSingleton: None,
            gameGlobalsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            gdObjectsFactory: None,
            globals: None,
            imageResources: None,
            NODE_22357: None,
            NODE_22387: None,
        }
    }
}

//BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD22357GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD22357GDNode {
        

        pub fn new_struct(jouter: *mut GD1BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22357);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD22357GDNode GDNode ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment81">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD22357GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
        }
    }
}
impl std::ops::Deref for GD22357GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD22357GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD22357GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
}


//BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
pub struct GD22387GDNode {
    pub base: GDNode,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub EVENT_AS_STRING_22387: String,
    pub jouter: *mut GD1BuiltIn1GDNodes,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;,
}


impl GD22387GDNode {
        

        pub fn new_struct(jouter: *mut GD1BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct();
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(22387);
        this.nullUtil = NullUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.EVENT_AS_STRING_22387 = String::from("Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
            // super(...) is in the struct literal above
        }

        pub fn new(jouter: *mut GD1BuiltIn1GDNodes, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1BuiltIn1GDNodes&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
            this
        }
        

        // throws Exception
        pub fn process(&amp;mut self) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool {
            self.base.processStats();
            return true;
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (motionGestureEvent.clone(),); self.base.processMotionStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22392.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool {
            { let java_arguments = (gameLayerArray.clone(),); self.base.processGDStats(java_arguments.0) };
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22392.clone(); java_field })) as usize]).processGD(gameLayerArray.clone()) {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).processGD(gameLayerArray.clone());
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            self.base.processReleasedStats();
            if jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22392.clone(); java_field })) as usize]).processReleased() {
                jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22406.clone(); java_field })) as usize]).processReleased();
                return true;
            }
            return false;
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD22387GDNode GDNode ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD22387GDNode GDNode ");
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
            nullUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            EVENT_AS_STRING_22387: String::new(),
        }
    }
}
impl std::ops::Deref for GD22387GDNode {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD22387GDNode {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GD22387GDNode {
    fn as_GDNode(&amp;self) -&gt; &amp;crate::org::allbinary::game::layout::GDNode::GDNode { &amp;self.base }
    fn as_GDNode_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layout::GDNode::GDNode { &amp;mut self.base }
    fn process(&amp;mut self) -&gt; bool { Self::process(self) }
    fn processReleased(&amp;mut self) -&gt; bool { Self::processReleased(self) }
    fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool { Self::processMotion(self, motionGestureEvent, lastMotionGestureInput) }
    fn processIndex(&amp;mut self, mut index3: i32) -&gt; bool { Self::processIndex(self, index3) }
    fn processGD(&amp;mut self, mut gameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;) -&gt; bool { Self::processGD(self, gameLayerArray) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
