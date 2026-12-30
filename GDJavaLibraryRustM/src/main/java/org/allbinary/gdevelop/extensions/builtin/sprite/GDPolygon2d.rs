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
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDPolygon2d {
    pub pointList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDPolygon2d {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonArray: Option<Rc<RefCell<JSONArray>>>) -> Self {
        let mut this = Self {
            pointList: None,
        };
        this.pointList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut pointFactory: Option<Rc<RefCell<PointFactory>>> = PointFactory::getInstance();
        let mut projectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut size: i32 = jcall!(jsonArray).length();
        let mut jsonObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            jsonObject = { let java_value = (jcall!(jsonArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference({ let java_receiver = pointFactory.clone(); let java_arguments = ({ let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).X.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(projectStrings).Y.clone(); java_field }).clone()); java_argument },); let java_result = jcall!(java_receiver).createXY(java_arguments.0, java_arguments.1); java_result }),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.pointList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut jsonArray: Option<Rc<RefCell<JSONArray>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonArray))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            pointList: None,
        }
    }
}

