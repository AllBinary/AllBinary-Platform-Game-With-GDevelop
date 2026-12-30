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
use crate::org::allbinary::logic::string::StringUtil::StringUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDTypeFactory {
    pub STRING: String,
    pub NUMBER: String,
    pub BOOLEAN: String,
    pub STRUCTURE: String,
    pub ARRAY: String,
}

pub static GDTypeFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDTypeFactory>>>> = crate::JavaStatic::new(|| GDTypeFactory::new());

impl GDTypeFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            STRING: String::new(),
            NUMBER: String::new(),
            BOOLEAN: String::new(),
            STRUCTURE: String::new(),
            ARRAY: String::new(),
        };
        this.STRING = String::from("String");
        this.NUMBER = String::from("Number");
        this.BOOLEAN = String::from("Boolean");
        this.STRUCTURE = String::from("Structure");
        this.ARRAY = String::from("Array");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDTypeFactory>>> {
        return GDTypeFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn get(&mut self, mut r#type: String) -> String {
        if (self.STRING.cmp(&r#type.clone()) as i32) == 0 {
            return self.STRING.clone();
        } else if (self.NUMBER.cmp(&r#type.clone()) as i32) == 0 {
            return self.NUMBER.clone();
        } else if (self.BOOLEAN.cmp(&r#type.clone()) as i32) == 0 {
            return self.BOOLEAN.clone();
        } else if (self.STRUCTURE.cmp(&r#type.clone()) as i32) == 0 {
            return self.STRUCTURE.clone();
        } else if (self.ARRAY.cmp(&r#type.clone()) as i32) == 0 {
            return self.ARRAY.clone();
        }
        return ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone();
    }
    

    pub fn isPrimitive(&mut self, mut r#type: String) -> bool {
        if self.STRING == r#type {
            return true;
        } else if self.NUMBER == r#type {
            return true;
        } else if self.BOOLEAN == r#type {
            return true;
        }
        return false;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            STRING: String::new(),
            NUMBER: String::new(),
            BOOLEAN: String::new(),
            STRUCTURE: String::new(),
            ARRAY: String::new(),
        }
    }
}

