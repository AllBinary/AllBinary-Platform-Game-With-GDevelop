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
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDPoint::GDPoint;
use super::GDPolygon2d::GDPolygon2d;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSprite {
    pub hasCustomCollisionMask: bool,
    pub imageAsString: String,
    pub pointList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub originPoint: Option<Rc<RefCell<GDPoint>>>,
    pub centerPoint: Option<Rc<RefCell<GDPoint>>>,
    pub polygon2dList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDSprite {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            hasCustomCollisionMask: false,
            imageAsString: String::new(),
            pointList: None,
            originPoint: None,
            centerPoint: None,
            polygon2dList: None,
        };
        this.pointList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.polygon2dList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut projectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.hasCustomCollisionMask = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(projectStrings).HAS_CUSTOM_COLLISION_MASK.clone(); java_field }).clone())).clone(); java_value };
        this.imageAsString = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(projectStrings).IMAGE.clone(); java_field }).clone())).clone(); java_value };
        let mut jsonArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(projectStrings).POINTS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(jsonArray).length();
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDPoint::new({ let java_argument = jcall!(jsonArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.pointList), java_arguments.0) };
        }
        this.originPoint = { let java_value = (GDPoint::new({ let java_argument = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(projectStrings).ORIGIN_POINTS.clone(); java_field }).clone()); java_argument })).clone(); java_value };
        this.centerPoint = { let java_value = (GDPoint::new({ let java_argument = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(projectStrings).CENTER_POINTS.clone(); java_field }).clone()); java_argument })).clone(); java_value };
        let mut polygon2dJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(projectStrings).CUSTOM_COLLISION_MASK.clone(); java_field }).clone());
        let mut size2: i32 = jcall!(polygon2dJSONArray).length();
        for index in (0..size2) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDPolygon2d::new({ let java_argument = jcall!(polygon2dJSONArray).getJSONArray(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.polygon2dList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            hasCustomCollisionMask: false,
            imageAsString: String::new(),
            pointList: None,
            originPoint: None,
            centerPoint: None,
            polygon2dList: None,
        }
    }
}

