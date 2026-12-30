// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::json::JSONObject::JSONObject;
use super::GDResource::GDResource;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDVideoResource {
    pub base: GDResource,
}


impl GDVideoResource {
    

    pub fn new_struct(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDResource::new_struct(kind.clone(), jsonObject.clone()),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(kind, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDResource::default_struct(),
        }
    }
}
impl std::ops::Deref for GDVideoResource {
    type Target = GDResource;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDVideoResource {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



