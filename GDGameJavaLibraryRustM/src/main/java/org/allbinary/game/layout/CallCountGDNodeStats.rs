// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonSeps::CommonSeps;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct CallCountGDNodeStats {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub TOTAL_CALLS: String,
    pub SIZE: i32,
    pub totalCalls: Vec<Vec<i64>>,
}


impl CallCountGDNodeStats {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
            TOTAL_CALLS: String::new(),
            SIZE: 0,
            totalCalls: Vec::new(),
        };
        this.logUtil = LogUtil::getInstance();
        this.TOTAL_CALLS = String::from("total calls: ");
        this.SIZE = 16;
        this.totalCalls = vec![vec![0_i64; (15000) as usize]; (this.SIZE) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn reset(&mut self) {
        for index2 in (0..self.SIZE) {
            for index in (0..15000) {
                { let java_index0 = (index2) as usize; { let java_index = (index) as usize; self.totalCalls[java_index0][java_index] = 0_i64; } };
            }
        }
    }
    

    pub fn push(&mut self, mut index: i32, mut name: i32) {
        self.totalCalls[(index) as usize][(name) as usize] += 1;
    }
    

    pub fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>) {
        let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
        let mut commonSeps: Option<Rc<RefCell<CommonSeps>>> = CommonSeps::getInstance();
        { let java_receiver = stringBuilder.clone(); let java_arguments = (0, jcall!(stringBuilder).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
        jcall!(stringBuilder).append(self.TOTAL_CALLS.clone());
        for index in (0..self.SIZE) {
            for index2 in (0..15000) {
                if self.totalCalls[(index) as usize][(index2) as usize] > 20_i64 {
                    jcall!(stringBuilder).appendint(index.clone());
                    jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone());
                    jcall!(stringBuilder).appendint(index2.clone());
                    jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone());
                    jcall!(stringBuilder).appendlong(self.totalCalls[(index) as usize][(index2) as usize].clone());
                }
            }
        }
        jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).NEW_LINE.clone(); java_field }).clone());
        if ({ let java_value = jcall!(stringBuilder).length(); java_value }) > (self.TOTAL_CALLS.chars().count() as i32) + 1 {
            { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(stringBuilder).toString(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " CallCountGDNodeStats ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            TOTAL_CALLS: String::new(),
            SIZE: 0,
            totalCalls: Vec::new(),
        }
    }
}

