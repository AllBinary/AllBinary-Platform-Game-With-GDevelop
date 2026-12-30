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
    pub animationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>,
}


impl GDGeographicMap {
    

    pub fn new_struct(mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<CustomMapGeneratorBaseFactory>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<CustomMapGeneratorBaseFactory>>>) {
        let this: &mut Self = self;
    this.base = RaceTrackGeographicMap::new_struct7({ let java_argument = RaceTrackInfo::new({ let java_argument = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt({ let java_argument = jcall!(tileLayer).getId(); java_argument }); java_argument }, { let java_argument = ({ let receiver = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt({ let java_argument = jcall!(tileLayer).getId(); java_argument }); receiver }).expect("NullPointerException").to_string(); java_argument }, RaceTrackFrictionProperties::new(0, 0), foregroundColor.clone(), backgroundColor.clone(), 0, 0, 0); java_argument }, { let java_argument = RaceTrackData::new({ let java_argument = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt(0); java_argument }, { let java_argument = jcall!(map).getTileWidth(); java_argument }, { let java_argument = jcall!(map).getTileHeight(); java_argument }, { let java_argument = jcall!(map).getTileWidth() / 4; java_argument }, { let java_argument = jcall!(map).getTileHeight() / 4; java_argument }, cellTypeIdToGeographicMapCellType.clone(), { let java_argument = jcall!(tileLayer).getMapArray(); java_argument }); java_argument }, tiledLayerFactoryInterface.clone(), SimpleGeographicMapCellPositionFactory::new(), GeographicMapCellPositionBaseFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory::GeographicMapCellPositionBaseFactoryDyn>>), geographicMapCellTypeFactory.clone(), customMapGeneratorBaseFactory.clone());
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

    pub fn new(mut tiledLayerFactoryInterface: Option<Rc<RefCell<dyn AllBinaryTiledLayerFactoryInterface>>>, mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut geographicMapCellTypeFactory: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory::GeographicMapCellTypeFactoryDyn>>>, mut foregroundColor: Option<Rc<RefCell<BasicColor>>>, mut backgroundColor: Option<Rc<RefCell<BasicColor>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>, mut customMapGeneratorBaseFactory: Option<Rc<RefCell<CustomMapGeneratorBaseFactory>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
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
            let mut tile: Option<Rc<RefCell<Tile>>> = None;
            let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = None;
            let mut tileCount: i32 = 0;
            for index in (0..size) {
                tileSet = { let java_value = (({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(tileSetList), java_arguments.0) }).clone() /* as TileSet */).clone(); java_value };
                tileCount = { let java_value = (jcall!(tileSet).getTilecount()).clone(); java_value };
                for index2 in (0..tileCount) {
                    tile = { let java_value = (jcall!(tileSet).getTile(index2.clone())).clone(); java_value };
                    animation = { let java_value = (jcall!(tile).getAnimation()).clone(); java_value };
                    if !match (&animation, &unsafe { crate::org::mapeditor::core::Animation::Animation_NULL_ANIMATION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        { let java_arguments = (crate::java_into_object(tile.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(tileList), java_arguments.0) };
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
        let mut tile: Option<Rc<RefCell<Tile>>> = None;
        let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = None;
        let mut allBinaryJ2METiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>>> = (self.getAllBinaryTiledLayer()).clone();
        let mut tiledLayer: Option<Rc<RefCell<TiledLayer>>> = jcall!(allBinaryJ2METiledLayer).getTiledLayer();
        for index in (0..size) {
            tile = { let java_value = (({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(tileList), java_arguments.0) }).clone() /* as Tile */).clone(); java_value };
            animationTileIndex = { let java_value = ({ let java_receiver = tiledLayer.clone(); let java_arguments = ({ let java_argument = jcall!(tile).getId(); java_argument },); let java_result = jcall!(java_receiver).createAnimatedTile(java_arguments.0); java_result }).clone(); java_value };
            jcall!(self.logUtil).putF(format!("{}{}", CREATING_ANIMATION_TILE, animationTileIndex), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::map::GDGeographicMap::GDGeographicMap>(crate::java::lang::JavaSelf::java_self_address(&*self))), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone());
            animation = { let java_value = (jcall!(tile).getAnimation()).clone(); java_value };
            self.animationArray[(index) as usize] = (animation).clone();
            { let java_index = (index) as usize; self.animationTileIndexArray[java_index] = animationTileIndex.clone(); };
            { let java_receiver = allBinaryJ2METiledLayer.clone(); let java_arguments = ({ let java_argument = jcall!(((jcall!(self.map).getLayer(0)).clone() /* as TileLayer */)).getMapArray(); java_argument }, { let java_argument = jcall!(((jcall!({ let receiver = jcall!(animation).as_Animation_mut().getFrame(); receiver }).get(0)).clone())).getTileid(); java_argument }, animationTileIndex.clone(),); jcall!(java_receiver).updateCells(java_arguments.0, java_arguments.1, java_arguments.2); };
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
        let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = None;
        let mut frame: Option<Rc<RefCell<Frame>>> = None;
        let mut tiledLayer: Option<Rc<RefCell<TiledLayer>>> = jcall!(((self.getAllBinaryTiledLayer()).clone())).getTiledLayer();
        for index in (0..size) {
            animation = { let reference = (self.animationArray[(index) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::animation::Animation::AnimationDyn, _>(&reference).expect("ClassCastException: Animation")) };
            frame = { let java_value = ((jcall!({ let receiver = jcall!(animation).as_Animation_mut().getFrame(); receiver }).get(self.currentFrameArray[(index) as usize].clone())).clone()).clone(); java_value };
            if startTime - self.startTimeFrameArray[(index) as usize] > jcall!(frame).getDuration() {
                { let java_index = (index) as usize; self.startTimeFrameArray[java_index] = startTime.clone(); };
                { let java_receiver = tiledLayer.clone(); let java_arguments = (self.animationTileIndexArray[(index) as usize].clone(), { let java_argument = jcall!(frame).getTileid(); java_argument },); jcall!(java_receiver).setAnimatedTile(java_arguments.0, java_arguments.1); };
                if self.currentFrameArray[(index) as usize] + 1 < jcall!({ let receiver = jcall!(animation).as_Animation_mut().getFrame(); receiver }).size() {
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGeographicMap RaceTrackGeographicMap ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: RaceTrackGeographicMap::new_struct(),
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



