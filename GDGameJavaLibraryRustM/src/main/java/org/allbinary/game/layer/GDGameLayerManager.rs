//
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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellType;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapEventHandler::GeographicMapEventHandler;
use crate::java::lang::Exception::*;
use super::AllBinaryGameLayerManager::AllBinaryGameLayerManager;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameLayerManager {
    pub base: AllBinaryGameLayerManager,
    pub geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>,
    pub geographicMapCellTypeArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>>,
    pub layout: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGameLayerManager
impl crate::java::lang::JavaCycles::JavaTrace for GDGameLayerManager {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.geographicMapInterfaceArray, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.geographicMapCellTypeArray, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.geographicMapInterfaceArray);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.geographicMapCellTypeArray);
    }
}

pub static mut GDGameLayerManager_MAX_LEVEL: std::cell::LazyCell<i32> = std::cell::LazyCell::new(|| 7);
impl GeographicMapCompositeInterface for GDGameLayerManager {
    fn geographicMapCellTypeArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>> { Self::geographicMapCellTypeArray(self) }
    fn getGeographicMapInterface(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>> { Self::getGeographicMapInterface(self) }
    fn setGeographicMapInterface(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>) { Self::setGeographicMapInterface(self, geographicMapInterfaceArray) }
}

impl GDGameLayerManager {
    

    pub fn new_struct(mut backgroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut foregroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut gameInfo: Option<Rc<RefCell<GameInfo>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(backgroundBasicColor, foregroundBasicColor, gameInfo);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut backgroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut foregroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut gameInfo: Option<Rc<RefCell<GameInfo>>>) {
        let this: &mut Self = self;
    this.base.init_struct(backgroundBasicColor.clone(), foregroundBasicColor.clone(), gameInfo.clone());
        this.geographicMapInterfaceArray = crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY.with(Clone::clone).clone();
        this.geographicMapCellTypeArray = crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY.with(Clone::clone).clone();
        this.layout = 0;
        // super(...) is in the struct literal above
    }

    pub fn new(mut backgroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut foregroundBasicColor: Option<Rc<RefCell<BasicColor>>>, mut gameInfo: Option<Rc<RefCell<GameInfo>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(backgroundBasicColor, foregroundBasicColor, gameInfo);
        this
    }
    

    // throws Exception
    pub fn remove(&mut self, mut layerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) {
        if crate::java::lang::JavaSelf::java_is_null(&(layerInterface)) {
            jcall!(self.logUtil).putF(String::from("Remove: null"), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("remove"));
            return;
        }
        { let java_arguments = (layerInterface.clone(),); self.base.remove(java_arguments.0) };
    }
    

    pub fn getGeographicMapInterface(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>> {
        return self.geographicMapInterfaceArray.clone();
    }
    

    pub fn setGeographicMapInterface(&mut self, mut geographicMapInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>>>) {
        let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
        jcall!(self.logUtil).putF(format!("{}{}", ({ let java_field = jcall!(commonStrings).START.clone(); java_field }), self), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone());
        self.geographicMapInterfaceArray = geographicMapInterfaceArray.clone();
        self.geographicMapCellTypeArray = { let java_value = (vec![None; ((self.geographicMapInterfaceArray.len() as i32)) as usize]).clone(); java_value };
        let mut geographicMapEventHandler: Option<Rc<RefCell<GeographicMapEventHandler>>> = GeographicMapEventHandler::getInstance();
        jcall!(geographicMapEventHandler).fireEvent();
        { let java_arguments = (); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeAllListeners(jcall!(geographicMapEventHandler)) };
    }
    

    pub fn geographicMapCellTypeArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellTypeDyn>>>> {
        return self.geographicMapCellTypeArray.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn GeographicMapCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn GeographicMapCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayerManager AllBinaryGameLayerManager AllBinaryLayerManager LayerManager ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayerManager AllBinaryGameLayerManager AllBinaryLayerManager LayerManager ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayerManager AllBinaryGameLayerManager AllBinaryLayerManager LayerManager ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayerManager AllBinaryGameLayerManager AllBinaryLayerManager LayerManager ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::LayerManager::LayerManagerDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: AllBinaryGameLayerManager::default_struct(),
            geographicMapInterfaceArray: Vec::new(),
            geographicMapCellTypeArray: Vec::new(),
            layout: 0,
        }
    }
}
impl std::ops::Deref for GDGameLayerManager {
    type Target = AllBinaryGameLayerManager;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameLayerManager {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn for GDGameLayerManager {
    fn as_AllBinaryGameLayerManager(&self) -> &crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager { &self.base }
    fn as_AllBinaryGameLayerManager_mut(&mut self) -> &mut crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager { &mut self.base }
}
impl crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn for GDGameLayerManager {
    fn as_AllBinaryLayerManager(&self) -> &crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager { &self.base.base }
    fn as_AllBinaryLayerManager_mut(&mut self) -> &mut crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager { &mut self.base.base }
}
impl crate::org::allbinary::layer::LayerManager::LayerManagerDyn for GDGameLayerManager {
    fn as_LayerManager(&self) -> &crate::org::allbinary::layer::LayerManager::LayerManager { &self.base.base.base }
    fn as_LayerManager_mut(&mut self) -> &mut crate::org::allbinary::layer::LayerManager::LayerManager { &mut self.base.base.base }
    fn append(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) { crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager::append(crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn::as_AllBinaryLayerManager_mut(self), p1) }
    fn appendAt(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, p2: i32) { crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager::appendAt(crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn::as_AllBinaryLayerManager_mut(self), p1, p2) }
    fn remove(&mut self, mut layerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>) { Self::remove(self, layerInterface) }
    fn cleanup(&mut self) { crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager::cleanup(crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn::as_AllBinaryLayerManager_mut(self)) }
}


