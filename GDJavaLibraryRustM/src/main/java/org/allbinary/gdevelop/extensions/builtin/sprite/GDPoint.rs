// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDPoint {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub name: String,
    pub automatic: bool,
    pub x: i32,
    pub y: i32,
}


impl GDPoint {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            logUtil: None,
            name: String::new(),
            automatic: false,
            x: 0,
            y: 0,
        };
        this.logUtil = LogUtil::getInstance();
        let mut projectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut automatic: bool = false;
        if jcall!(jsonObject).has(({ let java_field = jcall!(projectStrings).AUTOMATIC.clone(); java_field }).clone()) {
            automatic = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(projectStrings).AUTOMATIC.clone(); java_field }).clone())).clone(); java_value };
        }
        this.automatic = automatic.clone();
        this.x = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).X.clone(); java_field }).clone())).clone(); java_value };
        this.y = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).Y.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            name: String::new(),
            automatic: false,
            x: 0,
            y: 0,
        }
    }
}

