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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Canvas::Canvas;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
// use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::text::TextInterface::TextInterface;
use crate::org::allbinary::direction::Direction::Direction;
use crate::org::allbinary::direction::DirectionFactory::DirectionFactory;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::InputFeatureFactory::InputFeatureFactory;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::identification::GroupCommonFactory::GroupCommonFactory;
use crate::org::allbinary::game::layer::form::GDSliderAnimationBehavior::GDSliderAnimationBehavior;
use crate::org::allbinary::game::layer::form::GDTextInputAnimationBehavior::GDTextInputAnimationBehavior;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::GameInputProcessorUtil::GameInputProcessorUtil;
use crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInput;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::input::event::GameKeyEventHandler::GameKeyEventHandler;
use crate::org::allbinary::game::layer::special::Special1GameInputProcessor::Special1GameInputProcessor;
use crate::org::allbinary::game::layer::special::Special2GameInputProcessor::Special2GameInputProcessor;
use crate::org::allbinary::game::layer::special::SpecialFireGameInputProcessor::SpecialFireGameInputProcessor;
use crate::org::allbinary::game::layer::special::SpecialLeftGameInputProcessor::SpecialLeftGameInputProcessor;
use crate::org::allbinary::game::layer::special::SpecialRightGameInputProcessor::SpecialRightGameInputProcessor;
use crate::org::allbinary::game::layer::special::SpecialUpGameInputProcessor::SpecialUpGameInputProcessor;
use crate::org::allbinary::game::layer::special::TempMapMovementBehavior::TempMapMovementBehavior;
use crate::org::allbinary::game::layer::special::TempMovementBehaviorFactory::TempMovementBehaviorFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo;
use crate::org::allbinary::game::physics::acceleration::BasicAccelerationProperties::BasicAccelerationProperties;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::StaticTileLayerIntoPositionViewPosition;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil::BasicGeographicMapUtil;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellType;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapEventHandler::GeographicMapEventHandler;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::view::ViewPosition::ViewPosition;
use crate::org::allbinary::view::ViewPositionBase::ViewPositionBase;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;
use super::TopViewCharacterInterface::TopViewCharacterInterface;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCustomGameLayer {
    pub base: GDGameLayer,
    pub basicGeographicMapUtil: Option&lt;Rc&lt;RefCell&lt;BasicGeographicMapUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub groupCommonFactory: Option&lt;Rc&lt;RefCell&lt;GroupCommonFactory&gt;&gt;&gt;,
    pub scale: f32,
}

// impl TopViewCharacterInterface for GDCustomGameLayer with the methods of the trait

impl GDCustomGameLayer {
    

    pub fn new_struct(mut layoutIndex: i32, mut primitiveDrawing: Option&lt;Rc&lt;RefCell&lt;Animation&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut remoteInfo: Option&lt;Rc&lt;RefCell&lt;RemoteInfo&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut animationBehavior: Option&lt;Rc&lt;RefCell&lt;GDAnimationBehaviorBase&gt;&gt;&gt;, mut resetAnimationBehavior: bool) -&gt; Self {
        let mut this = Self {
            base: GDGameLayer::new_struct16(primitiveDrawing.clone(), gameLayerList.clone(), gameLayerDestroyedList.clone(), behaviorList.clone(), VelocityProperties::new(9600, 9600), remoteInfo.clone(), groupInterface.clone(), gdName.clone(), animationInterfaceFactoryInterfaceArray.clone(), proceduralAnimationInterfaceFactoryInterfaceArray.clone(), layerInfo.clone(), rectangleArrayOfArrays.clone(), ViewPosition::getInstanceD(), gdObject.clone(), animationBehavior.clone(), resetAnimationBehavior.clone()),
            basicGeographicMapUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            groupCommonFactory: None,
            scale: 0.0_f32,
        };
        this.basicGeographicMapUtil = BasicGeographicMapUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.groupCommonFactory = GroupCommonFactory::getInstance();
        // super(...) is in the struct literal above
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        let mut openGLFeatureFactory: Option&lt;Rc&lt;RefCell&lt;OpenGLFeatureFactory&gt;&gt;&gt; = OpenGLFeatureFactory::getInstance();
        let mut isThreed: bool = false;
        if jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone()) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone()) {
            isThreed = true;
        }
        if layoutIndex == 0 {
            this.handleLayout0();
            this.scale = { let java_value = (jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone())).clone(); java_value };
        }
        if layoutIndex == 1 {
            this.handleLayout1();
            this.scale = { let java_value = (jcall!(GDConfig::getInstance()).getScaleThreed(({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone())).clone(); java_value };
        }
        this
    }

    pub fn new(mut layoutIndex: i32, mut primitiveDrawing: Option&lt;Rc&lt;RefCell&lt;Animation&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut remoteInfo: Option&lt;Rc&lt;RefCell&lt;RemoteInfo&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut animationBehavior: Option&lt;Rc&lt;RefCell&lt;GDAnimationBehaviorBase&gt;&gt;&gt;, mut resetAnimationBehavior: bool) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        Some(Rc::new(RefCell::new(Self::new_struct(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior))))
    }
    

    pub fn onMeasure(&amp;mut self) {
        let mut textInterface: Option&lt;Rc&lt;RefCell&lt;dyn TextInterface&gt;&gt;&gt; = ((self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone() /* as TextInterface */);
        jcall!(self.gdObject).width = (((jcall!(textInterface).getWidth() / self.scale)) as i32);
        jcall!(self.gdObject).height = jcall!(textInterface).getFontHeight();
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(),); self.setWidth(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(),); self.setHeight(java_arguments.0) };
    }
    

    pub fn upp(&amp;mut self) {
    }
    

    pub fn leftp(&amp;mut self) {
    }
    

    pub fn rightp(&amp;mut self) {
    }
    

    // throws Exception
    pub fn reset(&amp;mut self) {
    }
    

    pub fn terrainMove(&amp;mut self, mut geographicMapInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicGeographicMap&gt;&gt;&gt;&gt;, mut geographicMapCellTypeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GeographicMapCellType&gt;&gt;&gt;&gt;, mut dx: i32, mut dy: i32) {
    }
    

    // throws Exception
    pub fn terrainEvent(&amp;mut self, mut dx: i32, mut dy: i32, mut geographicMapInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicGeographicMap&gt;&gt;&gt;&gt;, mut geographicMapCellTypeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;GeographicMapCellType&gt;&gt;&gt;&gt;, mut geographicMapCellPosition: Option&lt;Rc&lt;RefCell&lt;GeographicMapCellPosition&gt;&gt;&gt;) {
    }
    

    pub fn setValue(&amp;mut self, mut value: i32) {
        jcall!(((jcall!(self.getDimensionalBehavior()).getAnimationBehavior()).clone() /* as GDSliderAnimationBehavior */)).setValue(value.clone());
    }
    

    pub fn Value(&amp;mut self) -&gt; i32 {
        return jcall!(((jcall!(self.getDimensionalBehavior()).getAnimationBehavior()).clone() /* as GDSliderAnimationBehavior */)).Value();
    }
    

    pub fn handleLayout0(&amp;mut self) {
    }
    

    pub fn handleLayout1(&amp;mut self) {
    }
}
impl std::ops::Deref for GDCustomGameLayer {
    type Target = GDGameLayer;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDCustomGameLayer {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
