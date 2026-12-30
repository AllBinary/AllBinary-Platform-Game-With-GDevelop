// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// The host decides whether and how to provide speech recognition. 
pub struct GDVoiceRecognition {
    pub status: String,
    pub error: String,
    pub result: String,
    pub success: bool,
    pub failed: bool,
}


impl GDVoiceRecognition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            status: String::new(),
            error: String::new(),
            result: String::new(),
            success: false,
            failed: false,
        };
        this.status = String::from("");
        this.error = String::from("");
        this.result = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn listen(&mut self, mut language: String) {
        self.reject(String::from("Speech recognition unavailable"));
    }
    

    pub fn begin(&mut self, mut message: String) {
        self.success = false;
        self.failed = false;
        self.error = String::from("");
        self.result = String::from("");
        self.status = message.clone();
    }
    

    pub fn reject(&mut self, mut message: String) {
        self.begin(message.clone());
        self.error = message.clone();
        self.failed = true;
    }
    

    pub fn recognized(&mut self, mut text: String) {
        self.begin(String::from("Recognized"));
        self.result = text.clone();
        self.success = true;
    }
    

    pub fn success(&mut self) -> bool {
        return self.success.clone();
    }
    

    pub fn failed(&mut self) -> bool {
        return self.failed.clone();
    }
    

    pub fn status(&mut self) -> String {
        return self.status.clone();
    }
    

    pub fn error(&mut self) -> String {
        return self.error.clone();
    }
    

    pub fn result(&mut self) -> String {
        return self.result.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            status: String::new(),
            error: String::new(),
            result: String::new(),
            success: false,
            failed: false,
        }
    }
}

