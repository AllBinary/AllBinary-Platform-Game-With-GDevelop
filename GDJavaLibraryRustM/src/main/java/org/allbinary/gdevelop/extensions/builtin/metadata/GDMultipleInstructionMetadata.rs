// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use super::GDExpressionMetadata::GDExpressionMetadata;
use super::GDInstructionMetadata::GDInstructionMetadata;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDMultipleInstructionMetadata {
    pub expression: Option<Rc<RefCell<GDExpressionMetadata>>>,
    pub conditionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>,
    pub actionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>,
}


impl GDMultipleInstructionMetadata {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut expression: Option<Rc<RefCell<GDExpressionMetadata>>>, mut conditionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>, mut actionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>) -> Self {
        let mut this = Self {
            expression: None,
            conditionInstructionMetadata: None,
            actionInstructionMetadata: None,
        };
        this.expression = expression.clone();
        this.conditionInstructionMetadata = conditionInstructionMetadata.clone();
        this.actionInstructionMetadata = actionInstructionMetadata.clone();
        this
    }

    pub fn new(mut expression: Option<Rc<RefCell<GDExpressionMetadata>>>, mut conditionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>, mut actionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(expression, conditionInstructionMetadata, actionInstructionMetadata))))
    }
    

    pub fn addParameter(&mut self, mut r#type: String, mut label: String, mut optionalObjectType: String, mut parameterIsOptional: bool) -> &mut Self {
        jcall!(self.expression).addParameter(r#type.clone(), label.clone(), optionalObjectType.clone(), parameterIsOptional.clone());
        jcall!(self.conditionInstructionMetadata).addParameter(r#type.clone(), label.clone(), optionalObjectType.clone(), parameterIsOptional.clone());
        jcall!(self.actionInstructionMetadata).addParameter(r#type.clone(), label.clone(), optionalObjectType.clone(), parameterIsOptional.clone());
        return self;
    }
    

    pub fn useStandardParameters(&mut self, mut r#type: String) -> &mut Self {
        jcall!(self.conditionInstructionMetadata).useStandardRelationalOperatorParameters(r#type.clone());
        jcall!(self.actionInstructionMetadata).useStandardOperatorParameters(r#type.clone());
        return self;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            expression: None,
            conditionInstructionMetadata: None,
            actionInstructionMetadata: None,
        }
    }
}

