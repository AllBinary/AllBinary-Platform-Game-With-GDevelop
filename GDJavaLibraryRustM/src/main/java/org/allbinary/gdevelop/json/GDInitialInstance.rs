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
use crate::org::allbinary::util::ABHashMap::ABHashMap;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;
use super::GDVariable::GDVariable;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDInitialInstance {
    pub numberPropertiesMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub stringPropertiesMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub name: String,
    pub x: f64,
    pub y: f64,
    pub angle: f64,
    pub zOrder: i32,
    pub layer: String,
    pub personalizedSize: bool,
    pub width: f64,
    pub height: f64,
    pub initialVariableList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub persistentUuid: String,
}


impl GDInitialInstance {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            numberPropertiesMap: None,
            stringPropertiesMap: None,
            name: String::new(),
            x: 0.0,
            y: 0.0,
            angle: 0.0,
            zOrder: 0,
            layer: String::new(),
            personalizedSize: false,
            width: 0.0,
            height: 0.0,
            initialVariableList: None,
            persistentUuid: String::new(),
        };
        this.numberPropertiesMap = ABHashMap::new();
        this.stringPropertiesMap = ABHashMap::new();
        this.initialVariableList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        this.x = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).X.clone(); java_field }).clone())).clone(); java_value };
        this.y = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).Y.clone(); java_field }).clone())).clone(); java_value };
        this.angle = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).ANGLE.clone(); java_field }).clone())).clone(); java_value };
        this.zOrder = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).Z_ORDER.clone(); java_field }).clone())).clone(); java_value };
        this.personalizedSize = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).CUSTOM_SIZE.clone(); java_field }).clone())).clone(); java_value };
        this.layer = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).LAYER.clone(); java_field }).clone())).clone(); java_value };
        this.width = { let java_value = ((if this.personalizedSize || jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).WIDTH.clone(); java_field }).clone()) { jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).WIDTH.clone(); java_field }).clone()) } else { 0 })).clone(); java_value };
        this.height = { let java_value = ((if this.personalizedSize || jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).HEIGHT.clone(); java_field }).clone()) { jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).HEIGHT.clone(); java_field }).clone()) } else { 0 })).clone(); java_value };
        this.persistentUuid = { let java_value = ((if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).PERSISTED_UUID.clone(); java_field }).clone()) { jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).PERSISTED_UUID.clone(); java_field }).clone()) } else { String::from("") })).clone(); java_value };
        let mut numberPropertiesJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).NUMBER_PROPERTIES.clone(); java_field }).clone());
        let mut size: i32 = jcall!(numberPropertiesJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        let mut name: String = String::new();
        let mut valueAsDouble: Option<f64> = None;
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(numberPropertiesJSONArray).getJSONObject(index.clone())).clone(); java_value };
            name = { let java_value = (jcall!(nextJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
            valueAsDouble = { let java_value = (jcall!(nextJSONObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this.numberPropertiesMap).put(crate::java_into_object(name.clone()), crate::java_into_object((valueAsDouble.clone()).expect("NullPointerException")));
        }
        let mut stringPropertiesJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).STRING_PROPERTIES.clone(); java_field }).clone());
        size = { let java_value = (jcall!(stringPropertiesJSONArray).length()).clone(); java_value };
        let mut value: String = String::new();
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(stringPropertiesJSONArray).getJSONObject(index.clone())).clone(); java_value };
            name = { let java_value = (jcall!(nextJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
            value = { let java_value = (jcall!(nextJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
            jcall!(this.stringPropertiesMap).put(crate::java_into_object(name.clone()), crate::java_into_object(value.clone()));
        }
        let mut variableJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).INITIAL_VARIABLE.clone(); java_field }).clone());
        size = { let java_value = (jcall!(variableJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDVariable::new({ let java_argument = jcall!(variableJSONArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.initialVariableList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            numberPropertiesMap: None,
            stringPropertiesMap: None,
            name: String::new(),
            x: 0.0,
            y: 0.0,
            angle: 0.0,
            zOrder: 0,
            layer: String::new(),
            personalizedSize: false,
            width: 0.0,
            height: 0.0,
            initialVariableList: None,
            persistentUuid: String::new(),
        }
    }
}

