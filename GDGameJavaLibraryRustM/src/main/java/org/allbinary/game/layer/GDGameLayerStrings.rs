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

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameLayerStrings {
    pub ADD_FORCE_AL: String,
    pub LENGTH: String,
    pub MULTIPLE_TIMES: String,
}

pub static GDGameLayerStrings_instance: crate::JavaStatic<Option<Rc<RefCell<GDGameLayerStrings>>>> = crate::JavaStatic::new(|| GDGameLayerStrings::new());

impl GDGameLayerStrings {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            ADD_FORCE_AL: String::new(),
            LENGTH: String::new(),
            MULTIPLE_TIMES: String::new(),
        };
        this.ADD_FORCE_AL = String::from("AddForceUsingPolarCoordinates");
        this.LENGTH = String::from("length: ");
        this.MULTIPLE_TIMES = String::from("Attempting to add to cache more than 1 time: ");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDGameLayerStrings>>> {
        return GDGameLayerStrings_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            ADD_FORCE_AL: String::new(),
            LENGTH: String::new(),
            MULTIPLE_TIMES: String::new(),
        }
    }
}

