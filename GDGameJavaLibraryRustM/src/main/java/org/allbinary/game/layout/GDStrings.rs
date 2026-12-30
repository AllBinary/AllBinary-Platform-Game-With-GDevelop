// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

pub struct GDStrings {
    pub CANVAS_NEW: String,
    pub SCENE_NEW: String,
    pub LONG_RUNNING_WHILE_LOOP: String,
}

pub static GDStrings_instance: crate::JavaStatic<Option<Rc<RefCell<GDStrings>>>> = crate::JavaStatic::new(|| GDStrings::new());

impl GDStrings {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            CANVAS_NEW: String::new(),
            SCENE_NEW: String::new(),
            LONG_RUNNING_WHILE_LOOP: String::new(),
        };
        this.CANVAS_NEW = String::from("Canvas is to new to process this action: ");
        this.SCENE_NEW = String::from("Scene is to new to process this action: ");
        this.LONG_RUNNING_WHILE_LOOP = String::from(" Long Running While Loop: ");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDStrings>>> {
        return GDStrings_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            CANVAS_NEW: String::new(),
            SCENE_NEW: String::new(),
            LONG_RUNNING_WHILE_LOOP: String::new(),
        }
    }
}

