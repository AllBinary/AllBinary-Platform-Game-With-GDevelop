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
use crate::java::lang::RuntimeException::*;
use super::GDObject::GDObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDObjectFactory {
}


impl GDObjectFactory {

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
    

    pub fn get(&mut self, mut width: i32, mut height: i32, mut name: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDObjectFactoryDyn: std::any::Any {
    fn as_GDObjectFactory(&self) -> &GDObjectFactory;
    fn as_GDObjectFactory_mut(&mut self) -> &mut GDObjectFactory;
    fn get(&mut self, mut width: i32, mut height: i32, mut name: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> { GDObjectFactory::get(self.as_GDObjectFactory_mut(), width, height, name) }
}
impl GDObjectFactoryDyn for GDObjectFactory {
    fn as_GDObjectFactory(&self) -> &GDObjectFactory { self }
    fn as_GDObjectFactory_mut(&mut self) -> &mut GDObjectFactory { self }
}


