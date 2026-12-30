// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub trait GDGameLayerItemStateListener: std::any::Any + crate::java::lang::Object::JavaObjectToString {
    

    fn itemStateChanged(&mut self, gameLayerAsItem: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>);
}


