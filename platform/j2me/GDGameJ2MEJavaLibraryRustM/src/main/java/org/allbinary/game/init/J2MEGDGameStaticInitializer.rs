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
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::javax::microedition::lcdui::CommandListener::CommandListener;
use crate::org::allbinary::game::configuration::GDGameGameFeatures::GDGameGameFeatures;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::java::lang::Exception::*;
use super::GDGameStaticInitializer::GDGameStaticInitializer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct J2MEGDGameStaticInitializer {
    pub base: GDGameStaticInitializer,
    pub platformGameInitialized: bool,
}


impl J2MEGDGameStaticInitializer {
    

    pub fn new_struct(mut resourceInitializationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>>>, mut portion: i32) -> Self {
        let mut this = Self {
            base: GDGameStaticInitializer::new_struct(resourceInitializationArray.clone(), portion.clone()),
            platformGameInitialized: false,
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut resourceInitializationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>>>, mut portion: i32) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(resourceInitializationArray, portion)))))
    }
    

    // throws Exception
    pub fn initKey(&mut self, mut portion: i32) {
        { let java_arguments = (portion.clone(),); self.base.initKey(java_arguments.0) };
    }
    

    // throws Exception
    pub fn init(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>, mut level: i32) {
        { let java_arguments = (abeClientInformation.clone(), commandListener.clone(), level.clone(),); self.base.init(java_arguments.0, java_arguments.1, java_arguments.2) };
        if self.isPlatformGameInitialized() {
            return;
        }
        self.setPlatformGameInitialized(true);
        jcall!(ProgressCanvasFactory::getInstance()).addNormalPortion(50, String::from("Game Options"));
        jcall!(GDGameGameFeatures::new()).init();
    }
    

    pub fn setPlatformGameInitialized(&mut self, mut platformGameInitialized: bool) {
        self.platformGameInitialized = platformGameInitialized.clone();
    }
    

    pub fn isPlatformGameInitialized(&mut self) -> bool {
        return self.platformGameInitialized.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDGameStaticInitializer::default_struct(),
            platformGameInitialized: false,
        }
    }
}
impl std::ops::Deref for J2MEGDGameStaticInitializer {
    type Target = GDGameStaticInitializer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for J2MEGDGameStaticInitializer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn for J2MEGDGameStaticInitializer {
    fn as_GDGameStaticInitializer(&self) -> &crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer { &self.base }
    fn as_GDGameStaticInitializer_mut(&mut self) -> &mut crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer { &mut self.base }
}
impl crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn for J2MEGDGameStaticInitializer {
    fn as_BaseGameInitialization(&self) -> &crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitialization { &self.base.base.base }
    fn as_BaseGameInitialization_mut(&mut self) -> &mut crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitialization { &mut self.base.base.base }
    fn initKey(&mut self, mut portion: i32) { Self::initKey(self, portion) }
}
impl crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn for J2MEGDGameStaticInitializer {
    fn as_CommonGameInitialization(&self) -> &crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitialization { &self.base.base }
    fn as_CommonGameInitialization_mut(&mut self) -> &mut crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitialization { &mut self.base.base }
    fn initGame(&mut self) { crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer::initGame(crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn::as_GDGameStaticInitializer_mut(self)) }
}
impl crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface for J2MEGDGameStaticInitializer {
    fn init(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>, mut level: i32) { Self::init(self, abeClientInformation, commandListener, level) }
}


