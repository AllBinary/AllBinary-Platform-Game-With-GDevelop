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
// package org.allbinary.game.configuration
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::game::configuration::GameConfigurationCentral::GameConfigurationCentral;
use crate::org::allbinary::game::configuration::GameConfigurationSingleton::GameConfigurationSingleton;
use crate::org::allbinary::game::configuration::feature::GameFeatureChoiceGroups::GameFeatureChoiceGroups;
use crate::org::allbinary::game::configuration::feature::GameFeatureFactory::GameFeatureFactory;
use crate::org::allbinary::game::configuration::feature::SensorFeatureFactory::SensorFeatureFactory;
use crate::org::allbinary::init::InitInterface::InitInterface;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameGameFeatures {
    pub GRAPHICS_OPTIONS: String,
}

impl InitInterface for GDGameGameFeatures {
    fn init(&mut self) { Self::init(self) }
}

impl GDGameGameFeatures {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            GRAPHICS_OPTIONS: String::new(),
        };
        this.GRAPHICS_OPTIONS = String::from("Graphics Options");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn init(&mut self) {
        let mut sensorFeatureFactory: Option<Rc<RefCell<SensorFeatureFactory>>> = SensorFeatureFactory::getInstance();
        let mut gameFeatureFactory: Option<Rc<RefCell<GameFeatureFactory>>> = GameFeatureFactory::getInstance();
        let mut gameConfigurationSingleton: Option<Rc<RefCell<GameConfigurationSingleton>>> = GameConfigurationSingleton::getInstance();
        let mut gameConfigurationCentral: Option<Rc<RefCell<GameConfigurationCentral>>> = GameConfigurationCentral::getInstance();
        jcall!(gameConfigurationSingleton).add(({ let java_field = jcall!(gameConfigurationCentral).VIBRATION.clone(); java_field }).clone());
        jcall!(gameConfigurationSingleton).add(({ let java_field = jcall!(gameConfigurationCentral).ORIENTATION.clone(); java_field }).clone());
        jcall!(gameConfigurationSingleton).add(({ let java_field = jcall!(gameConfigurationCentral).SPEED.clone(); java_field }).clone());
        let mut multipleList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(gameFeatureFactory).SOUND.clone(); java_field }).clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(multipleList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(gameFeatureFactory).SCREEN_SHAKE.clone(); java_field }).clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(multipleList), java_arguments.0) };
        jcall!(GameFeatureChoiceGroups::getMultipleInstance()).add(self.GRAPHICS_OPTIONS.clone(), multipleList.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            GRAPHICS_OPTIONS: String::new(),
        }
    }
}

