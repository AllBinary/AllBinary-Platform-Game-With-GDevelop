// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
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

pub struct GDEventTypeFactory {
    pub COMMENT: String,
    pub FOR_EACH: String,
    pub FOR_EACH_CHILD: String,
    pub GROUP: String,
    pub LINK: String,
    pub REPEAT: String,
    pub STANDARD: String,
    pub WHILE: String,
}

pub static GDEventTypeFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDEventTypeFactory>>>> = crate::JavaStatic::new(|| GDEventTypeFactory::new());

impl GDEventTypeFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            COMMENT: String::new(),
            FOR_EACH: String::new(),
            FOR_EACH_CHILD: String::new(),
            GROUP: String::new(),
            LINK: String::new(),
            REPEAT: String::new(),
            STANDARD: String::new(),
            WHILE: String::new(),
        };
        this.COMMENT = String::from("BuiltinCommonInstructions::Comment");
        this.FOR_EACH = String::from("BuiltinCommonInstructions::ForEach");
        this.FOR_EACH_CHILD = String::from("BuiltinCommonInstructions::ForEachChild");
        this.GROUP = String::from("BuiltinCommonInstructions::Group");
        this.LINK = String::from("BuiltinCommonInstructions::Link");
        this.REPEAT = String::from("BuiltinCommonInstructions::Repeat");
        this.STANDARD = String::from("BuiltinCommonInstructions::Standard");
        this.WHILE = String::from("BuiltinCommonInstructions::While");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDEventTypeFactory>>> {
        return GDEventTypeFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn get(&mut self, mut r#type: String) -> String {
        if (r#type.cmp(&self.COMMENT.clone()) as i32) == 0 {
            return self.COMMENT.clone();
        } else if (r#type.cmp(&self.FOR_EACH.clone()) as i32) == 0 {
            return self.FOR_EACH.clone();
        } else if (self.FOR_EACH_CHILD == r#type.clone()) || (String::from("BuiltinCommonInstructions::ForEachChildVariable") == r#type.clone()) {
            return self.FOR_EACH_CHILD.clone();
        } else if (r#type.cmp(&self.GROUP.clone()) as i32) == 0 {
            return self.GROUP.clone();
        } else if (r#type.cmp(&self.LINK.clone()) as i32) == 0 {
            return self.LINK.clone();
        } else if (r#type.cmp(&self.REPEAT.clone()) as i32) == 0 {
            return self.REPEAT.clone();
        } else if (r#type.cmp(&self.STANDARD.clone()) as i32) == 0 {
            return self.STANDARD.clone();
        } else if (r#type.cmp(&self.WHILE.clone()) as i32) == 0 {
            return self.WHILE.clone();
        }
        return ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            COMMENT: String::new(),
            FOR_EACH: String::new(),
            FOR_EACH_CHILD: String::new(),
            GROUP: String::new(),
            LINK: String::new(),
            REPEAT: String::new(),
            STANDARD: String::new(),
            WHILE: String::new(),
        }
    }
}

