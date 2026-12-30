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
// package org.allbinary.game.gd.input
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::GameKeyFactory::GameKeyFactory;
use crate::org::allbinary::game::input::mapping::GameInputMapping::GameInputMapping;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameGameInputMappingFactory {
    pub gameInputMappingArray: Vec<Option<Rc<RefCell<GameInputMapping>>>>,
}

pub static GDGameGameInputMappingFactory_SINGLETON: crate::JavaStatic<Option<Rc<RefCell<GDGameGameInputMappingFactory>>>> = crate::JavaStatic::new(|| GDGameGameInputMappingFactory::new());

impl GDGameGameInputMappingFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDGameGameInputMappingFactory>>> {
        return GDGameGameInputMappingFactory_SINGLETON.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            gameInputMappingArray: Vec::new(),
        };
        this.gameInputMappingArray = vec![None; (7) as usize];
        let mut gameKeyFactory: Option<Rc<RefCell<GameKeyFactory>>> = GameKeyFactory::getInstance();
        this.gameInputMappingArray[(0) as usize] = GameInputMapping::new(String::from("Fire"), ({ let java_field = jcall!(gameKeyFactory).KEY_NUM1.clone(); java_field }).clone());
        this.gameInputMappingArray[(1) as usize] = GameInputMapping::new(String::from("Up"), ({ let java_field = jcall!(gameKeyFactory).UP.clone(); java_field }).clone());
        this.gameInputMappingArray[(2) as usize] = GameInputMapping::new(String::from("Left"), ({ let java_field = jcall!(gameKeyFactory).LEFT.clone(); java_field }).clone());
        this.gameInputMappingArray[(3) as usize] = GameInputMapping::new(String::from("Right"), ({ let java_field = jcall!(gameKeyFactory).RIGHT.clone(); java_field }).clone());
        this.gameInputMappingArray[(4) as usize] = GameInputMapping::new(String::from("Down"), ({ let java_field = jcall!(gameKeyFactory).DOWN.clone(); java_field }).clone());
        this.gameInputMappingArray[(5) as usize] = GameInputMapping::new(String::from("Zoom Out"), ({ let java_field = jcall!(gameKeyFactory).KEY_NUM3.clone(); java_field }).clone());
        this.gameInputMappingArray[(6) as usize] = GameInputMapping::new(String::from("Zoom In"), ({ let java_field = jcall!(gameKeyFactory).KEY_NUM0.clone(); java_field }).clone());
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn get(&mut self) -> Vec<Option<Rc<RefCell<GameInputMapping>>>> {
        return self.gameInputMappingArray.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            gameInputMappingArray: Vec::new(),
        }
    }
}

