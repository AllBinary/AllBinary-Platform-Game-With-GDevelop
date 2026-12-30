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
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDEditorSettings::GDEditorSettings;
use super::GDProjectStrings::GDProjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDIdeLayout {
    pub editorSettings: Option<Rc<RefCell<GDEditorSettings>>>,
    pub objectsGroups: Option<Rc<RefCell<JSONArray>>>,
}


impl GDIdeLayout {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            editorSettings: None,
            objectsGroups: None,
        };
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.editorSettings = { let java_value = (GDEditorSettings::new({ let java_argument = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).EDITOR_SETTINGS.clone(); java_field }).clone()); java_argument })).clone(); java_value };
        this.objectsGroups = { let java_value = (jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).OBJECT_GROUPS.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            editorSettings: None,
            objectsGroups: None,
        }
    }
}

