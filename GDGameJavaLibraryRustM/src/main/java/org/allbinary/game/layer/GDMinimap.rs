// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Projects live layer positions into a fixed map or a player-relative radar. 
pub struct GDMinimap {
    pub dots: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub pixels: Vec<i32>,
    pub used: i32,
    pub count: i32,
    pub width: i32,
    pub height: i32,
    pub shiftX: i32,
    pub shiftY: i32,
    pub follow: bool,
    pub round: bool,
    pub rotate: bool,
    pub sweep: f64,
    pub speed: f64,
    pub focusX: f64,
    pub focusY: f64,
    pub angle: f64,
    pub radiusX: f64,
    pub radiusY: f64,
    pub scaleX: f64,
    pub scaleY: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDMinimap
impl crate::java::lang::JavaCycles::JavaTrace for GDMinimap {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dots, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dots);
    }
}

pub static GDMinimap_NONE: crate::JavaStatic<Option<Rc<RefCell<GDMinimap>>>> = crate::JavaStatic::new(|| GDMinimap::new());

impl GDMinimap {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            dots: None,
            pixels: Vec::new(),
            used: 0,
            count: 0,
            width: 0,
            height: 0,
            shiftX: 0,
            shiftY: 0,
            follow: false,
            round: false,
            rotate: false,
            sweep: 0.0,
            speed: 0.0,
            focusX: 0.0,
            focusY: 0.0,
            angle: 0.0,
            radiusX: 0.0,
            radiusY: 0.0,
            scaleX: 0.0,
            scaleY: 0.0,
        };
        this.dots = ArrayList::new();
        this.pixels = vec![0; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn begin(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut follow: bool, mut round: bool, mut rotate: bool, mut padding: f64, mut range: f64, mut speed: f64, mut left: f64, mut top: f64, mut areaWidth: f64, mut areaHeight: f64, mut shiftX: i32, mut shiftY: i32, mut elapsed: i64) {
        self.used = 0;
        self.width = { let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })).clone(); java_value }.clone();
        self.height = { let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })).clone(); java_value }.clone();
        self.shiftX = shiftX.clone();
        self.shiftY = shiftY.clone();
        self.follow = follow.clone();
        self.round = round.clone();
        self.rotate = rotate.clone();
        self.speed = speed.clone();
        self.sweep = (self.sweep + ((elapsed) as f64) * speed * 0.001) % 360.0;
        self.focusX = left + areaWidth / 2.0;
        self.focusY = top + areaHeight / 2.0;
        self.angle = 0.0;
        self.radiusX = { let java_value = (((1) as f64).max((((self.width) as f64) / 2.0 - padding) as f64)).clone(); java_value };
        self.radiusY = { let java_value = (((1) as f64).max((((self.height) as f64) / 2.0 - padding) as f64)).clone(); java_value };
        self.scaleX = { let java_value = (self.radiusX / ((1) as f64).max(((if follow { range.clone() } else { areaWidth / 2.0 })) as f64)).clone(); java_value };
        self.scaleY = { let java_value = (self.radiusY / ((1) as f64).max(((if follow { range.clone() } else { areaHeight / 2.0 })) as f64)).clone(); java_value };
    }
    

    pub fn focus(&mut self, mut candidates: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        if !self.follow || ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(candidates)) }) == 0 {
            return;
        }
        let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(candidates), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        self.focusX = { let java_value = (((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX() + self.shiftX - ({ let java_field = jcall!(target).as_GDGameLayer_mut().viewOriginX.clone(); java_field })) as f64)).clone(); java_value };
        self.focusY = { let java_value = (((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() + self.shiftY - ({ let java_field = jcall!(target).as_GDGameLayer_mut().viewOriginY.clone(); java_field })) as f64)).clone(); java_value };
        if self.rotate {
            self.angle = { let java_value = (((-jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64)).clone(); java_value };
        }
    }
    

    // throws Exception
    pub fn mark(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut color: String, mut shape: String, mut size: f64, mut edge: bool, mut rotateMarker: bool) {
        let mut rgb: i32 = GDRichText::GDRichText::rgb(color.clone());
        let mut cos: f64 = ((((self.angle.clone()) as f64).to_radians()) as f64).cos();
        let mut sin: f64 = ((((self.angle.clone()) as f64).to_radians()) as f64).sin();
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut dx: f64 = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX() + self.shiftX - ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewOriginX.clone(); java_field })) as f64) - self.focusX;
            let mut dy: f64 = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() + self.shiftY - ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewOriginY.clone(); java_field })) as f64) - self.focusY;
            let mut x: f64 = (dx * cos - dy * sin) * self.scaleX;
            let mut y: f64 = (dy * cos + dx * sin) * self.scaleY;
            let mut distance: f64 = (if self.round { ((x / self.radiusX) as f64).hypot((y / self.radiusY) as f64) } else { ((x / self.radiusX).abs()).max((y / self.radiusY).abs()) });
            if distance > 1.0 {
                if !edge {
                    continue;
                }
                x /= distance.clone();
                y /= distance.clone();
            }
            if self.used == jcall!(self.dots).size() {
                jcall!(self.dots).add(crate::java_into_object(vec![0; (6) as usize]));
            }
            let mut dot: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.dots).get({ let value = self.used; self.used += 1; value }));
            dot[(0) as usize] = ((((x.clone()) as f64).round() as i64) as i32);
            dot[(1) as usize] = ((((y.clone()) as f64).round() as i64) as i32);
            dot[(2) as usize] = rgb.clone();
            dot[(3) as usize] = (1).max(((((size / 2.0) as f64).round() as i64) as i32));
            dot[(4) as usize] = (if (String::from("Square") == shape.clone()) { 4 } else { (if (String::from("Triangle") == shape.clone()) { 3 } else { (if (String::from("Star") == shape.clone()) { 10 } else { (if (String::from("Diamond") == shape.clone()) { 8 } else { 0 }) }) }) });
            dot[(5) as usize] = ((self.angle) as i32) + ((if rotateMarker { ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) } else { 0 }));
        }
    }
    

    pub fn finish(&mut self) {
        self.count = self.used.clone();
    }
    

    pub fn line(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32, mut rgb: i32) {
        let mut length: i32 = (1).max(((x2 - x1).abs()).max((y2 - y1).abs()));
        for i in (0..=length) {
            let mut x: i32 = x1 + (((((x2 - x1)) as f32) * ((i) as f32) / ((length) as f32)) as f32).round() as i32;
            let mut y: i32 = y1 + (((((y2 - y1)) as f32) * ((i) as f32) / ((length) as f32)) as f32).round() as i32;
            if x >= 0 && x < self.width && y >= 0 && y < self.height {
                { let java_index = (y * self.width + x) as usize; self.pixels[java_index] = 0xff000000_u32 as i32 | rgb; };
            }
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut left: i32, mut top: i32) {
        if self.width <= 0 || self.height <= 0 {
            return;
        }
        if (self.pixels.len() as i32) != self.width * self.height {
            self.pixels = vec![0; (self.width * self.height) as usize];
        } else {
            Arrays::fill(self.pixels.clone(), 0);
        }
        let mut cx: i32 = self.width / 2;
        let mut cy: i32 = self.height / 2;
        if self.speed != 0.0 {
            { let java_arguments = (cx.clone(), cy.clone(), { let java_argument = cx + (((self.radiusX * ((((self.sweep.clone()) as f64).to_radians()) as f64).cos())) as i32); java_argument }, cy + (((self.radiusY * ((((self.sweep.clone()) as f64).to_radians()) as f64).sin())) as i32), 0x55bb99,); self.line(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
        }
        for i in (0..self.count) {
            let mut dot: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.dots).get(i.clone()));
            let mut x: i32 = cx + dot[(0) as usize];
            let mut y: i32 = cy + dot[(1) as usize];
            let mut r: i32 = dot[(3) as usize].clone();
            if dot[(4) as usize] == 0 || dot[(4) as usize] == 4 {
                for row in (-r..=r) {
                    let mut extent: i32 = (if dot[(4) as usize] == 4 { r.clone() } else { ((((r * r - row * row) as f64).sqrt()) as i32) });
                    self.line(x - extent, y + row, x + extent, y + row, dot[(2) as usize].clone());
                }
            } else {
                let mut sides: i32 = (if dot[(4) as usize] == 8 { 4 } else { dot[(4) as usize].clone() });
                let mut previousX: i32 = x.clone();
                let mut previousY: i32 = y.clone();
                for point in (0..=sides) {
                    let mut angle: f64 = ((((dot[(5) as usize]) as f64) + ((point) as f64) * 360.0 / ((sides) as f64)) as f64).to_radians();
                    let mut radius: i32 = (if sides == 10 && point % 2 == 1 { r / 2 } else { r.clone() });
                    let mut nextX: i32 = x + ((((((radius) as f64) * ((angle.clone()) as f64).cos()) as f64).round() as i64) as i32);
                    let mut nextY: i32 = y + ((((((radius) as f64) * ((angle.clone()) as f64).sin()) as f64).round() as i64) as i32);
                    if point > 0 {
                        self.line(previousX.clone(), previousY.clone(), nextX.clone(), nextY.clone(), dot[(2) as usize].clone());
                    }
                    previousX = nextX.clone();
                    previousY = nextY.clone();
                }
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, self.width.clone(), left.clone(), top.clone(), self.width.clone(), self.height.clone(), true);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            dots: None,
            pixels: Vec::new(),
            used: 0,
            count: 0,
            width: 0,
            height: 0,
            shiftX: 0,
            shiftY: 0,
            follow: false,
            round: false,
            rotate: false,
            sweep: 0.0,
            speed: 0.0,
            focusX: 0.0,
            focusY: 0.0,
            angle: 0.0,
            radiusX: 0.0,
            radiusY: 0.0,
            scaleX: 0.0,
            scaleY: 0.0,
        }
    }
}

