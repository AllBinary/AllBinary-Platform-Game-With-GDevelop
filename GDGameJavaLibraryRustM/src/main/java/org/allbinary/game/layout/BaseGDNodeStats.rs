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
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct BaseGDNodeStats {
}


impl BaseGDNodeStats {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
    }
    

    pub fn push(&mut self, mut index: i32, mut name: i32) {
    }
    

    pub fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait BaseGDNodeStatsDyn: std::any::Any {
    fn as_BaseGDNodeStats(&self) -> &BaseGDNodeStats;
    fn as_BaseGDNodeStats_mut(&mut self) -> &mut BaseGDNodeStats;
    fn reset(&mut self) { BaseGDNodeStats::reset(self.as_BaseGDNodeStats_mut()) }
    fn push(&mut self, mut index: i32, mut name: i32) { BaseGDNodeStats::push(self.as_BaseGDNodeStats_mut(), index, name) }
    fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) { BaseGDNodeStats::log(self.as_BaseGDNodeStats_mut(), stringBuilder, anyType) }
}
impl BaseGDNodeStatsDyn for BaseGDNodeStats {
    fn as_BaseGDNodeStats(&self) -> &BaseGDNodeStats { self }
    fn as_BaseGDNodeStats_mut(&mut self) -> &mut BaseGDNodeStats { self }
}


