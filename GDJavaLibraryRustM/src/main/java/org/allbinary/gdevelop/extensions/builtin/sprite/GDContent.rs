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
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDContent {
    pub tilemapJsonFile: String,
    pub tilesetJsonFile: String,
    pub tilemapAtlasImage: String,
    pub displayMode: String,
    pub layerIndex: i32,
    pub levelIndex: i32,
    pub animationSpeedScale: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub animationFps: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub directionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDContent {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            tilemapJsonFile: String::new(),
            tilesetJsonFile: String::new(),
            tilemapAtlasImage: String::new(),
            displayMode: String::new(),
            layerIndex: 0,
            levelIndex: 0,
            animationSpeedScale: None,
            animationFps: None,
            directionList: None,
        };
        this.directionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut projectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.tilemapJsonFile = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).TILEMAP_JSON_FILE.clone(); java_field }).clone())).clone(); java_value };
        this.tilesetJsonFile = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).TILESET_JSON_FILE.clone(); java_field }).clone())).clone(); java_value };
        this.tilemapAtlasImage = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).TILEMAP_ATLAS_IMAGE.clone(); java_field }).clone())).clone(); java_value };
        this.displayMode = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).DISPLAY_MODE.clone(); java_field }).clone())).clone(); java_value };
        this.layerIndex = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).LAYER_INDEX.clone(); java_field }).clone())).clone(); java_value };
        let mut levelIndex: i32 = 0;
        if jcall!(jsonObject).has(({ let java_field = jcall!(projectStrings).LEVEL_INDEX.clone(); java_field }).clone()) {
            levelIndex = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).LEVEL_INDEX.clone(); java_field }).clone())).clone(); java_value };
        }
        this.levelIndex = levelIndex.clone();
        this.animationSpeedScale = crate::java_into_object({ let java_value = (Some(({ let java_argument = jcall!(jsonObject).getDouble(({ let java_field = jcall!(projectStrings).ANIMATION_SPEED_SCALE.clone(); java_field }).clone()); java_argument }) as f64)).clone(); java_value });
        this.animationFps = crate::java_into_object({ let java_value = (Some(({ let java_argument = jcall!(jsonObject).getDouble(({ let java_field = jcall!(projectStrings).ANIMATION_FPS.clone(); java_field }).clone()); java_argument }) as f64)).clone(); java_value });
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            tilemapJsonFile: String::new(),
            tilesetJsonFile: String::new(),
            tilemapAtlasImage: String::new(),
            displayMode: String::new(),
            layerIndex: 0,
            levelIndex: 0,
            animationSpeedScale: None,
            animationFps: None,
            directionList: None,
        }
    }
}

