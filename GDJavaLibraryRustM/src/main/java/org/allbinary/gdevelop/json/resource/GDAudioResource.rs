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

pub struct GDAudioResource {
    pub base: GDResource,
    pub preloadAsSound: bool,
    pub preloadAsMusic: bool,
}


impl GDAudioResource {
    

    pub fn new_struct(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDResource::new_struct(kind.clone(), jsonObject.clone()),
            preloadAsSound: false,
            preloadAsMusic: false,
        };
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.preloadAsSound = { let java_value = (jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).PRELOAD_AS_SOUND.clone(); java_field }).clone()) && jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).PRELOAD_AS_SOUND.clone(); java_field }).clone())).clone(); java_value };
        this.preloadAsMusic = { let java_value = (jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).PRELOAD_AS_MUSIC.clone(); java_field }).clone()) && jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).PRELOAD_AS_MUSIC.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut kind: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(kind, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDResource::default_struct(),
            preloadAsSound: false,
            preloadAsMusic: false,
        }
    }
}
impl std::ops::Deref for GDAudioResource {
    type Target = GDResource;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDAudioResource {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



