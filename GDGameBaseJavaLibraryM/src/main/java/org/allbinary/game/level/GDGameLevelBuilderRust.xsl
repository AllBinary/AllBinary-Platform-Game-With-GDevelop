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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.game.level
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::io::ByteArrayInputStream::ByteArrayInputStream;
use crate::java::io::InputStream::InputStream;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory::ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0GDObjectsFactory::GD0GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationResources::GD0SpecialAnimationResources;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::special::TempMapMovementBehavior::TempMapMovementBehavior;
use crate::org::allbinary::game::layer::special::TempNoMapMovementBehavior::TempNoMapMovementBehavior;
use crate::org::allbinary::game::layer::special::TempMovementBehaviorFactory::TempMovementBehaviorFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::map::GDGeographicMap::GDGeographicMap;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::game::gd::resource::GDLazyResources::GDLazyResources;
use crate::org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::StaticTileLayerIntoPositionViewPosition;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::displayable::DisplayInfoSingleton::DisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventHandler::DisplayChangeEventHandler;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::LayerInterfaceFactory::LayerInterfaceFactory;
use crate::org::allbinary::layer::LayerInterfaceVisitor::LayerInterfaceVisitor;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::system::PlatformAssetManager::PlatformAssetManager;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil::BasicGeographicMapUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory::BasicGeographicMapCellPositionFactory;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapInterface::GeographicMapInterface;
use crate::org::allbinary::media::graphics::geography::map::platform::TileSetToGeographicMapUtil::TileSetToGeographicMapUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::mapeditor::loader::TiledMapLoaderFromJSONFactory::TiledMapLoaderFromJSONFactory;
use crate::org::mapeditor::core::TileLayer::TileLayer;
use crate::org::mapeditor::core::TileSet::TileSet;
use crate::org::mapeditor::core::TiledMap::TiledMap;
use crate::org::mapeditor::io::GDJSONMapReader::GDJSONMapReader;
use crate::org::mapeditor::io::TiledJSONUtil::TiledJSONUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGamePhase1LevelBuilder {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt;,
    pub COLORS: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;,
    pub generatedWidth: i32,
    pub generatedHeight: i32,
}

impl LayerInterfaceVisitor for GDGamePhase1LevelBuilder {
    fn visit(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) { Self::visit(self, layerInterface) }
}

impl GDGamePhase1LevelBuilder {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            commonSeps: None,
            COLORS: Vec::new(),
            gdResources: None,
            layerManager: None,
            generatedWidth: 0,
            generatedHeight: 0,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.commonSeps = CommonSeps::getInstance();
        this.COLORS = vec![({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone()];
        this.gdResources = GDResources::getInstance();
        this.layerManager = layerManager.clone();
        this
    }

    pub fn new(mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(layerManager))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self) {
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        let mut layerInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;LayerInterfaceFactory&gt;&gt;&gt; = LayerInterfaceFactory::getInstance();
        jcall!(layerInterfaceFactory).init();
        jcall!(TempMovementBehaviorFactory::getInstance()).movementBehavior = TempNoMapMovementBehavior::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn&gt;&gt;);
        let mut artificialIntelligenceInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;ArtificialIntelligenceInterfaceFactoryInterfaceFactory&gt;&gt;&gt; = ArtificialIntelligenceInterfaceFactoryInterfaceFactory::getInstance();
        jcall!(artificialIntelligenceInterfaceFactoryInterfaceFactory).clear();
    }
    

    // throws Exception
    pub fn build(&amp;mut self) {
        self.init();
    }
    

    // throws Exception
    pub fn visit(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) {
        { let java_arguments = (true,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layerInterface), java_arguments.0) };
        { let java_arguments = (layerInterface.clone(),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::append(jcall!(self.layerManager), java_arguments.0) };
    }
    

    // throws Exception
    pub fn buildOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1LevelBuilder&gt;&gt;&gt;) {
        jcall!(sharedReceiver).init();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            commonSeps: None,
            COLORS: Vec::new(),
            gdResources: None,
            layerManager: None,
            generatedWidth: 0,
            generatedHeight: 0,
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.game.level
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::io::ByteArrayInputStream::ByteArrayInputStream;
use crate::java::io::InputStream::InputStream;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory::ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1GDObjectsFactory::GD1GDObjectsFactory;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationResources::GD1SpecialAnimationResources;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::special::TempMapMovementBehavior::TempMapMovementBehavior;
use crate::org::allbinary::game::layer::special::TempNoMapMovementBehavior::TempNoMapMovementBehavior;
use crate::org::allbinary::game::layer::special::TempMovementBehaviorFactory::TempMovementBehaviorFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::map::GDGeographicMap::GDGeographicMap;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::game::gd::resource::GDLazyResources::GDLazyResources;
use crate::org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::StaticTileLayerIntoPositionViewPosition;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::displayable::DisplayInfoSingleton::DisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventHandler::DisplayChangeEventHandler;
use crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::LayerInterfaceFactory::LayerInterfaceFactory;
use crate::org::allbinary::layer::LayerInterfaceVisitor::LayerInterfaceVisitor;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::system::PlatformAssetManager::PlatformAssetManager;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil::BasicGeographicMapUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory::BasicGeographicMapCellPositionFactory;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapInterface::GeographicMapInterface;
use crate::org::allbinary::media::graphics::geography::map::platform::TileSetToGeographicMapUtil::TileSetToGeographicMapUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::mapeditor::loader::TiledMapLoaderFromJSONFactory::TiledMapLoaderFromJSONFactory;
use crate::org::mapeditor::core::TileLayer::TileLayer;
use crate::org::mapeditor::core::TileSet::TileSet;
use crate::org::mapeditor::core::TiledMap::TiledMap;
use crate::org::mapeditor::io::GDJSONMapReader::GDJSONMapReader;
use crate::org::mapeditor::io::TiledJSONUtil::TiledJSONUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameTitleLevelBuilder {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt;,
    pub COLORS: Vec&lt;Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;,
    pub generatedWidth: i32,
    pub generatedHeight: i32,
}

impl LayerInterfaceVisitor for GDGameTitleLevelBuilder {
    fn visit(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) { Self::visit(self, layerInterface) }
}

impl GDGameTitleLevelBuilder {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            commonSeps: None,
            COLORS: Vec::new(),
            gdResources: None,
            layerManager: None,
            generatedWidth: 0,
            generatedHeight: 0,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.commonSeps = CommonSeps::getInstance();
        this.COLORS = vec![({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone()];
        this.gdResources = GDResources::getInstance();
        this.layerManager = layerManager.clone();
        this
    }

    pub fn new(mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(layerManager))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self) {
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        let mut layerInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;LayerInterfaceFactory&gt;&gt;&gt; = LayerInterfaceFactory::getInstance();
        jcall!(layerInterfaceFactory).init();
        jcall!(TempMovementBehaviorFactory::getInstance()).movementBehavior = TempNoMapMovementBehavior::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn&gt;&gt;);
        let mut artificialIntelligenceInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;ArtificialIntelligenceInterfaceFactoryInterfaceFactory&gt;&gt;&gt; = ArtificialIntelligenceInterfaceFactoryInterfaceFactory::getInstance();
        jcall!(artificialIntelligenceInterfaceFactoryInterfaceFactory).clear();
    }
    

    // throws Exception
    pub fn build(&amp;mut self) {
        self.init();
    }
    

    // throws Exception
    pub fn visit(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) {
        { let java_arguments = (true,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layerInterface), java_arguments.0) };
        { let java_arguments = (layerInterface.clone(),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::append(jcall!(self.layerManager), java_arguments.0) };
    }
    

    // throws Exception
    pub fn buildOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGameTitleLevelBuilder&gt;&gt;&gt;) {
        jcall!(sharedReceiver).init();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            commonSeps: None,
            COLORS: Vec::new(),
            gdResources: None,
            layerManager: None,
            generatedWidth: 0,
            generatedHeight: 0,
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
