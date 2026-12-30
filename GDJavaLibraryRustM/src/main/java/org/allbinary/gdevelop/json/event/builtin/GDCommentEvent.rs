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
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::gdevelop::json::event::GDEvent::GDEvent;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCommentEvent {
    pub base: GDEvent,
    pub r: i32,
    pub g: i32,
    pub b: i32,
    pub textR: i32,
    pub textG: i32,
    pub textB: i32,
    pub comment1: String,
    pub comment2: String,
}


impl GDCommentEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDEvent::new_struct(r#type.clone(), jsonObject.clone()),
            r: 0,
            g: 0,
            b: 0,
            textR: 0,
            textG: 0,
            textB: 0,
            comment1: String::new(),
            comment2: String::new(),
        };
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut colorJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).COLOR.clone(); java_field }).clone());
        this.r = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).R.clone(); java_field }).clone())).clone(); java_value };
        this.g = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).G.clone(); java_field }).clone())).clone(); java_value };
        this.b = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).B.clone(); java_field }).clone())).clone(); java_value };
        this.textR = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).TEXT_R.clone(); java_field }).clone())).clone(); java_value };
        this.textG = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).TEXT_G.clone(); java_field }).clone())).clone(); java_value };
        this.textB = { let java_value = (jcall!(colorJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).TEXT_B.clone(); java_field }).clone())).clone(); java_value };
        this.comment1 = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).COMMENT.clone(); java_field }).clone())).clone(); java_value };
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).COMMENT2.clone(); java_field }).clone()) {
            this.comment2 = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).COMMENT2.clone(); java_field }).clone())).clone(); java_value };
        } else {
            this.comment2 = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field })).clone(); java_value }.clone();
        }
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDEvent::default_struct(),
            r: 0,
            g: 0,
            b: 0,
            textR: 0,
            textG: 0,
            textB: 0,
            comment1: String::new(),
            comment2: String::new(),
        }
    }
}
impl std::ops::Deref for GDCommentEvent {
    type Target = GDEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDCommentEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



