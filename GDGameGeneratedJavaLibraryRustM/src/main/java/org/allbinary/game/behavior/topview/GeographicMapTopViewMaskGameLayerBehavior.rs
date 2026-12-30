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
// package org.allbinary.game.behavior.topview
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior::MultiGeographicMapBehavior;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::physics::acceleration::GravityUtil::GravityUtil;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellType;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::view::ViewPositionBase::ViewPositionBase;
use crate::java::lang::Exception::*;
use super::GeographicMapTopViewLayerBehavior::GeographicMapTopViewLayerBehavior;
use super::TopViewCharacterInterface::TopViewCharacterInterface;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GeographicMapTopViewMaskGameLayerBehavior {
    pub base: GeographicMapTopViewLayerBehavior,
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub gravityUtil: Option<Rc<RefCell<GravityUtil>>>,
    pub geographicMapBehavior: Option<Rc<RefCell<MultiGeographicMapBehavior>>>,
    pub unsafeGeographicMapCellPositionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub unsafePossibleGeographicMapCellPositionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub autoStepBlocks: bool,
}


impl GeographicMapTopViewMaskGameLayerBehavior {
    

    pub fn new_struct(mut maxGravityActionIndex: i32, mut autoStepBlocks: bool, mut offsetY: i32) -> Self {
        let mut this = Self {
            base: GeographicMapTopViewLayerBehavior::new_struct1(maxGravityActionIndex.clone()),
            logUtil: None,
            gravityUtil: None,
            geographicMapBehavior: None,
            unsafeGeographicMapCellPositionList: None,
            unsafePossibleGeographicMapCellPositionList: None,
            autoStepBlocks: false,
        };
        this.logUtil = LogUtil::getInstance();
        this.gravityUtil = GravityUtil::getInstance();
        this.geographicMapBehavior = MultiGeographicMapBehavior::new();
        this.unsafeGeographicMapCellPositionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.unsafePossibleGeographicMapCellPositionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        // super(...) is in the struct literal above
        this.autoStepBlocks = autoStepBlocks.clone();
        this
    }

    pub fn new(mut maxGravityActionIndex: i32, mut autoStepBlocks: bool, mut offsetY: i32) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(maxGravityActionIndex, autoStepBlocks, offsetY))))
    }
    

    // throws Exception
    pub fn gravity(&mut self, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
        if !match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            geographicMapCellTypeArray = jcall!(self.geographicMapBehavior).getCellTypeAt(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), geographicMapCellPosition.clone());
            let mut hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone());
            if !hasSolidBlock {
                { let java_receiver = self.gravityUtil.clone(); let java_arguments = (velocityProperties.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::physics::velocity::BasicVelocityProperties::BasicVelocityPropertiesDyn>>), ({ let java_field = jcall!(self.gravityUtil).GAME_GRAVITY_VELOCITY.clone(); java_field }).clone(),); jcall!(java_receiver).process(java_arguments.0, java_arguments.1); };
                jcall!(velocityProperties).limitXYToForwardAndReverseMaxVelocity();
                self.gravity();
            } else {
            }
        }
    }
    

    // throws Exception
    pub fn get(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellPositionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        let mut customGameLayer: Option<Rc<RefCell<GDCustomGameLayer>>> = (layer).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDCustomGameLayer>() }, "ClassCastException: not a GDCustomGameLayer"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDCustomGameLayer>) } });
        let mut frame: i32 = { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!({ let receiver = jcall!(customGameLayer).getIndexedAnimationInterface(); receiver })) };
        let mut maskRectangle: Option<Rc<RefCell<Rectangle>>> = jcall!(customGameLayer).rectangleArrayOfArrays[(({ let java_field = jcall!(({ let java_field = jcall!(customGameLayer).gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field })) as usize][(frame) as usize].clone();
        let mut maskPoint: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(maskRectangle).getPoint();
        let mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>> = jcall!(customGameLayer).getViewPosition();
        let mut viewX: i32 = jcall!(viewPosition).getX();
        let mut viewY: i32 = jcall!(viewPosition).getY();
        let mut xCellPosition: i32 = viewX + jcall!(maskPoint).getX() + -x;
        let mut yCellPosition: i32 = viewY + jcall!(maskPoint).getY() + -y;
        let mut x2CellPosition: i32 = ({ let java_value = viewX + jcall!(maskPoint).getX() + -x; java_value }) + jcall!(maskRectangle).getWidth();
        let mut y2CellPosition: i32 = ({ let java_value = viewY + jcall!(maskPoint).getY() + -y; java_value }) + jcall!(maskRectangle).getHeight();
        return jcall!(geographicMapInterfaceArray[(0) as usize]).getCellPositionAtNoThrow(xCellPosition.clone(), yCellPosition.clone(), x2CellPosition.clone(), y2CellPosition.clone(), geographicMapCellPositionList.clone());
    }
    

    // throws Exception
    pub fn getLeftPosition(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        let mut customGameLayer: Option<Rc<RefCell<GDCustomGameLayer>>> = (layer).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDCustomGameLayer>() }, "ClassCastException: not a GDCustomGameLayer"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDCustomGameLayer>) } });
        let mut frame: i32 = { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!({ let receiver = jcall!(customGameLayer).getIndexedAnimationInterface(); receiver })) };
        let mut maskRectangle: Option<Rc<RefCell<Rectangle>>> = jcall!(customGameLayer).rectangleArrayOfArrays[(({ let java_field = jcall!(({ let java_field = jcall!(customGameLayer).gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field })) as usize][(frame) as usize].clone();
        let mut maskPoint: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(maskRectangle).getPoint();
        let mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>> = jcall!(customGameLayer).getViewPosition();
        let mut viewX: i32 = jcall!(viewPosition).getX();
        let mut viewY: i32 = jcall!(viewPosition).getY();
        let mut xCellPosition: i32 = viewX + jcall!(maskPoint).getX();
        let mut yCellPosition: i32 = ({ let java_value = viewY + jcall!(maskPoint).getY(); java_value }) + jcall!(maskRectangle).getHeight();
        return { let java_arguments = (xCellPosition.clone(), yCellPosition.clone(),); crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::getCellPositionAtXYNoThrow(jcall!(geographicMapInterfaceArray[(0) as usize]), java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn getRightPosition(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        let mut customGameLayer: Option<Rc<RefCell<GDCustomGameLayer>>> = (layer).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDCustomGameLayer>() }, "ClassCastException: not a GDCustomGameLayer"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDCustomGameLayer>) } });
        let mut frame: i32 = { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!({ let receiver = jcall!(customGameLayer).getIndexedAnimationInterface(); receiver })) };
        let mut maskRectangle: Option<Rc<RefCell<Rectangle>>> = jcall!(customGameLayer).rectangleArrayOfArrays[(({ let java_field = jcall!(({ let java_field = jcall!(customGameLayer).gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field })) as usize][(frame) as usize].clone();
        let mut maskPoint: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(maskRectangle).getPoint();
        let mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>> = jcall!(customGameLayer).getViewPosition();
        let mut viewX: i32 = jcall!(viewPosition).getX();
        let mut viewY: i32 = jcall!(viewPosition).getY();
        let mut xCellPosition: i32 = ({ let java_value = viewX + jcall!(maskPoint).getX(); java_value }) + jcall!(maskRectangle).getWidth();
        let mut yCellPosition: i32 = ({ let java_value = viewY + jcall!(maskPoint).getY(); java_value }) + jcall!(maskRectangle).getHeight();
        return { let java_arguments = (xCellPosition.clone(), yCellPosition.clone(),); crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::getCellPositionAtXYNoThrow(jcall!(geographicMapInterfaceArray[(0) as usize]), java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut x: i32, mut y: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        let mut geographicMapCellPositionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = self.unsafeGeographicMapCellPositionList.clone();
        self.get(geographicMapInterfaceArray.clone(), geographicMapCellPositionList.clone(), layer.clone(), x.clone(), y.clone());
        let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = self.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), geographicMapCellPositionList.clone(), velocityProperties.clone(), layer.clone());
        if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        } else {
        }
        return geographicMapCellPosition.clone();
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut geographicMapCellPositionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.unsafePossibleGeographicMapCellPositionList)) };
        if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(geographicMapCellPositionList)) } > 0 {
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(geographicMapCellPositionList)) };
            for index in (0..size) {
                let mut possibleStepGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(geographicMapCellPositionList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>) }) };
                let mut tiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> = { let java_arguments = (); crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn::getAllBinaryTiledLayer(jcall!(geographicMapInterfaceArray[(0) as usize])) };
                if ({ let java_value = ({ let java_value = ({ let java_value = jcall!(possibleStepGeographicMapCellPosition).getColumn() > 0; java_value }) && jcall!(possibleStepGeographicMapCellPosition).getRow() > 0; java_value }) && ({ let java_value = jcall!(possibleStepGeographicMapCellPosition).getColumn(); java_value }) < jcall!(tiledLayer).getColumns(); java_value }) && ({ let java_value = jcall!(possibleStepGeographicMapCellPosition).getRow(); java_value }) < jcall!(tiledLayer).getRows() {
                    geographicMapCellTypeArray = jcall!(self.geographicMapBehavior).getCellTypeAt(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), possibleStepGeographicMapCellPosition.clone());
                    let mut hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone());
                    let mut hasOffMap: bool = self.isOffMap(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone());
                    if hasSolidBlock || hasOffMap {
                        return crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
                    } else {
                        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(possibleStepGeographicMapCellPosition.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.unsafePossibleGeographicMapCellPositionList), java_arguments.0) };
                    }
                }
            }
            if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.unsafePossibleGeographicMapCellPositionList)) } > 0 {
                return { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.unsafePossibleGeographicMapCellPositionList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>) }) };
            }
        } else {
        }
        return crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
    }
    

    // throws Exception
    pub fn moveAndLand(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut x: i32, mut y: i32) {
        if !match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut topViewCharacterInterface: Option<Rc<RefCell<dyn TopViewCharacterInterface>>> = ((layer).clone() /* as TopViewCharacterInterface */);
            jcall!(topViewCharacterInterface).terrainMove(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), x.clone(), y.clone());
        } else {
        }
    }
    

    // throws Exception
    pub fn r#move(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), velocityProperties.clone(), layer.clone(), x.clone(), y.clone());
        self.moveAndLand(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), geographicMapCellPosition.clone(), velocityProperties.clone(), layer.clone(), x.clone(), y.clone());
        if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return false;
        } else {
            return true;
        }
    }
    

    // throws Exception
    pub fn left(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) {
        let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = self.getLeftPosition(geographicMapInterfaceArray.clone(), layer.clone());
        if !match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut possibleStepGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!({ let java_arguments = (); crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::getGeographicMapCellPositionFactory(jcall!(geographicMapInterfaceArray[(0) as usize])) }).getAt({ let java_argument = jcall!(geographicMapCellPosition).getColumn(); java_argument }, jcall!(geographicMapCellPosition).getRow() - 1);
            geographicMapCellTypeArray = jcall!(self.geographicMapBehavior).getCellTypeAt(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), possibleStepGeographicMapCellPosition.clone());
            let mut hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone());
            let mut topViewCharacterInterface: Option<Rc<RefCell<dyn TopViewCharacterInterface>>> = ((layer).clone() /* as TopViewCharacterInterface */);
            if hasSolidBlock {
                if self.autoStepBlocks {
                    jcall!(topViewCharacterInterface).leftp();
                } else {
                    jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!(velocityProperties)) }).setint(0);
                }
            } else {
                jcall!(topViewCharacterInterface).leftp();
            }
        }
    }
    

    // throws Exception
    pub fn right(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>, mut geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>, mut velocityProperties: Option<Rc<RefCell<VelocityProperties>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) {
        let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = self.getRightPosition(geographicMapInterfaceArray.clone(), layer.clone());
        if !match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut possibleStepGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!({ let java_arguments = (); crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn::getGeographicMapCellPositionFactory(jcall!(geographicMapInterfaceArray[(0) as usize])) }).getAt({ let java_argument = jcall!(geographicMapCellPosition).getColumn(); java_argument }, jcall!(geographicMapCellPosition).getRow() - 1);
            geographicMapCellTypeArray = jcall!(self.geographicMapBehavior).getCellTypeAt(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone(), possibleStepGeographicMapCellPosition.clone());
            let mut hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray.clone(), geographicMapCellTypeArray.clone());
            let mut topViewCharacterInterface: Option<Rc<RefCell<dyn TopViewCharacterInterface>>> = ((layer).clone() /* as TopViewCharacterInterface */);
            if hasSolidBlock {
                if self.autoStepBlocks {
                    jcall!(topViewCharacterInterface).rightp();
                } else {
                    jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!(velocityProperties)) }).setint(0);
                }
            } else {
                jcall!(topViewCharacterInterface).rightp();
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GeographicMapTopViewLayerBehavior::new_struct(),
            logUtil: None,
            gravityUtil: None,
            geographicMapBehavior: None,
            unsafeGeographicMapCellPositionList: None,
            unsafePossibleGeographicMapCellPositionList: None,
            autoStepBlocks: false,
        }
    }
}
impl std::ops::Deref for GeographicMapTopViewMaskGameLayerBehavior {
    type Target = GeographicMapTopViewLayerBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GeographicMapTopViewMaskGameLayerBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



