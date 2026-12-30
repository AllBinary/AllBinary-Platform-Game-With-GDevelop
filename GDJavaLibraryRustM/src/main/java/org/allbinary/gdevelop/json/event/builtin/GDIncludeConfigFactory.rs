// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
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

pub struct GDIncludeConfigFactory {
    pub INCLUDE_ALL: i32,
    pub INCLUDE_EVENTS_GROUP: i32,
}

pub static GDIncludeConfigFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDIncludeConfigFactory>>>> = crate::JavaStatic::new(|| GDIncludeConfigFactory::new());

impl GDIncludeConfigFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            INCLUDE_ALL: 0,
            INCLUDE_EVENTS_GROUP: 0,
        };
        this.INCLUDE_ALL = 0;
        this.INCLUDE_EVENTS_GROUP = 1;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDIncludeConfigFactory>>> {
        return GDIncludeConfigFactory_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            INCLUDE_ALL: 0,
            INCLUDE_EVENTS_GROUP: 0,
        }
    }
}

