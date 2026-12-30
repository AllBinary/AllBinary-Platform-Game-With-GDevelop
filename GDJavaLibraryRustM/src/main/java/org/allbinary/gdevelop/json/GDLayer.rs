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
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

fn java_string_hash(text: &str) -> i32 {
    text.chars().fold(0i32, |hash, character| hash.wrapping_mul(31).wrapping_add(character as i32))
}

pub struct GDLayer {
    pub name: String,
    pub isVisible: bool,
    pub isLightingLayer: bool,
    pub followBaseLayerCamera: bool,
    pub ambientLightBasicColor: Option<Rc<RefCell<BasicColor>>>,
    pub cameraList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub effectsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDLayer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(jsonObject);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) {
        let this: &mut Self = self;
        this.cameraList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.effectsList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut name: String = String::new();
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone()) {
            name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        } else {
            name = { let java_value = (format!("{:x}", (this.hashCode()) as i32)).clone(); java_value };
        }
        this.name = name.clone();
        let mut isVisible: bool = false;
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).VISIBILITY.clone(); java_field }).clone()) {
            isVisible = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).VISIBILITY.clone(); java_field }).clone())).clone(); java_value };
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible.clone();
        let mut isLightingLayer: bool = false;
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).IS_LIGHTING_LAYER.clone(); java_field }).clone()) {
            isLightingLayer = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).IS_LIGHTING_LAYER.clone(); java_field }).clone())).clone(); java_value };
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer.clone();
        let mut followBaseLayerCamera: bool = false;
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).FOLLOW_BASE_LAYER_CAMERA.clone(); java_field }).clone()) {
            followBaseLayerCamera = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).FOLLOW_BASE_LAYER_CAMERA.clone(); java_field }).clone())).clone(); java_value };
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera.clone();
        let mut ambientLightBasicColor: Option<Rc<RefCell<BasicColor>>> = None;
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).AMBIENT_LIGHT_COLOR_R.clone(); java_field }).clone()) {
            ambientLightBasicColor = { let java_value = (jcall!(BasicColorFactory::getInstance()).createInstanceARGB({ let java_argument = ({ let java_field = jcall!(BasicColorUtil::getInstance()).ALPHA.clone(); java_field }).clone(); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).AMBIENT_LIGHT_COLOR_R.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).AMBIENT_LIGHT_COLOR_G.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).AMBIENT_LIGHT_COLOR_B.clone(); java_field }).clone()); java_argument }, this.name.clone())).clone(); java_value };
        } else {
            ambientLightBasicColor = { let java_value = (({ let java_field = jcall!(BasicColorFactory::getInstance()).BLACK.clone(); java_field })).clone(); java_value }.clone();
        }
        this.ambientLightBasicColor = ambientLightBasicColor.clone();
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).CAMERAS.clone(); java_field }).clone()) {
            let mut camerasJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).CAMERAS.clone(); java_field }).clone());
            let mut size: i32 = jcall!(camerasJSONArray).length();
            let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
            for index in (0..size) {
                nextJSONObject = { let java_value = (jcall!(camerasJSONArray).getJSONObject(index.clone())).clone(); java_value };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDLayer::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.cameraList), java_arguments.0) };
            }
        }
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(jsonObject);
        this
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDLayer ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            name: String::new(),
            isVisible: false,
            isLightingLayer: false,
            followBaseLayerCamera: false,
            ambientLightBasicColor: None,
            cameraList: None,
            effectsList: None,
        }
    }
}

