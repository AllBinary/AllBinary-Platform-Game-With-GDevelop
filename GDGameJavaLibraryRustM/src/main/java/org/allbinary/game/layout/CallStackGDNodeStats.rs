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

pub struct CallStackGDNodeStats {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub SIZE: i32,
    pub callStack: Vec<Vec<i32>>,
    pub total: i32,
}


impl CallStackGDNodeStats {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
            SIZE: 0,
            callStack: Vec::new(),
            total: 0,
        };
        this.logUtil = LogUtil::getInstance();
        this.SIZE = 16;
        this.callStack = vec![vec![0; (6000) as usize]; (this.SIZE) as usize];
        this.total = 0;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        for index2 in (0..self.SIZE) {
            for index in (0..self.total) {
                { let java_index0 = (index2) as usize; { let java_index = (index) as usize; self.callStack[java_index0][java_index] = 0; } };
            }
        }
        self.total = 0;
    }
    

    pub fn push(&mut self, mut index: i32, mut name: i32) {
        { let java_index0 = (index) as usize; { let java_index = ({ let value = self.total; self.total += 1; value }) as usize; self.callStack[java_index0][java_index] = name.clone(); } };
    }
    

    pub fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
        let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
        let mut commonSeps: Option<Rc<RefCell<CommonSeps>>> = CommonSeps::getInstance();
        { let java_receiver = stringBuilder.clone(); let java_arguments = (0, jcall!(stringBuilder).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
        for index2 in (0..self.total) {
            for index in (0..self.SIZE) {
                if self.callStack[(index) as usize][(index2) as usize] != 0 {
                    jcall!(stringBuilder).appendint(index2.clone());
                    jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone());
                    jcall!(stringBuilder).appendint(index.clone());
                    jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone());
                    jcall!(stringBuilder).appendint(self.callStack[(index) as usize][(index2) as usize].clone());
                    jcall!(stringBuilder).append(({ let java_field = jcall!(commonSeps).SEMICOLON.clone(); java_field }).clone());
                    if jcall!(stringBuilder).length() > 256 {
                        { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(stringBuilder).toString(), anyType.clone(), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
                        { let java_receiver = stringBuilder.clone(); let java_arguments = (0, jcall!(stringBuilder).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
                    }
                }
            }
        }
        if jcall!(stringBuilder).length() > 0 {
            { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(stringBuilder).toString(), anyType.clone(), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            SIZE: 0,
            callStack: Vec::new(),
            total: 0,
        }
    }
}

