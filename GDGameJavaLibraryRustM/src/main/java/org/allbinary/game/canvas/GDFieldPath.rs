// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
pub struct GDFieldPath {
    pub width: f64,
    pub height: f64,
    pub minimumLength: f64,
    pub x: Vec<f64>,
    pub y: Vec<f64>,
    pub count: i32,
    pub frame: i64,
    pub length: f64,
    pub start: bool,
    pub vertex: bool,
    pub done: bool,
    pub drawing: bool,
    pub hitX: f64,
    pub hitY: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDFieldPath
impl crate::java::lang::JavaCycles::JavaTrace for GDFieldPath {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl GDFieldPath {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut width: f64, mut height: f64, mut minimumLength: f64) -> Self {
        let mut this = Self {
            width: 0.0,
            height: 0.0,
            minimumLength: 0.0,
            x: Vec::new(),
            y: Vec::new(),
            count: 0,
            frame: 0_i64,
            length: 0.0,
            start: false,
            vertex: false,
            done: false,
            drawing: false,
            hitX: 0.0,
            hitY: 0.0,
        };
        this.x = vec![0.0; (32) as usize];
        this.y = vec![0.0; (32) as usize];
        this.frame = ((-1) as i64);
        this.width = { let java_value = (((1) as f64).max((width) as f64)).clone(); java_value };
        this.height = { let java_value = (((1) as f64).max((height) as f64)).clone(); java_value };
        this.minimumLength = minimumLength.clone();
        this
    }

    pub fn new(mut width: f64, mut height: f64, mut minimumLength: f64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(width, height, minimumLength))))
    }
    

    pub fn append(&mut self, mut x: f64, mut y: f64) {
        if self.count == (self.x.len() as i32) {
            self.x = { let java_value = ({ let mut copied = (self.x).clone(); let count = self.count * 2; assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied }).clone(); java_value };
            self.y = { let java_value = ({ let mut copied = (self.y).clone(); let count = self.count * 2; assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied }).clone(); java_value };
        }
        if self.count > 0 {
            self.length += ((self.x[(self.count - 1) as usize] - x) as f64).hypot((self.y[(self.count - 1) as usize] - y) as f64);
        }
        { let java_index = (self.count) as usize; self.x[java_index] = x.clone(); };
        { let java_index = (self.count) as usize; self.y[java_index] = y.clone(); };
        self.count += 1;
    }
    

    pub fn reset(&mut self, mut down: bool, mut x: f64, mut y: f64) {
        self.start = false;
        self.vertex = false;
        self.done = false;
        self.drawing = down.clone();
        self.count = 0;
        self.length = 0.0;
        if down {
            self.append(x.clone(), y.clone());
        }
    }
    

    pub fn step(&mut self, mut frame: i64, mut down: bool, mut x: f64, mut y: f64) -> bool {
        if self.frame == frame {
            return false;
        }
        self.frame = frame.clone();
        self.start = false;
        self.vertex = false;
        self.done = false;
        if !self.drawing && down {
            self.reset(true, x.clone(), y.clone());
            self.start = true;
        } else if self.drawing {
            let mut last: i32 = self.count - 1;
            if ({ let java_value = ({ let java_value = ((x / self.width) as f64).floor(); java_value }) != ((self.x[(last) as usize] / self.width) as f64).floor(); java_value }) || ({ let java_value = ((y / self.height) as f64).floor(); java_value }) != ((self.y[(last) as usize] / self.height) as f64).floor() {
                self.append(x.clone(), y.clone());
                self.vertex = true;
            }
            if !down {
                self.drawing = false;
                self.done = self.length >= self.minimumLength;
                self.vertex = false;
            }
        }
        return true;
    }
    

    pub fn condition(&mut self, mut r#type: String) -> bool {
        if r#type.ends_with(&String::from("::PathIsStarted")) {
            return self.start.clone();
        }
        if r#type.ends_with(&String::from("::VertexIsAdded")) {
            return self.vertex.clone();
        }
        if r#type.ends_with(&String::from("::PathIsDone")) {
            return self.done.clone();
        }
        if r#type.ends_with(&String::from("::IsDrawingPath")) {
            return self.drawing.clone();
        }
        if r#type.ends_with(&String::from("::PathIsLongEnough")) {
            return self.length >= self.minimumLength;
        }
        if r#type.ends_with(&String::from("::HasIntersection")) {
            return self.crossed();
        }
        return false;
    }
    

    pub fn crossed(&mut self) -> bool {
        let mut last: i32 = self.count - 1;
        if last < 3 {
            return false;
        }
        let mut ax: f64 = self.x[(last - 1) as usize].clone();
        let mut ay: f64 = self.y[(last - 1) as usize].clone();
        let mut dx: f64 = self.x[(last) as usize] - ax;
        let mut dy: f64 = self.y[(last) as usize] - ay;
        for i in (1..last - 1) {
            let mut ex: f64 = self.x[(i) as usize] - self.x[(i - 1) as usize];
            let mut ey: f64 = self.y[(i) as usize] - self.y[(i - 1) as usize];
            let mut divisor: f64 = dx * ey - dy * ex;
            if divisor == 0.0 {
                continue;
            }
            let mut ux: f64 = self.x[(i - 1) as usize] - ax;
            let mut uy: f64 = self.y[(i - 1) as usize] - ay;
            let mut t: f64 = (ux * ey - uy * ex) / divisor;
            let mut u: f64 = (ux * dy - uy * dx) / divisor;
            if t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0 {
                self.hitX = ax + t * dx;
                self.hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }
    

    pub fn intersects(&mut self, mut field: Option<Rc<RefCell<GDMarchingField>>>, mut x: f64, mut y: f64) -> bool {
        for i in (0..=self.count) {
            let mut px: f64 = (if i == self.count { x.clone() } else { self.x[(i) as usize].clone() });
            let mut py: f64 = (if i == self.count { y.clone() } else { self.y[(i) as usize].clone() });
            if jcall!(field).contains(px.clone(), py.clone()) {
                self.hitX = px.clone();
                self.hitY = py.clone();
                return true;
            }
        }
        return false;
    }
    

    pub fn deposit(&mut self, mut field: Option<Rc<RefCell<GDMarchingField>>>) {
        for i in (1..self.count) {
            jcall!(field).stroke(self.x[(i - 1) as usize].clone(), self.y[(i - 1) as usize].clone(), self.x[(i) as usize].clone(), self.y[(i) as usize].clone(), 10.0, 1.5, false);
        }
    }
    

    pub fn display(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64) {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some()) {
            return;
        }
        let mut painter: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
        jcall!(painter).clearShapes();
        if !self.drawing {
            return;
        }
        for i in (1..=self.count) {
            let mut px: f64 = (if i == self.count { x.clone() } else { self.x[(i) as usize].clone() });
            let mut py: f64 = (if i == self.count { y.clone() } else { self.y[(i) as usize].clone() });
            { let java_receiver = painter.clone(); let java_arguments = (false, { let java_argument = ((self.x[(i - 1) as usize]) as i32) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = ((self.y[(i - 1) as usize]) as i32) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, { let java_argument = ((px) as i32) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, ((py) as i32) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }, 4,); jcall!(java_receiver).draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            width: 0.0,
            height: 0.0,
            minimumLength: 0.0,
            x: Vec::new(),
            y: Vec::new(),
            count: 0,
            frame: 0_i64,
            length: 0.0,
            start: false,
            vertex: false,
            done: false,
            drawing: false,
            hitX: 0.0,
            hitY: 0.0,
        }
    }
}

