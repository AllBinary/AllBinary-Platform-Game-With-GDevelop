// Generated Code Do Not Modify
// package org.allbinary.game.layout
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

pub struct GDPointer {
    pub visible: bool,
    pub latestButton: i32,
}

pub static mut GDPointer_instance: std::cell::LazyCell<Option<Rc<RefCell<dyn GDPointerDyn>>>> = std::cell::LazyCell::new(|| GDPointer::new().map(|reference| reference as Rc<RefCell<dyn GDPointerDyn>>));

impl GDPointer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            visible: false,
            latestButton: 0,
        };
        this.visible = true;
        this.latestButton = 1;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn watchButtons(&mut self) {
    }
    

    pub fn recordButton(&mut self, mut button: i32) {
        self.latestButton = button.clone();
    }
    

    pub fn latestButton(&mut self) -> i32 {
        return self.latestButton.clone();
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDPointerDyn>>> {
        return unsafe { GDPointer_instance.clone() }.clone();
    }
    

    pub fn install(mut pointer: Option<Rc<RefCell<dyn GDPointerDyn>>>) {
        unsafe { *GDPointer_instance = pointer.clone() };
    }
    

    pub fn setVisible(&mut self, mut show: bool) {
        if self.visible != show {
            self.visible = show.clone();
            { let java_arguments = (show.clone(),); crate::org::allbinary::game::layout::GDPointer::GDPointerDyn::updateCursor(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDPointer::GDPointerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
    }
    

    pub fn updateCursor(&mut self, mut show: bool) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            visible: false,
            latestButton: 0,
        }
    }
}
pub trait GDPointerDyn: std::any::Any {
    fn as_GDPointer(&self) -> &GDPointer;
    fn as_GDPointer_mut(&mut self) -> &mut GDPointer;
    fn watchButtons(&mut self) { GDPointer::watchButtons(self.as_GDPointer_mut()) }
    fn recordButton(&mut self, mut button: i32) { GDPointer::recordButton(self.as_GDPointer_mut(), button) }
    fn latestButton(&mut self) -> i32 { GDPointer::latestButton(self.as_GDPointer_mut()) }
    fn setVisible(&mut self, mut show: bool) { GDPointer::setVisible(self.as_GDPointer_mut(), show) }
    fn updateCursor(&mut self, mut show: bool) { GDPointer::updateCursor(self.as_GDPointer_mut(), show) }
}
impl GDPointerDyn for GDPointer {
    fn as_GDPointer(&self) -> &GDPointer { self }
    fn as_GDPointer_mut(&mut self) -> &mut GDPointer { self }
}


