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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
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
use crate::org::allbinary::game::behavior::topview::TopViewCharacterInterface::TopViewCharacterInterface;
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
impl crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface for GDCustomGameLayer {
    fn getGroupInterface(&amp;mut self) -&gt; Vec&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::identification::Group::Group&gt;&gt;&gt;&gt; { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getGroupInterface(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
}
impl crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface for GDCustomGameLayer {
    fn up(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::up(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn down(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::down(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn right(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::right(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn left(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::left(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn strafeLeft(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::strafeLeft(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn strafeRight(&amp;mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::strafeRight(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn fire(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::fire(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special1(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special1(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    fn special2(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special2(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special3(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special3(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special4(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special4(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special5(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;&gt;, p2: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special5(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
}
impl crate::org::allbinary::layer::LayerInterface::LayerInterface for GDCustomGameLayer {
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHalfHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHalfHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHalfWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHalfWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getXP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getXP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getYP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getYP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getX2(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getX2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getY2(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getY2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZ2(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZ2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn isVisible(&amp;mut self) -&gt; bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::isVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn moveDXYZ(&amp;mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::moveDXYZ(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1, p2, p3) }
    fn setVisible(&amp;mut self, p1: bool) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::setVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1) }
    fn implmentsTickableInterface(&amp;mut self) -&gt; bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsTickableInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn implmentsCollidableInterface(&amp;mut self) -&gt; bool { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::implmentsCollidableInterface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
    fn implmentsGameInputInterface(&amp;mut self) -&gt; bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsGameInputInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn implmentsArtificialIntelligenceCompositeInterface(&amp;mut self) -&gt; bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsArtificialIntelligenceCompositeInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getType(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getType(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
}
impl crate::org::allbinary::layer::NamedInterface::NamedInterface for GDCustomGameLayer {
    fn getName(&amp;mut self) -&gt; String { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getName(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
}
impl crate::org::allbinary::layer::PositionInterface::PositionInterface for GDCustomGameLayer {
    fn setPosition(&amp;mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::setPosition(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1, p2, p3) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDCustomGameLayer {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface for GDCustomGameLayer {
    fn isDestroyed(&amp;mut self) -&gt; bool { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::isDestroyed(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self)) }
}
impl crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface for GDCustomGameLayer {
    fn onChangeEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::view::event::ViewPositionEvent::ViewPositionEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onChangeEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDCustomGameLayer {
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::paint(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::paintThreed(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface for GDCustomGameLayer {
    fn damage(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::damage(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1, p2) }
    fn getDamage(&amp;mut self, p1: i32) -&gt; i32 { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::getDamage(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
}

impl GDCustomGameLayer {
    

    pub fn new_struct(mut layoutIndex: i32, mut primitiveDrawing: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut remoteInfo: Option&lt;Rc&lt;RefCell&lt;RemoteInfo&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut animationBehavior: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn&gt;&gt;&gt;, mut resetAnimationBehavior: bool) -&gt; Self {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let mut java_value = Self::default_struct();
        java_value.init_struct(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut layoutIndex: i32, mut primitiveDrawing: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut remoteInfo: Option&lt;Rc&lt;RefCell&lt;RemoteInfo&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut animationBehavior: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn&gt;&gt;&gt;, mut resetAnimationBehavior: bool) {
        let this: &amp;mut Self = self;
    this.base.init_struct(primitiveDrawing.clone(), gameLayerList.clone(), gameLayerDestroyedList.clone(), behaviorList.clone(), VelocityProperties::new(9600, 9600), remoteInfo.clone(), groupInterface.clone(), gdName.clone(), animationInterfaceFactoryInterfaceArray.clone(), proceduralAnimationInterfaceFactoryInterfaceArray.clone(), layerInfo.clone(), rectangleArrayOfArrays.clone(), { let java_argument = ViewPosition::getInstanceD(); java_argument }, gdObject.clone(), animationBehavior.clone(), resetAnimationBehavior.clone());
        this.basicGeographicMapUtil = BasicGeographicMapUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.groupCommonFactory = GroupCommonFactory::getInstance();
        // super(...) is in the struct literal above
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        let mut openGLFeatureFactory: Option&lt;Rc&lt;RefCell&lt;OpenGLFeatureFactory&gt;&gt;&gt; = OpenGLFeatureFactory::getInstance();
        let mut isThreed: bool = false;
        if ({ let java_value = jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)); java_value }) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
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
    }

    pub fn new(mut layoutIndex: i32, mut primitiveDrawing: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;, mut remoteInfo: Option&lt;Rc&lt;RefCell&lt;RemoteInfo&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut gdObject: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn&gt;&gt;&gt;, mut animationBehavior: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn&gt;&gt;&gt;, mut resetAnimationBehavior: bool) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior);
        this
    }
    

    pub fn onMeasure(&amp;mut self) {
        let mut textInterface: Option&lt;Rc&lt;RefCell&lt;dyn TextInterface&gt;&gt;&gt; = ({ let reference = (self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn TextInterface, _&gt;(&amp;reference).expect("ClassCastException: unregistered Java interface")) });
        jcall!(self.gdObject).as_GDObject_mut().width = (((((jcall!(textInterface).getWidth()) as f32) / self.scale)) as i32);
        jcall!(self.gdObject).as_GDObject_mut().height = jcall!(textInterface).getFontHeight();
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(),); self.setWidth(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(),); self.setHeight(java_arguments.0) };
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
    

    pub fn terrainMove(&amp;mut self, mut geographicMapInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn&gt;&gt;&gt;&gt;, mut geographicMapCellTypeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn&gt;&gt;&gt;&gt;, mut dx: i32, mut dy: i32) {
    }
    

    // throws Exception
    pub fn terrainEvent(&amp;mut self, mut dx: i32, mut dy: i32, mut geographicMapInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn&gt;&gt;&gt;&gt;, mut geographicMapCellTypeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn&gt;&gt;&gt;&gt;, mut geographicMapCellPosition: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn&gt;&gt;&gt;) {
    }
    

    pub fn setValue(&amp;mut self, mut value: i32) {
        jcall!(((jcall!(self.getDimensionalBehavior()).getAnimationBehavior()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;GDSliderAnimationBehavior&gt;() }, "ClassCastException: not a GDSliderAnimationBehavior"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;GDSliderAnimationBehavior&gt;) } }))).setValue(value.clone());
    }
    

    pub fn Value(&amp;mut self) -&gt; i32 {
        return jcall!(((jcall!(self.getDimensionalBehavior()).getAnimationBehavior()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &amp;*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &amp;dyn std::any::Any = &amp;*java_borrowed; java_any.is::&lt;GDSliderAnimationBehavior&gt;() }, "ClassCastException: not a GDSliderAnimationBehavior"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell&lt;GDSliderAnimationBehavior&gt;) } }))).Value();
    }
    

    pub fn handleLayout0(&amp;mut self) {
    }
    

    pub fn handleLayout1(&amp;mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::LayerInterface::LayerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::LayerInterface::LayerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::NamedInterface::NamedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::NamedInterface::NamedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::PositionInterface::PositionInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::PositionInterface::PositionInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDCustomGameLayer GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::Layer::LayerDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDGameLayer::default_struct(),
            basicGeographicMapUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            groupCommonFactory: None,
            scale: 0.0_f32,
        }
    }
}
impl std::ops::Deref for GDCustomGameLayer {
    type Target = GDGameLayer;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDCustomGameLayer {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn for GDCustomGameLayer {
    fn as_GDGameLayer(&amp;self) -&gt; &amp;crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer { &amp;self.base }
    fn as_GDGameLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer { &amp;mut self.base }
    fn onMeasure(&amp;mut self) { Self::onMeasure(self) }
    fn setValue(&amp;mut self, mut value: i32) { Self::setValue(self, value) }
    fn Value(&amp;mut self) -&gt; i32 { Self::Value(self) }
}
impl crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn for GDCustomGameLayer {
    fn as_CollidableCompositeLayer(&amp;self) -&gt; &amp;crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer { &amp;self.base.base.base.base }
    fn as_CollidableCompositeLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer { &amp;mut self.base.base.base.base }
}
impl crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn for GDCustomGameLayer {
    fn as_AllBinaryGameLayer(&amp;self) -&gt; &amp;crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer { &amp;self.base.base.base.base.base }
    fn as_AllBinaryGameLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer { &amp;mut self.base.base.base.base.base }
    fn r#move0(&amp;mut self) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::r#move0(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self)) }
    fn paintDebug(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::paintDebug(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>}
impl crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn for GDCustomGameLayer {
    fn as_CollidableDestroyableDamageableLayer(&amp;self) -&gt; &amp;crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer { &amp;self.base.base.base }
    fn as_CollidableDestroyableDamageableLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer { &amp;mut self.base.base.base }
    fn damage(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::damage(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1, p2) }
    fn getDamage(&amp;mut self, p1: i32) -&gt; i32 { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::getDamage(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
    fn isDestroyed(&amp;mut self) -&gt; bool { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::isDestroyed(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self)) }
}
impl crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn for GDCustomGameLayer {
    fn as_MultiPlayerGameLayer(&amp;self) -&gt; &amp;crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer { &amp;self.base.base }
    fn as_MultiPlayerGameLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer { &amp;mut self.base.base }
}
impl crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn for GDCustomGameLayer {
    fn as_AllBinaryLayer(&amp;self) -&gt; &amp;crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer { &amp;self.base.base.base.base.base.base }
    fn as_AllBinaryLayer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer { &amp;mut self.base.base.base.base.base.base }
    fn onChangeEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::view::event::ViewPositionEvent::ViewPositionEvent&gt;&gt;&gt;) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onChangeEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::paintThreed(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
    fn getGroupInterface(&amp;mut self) -&gt; Vec&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::identification::Group::Group&gt;&gt;&gt;&gt; { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getGroupInterface(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn implmentsCollidableInterface(&amp;mut self) -&gt; bool { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::implmentsCollidableInterface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
    fn toString(&amp;mut self) -&gt; String { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::toString(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self)) }
}
impl crate::org::allbinary::layer::Layer::LayerDyn for GDCustomGameLayer {
    fn as_Layer(&amp;self) -&gt; &amp;crate::org::allbinary::layer::Layer::Layer { &amp;self.base.base.base.base.base.base.base }
    fn as_Layer_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::layer::Layer::Layer { &amp;mut self.base.base.base.base.base.base.base }
    fn setPosition(&amp;mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::setPosition(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1, p2, p3) }
    fn moveDXYZ(&amp;mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::moveDXYZ(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1, p2, p3) }
    fn getXP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getXP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getYP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getYP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZP(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn setVisible(&amp;mut self, p1: bool) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::setVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1) }
    fn isVisible(&amp;mut self) -&gt; bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::isVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::paint(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
    fn toStringAppend(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::logic::string::StringMaker::StringMaker&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::toStringAppend(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface for GDCustomGameLayer {
    fn getMultiplayerBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::multiplayer::layer::MultiplayerBehavior::MultiplayerBehaviorDyn&gt;&gt;&gt; { crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer::getMultiplayerBehavior(crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn::as_MultiPlayerGameLayer_mut(self)) }
}
impl crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface for GDCustomGameLayer {
    fn getPickupBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::pickup::PickupBehavior::PickupBehavior&gt;&gt;&gt; { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getPickupBehavior(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn setPickupBehavior(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::layer::pickup::PickupBehavior::PickupBehavior&gt;&gt;&gt;) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::setPickupBehavior(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1) }
}
impl crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface for GDCustomGameLayer {
    fn getCollidableInferface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn&gt;&gt;&gt; { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::getCollidableInferface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GDCustomGameLayer {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer::set(crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::as_GDGameLayer_mut(self), p1) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
