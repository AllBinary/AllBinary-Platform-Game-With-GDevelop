// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.map
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::game::layer::PlacementAllBinaryJ2METiledLayer::PlacementAllBinaryJ2METiledLayer;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface::AllBinaryTiledLayerFactoryInterface;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData::RaceTrackData;
use crate::org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo::RaceTrackInfo;
use crate::org::mapeditor::core::TileLayer::TileLayer;
use crate::org::mapeditor::core::TiledMap::TiledMap;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDTiledLayerFactory {
    pub tileLayer: Option<Rc<RefCell<TileLayer>>>,
    pub map: Option<Rc<RefCell<TiledMap>>>,
    pub tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>,
    pub debugColor: Option<Rc<RefCell<BasicColor>>>,
    pub useAsMiniAllBinaryTiledLayerLateInit: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>>,
}

// impl AllBinaryTiledLayerFactoryInterface for GDTiledLayerFactory with the methods of the trait

impl GDTiledLayerFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>) -> Self {
        let mut this = Self {
            tileLayer: None,
            map: None,
            tileSetImage: None,
            debugColor: None,
            useAsMiniAllBinaryTiledLayerLateInit: None,
        };
        this.tileLayer = tileLayer.clone();
        this.map = map.clone();
        this.tileSetImage = tileSetImage.clone();
        this.debugColor = debugColor.clone();
        this
    }

    pub fn new(mut tileLayer: Option<Rc<RefCell<TileLayer>>>, mut cellTypeIdToGeographicMapCellType: Vec<i32>, mut map: Option<Rc<RefCell<TiledMap>>>, mut tileSetImage: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut debugColor: Option<Rc<RefCell<BasicColor>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor))))
    }
    

    // throws Exception
    pub fn getInstance(&mut self, mut raceTrackInfo: Option<Rc<RefCell<RaceTrackInfo>>>, mut raceTrackData: Option<Rc<RefCell<RaceTrackData>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> {
        self.useAsMiniAllBinaryTiledLayerLateInit = { let java_value = (PlacementAllBinaryJ2METiledLayer::new({ let java_argument = jcall!(SmallIntegerSingletonFactory::getInstance()).getAt(-1); java_argument }, { let java_argument = TiledLayer::new({ let java_argument = jcall!(self.map).getWidth(); java_argument }, { let java_argument = jcall!(self.map).getHeight(); java_argument }, self.tileSetImage.clone(), { let java_argument = (((jcall!(self.map).getTileWidth())) as i32); java_argument }, { let java_argument = (((jcall!(self.map).getTileHeight())) as i32); java_argument }); java_argument }, { let java_argument = jcall!(self.tileLayer).getMapArray(); java_argument }, { let java_argument = jcall!(self.debugColor).intValue(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>)).clone(); java_value };
        return self.useAsMiniAllBinaryTiledLayerLateInit.clone();
    }
    

    // throws Exception
    pub fn getMiniInstance(&mut self, mut raceTrackData: Option<Rc<RefCell<RaceTrackData>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> {
        return self.useAsMiniAllBinaryTiledLayerLateInit.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            tileLayer: None,
            map: None,
            tileSetImage: None,
            debugColor: None,
            useAsMiniAllBinaryTiledLayerLateInit: None,
        }
    }
}

