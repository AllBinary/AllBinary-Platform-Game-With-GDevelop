// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCamera {
    pub defaultSize: bool,
    pub defaultViewport: bool,
    pub x1: f64,
    pub y1: f64,
    pub x2: f64,
    pub y2: f64,
    pub width: f64,
    pub height: f64,
}


impl GDCamera {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            defaultSize: false,
            defaultViewport: false,
            x1: 0.0,
            y1: 0.0,
            x2: 0.0,
            y2: 0.0,
            width: 0.0,
            height: 0.0,
        };
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.defaultSize = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).DEFAULT_SIZE.clone(); java_field }).clone())).clone(); java_value };
        this.defaultViewport = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).DEFAULT_VIEWPORT.clone(); java_field }).clone())).clone(); java_value };
        this.width = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).WIDTH.clone(); java_field }).clone())).clone(); java_value };
        this.height = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).HEIGHT.clone(); java_field }).clone())).clone(); java_value };
        this.x1 = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VIEWPORT_LEFT.clone(); java_field }).clone())).clone(); java_value };
        this.y1 = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VIEWPORT_TOP.clone(); java_field }).clone())).clone(); java_value };
        this.x2 = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VIEWPORT_RIGHT.clone(); java_field }).clone())).clone(); java_value };
        this.y2 = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VIEWPORT_BOTTOM.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            defaultSize: false,
            defaultViewport: false,
            x1: 0.0,
            y1: 0.0,
            x2: 0.0,
            y2: 0.0,
            width: 0.0,
            height: 0.0,
        }
    }
}

