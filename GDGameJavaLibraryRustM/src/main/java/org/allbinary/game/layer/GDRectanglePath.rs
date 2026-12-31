// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Clockwise phase follows the four edge durations, with a movable origin. 
pub struct GDRectanglePath {
    pub left: f64,
    pub right: f64,
    pub top: f64,
    pub bottom: f64,
    pub horizontal: f64,
    pub vertical: f64,
    pub progress: f64,
    pub easing: String,
    pub previousX: i32,
    pub previousY: i32,
    pub clockwise: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDRectanglePath
impl crate::java::lang::JavaCycles::JavaTrace for GDRectanglePath {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDRectanglePath_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDRectanglePath>>>> = crate::JavaStatic::new(|| GDRectanglePath::new());

impl GDRectanglePath {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
        this.easing = String::from("");
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn new_struct8(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct8(layer, width, height, horizontal, vertical, clockwise, corner, easing);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct8(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) {
        let this: &mut Self = self;
        this.easing = String::from("");
        this.previousX = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }).clone(); java_value };
        this.previousY = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }).clone(); java_value };
        this.left = { let java_value = (this.previousX - ((if corner.contains(&String::from("right")) { width.clone() } else { ((0) as f64) }))).clone(); java_value };
        this.top = { let java_value = (this.previousY - ((if corner.starts_with(&String::from("Bottom")) { height.clone() } else { ((0) as f64) }))).clone(); java_value };
        this.right = this.left + width;
        this.bottom = this.top + height;
        this.horizontal = { let java_value = (((0.001) as f64).max((horizontal) as f64)).clone(); java_value };
        this.vertical = { let java_value = (((0.001) as f64).max((vertical) as f64)).clone(); java_value };
        this.clockwise = clockwise.clone();
        this.easing = easing.clone();
        { let java_arguments = (corner.clone(),); this.corner(java_arguments.0) };
    }

    pub fn new8(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct8(layer, width, height, horizontal, vertical, clockwise, corner, easing);
        this
    }
    

    pub fn duration(&mut self) -> f64 {
        return 2.0 * (self.horizontal + self.vertical);
    }
    

    pub fn nearestCorner(&mut self, mut x: f64, mut y: f64) {
        let mut rightSide: bool = ({ let java_value = (self.right - x).abs(); java_value }) < (self.left - x).abs();
        let mut bottomSide: bool = ({ let java_value = (self.bottom - y).abs(); java_value }) < (self.top - y).abs();
        if bottomSide {
            self.corner((if rightSide { String::from("Bottom-right corner") } else { String::from("Bottom-left corner") }));
        } else {
            self.corner((if rightSide { String::from("Top-right corner") } else { String::from("Top-left corner") }));
        }
    }
    

    pub fn corner(&mut self, mut corner: String) {
        match corner {
            switch_value if switch_value == String::from("Top-right corner") => {
                self.progress = self.horizontal / self.duration();
                
            }
            switch_value if switch_value == String::from("Bottom-right corner") => {
                self.progress = 0.5;
                
            }
            switch_value if switch_value == String::from("Bottom-left corner") => {
                self.progress = 0.5 + self.horizontal / self.duration();
                
            }
            _ => {
                self.progress = 0.0;
            }
        }
    }
    

    pub fn edge(&mut self) -> i32 {
        let mut t: f64 = self.progress * self.duration();
        if t < self.horizontal {
            return 0;
        }
        if t < self.horizontal + self.vertical {
            return 1;
        }
        if t < 2.0 * self.horizontal + self.vertical {
            return 2;
        }
        return 3;
    }
    

    pub fn matches(&mut self, mut condition: String) -> bool {
        let mut edge: i32 = self.edge();
        let mut moving: i32 = (edge + ((if self.clockwise { 0 } else { 2 }))) % 4;
        match condition {
            switch_value if switch_value == String::from("IsMovingClockwise") => {
                return self.clockwise.clone();
            }
            switch_value if switch_value == String::from("IsMovingRight") => {
                return moving == 0;
            }
            switch_value if switch_value == String::from("IsMovingDown") => {
                return moving == 1;
            }
            switch_value if switch_value == String::from("IsMovingLeft") => {
                return moving == 2;
            }
            switch_value if switch_value == String::from("IsMovingUp") => {
                return moving == 3;
            }
            switch_value if switch_value == String::from("IsOnTop") => {
                return edge == 0;
            }
            switch_value if switch_value == String::from("IsOnRight") => {
                return edge == 1;
            }
            switch_value if switch_value == String::from("IsOnBottom") => {
                return edge == 2;
            }
            switch_value if switch_value == String::from("IsOnLeft") => {
                return edge == 3;
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (condition.clone())));
            }
        }
    }
    

    pub fn value(&mut self, mut property: String) -> f64 {
        match property {
            switch_value if switch_value == String::from("HorizontalEdgeDuration") => {
                return self.horizontal.clone();
            }
            switch_value if switch_value == String::from("VerticalEdgeDuration") => {
                return self.vertical.clone();
            }
            switch_value if switch_value == String::from("Left") => {
                return self.left.clone();
            }
            switch_value if switch_value == String::from("Right") => {
                return self.right.clone();
            }
            switch_value if switch_value == String::from("Top") => {
                return self.top.clone();
            }
            switch_value if switch_value == String::from("Bottom") => {
                return self.bottom.clone();
            }
            switch_value if switch_value == String::from("Width") => {
                return self.right - self.left;
            }
            switch_value if switch_value == String::from("Height") => {
                return self.bottom - self.top;
            }
            switch_value if switch_value == String::from("LoopDuration") => {
                return self.duration();
            }
            switch_value if switch_value == String::from("CurrentTime") => {
                return self.progress * self.duration();
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (property.clone())));
            }
        }
    }
    

    pub fn toggle(&mut self) {
        self.clockwise = !self.clockwise;
    }
    

    pub fn set(&mut self, mut property: String, mut value: f64) {
        match property {
            switch_value if switch_value == String::from("SetLeft") => {
                self.left = value.clone();
                
            }
            switch_value if switch_value == String::from("SetRight") => {
                self.right = value.clone();
                
            }
            switch_value if switch_value == String::from("SetTop") => {
                self.top = value.clone();
                
            }
            switch_value if switch_value == String::from("SetBottom") => {
                self.bottom = value.clone();
                
            }
            switch_value if switch_value == String::from("SetHorizontalEdgeDuration") => {
                self.horizontal = { let java_value = (((0.001) as f64).max((value) as f64)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetVerticalEdgeDuration") => {
                self.vertical = { let java_value = (((0.001) as f64).max((value) as f64)).clone(); java_value };
                
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (property.clone())));
            }
        }
    }
    

    pub fn ease(&mut self, mut t: f64) -> f64 {
        if (String::from("easeInOutSine") == self.easing.clone()) {
            return (1.0 - ((std::f64::consts::PI * t) as f64).cos()) * 0.5;
        }
        if (String::from("easeInOutBack") == self.easing.clone()) {
            let mut s: f64 = 1.70158 * 1.525;
            let mut x: f64 = (if t < 0.5 { 2.0 * t } else { 2.0 * t - 2.0 });
            return (if t < 0.5 { x * x * ((s + 1.0) * x - s) / 2.0 } else { (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0 });
        }
        if (String::from("easeInOutQuad") == self.easing.clone()) {
            return (if t < 0.5 { 2.0 * t * t } else { 1.0 - 2.0 * (1.0 - t) * (1.0 - t) });
        }
        return t.clone();
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut millis: i64) {
        if match &(GDRectanglePath_EMPTY.with(Clone::clone)) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } {
            return;
        }
        let mut dx: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) - self.previousX;
        let mut dy: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) - self.previousY;
        self.left += ((dx) as f64).clone();
        self.right += ((dx) as f64).clone();
        self.top += ((dy) as f64).clone();
        self.bottom += ((dy) as f64).clone();
        let mut time: f64 = self.duration() * self.progress;
        let mut edge: i32 = self.edge();
        let mut x: f64 = self.left.clone();
        let mut y: f64 = self.top.clone();
        let mut width: f64 = self.right - self.left;
        let mut height: f64 = self.bottom - self.top;
        match edge {
            switch_value if switch_value == 0 => {
                x += width * { let java_arguments = (time / self.horizontal,); self.ease(java_arguments.0) };
                
            }
            switch_value if switch_value == 1 => {
                x = self.right.clone();
                y += height * { let java_arguments = ((time - self.horizontal) / self.vertical,); self.ease(java_arguments.0) };
                
            }
            switch_value if switch_value == 2 => {
                y = self.bottom.clone();
                x = self.right - width * { let java_arguments = ((time - self.horizontal - self.vertical) / self.horizontal,); self.ease(java_arguments.0) };
                
            }
            switch_value if switch_value == 3 => {
                y = self.bottom - height * { let java_arguments = ((time - 2.0 * self.horizontal - self.vertical) / self.vertical,); self.ease(java_arguments.0) };
                
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", ()));
            }
        }
        self.previousX = { let java_value = (((((x.clone()) as f64).round() as i64) as i32)).clone(); java_value };
        self.previousY = { let java_value = (((((y.clone()) as f64).round() as i64) as i32)).clone(); java_value };
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setX_int(self.previousX.clone());
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setY_int(self.previousY.clone());
        jcall!(layer).updatePosition();
        self.progress += ((((((if self.clockwise { 1 } else { -1 }))) as i64) * millis) as f64) / (1000.0 * self.duration());
        self.progress -= ((self.progress.clone()) as f64).floor();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRectanglePath ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            left: 0.0,
            right: 0.0,
            top: 0.0,
            bottom: 0.0,
            horizontal: 0.0,
            vertical: 0.0,
            progress: 0.0,
            easing: String::new(),
            previousX: 0,
            previousY: 0,
            clockwise: false,
        }
    }
}

