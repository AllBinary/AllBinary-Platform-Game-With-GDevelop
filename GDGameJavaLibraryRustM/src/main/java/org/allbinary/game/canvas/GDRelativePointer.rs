// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::graphics::GPoint::GPoint;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
pub struct GDRelativePointer {
    pub active: bool,
    pub contact: bool,
    pub releaseWithContact: bool,
    pub contactId: i32,
    pub x: i32,
    pub y: i32,
    pub sampled: bool,
    pub dx: f64,
    pub dy: f64,
    pub touchSpeed: f64,
}

pub static GDRelativePointer_DEFAULT_TOUCH_SPEED: crate::JavaStatic<f64> = crate::JavaStatic::new(|| 2.0);

impl GDRelativePointer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            active: false,
            contact: false,
            releaseWithContact: false,
            contactId: 0,
            x: 0,
            y: 0,
            sampled: false,
            dx: 0.0,
            dy: 0.0,
            touchSpeed: 0.0,
        };
        this.touchSpeed = GDRelativePointer_DEFAULT_TOUCH_SPEED.with(Clone::clone).clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn active(&mut self) -> bool {
        return self.active.clone();
    }
    

    pub fn request(&mut self, mut mouseX: i32, mut mouseY: i32) {
        if self.active {
            return;
        }
        self.active = true;
        self.releaseWithContact = self.contact.clone();
        if !self.contact {
            self.x = mouseX.clone();
            self.y = mouseY.clone();
        }
        self.sampled = true;
        self.dx = 0.0;
        self.dy = 0.0;
    }
    

    pub fn exit(&mut self) {
        self.active = false;
        self.releaseWithContact = false;
        self.dx = 0.0;
        self.dy = 0.0;
    }
    

    pub fn reset(&mut self) {
        self.exit();
        self.contact = false;
        self.sampled = false;
        self.touchSpeed = { let java_value = (GDRelativePointer_DEFAULT_TOUCH_SPEED.with(Clone::clone)).clone(); java_value }.clone();
    }
    

    pub fn pressed(&mut self, mut id: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) {
        if self.contact && self.contactId != id {
            return;
        }
        self.contact = true;
        self.contactId = id.clone();
        self.x = { let java_value = (jcall!(point).getX()).clone(); java_value };
        self.y = { let java_value = (jcall!(point).getY()).clone(); java_value };
        self.sampled = true;
    }
    

    pub fn moved(&mut self, mut id: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut ended: bool) {
        if !self.contact || id != self.contactId {
            return;
        }
        if self.active {
            self.dx += (((jcall!(point).getX() - self.x)) as f64) * self.touchSpeed;
            self.dy += (((jcall!(point).getY() - self.y)) as f64) * self.touchSpeed;
        }
        self.x = { let java_value = (jcall!(point).getX()).clone(); java_value };
        self.y = { let java_value = (jcall!(point).getY()).clone(); java_value };
        self.sampled = true;
        if ended {
            self.contact = false;
            if self.releaseWithContact {
                self.exit();
            }
        }
    }
    

    pub fn hover(&mut self, mut mouseX: i32, mut mouseY: i32) {
        if !self.active || self.contact || self.sampled {
            return;
        }
        self.dx += ((mouseX - self.x) as f64);
        self.dy += ((mouseY - self.y) as f64);
        self.x = mouseX.clone();
        self.y = mouseY.clone();
        self.sampled = true;
    }
    

    pub fn finishFrame(&mut self) {
        self.sampled = false;
        self.dx = 0.0;
        self.dy = 0.0;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            active: false,
            contact: false,
            releaseWithContact: false,
            contactId: 0,
            x: 0,
            y: 0,
            sampled: false,
            dx: 0.0,
            dy: 0.0,
            touchSpeed: 0.0,
        }
    }
}

