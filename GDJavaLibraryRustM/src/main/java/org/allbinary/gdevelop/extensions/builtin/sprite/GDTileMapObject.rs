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
use crate::org::allbinary::gdevelop::json::GDObject::GDObject;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::json::JSONObject::JSONObject;
use super::GDContent::GDContent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDTileMapObject {
    pub base: GDObject,
    pub content: Option<Rc<RefCell<GDContent>>>,
}


impl GDTileMapObject {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDObject::new_struct(r#type.clone(), jsonObject.clone()),
            content: None,
        };
        // super(...) is in the struct literal above
        let mut projectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut contentJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(projectStrings).CONTENT.clone(); java_field }).clone());
        this.content = GDContent::new(contentJSONObject.clone());
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject)))))
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDTileMapObject GDObject ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDTileMapObject GDObject ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDObject::default_struct(),
            content: None,
        }
    }
}
impl std::ops::Deref for GDTileMapObject {
    type Target = GDObject;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDTileMapObject {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn for GDTileMapObject {
    fn as_GDObject(&self) -> &crate::org::allbinary::gdevelop::json::GDObject::GDObject { &self.base }
    fn as_GDObject_mut(&mut self) -> &mut crate::org::allbinary::gdevelop::json::GDObject::GDObject { &mut self.base }
}


