// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDEvent {
    pub r#type: String,
}

pub static GDEvent_NULL_GDEVENT: crate::JavaStatic<Option<Rc<RefCell<GDEvent>>>> = crate::JavaStatic::new(|| GDEvent::new({ let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone(); java_argument }, unsafe { crate::org::json::JSONObject::JSONObject_NULL_JSONOBJECT.clone() }.clone()));

impl GDEvent {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            r#type: String::new(),
        };
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.r#type = r#type.clone();
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            r#type: String::new(),
        }
    }
}

