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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::input::GameInputProcessorUtil::GameInputProcessorUtil;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventHandler::DisplayChangeEventHandler;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDInitialVariables::GDInitialVariables;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::org::allbinary::thread::NullRunnable::NullRunnable;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use super::GD0GDObjectsFactory::GD0GDObjectsFactory;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationTouchImageResources::GD0SpecialAnimationTouchImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;
use super::GDGlobalSpecialAnimationImageResources::GDGlobalSpecialAnimationImageResources;
use super::GDGlobalsGDResources::GDGlobalsGDResources;
use super::GD0SpecialAnimationExternalEventGDNodes::GD0SpecialAnimationExternalEventGDNodes;
use super::GD0SpecialAnimationExternalLayoutGDNodes::GD0SpecialAnimationExternalLayoutGDNodes;
use super::GD0SpecialAnimationExternalActionGDNodes::GD0SpecialAnimationExternalActionGDNodes;
use super::GD0SpecialAnimationExternalConditionGDNodes::GD0SpecialAnimationExternalConditionGDNodes;
use super::GD0SpecialAnimationExternalOtherEventGDNodes::GD0SpecialAnimationExternalOtherEventGDNodes;
use super::GD0SpecialAnimationExternalObjectEventGDNodes::GD0SpecialAnimationExternalObjectEventGDNodes;
use super::GD0SpecialAnimationActionGDNodes::GD0SpecialAnimationActionGDNodes;
use super::GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes;
use super::GD0SpecialAnimationOtherEventGDNodes::GD0SpecialAnimationOtherEventGDNodes;
use super::GD0SpecialAnimationObjectEventGDNodes::GD0SpecialAnimationObjectEventGDNodes;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutBuilder name=Phase1
pub struct GD0SpecialAnimationBuilder {
    pub base: SpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdGlobalsObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl GD0SpecialAnimationBuilder {
    

    pub fn createSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD0SpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD0SpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationTouchImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD0SpecialAnimationTouchImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD0SpecialAnimationTouchImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD0SpecialAnimationGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createGlobalSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GDGlobalSpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GDGlobalSpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createGlobalsSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GDGlobalsGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            nullUtil: None,
            arrayUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            objectStrings: None,
            gdNodeStatsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdGlobalsObjectsFactory: None,
            gdObjectsFactory: None,
        };
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.objectStrings = GDObjectStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory::getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory::getInstance();
        // super(...) is in the struct literal above
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        { let java_receiver = this.logUtil.clone(); let java_arguments = (jcall!(StringMaker::new()).append(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone()).append(String::from(":GD0SpecialAnimationBuilder scale: ")).appendfloat(scale.clone()).toString(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            jcall!(jcall!(this).globals).eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            jcall!(jcall!(this).globals).lastPointGDNode = GD0SpecialAnimationBuilderAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            jcall!(jcall!(this).globals).mouseButtonGDNode_19564 = GD0SpecialAnimationBuilderAnonymous1::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            let mut externalEventNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalEventGDNodes&gt;&gt;&gt; = None;
            let mut externalLayoutNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt; = None;
            let mut externalActionNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalActionGDNodes&gt;&gt;&gt; = None;
            let mut externalConditionNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalConditionGDNodes&gt;&gt;&gt; = None;
            let mut externalOtherEventNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalOtherEventGDNodes&gt;&gt;&gt; = None;
            let mut externalObjectEventNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalObjectEventGDNodes&gt;&gt;&gt; = None;
            let mut actionNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationActionGDNodes&gt;&gt;&gt; = None;
            let mut conditionNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationConditionGDNodes&gt;&gt;&gt; = None;
            let mut otherEventNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationOtherEventGDNodes&gt;&gt;&gt; = None;
            let mut objectEventNodes: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationObjectEventGDNodes&gt;&gt;&gt; = None;
            let mut nodeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(jcall!(this).gameGlobals).nodeArray.clone(); java_field }).clone();
            let mut size: i32 = (nodeArray.len() as i32).clone();
            let mut globalImageResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; = jcall!(this).createGlobalSpecialAnimationImageResources();
            let mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationImageResources();
            let mut touchImageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationTouchImageResources();
            let mut globalResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDResources&gt;&gt;&gt; = jcall!(this).createGlobalsSpecialAnimationGDResources();
            let mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationGDResources();
            externalEventNodes = { let java_value = (GD0SpecialAnimationExternalEventGDNodes::getInstance()).clone(); java_value };
            externalLayoutNodes = { let java_value = (GD0SpecialAnimationExternalLayoutGDNodes::getInstance()).clone(); java_value };
            externalActionNodes = { let java_value = (GD0SpecialAnimationExternalActionGDNodes::getInstance()).clone(); java_value };
            externalConditionNodes = { let java_value = (GD0SpecialAnimationExternalConditionGDNodes::getInstance()).clone(); java_value };
            externalOtherEventNodes = { let java_value = (GD0SpecialAnimationExternalOtherEventGDNodes::getInstance()).clone(); java_value };
            externalObjectEventNodes = { let java_value = (GD0SpecialAnimationExternalObjectEventGDNodes::getInstance()).clone(); java_value };
            actionNodes = { let java_value = (GD0SpecialAnimationActionGDNodes::getInstance()).clone(); java_value };
            conditionNodes = { let java_value = (GD0SpecialAnimationConditionGDNodes::getInstance()).clone(); java_value };
            otherEventNodes = { let java_value = (GD0SpecialAnimationOtherEventGDNodes::getInstance()).clone(); java_value };
            objectEventNodes = { let java_value = (GD0SpecialAnimationObjectEventGDNodes::getInstance()).clone(); java_value };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(GD0Game0CreateInstance::GD0Game0CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game1CreateInstance::GD0Game1CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game2CreateInstance::GD0Game2CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game3CreateInstance::GD0Game3CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game4CreateInstance::GD0Game4CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game5CreateInstance::GD0Game5CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game6CreateInstance::GD0Game6CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game7CreateInstance::GD0Game7CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD0Game8CreateInstance::GD0Game8CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(jcall!(this).logUtil).put(({ let java_field = jcall!(jcall!(this).commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        }
            jcall!(this).build();
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }
    

    pub fn build(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = 1.0_f32;
            let mut tempGameLayerUtil: Option&lt;Rc&lt;RefCell&lt;TempGameLayerUtil&gt;&gt;&gt; = TempGameLayerUtil::getInstance();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>.clone(); java_field })) as usize]).process();
            let mut nodeList19171: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut nodeList20149: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut nodeList20263: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut nodeList20359: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut nodeList20608: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            let mut nodeList20882: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19911.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19973.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_20035.clone(); java_field })) as usize]).process();
            if jcall!(self.globals).anyKeyProcessorArray[(0) as usize].is_none() {
                jcall!(self.globals).anyKeyProcessorArray[(0) as usize] = GameInputProcessor::getInstance();
            }
            GameInputProcessorUtil::init(({ let java_field = jcall!(self.globals).inputProcessorArray.clone(); java_field }).clone());
            GameInputProcessorUtil::init(({ let java_field = jcall!(self.globals).unmappedInputProcessorArray.clone(); java_field }).clone());
            jcall!(self.logUtil).putF(String::from("DepartScene - completed newCanvas is now false"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.gameGlobalsFactory).newCanvas = false;
            jcall!(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field })).initialized = true;
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
            }
        }
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
    }
}
impl std::ops::Deref for GD0SpecialAnimationBuilder {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationBuilder {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationBuilderAnonymous1 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl GD0SpecialAnimationBuilderAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(-19564),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            return jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19564.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            return jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_19564.clone(); java_field })) as usize]).processReleased();
        }
}
impl std::ops::Deref for GD0SpecialAnimationBuilderAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationBuilderAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD0SpecialAnimationBuilderAnonymous2 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl GD0SpecialAnimationBuilderAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(-14489),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            return true;
        }
}
impl std::ops::Deref for GD0SpecialAnimationBuilderAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationBuilderAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct MouseBaseMotionGestureEventListener {
    pub base: GDMotionGestureEventListener,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl MouseBaseMotionGestureEventListener {

    pub fn new_struct(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDMotionGestureEventListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameGlobalsFactory: None,
            globals: None,
        };
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD0SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn onMotionGestureEvent(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if !self.initialized {
                    return;
                }
                jcall!(self.gameGlobalsFactory).point = jcall!(motionGestureEvent).getCurrentPoint();
                jcall!(jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).inUseMotionEventListIndex.clone(); java_field })) as usize]).add(motionGestureEvent.clone());
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                let mut logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt; = LogUtil::getInstance();
                let mut commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt; = CommonStrings::getInstance();
                jcall!(logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
        }
        

        pub fn onScrolledMotionGestureEvent(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;) {
            jcall!(jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).inUseScrollingMotionEventListIndex.clone(); java_field })) as usize]).add(motionGestureEvent.clone());
        }
}
impl std::ops::Deref for MouseBaseMotionGestureEventListener {
    type Target = GDMotionGestureEventListener;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for MouseBaseMotionGestureEventListener {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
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
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::input::GameInputProcessorUtil::GameInputProcessorUtil;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventHandler::DisplayChangeEventHandler;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDInitialVariables::GDInitialVariables;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::layout::GDObjectStrings::GDObjectStrings;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::org::allbinary::thread::NullRunnable::NullRunnable;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory;
use super::GD1GDObjectsFactory::GD1GDObjectsFactory;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationTouchImageResources::GD1SpecialAnimationTouchImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;
use super::GDGlobalSpecialAnimationImageResources::GDGlobalSpecialAnimationImageResources;
use super::GDGlobalsGDResources::GDGlobalsGDResources;
use super::GD1SpecialAnimationExternalEventGDNodes::GD1SpecialAnimationExternalEventGDNodes;
use super::GD1SpecialAnimationExternalLayoutGDNodes::GD1SpecialAnimationExternalLayoutGDNodes;
use super::GD1SpecialAnimationExternalActionGDNodes::GD1SpecialAnimationExternalActionGDNodes;
use super::GD1SpecialAnimationExternalConditionGDNodes::GD1SpecialAnimationExternalConditionGDNodes;
use super::GD1SpecialAnimationExternalOtherEventGDNodes::GD1SpecialAnimationExternalOtherEventGDNodes;
use super::GD1SpecialAnimationExternalObjectEventGDNodes::GD1SpecialAnimationExternalObjectEventGDNodes;
use super::GD1SpecialAnimationActionGDNodes::GD1SpecialAnimationActionGDNodes;
use super::GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodes;
use super::GD1SpecialAnimationOtherEventGDNodes::GD1SpecialAnimationOtherEventGDNodes;
use super::GD1SpecialAnimationObjectEventGDNodes::GD1SpecialAnimationObjectEventGDNodes;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutBuilder name=Title
pub struct GD1SpecialAnimationBuilder {
    pub base: SpecialAnimation,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub objectStrings: Option&lt;Rc&lt;RefCell&lt;GDObjectStrings&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub gdGlobalsObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDObjectsFactory&gt;&gt;&gt;,
    pub gdObjectsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl GD1SpecialAnimationBuilder {
    

    pub fn createSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD1SpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD1SpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationTouchImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD1SpecialAnimationTouchImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD1SpecialAnimationTouchImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD1SpecialAnimationGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createGlobalSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GDGlobalSpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>
            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GDGlobalSpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createGlobalsSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GDGlobalsGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            nullUtil: None,
            arrayUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            gameGlobalsFactory: None,
            objectStrings: None,
            gdNodeStatsFactory: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            gdGlobalsObjectsFactory: None,
            gdObjectsFactory: None,
        };
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.objectStrings = GDObjectStrings::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory::getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory::getInstance();
        // super(...) is in the struct literal above
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        { let java_receiver = this.logUtil.clone(); let java_arguments = (jcall!(StringMaker::new()).append(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone()).append(String::from(":GD1SpecialAnimationBuilder scale: ")).appendfloat(scale.clone()).toString(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            jcall!(jcall!(this).globals).eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            jcall!(jcall!(this).globals).lastPointGDNode = GD1SpecialAnimationBuilderAnonymous2::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            jcall!(jcall!(this).globals).mouseButtonGDNode_22392 = GD1SpecialAnimationBuilderAnonymous1::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            let mut externalEventNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalEventGDNodes&gt;&gt;&gt; = None;
            let mut externalLayoutNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt; = None;
            let mut externalActionNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalActionGDNodes&gt;&gt;&gt; = None;
            let mut externalConditionNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalConditionGDNodes&gt;&gt;&gt; = None;
            let mut externalOtherEventNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalOtherEventGDNodes&gt;&gt;&gt; = None;
            let mut externalObjectEventNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalObjectEventGDNodes&gt;&gt;&gt; = None;
            let mut actionNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationActionGDNodes&gt;&gt;&gt; = None;
            let mut conditionNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationConditionGDNodes&gt;&gt;&gt; = None;
            let mut otherEventNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationOtherEventGDNodes&gt;&gt;&gt; = None;
            let mut objectEventNodes: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationObjectEventGDNodes&gt;&gt;&gt; = None;
            let mut nodeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt;&gt; = ({ let java_field = jcall!(jcall!(this).gameGlobals).nodeArray.clone(); java_field }).clone();
            let mut size: i32 = (nodeArray.len() as i32).clone();
            let mut globalImageResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationImageResources&gt;&gt;&gt; = jcall!(this).createGlobalSpecialAnimationImageResources();
            let mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationImageResources();
            let mut touchImageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationTouchImageResources();
            let mut globalResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalsGDResources&gt;&gt;&gt; = jcall!(this).createGlobalsSpecialAnimationGDResources();
            let mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; = jcall!(this).createSpecialAnimationGDResources();
            externalEventNodes = { let java_value = (GD1SpecialAnimationExternalEventGDNodes::getInstance()).clone(); java_value };
            externalLayoutNodes = { let java_value = (GD1SpecialAnimationExternalLayoutGDNodes::getInstance()).clone(); java_value };
            externalActionNodes = { let java_value = (GD1SpecialAnimationExternalActionGDNodes::getInstance()).clone(); java_value };
            externalConditionNodes = { let java_value = (GD1SpecialAnimationExternalConditionGDNodes::getInstance()).clone(); java_value };
            externalOtherEventNodes = { let java_value = (GD1SpecialAnimationExternalOtherEventGDNodes::getInstance()).clone(); java_value };
            externalObjectEventNodes = { let java_value = (GD1SpecialAnimationExternalObjectEventGDNodes::getInstance()).clone(); java_value };
            actionNodes = { let java_value = (GD1SpecialAnimationActionGDNodes::getInstance()).clone(); java_value };
            conditionNodes = { let java_value = (GD1SpecialAnimationConditionGDNodes::getInstance()).clone(); java_value };
            otherEventNodes = { let java_value = (GD1SpecialAnimationOtherEventGDNodes::getInstance()).clone(); java_value };
            objectEventNodes = { let java_value = (GD1SpecialAnimationObjectEventGDNodes::getInstance()).clone(); java_value };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(GD1Game0CreateInstance::GD1Game0CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD1Game1CreateInstance::GD1Game1CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD1Game2CreateInstance::GD1Game2CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD1Game3CreateInstance::GD1Game3CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(GD1Game4CreateInstance::GD1Game4CreateInstance::getInstance()).init(imageResources.clone(), resources.clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(jcall!(this).logUtil).put(({ let java_field = jcall!(jcall!(this).commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
            jcall!(this).build();
            jcall!(jcall!(this).logUtil).putF(({ let java_field = jcall!(jcall!(this).commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(jcall!(this).commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        this
    }
    

    pub fn build(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
            let mut scaleLayout: i32 = 1;
            let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
            let mut tempGameLayerUtil: Option&lt;Rc&lt;RefCell&lt;TempGameLayerUtil&gt;&gt;&gt; = TempGameLayerUtil::getInstance();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22250.clone(); java_field })) as usize]).process();
            jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22429.clone(); java_field })) as usize]).process();
            if jcall!(self.globals).anyKeyProcessorArray[(0) as usize].is_none() {
                jcall!(self.globals).anyKeyProcessorArray[(0) as usize] = GameInputProcessor::getInstance();
            }
            GameInputProcessorUtil::init(({ let java_field = jcall!(self.globals).inputProcessorArray.clone(); java_field }).clone());
            GameInputProcessorUtil::init(({ let java_field = jcall!(self.globals).unmappedInputProcessorArray.clone(); java_field }).clone());
            jcall!(self.logUtil).putF(String::from("DepartScene - completed newCanvas is now false"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            jcall!(self.gameGlobalsFactory).newCanvas = false;
            jcall!(({ let java_field = jcall!(self.globals).eventListenerInterfaceLastPoint.clone(); java_field })).initialized = true;
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
            }
        }
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
    }
}
impl std::ops::Deref for GD1SpecialAnimationBuilder {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationBuilder {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationBuilderAnonymous1 {
    pub base: GDNode,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl GD1SpecialAnimationBuilderAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(-22392),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdUtil: None,
            gameGlobals: None,
            };
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            return jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22392.clone(); java_field })) as usize]).processMotion(motionGestureEvent.clone(), lastMotionGestureInput.clone());
        }
        

        // throws Exception
        pub fn processReleased(&amp;mut self) -&gt; bool {
            return jcall!(jcall!(self.gameGlobals).nodeArray[(({ let java_field = jcall!(self.gameGlobals).NODE_22392.clone(); java_field })) as usize]).processReleased();
        }
}
impl std::ops::Deref for GD1SpecialAnimationBuilderAnonymous1 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationBuilderAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct GD1SpecialAnimationBuilderAnonymous2 {
    pub base: GDNode,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl GD1SpecialAnimationBuilderAnonymous2 {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: GDNode::new_struct1(-21310),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            touchMotionGestureFactory: None,
            gdUtil: None,
            gameGlobals: None,
            };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
        }
        

        // throws Exception
        pub fn processMotion(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;, mut lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;) -&gt; bool {
            return true;
        }
}
impl std::ops::Deref for GD1SpecialAnimationBuilderAnonymous2 {
    type Target = GDNode;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationBuilderAnonymous2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct MouseBaseMotionGestureEventListener {
    pub base: GDMotionGestureEventListener,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationBuilder,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;,
}


impl MouseBaseMotionGestureEventListener {

    pub fn new_struct(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDMotionGestureEventListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameGlobalsFactory: None,
            globals: None,
        };
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this
    }

    pub fn new(jouter: *mut GD1SpecialAnimationBuilder, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationBuilder&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn onMotionGestureEvent(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if !self.initialized {
                    return;
                }
                jcall!(self.gameGlobalsFactory).point = jcall!(motionGestureEvent).getCurrentPoint();
                jcall!(jcall!(self.globals).motionEventListOfList[(({ let java_field = jcall!(self.globals).inUseMotionEventListIndex.clone(); java_field })) as usize]).add(motionGestureEvent.clone());
            })) {
                Ok(_) =&gt; {}
                Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

                let mut logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt; = LogUtil::getInstance();
                let mut commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt; = CommonStrings::getInstance();
                jcall!(logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(), e.clone());
                }
            }
        }
        

        pub fn onScrolledMotionGestureEvent(&amp;mut self, mut motionGestureEvent: Option&lt;Rc&lt;RefCell&lt;MotionGestureEvent&gt;&gt;&gt;) {
            jcall!(jcall!(self.globals).scrollingMotionEventListOfList[(({ let java_field = jcall!(self.globals).inUseScrollingMotionEventListIndex.clone(); java_field })) as usize]).add(motionGestureEvent.clone());
        }
}
impl std::ops::Deref for MouseBaseMotionGestureEventListener {
    type Target = GDMotionGestureEventListener;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for MouseBaseMotionGestureEventListener {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
