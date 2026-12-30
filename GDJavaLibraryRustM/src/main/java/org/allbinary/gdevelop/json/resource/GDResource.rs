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
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDResource {
    pub kind: String,
    pub name: String,
    pub metadata: String,
    pub originName: String,
    pub originIdentifier: String,
    pub userAdded: bool,
    pub fileAsString: String,
}


impl GDResource {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            kind: String::new(),
            name: String::new(),
            metadata: String::new(),
            originName: String::new(),
            originIdentifier: String::new(),
            userAdded: false,
            fileAsString: String::new(),
        };
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.kind = kind.clone();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        this.metadata = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).METADATA.clone(); java_field }).clone())).clone(); java_value };
        this.userAdded = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).USER_ADDED.clone(); java_field }).clone())).clone(); java_value };
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).ORIGIN.clone(); java_field }).clone()) {
            let mut originJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).ORIGIN.clone(); java_field }).clone());
            this.originName = { let java_value = (jcall!(originJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
            this.originIdentifier = { let java_value = (jcall!(originJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).IDENTIFIER.clone(); java_field }).clone())).clone(); java_value };
        } else {
            this.originName = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field })).clone(); java_value }.clone();
            this.originIdentifier = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field })).clone(); java_value }.clone();
        }
        this.fileAsString = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).FILE.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(kind, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            kind: String::new(),
            name: String::new(),
            metadata: String::new(),
            originName: String::new(),
            originIdentifier: String::new(),
            userAdded: false,
            fileAsString: String::new(),
        }
    }
}

