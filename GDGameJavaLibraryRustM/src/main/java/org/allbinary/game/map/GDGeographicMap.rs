// 
//Copyright (c) 2006 All Binary 
//All Rights Reserved. 
//Don't Duplicate or Distributed. 
//Trade Secret Information 
//For Internal Use Only 
//Confidential 
//Unpublished 
// 
//Created By: Travis Berthelot 
//Date: August 6, 2006 
// 
// 
//Modified By         When       ? 
//  
// Generated Code Do Not Modify
// package org.allbinary.game.map
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory::GeographicMapCellPositionBaseFactory;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactory;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface::AllBinaryTiledLayerFactoryInterface;
use crate::org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory::CustomMapGeneratorBaseFactory;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData::RaceTrackData;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties::RaceTrackFrictionProperties;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo::RaceTrackInfo;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::mapeditor::core::Animation::Animation;
use crate::org::mapeditor::core::Frame::Frame;
use crate::org::mapeditor::core::Tile::Tile;
use crate::org::mapeditor::core::TileLayer::TileLayer;
use crate::org::mapeditor::core::TileSet::TileSet;
use crate::org::mapeditor::core::TiledMap::TiledMap;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGeographicMap {
    pub base: RaceTrackGeographicMap,
    pub map: Option<Rc<RefCell<TiledMap>>>,
    pub animationTileIndexArray: Vec<i32>,
    pub startTimeFrameArray: Vec<i64>,
    pub currentFrameArray: Vec<i32>,
    pub animationArray: Vec<Option<Rc<RefCell<dyn crate::org::mapeditor::core::Animation::AnimationDyn>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGeographicMap
impl crate::java::lang::JavaCycles::JavaTrace for GDGeographicMap {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.map, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.animationArray, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.map);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.animationArray);
    }
}

impl crate::org::allbinary::media::graphics::geography::map::GeographicMapInterface::GeographicMapInterface for GDGeographicMap {
    fn getId(&mut self) -> Option<i32> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getId(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getName(&mut self) -> String { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getName(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn reset(&mut self) { Self::reset(self) }
    fn getAllBinaryTiledLayer(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getAllBinaryTiledLayer(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getCellPositionsAt(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>>, p2: Vec<Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>>, p3: Vec<Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>>) -> bool { crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap::getCellPositionsAt(crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::as_BasicGeographicMap_mut(self), p1, p2, p3) }
    fn getCellPositionAtXY(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { Self::getCellPositionAtXY(self, x, y) }
    fn getCellPositionAtXYNoThrow(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { Self::getCellPositionAtXYNoThrow(self, x, y) }
    fn getCellTypeFromMapCellTypeInt(&mut self, p1: i32) -> i32 { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getCellTypeFromMapCellTypeInt(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
    fn getCellTypeAtXY(&mut self, p1: i32, p2: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>> { crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap::getCellTypeAtXY(crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::as_BasicGeographicMap_mut(self), p1, p2) }
    fn getCellTypeAt(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getCellTypeAt(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
    fn getGeographicMapCellPositionFactory(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory::BasicGeographicMapCellPositionFactoryDyn>>> { crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap::getGeographicMapCellPositionFactory(crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::as_BasicGeographicMap_mut(self)) }
    fn getGeographicMapCellPositionFactoryInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface::GeographicMapCellPositionFactoryInterface>>> { crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap::getGeographicMapCellPositionFactoryInterface(crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::as_BasicGeographicMap_mut(self)) }
    fn getForegroundBasicColor(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::graphics::color::BasicColor::BasicColor>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getForegroundBasicColor(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getBackgroundBasicColor(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::graphics::color::BasicColor::BasicColor>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getBackgroundBasicColor(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
}
impl crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface::RaceTrackGeographicMapInterface for GDGeographicMap {
    fn getRaceTrackInfo(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo::RaceTrackInfo>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getRaceTrackInfo(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn setRaceTrackInfo(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo::RaceTrackInfo>>>) { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::setRaceTrackInfo(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
    fn getRaceTrackData(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData::RaceTrackDataDyn>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getRaceTrackData(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn setRaceTrackData(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData::RaceTrackDataDyn>>>) { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::setRaceTrackData(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
}

impl GDGeographicMap {
    

    pub fn new_struct(mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory::CustomMapGeneratorBaseFactoryDyn>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory::CustomMapGeneratorBaseFactoryDyn>>>) {
        let this: &mut Self = self;
    this.base.init_struct({ let java_argument = RaceTrackInfo::new({ let java_argument = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt({ let java_argument = { let java_arguments = (); crate::org::mapeditor::core::LayerData::LayerDataDyn::getId(jcall!(tileLayer)) }; java_argument }); java_argument }, { let java_argument = ({ let receiver = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt({ let java_argument = { let java_arguments = (); crate::org::mapeditor::core::LayerData::LayerDataDyn::getId(jcall!(tileLayer)) }; java_argument }); receiver }).expect("NullPointerException").to_string(); java_argument }, RaceTrackFrictionProperties::new(0, 0), foregroundColor.clone(), backgroundColor.clone(), 0, 0, 0); java_argument }, { let java_argument = RaceTrackData::new({ let java_argument = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt(0); java_argument }, { let java_argument = jcall!(map).getTileWidth(); java_argument }, { let java_argument = jcall!(map).getTileHeight(); java_argument }, { let java_argument = jcall!(map).getTileWidth() / 4; java_argument }, { let java_argument = jcall!(map).getTileHeight() / 4; java_argument }, cellTypeIdToGeographicMapCellType.clone(), { let java_argument = jcall!(tileLayer).getMapArray(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData::RaceTrackDataDyn>>); java_argument }, tiledLayerFactoryInterface.clone(), SimpleGeographicMapCellPositionFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface::GeographicMapCellPositionFactoryInterface>>), GeographicMapCellPositionBaseFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory::GeographicMapCellPositionBaseFactoryDyn>>), geographicMapCellTypeFactory.clone(), customMapGeneratorBaseFactory.clone());
        // super(...) is in the struct literal above
        this.map = map.clone();
        let mut tileList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        { let java_arguments = (tileList.clone(),); this.createAnimationTiles(java_arguments.0) };
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(tileList)) };
        this.animationTileIndexArray = vec![0; (size) as usize];
        this.startTimeFrameArray = vec![0_i64; (size) as usize];
        this.currentFrameArray = vec![0; (size) as usize];
        this.animationArray = vec![None; (size) as usize];
        { let java_arguments = (tileList.clone(),); this.setAnimations(java_arguments.0) };
    }

    pub fn new(mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory::CustomMapGeneratorBaseFactoryDyn>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
        this
    }
    

    pub fn getMap(&mut self) -> Option<Rc<RefCell<TiledMap>>> {
        return self.map.clone();
    }
    

    pub fn createAnimationTiles(&mut self, mut tileList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        let mut tileSetList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = jcall!(self.map).getTileSets();
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(tileSetList)) };
        if size > 0 {
            let mut tileSet: Option<Rc<RefCell<TileSet>>> = None;
            let mut tile: Option<Rc<RefCell<dyn crate::org::mapeditor::core::Tile::TileDyn>>> = None;
            let mut animation: Option<Rc<RefCell<dyn crate::org::mapeditor::core::Animation::AnimationDyn>>> = None;
            let mut tileCount: i32 = 0;
            for index in (0..size) {
                tileSet = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(tileSetList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::mapeditor::core::TileSetData::TileSetDataDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<TileSet, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<TileSet>>>>().expect("ClassCastException").clone() }) }).clone(); java_value };
                tileCount = { let java_value = (jcall!(tileSet).getTilecount()).clone(); java_value };
                for index2 in (0..tileCount) {
                    tile = { let java_value = (jcall!(tileSet).getTile(index2.clone())).clone(); java_value };
                    animation = { let java_value = (jcall!(tile).getAnimation()).clone(); java_value };
                    if !match (&animation, &crate::org::mapeditor::core::Animation::Animation_NULL_ANIMATION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(tile.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(tileList), java_arguments.0) };
                    }
                }
            }
        }
    }
    

    pub fn setAnimations(&mut self, mut tileList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        let mut openGLFeatureFactory: Option<Rc<RefCell<OpenGLFeatureFactory>>> = OpenGLFeatureFactory::getInstance();
        if ({ let java_value = jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)); java_value }) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
            return;
        }
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(tileList)) };
        let mut animationTileIndex: i32 = 0;
        let mut CREATING_ANIMATION_TILE: String = String::from("Creating AnimationTile: ");
        let mut tile: Option<Rc<RefCell<dyn crate::org::mapeditor::core::Tile::TileDyn>>> = None;
        let mut animation: Option<Rc<RefCell<dyn crate::org::mapeditor::core::Animation::AnimationDyn>>> = None;
        let mut allBinaryJ2METiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>>> = (self.getAllBinaryTiledLayer()).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
        let mut tiledLayer: Option<Rc<RefCell<TiledLayer>>> = jcall!(allBinaryJ2METiledLayer).getTiledLayer();
        for index in (0..size) {
            tile = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(tileList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::mapeditor::core::Tile::TileDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::mapeditor::core::Tile::Tile>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::mapeditor::core::Tile::TileDyn>>) }) }).clone(); java_value };
            animationTileIndex = { let java_value = ({ let java_receiver = tiledLayer.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::mapeditor::core::TileData::TileDataDyn::getId(jcall!(tile)) }; java_argument },); let java_result = jcall!(java_receiver).createAnimatedTile(java_arguments.0); java_result }).clone(); java_value };
            jcall!(self.logUtil).putF(format!("{}{}", CREATING_ANIMATION_TILE, animationTileIndex), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            animation = { let java_value = (jcall!(tile).getAnimation()).clone(); java_value };
            self.animationArray[(index) as usize] = (animation).clone();
            { let java_index = (index) as usize; self.animationTileIndexArray[java_index] = animationTileIndex.clone(); };
            { let java_receiver = allBinaryJ2METiledLayer.clone(); let java_arguments = ({ let java_argument = jcall!(((jcall!(self.map).getLayer(0)).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<TileLayer>() }, "ClassCastException: not a TileLayer"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<TileLayer>) } }))).getMapArray(); java_argument }, { let java_argument = jcall!(({ let java_object = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!(animation)) }), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<Frame>>>>().expect("ClassCastException").clone() }) })).getTileid(); java_argument }, animationTileIndex.clone(),); jcall!(java_receiver).updateCells(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
    }
    

    pub fn update(&mut self) {
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        let mut openGLFeatureFactory: Option<Rc<RefCell<OpenGLFeatureFactory>>> = OpenGLFeatureFactory::getInstance();
        if ({ let java_value = jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)); java_value }) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
            return;
        }
        let mut startTime: i64 = ({ let java_field = jcall!(GameTickTimeDelayHelperFactory::getInstance()).startTime.clone(); java_field }).clone();
        let mut size: i32 = (self.animationArray.len() as i32).clone();
        let mut animation: Option<Rc<RefCell<dyn crate::org::mapeditor::core::Animation::AnimationDyn>>> = None;
        let mut frame: Option<Rc<RefCell<Frame>>> = None;
        let mut tiledLayer: Option<Rc<RefCell<TiledLayer>>> = jcall!(((self.getAllBinaryTiledLayer()).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")))).getTiledLayer();
        for index in (0..size) {
            animation = { let reference = (self.animationArray[(index) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::mapeditor::core::Animation::AnimationDyn, _>(&reference).expect("ClassCastException: Animation")) };
            frame = { let java_value = ({ let java_object = ({ let java_arguments = (self.currentFrameArray[(index) as usize].clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!(animation)) }), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<Frame>>>>().expect("ClassCastException").clone() }) }).clone(); java_value };
            if startTime - self.startTimeFrameArray[(index) as usize] > ((jcall!(frame).getDuration()) as i64) {
                { let java_index = (index) as usize; self.startTimeFrameArray[java_index] = startTime.clone(); };
                { let java_receiver = tiledLayer.clone(); let java_arguments = (self.animationTileIndexArray[(index) as usize].clone(), { let java_argument = jcall!(frame).getTileid(); java_argument },); jcall!(java_receiver).setAnimatedTile(java_arguments.0, java_arguments.1); };
                if self.currentFrameArray[(index) as usize] + 1 < { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!(animation)) })) } {
                    self.currentFrameArray[(index) as usize] += 1;
                } else {
                    { let java_index = (index) as usize; self.currentFrameArray[java_index] = 0; };
                }
            }
        }
    }
    

    pub fn reset(&mut self) {
        let mut allBinaryTiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> = self.getAllBinaryTiledLayer();
        let mut lastHeight: i32 = jcall!(GameTickDisplayInfoSingleton::getInstance()).getLastHeight();
        let mut y: i32 = -lastHeight + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getHeight(jcall!(allBinaryTiledLayer)) };
        { let java_arguments = (0, -y, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(allBinaryTiledLayer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(allBinaryTiledLayer), java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    // throws Exception
    pub fn getCellPositionAtXY(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        let mut allBinaryTiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> = self.getAllBinaryTiledLayer();
        return { let java_arguments = ({ let java_argument = x + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(allBinaryTiledLayer)) }; java_argument }, y + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(allBinaryTiledLayer)) },); self.base.getCellPositionAtXY(java_arguments.0, java_arguments.1) };
    }
    

    pub fn getCellPositionAtXYNoThrow(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        let mut allBinaryTiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> = self.getAllBinaryTiledLayer();
        return { let java_arguments = ({ let java_argument = x + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(allBinaryTiledLayer)) }; java_argument }, y + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(allBinaryTiledLayer)) },); self.base.getCellPositionAtXYNoThrow(java_arguments.0, java_arguments.1) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapInterface::GeographicMapInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapInterface::GeographicMapInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface::RaceTrackGeographicMapInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface::RaceTrackGeographicMapInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap BaseRaceTrackGeographicMap BasicGeographicMap SimpleGeographicMap ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap BaseRaceTrackGeographicMap BasicGeographicMap SimpleGeographicMap ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap BaseRaceTrackGeographicMap BasicGeographicMap SimpleGeographicMap ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap BaseRaceTrackGeographicMap BasicGeographicMap SimpleGeographicMap ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap BaseRaceTrackGeographicMap BasicGeographicMap SimpleGeographicMap ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: RaceTrackGeographicMap::default_struct(),
            map: None,
            animationTileIndexArray: Vec::new(),
            startTimeFrameArray: Vec::new(),
            currentFrameArray: Vec::new(),
            animationArray: Vec::new(),
        }
    }
}
impl std::ops::Deref for GDGeographicMap {
    type Target = RaceTrackGeographicMap;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGeographicMap {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn for GDGeographicMap {
    fn as_BasicGeographicMap(&self) -> &crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap { &self.base.base.base }
    fn as_BasicGeographicMap_mut(&mut self) -> &mut crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap { &mut self.base.base.base }
    fn getCellPositionAtXY(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { Self::getCellPositionAtXY(self, x, y) }
    fn getCellPositionAtXYNoThrow(&mut self, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { Self::getCellPositionAtXYNoThrow(self, x, y) }
}
impl crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn for GDGeographicMap {
    fn as_SimpleGeographicMap(&self) -> &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMap { &self.base.base.base.base }
    fn as_SimpleGeographicMap_mut(&mut self) -> &mut crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMap { &mut self.base.base.base.base }
    fn getId(&mut self) -> Option<i32> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getId(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getName(&mut self) -> String { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getName(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn reset(&mut self) { Self::reset(self) }
    fn getAllBinaryTiledLayer(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getAllBinaryTiledLayer(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getCellTypeAt(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getCellTypeAt(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
    fn getCellTypeFromMapCellTypeInt(&mut self, p1: i32) -> i32 { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getCellTypeFromMapCellTypeInt(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self), p1) }
    fn getForegroundBasicColor(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::graphics::color::BasicColor::BasicColor>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getForegroundBasicColor(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
    fn getBackgroundBasicColor(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::graphics::color::BasicColor::BasicColor>>> { crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap::getBackgroundBasicColor(crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn::as_BaseRaceTrackGeographicMap_mut(self)) }
}
impl crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMapDyn for GDGeographicMap {
    fn as_BaseRaceTrackGeographicMap(&self) -> &crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap { &self.base.base }
    fn as_BaseRaceTrackGeographicMap_mut(&mut self) -> &mut crate::org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap::BaseRaceTrackGeographicMap { &mut self.base.base }
}
impl crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMapDyn for GDGeographicMap {
    fn as_RaceTrackGeographicMap(&self) -> &crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMap { &self.base }
    fn as_RaceTrackGeographicMap_mut(&mut self) -> &mut crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap::RaceTrackGeographicMap { &mut self.base }
}


