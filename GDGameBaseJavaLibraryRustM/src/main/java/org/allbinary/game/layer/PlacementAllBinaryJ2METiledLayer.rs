// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::game::TiledLayer::TiledLayer;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use super::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct PlacementAllBinaryJ2METiledLayer {
    pub base: AllBinaryJ2METiledLayer,
    pub colorArray: Vec<i32>,
}

impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for PlacementAllBinaryJ2METiledLayer {
    fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paint(self, graphics) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer::paintThreed(crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn::as_AllBinaryTiledLayer_mut(self), p1) }
}

impl PlacementAllBinaryJ2METiledLayer {
    

    pub fn new_struct(mut dataId: Option<i32>, mut tiledLayer: Option<Rc<RefCell<TiledLayer>>>, mut i_Map2DArray: Vec<Vec<i32>>, mut debugColor: i32) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(dataId, tiledLayer, i_Map2DArray, debugColor);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut dataId: Option<i32>, mut tiledLayer: Option<Rc<RefCell<TiledLayer>>>, mut i_Map2DArray: Vec<Vec<i32>>, mut debugColor: i32) {
        let this: &mut Self = self;
    this.base.init_struct(dataId.clone(), tiledLayer.clone(), i_Map2DArray.clone(), debugColor.clone());
        this.colorArray = vec![jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field })).intValue(), jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field })).intValue(), jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field })).intValue(), jcall!(({ let java_field = jcall!(BasicColorFactory::getInstance()).BLUE.clone(); java_field })).intValue()];
        // super(...) is in the struct literal above
    }

    pub fn new(mut dataId: Option<i32>, mut tiledLayer: Option<Rc<RefCell<TiledLayer>>>, mut i_Map2DArray: Vec<Vec<i32>>, mut debugColor: i32) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(dataId, tiledLayer, i_Map2DArray, debugColor);
        this
    }
    

    pub fn setPosition(&mut self, mut x: i32, mut y: i32, mut z: i32) {
        { let java_arguments = (x.clone(), y.clone(), z.clone(),); self.base.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        { let java_arguments = (graphics.clone(),); self.base.paint(java_arguments.0) };
    }
    

    pub fn paintPlacementDebug(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " PlacementAllBinaryJ2METiledLayer AllBinaryJ2METiledLayer AllBinaryTiledLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " PlacementAllBinaryJ2METiledLayer AllBinaryJ2METiledLayer AllBinaryTiledLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " PlacementAllBinaryJ2METiledLayer AllBinaryJ2METiledLayer AllBinaryTiledLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " PlacementAllBinaryJ2METiledLayer AllBinaryJ2METiledLayer AllBinaryTiledLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: AllBinaryJ2METiledLayer::default_struct(),
            colorArray: Vec::new(),
        }
    }
}
impl std::ops::Deref for PlacementAllBinaryJ2METiledLayer {
    type Target = AllBinaryJ2METiledLayer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for PlacementAllBinaryJ2METiledLayer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn for PlacementAllBinaryJ2METiledLayer {
    fn as_AllBinaryJ2METiledLayer(&self) -> &crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer { &self.base }
    fn as_AllBinaryJ2METiledLayer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer { &mut self.base }
}
impl crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn for PlacementAllBinaryJ2METiledLayer {
    fn as_AllBinaryTiledLayer(&self) -> &crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer { &self.base.base }
    fn as_AllBinaryTiledLayer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer { &mut self.base.base }
    fn getCellWidth(&mut self) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getCellWidth(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self)) }
    fn getCellHeight(&mut self) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getCellHeight(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self)) }
    fn getCell(&mut self, p1: i32, p2: i32) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getCell(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self), p1, p2) }
    fn getColumns(&mut self) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getColumns(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self)) }
    fn getRows(&mut self) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getRows(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self)) }
    fn setCell(&mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::setCell(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self), p1, p2, p3) }
    fn getAnimatedTile(&mut self, p1: i32) -> i32 { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::getAnimatedTile(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self), p1) }
}
impl crate::org::allbinary::layer::Layer::LayerDyn for PlacementAllBinaryJ2METiledLayer {
    fn as_Layer(&self) -> &crate::org::allbinary::layer::Layer::Layer { &self.base.base.base }
    fn as_Layer_mut(&mut self) -> &mut crate::org::allbinary::layer::Layer::Layer { &mut self.base.base.base }
    fn setPosition(&mut self, mut x: i32, mut y: i32, mut z: i32) { Self::setPosition(self, x, y, z) }
    fn moveDXY(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayer::moveDXY(crate::org::allbinary::game::layer::AllBinaryJ2METiledLayer::AllBinaryJ2METiledLayerDyn::as_AllBinaryJ2METiledLayer_mut(self), p1, p2) }
    fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paint(self, graphics) }
}
impl crate::org::allbinary::layer::NamedInterface::NamedInterface for PlacementAllBinaryJ2METiledLayer {
    fn getName(&mut self) -> String { crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer::getName(crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn::as_AllBinaryTiledLayer_mut(self)) }
}


