// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
pub struct GDFlashTransition {
    pub clock: Option<Rc<RefCell<GDInstructionState>>>,
    pub start: i64,
    pub duration: i64,
    pub color: i32,
    pub opacity: i32,
    pub r#type: String,
    pub direction: String,
    pub row: Vec<i32>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDFlashTransition
impl crate::java::lang::JavaCycles::JavaTrace for GDFlashTransition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.clock, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.clock);
    }
}

pub static GDFlashTransition_NONE: crate::JavaStatic<Vec<Option<Rc<RefCell<GDFlashTransition>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);

impl GDFlashTransition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut clock: Option<Rc<RefCell<GDInstructionState>>>, mut color: i32, mut seconds: f64, mut r#type: String, mut direction: String, mut opacity: i32) -> Self {
        let mut this = Self {
            clock: None,
            start: 0_i64,
            duration: 0_i64,
            color: 0,
            opacity: 0,
            r#type: String::new(),
            direction: String::new(),
            row: Vec::new(),
        };
        this.row = vec![0; (0) as usize];
        this.clock = clock.clone();
        this.start = { let java_value = (jcall!(clock).sceneTime()).clone(); java_value };
        this.duration = { let java_value = (((0_i64) as i64).max((((seconds * 1000.0) as f64).round() as i64) as i64)).clone(); java_value };
        this.color = color & 0xffffff;
        this.opacity = { let java_value = ((if opacity <= 0 { 255 } else { ((255) as i32).min((opacity) as i32) })).clone(); java_value };
        this.r#type = { let java_value = ((if r#type.is_empty() { String::from("Flash") } else { r#type.clone() })).clone(); java_value };
        this.direction = direction.clone();
        this
    }

    pub fn new(mut clock: Option<Rc<RefCell<GDInstructionState>>>, mut color: i32, mut seconds: f64, mut r#type: String, mut direction: String, mut opacity: i32) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(clock, color, seconds, r#type, direction, opacity))))
    }
    

    pub fn ended(&mut self) -> bool {
        return jcall!(self.clock).sceneTime() - self.start >= self.duration;
    }
    

    pub fn progress(&mut self) -> f64 {
        let mut elapsed: i64 = ((0_i64) as i64).max((jcall!(self.clock).sceneTime() - self.start) as i64);
        let mut t: f64 = (if self.duration == 0_i64 { ((1) as f64) } else { ((1.0) as f64).min((((elapsed) as f64) / ((self.duration) as f64)) as f64) });
        if (self.direction == String::from("Backward")) {
            return 1.0 - t;
        }
        if (self.direction == String::from("Both")) {
            return ((2.0 * t) as f64).min((2.0 * (1.0 - t)) as f64);
        }
        return t.clone();
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        let mut progress: f64 = self.progress();
        if progress <= 0.0 {
            return;
        }
        let mut left: i32 = jcall!(graphics).getClipX();
        let mut top: i32 = jcall!(graphics).getClipY();
        let mut width: i32 = jcall!(graphics).getClipWidth();
        let mut height: i32 = jcall!(graphics).getClipHeight();
        if width <= 0 || height <= 0 {
            return;
        }
        let mut alpha: i32 = (if (self.r#type == String::from("Flash")) { ((((progress * ((self.opacity) as f64)) as f64).round() as i64) as i32) } else { self.opacity.clone() });
        if alpha == 0 {
            return;
        }
        let mut w: i32 = (if (self.r#type == String::from("Horizontal")) { ((((progress * ((width) as f64)) as f64).round() as i64) as i32) } else { width.clone() });
        let mut h: i32 = (if (self.r#type == String::from("Vertical")) { ((((progress * ((height) as f64)) as f64).round() as i64) as i32) } else { height.clone() });
        if w == 0 || h == 0 {
            return;
        }
        let mut circle: bool = (self.r#type == String::from("Circular")) && progress < 1.0;
        let mut radius: i32 = (((((((width) as f64).hypot((height) as f64) * 0.5 + 1.0) * progress) as f64).ceil()) as i32);
        if alpha == 255 {
            let mut original: i32 = jcall!(graphics).getColor();
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                jcall!(graphics).setColor(0xff000000_u32 as i32 | self.color);
                if circle {
                    jcall!(graphics).fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    jcall!(graphics).fillRect(left.clone(), top.clone(), w.clone(), h.clone());
                }
            })) {
                Ok(_) => {}
                Err(error) => std::panic::resume_unwind(error),
            }
            { // finally
                jcall!(graphics).setColor(original.clone());
            }
            return;
        }
        if (self.row.len() as i32) < w {
            self.row = vec![0; (w) as usize];
        }
        Arrays::fill(self.row.clone(), (alpha << 24) | self.color);
        for y in (0..h) {
            let mut inset: i32 = 0;
            if circle {
                let mut dy: i32 = y - height / 2;
                if (dy.clone()).abs() >= radius {
                    continue;
                }
                let mut half: i32 = ((((((radius) as f64) * ((radius) as f64) - ((dy) as f64) * ((dy) as f64)) as f64).sqrt()) as i32);
                inset = { let java_value = (((0) as i32).max((width / 2 - half) as i32)).clone(); java_value };
            }
            jcall!(graphics).drawRGB(self.row.clone(), 0, w.clone(), left + inset, top + y, w - 2 * inset, 1, true);
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            clock: None,
            start: 0_i64,
            duration: 0_i64,
            color: 0,
            opacity: 0,
            r#type: String::new(),
            direction: String::new(),
            row: Vec::new(),
        }
    }
}

