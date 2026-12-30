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
// package org.allbinary.game.layer.form
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use super::GDFormInput::GDFormInput;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDFormInputProcessor {
}

pub static GDFormInputProcessor_instance: crate::JavaStatic<Option<Rc<RefCell<GDFormInputProcessor>>>> = crate::JavaStatic::new(|| GDFormInputProcessor::new());

impl GDFormInputProcessor {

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
    

    pub fn getInstance() -> Option<Rc<RefCell<GDFormInputProcessor>>> {
        return GDFormInputProcessor_instance.with(Clone::clone).clone();
    }
    

    pub fn append(&mut self, mut gdFormInput: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::form::GDFormInput::GDFormInputDyn>>>) {
    }
    

    pub fn open(&mut self) {
    }
    

    pub fn close(&mut self) {
    }
    

    pub fn reset(&mut self) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

