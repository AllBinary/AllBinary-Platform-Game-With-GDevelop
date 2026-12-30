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
// package org.allbinary.game.layout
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

pub struct GDObjectStrings {
    pub GDOBJECT: String,
    pub NAME: String,
    pub GD_GAME_LAYER_WAS_NULL: String,
    pub CALLING_GDNODE: String,
}

pub static GDObjectStrings_instance: crate::JavaStatic<Option<Rc<RefCell<GDObjectStrings>>>> = crate::JavaStatic::new(|| GDObjectStrings::new());

impl GDObjectStrings {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            GDOBJECT: String::new(),
            NAME: String::new(),
            GD_GAME_LAYER_WAS_NULL: String::new(),
            CALLING_GDNODE: String::new(),
        };
        this.GDOBJECT = String::from("GDObject");
        this.NAME = String::from("name");
        this.GD_GAME_LAYER_WAS_NULL = String::from("GDGameLayer was null");
        this.CALLING_GDNODE = String::from(" calling GDNode: ");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDObjectStrings>>> {
        return GDObjectStrings_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            GDOBJECT: String::new(),
            NAME: String::new(),
            GD_GAME_LAYER_WAS_NULL: String::new(),
            CALLING_GDNODE: String::new(),
        }
    }
}

