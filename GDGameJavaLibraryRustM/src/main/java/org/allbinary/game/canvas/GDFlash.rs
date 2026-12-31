// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// One running flash per behavior and object, advanced in layer time. 
pub struct GDFlash {
    pub kind: String,
    pub halfPeriod: f64,
    pub elapsed: i64,
    pub duration: i64,
    pub running: bool,
    pub original: bool,
    pub opacity: f32,
    pub target: f64,
    pub color: Option<Rc<RefCell<BasicColor>>>,
    pub tint: Option<Rc<RefCell<BasicColor>>>,
    pub effect: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDFlash
impl crate::java::lang::JavaCycles::JavaTrace for GDFlash {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.color, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.tint, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.color);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.tint);
    }
}


impl GDFlash {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut kind: String, mut period: f64) -> Self {
        let mut this = Self {
            kind: String::new(),
            halfPeriod: 0.0,
            elapsed: 0_i64,
            duration: 0_i64,
            running: false,
            original: false,
            opacity: 0.0_f32,
            target: 0.0,
            color: None,
            tint: None,
            effect: String::new(),
        };
        this.effect = String::from("");
        this.kind = kind.clone();
        this.halfPeriod = period.clone();
        this
    }

    pub fn new(mut kind: String, mut period: f64) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(kind, period))))
    }
    

    pub fn running(&mut self) -> bool {
        return self.running.clone();
    }
    

    pub fn period(&mut self) -> f64 {
        return self.halfPeriod.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn period1(&mut self, mut seconds: f64) {
        self.halfPeriod = { let java_value = (((0.001) as f64).max((seconds) as f64)).clone(); java_value };
    }
    

    // throws Exception
    pub fn start(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut seconds: f64, mut tint: Option<Rc<RefCell<BasicColor>>>, mut target: f64, mut effect: String) {
        if self.running && !(self.effect == effect.clone()) {
            self.stop(layer.clone(), state.clone());
        }
        if !self.running {
            self.color = { let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field })).clone(); java_value }.clone();
            self.opacity = { let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })).clone(); java_value }.clone();
            self.original = { let java_value = ((if (self.kind == String::from("FlashEffect")) { { let java_argument = jcall!(jcall!(state).effects(layer.clone())).getOrDefault(effect.clone(), String::from("false")); java_argument }.eq_ignore_ascii_case("true") } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } })).clone(); java_value };
            self.running = true;
            self.elapsed = 0_i64;
        }
        self.tint = tint.clone();
        self.effect = effect.clone();
        self.target = { let java_value = (((0) as f64).max((((255) as f64).min((target) as f64)) as f64)).clone(); java_value };
        self.duration = { let java_value = ((if seconds > 0.0 { self.elapsed + ((1_i64) as i64).max((((seconds * 1000.0) as f64).round() as i64) as i64) } else { ((0) as i64) })).clone(); java_value };
        self.step(layer.clone(), state.clone(), 0_i64.clone());
    }
    

    // throws Exception
    pub fn stop(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if self.running {
            self.running = false;
            self.apply(layer.clone(), state.clone(), false, 0.0);
        }
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut delta: i64) {
        if !self.running {
            return;
        }
        self.elapsed += delta.clone();
        if self.duration > 0_i64 && self.elapsed >= self.duration {
            self.stop(layer.clone(), state.clone());
            return;
        }
        let mut phase: f64 = ((self.elapsed) as f64) / ((1.0) as f64).max((1000.0 * self.halfPeriod) as f64) % 2.0;
        let mut t: f64 = (if phase <= 1.0 { phase.clone() } else { 2.0 - phase });
        let mut ease: f64 = (if t < 0.5 { 4.0 * t * t * t } else { 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) });
        self.apply(layer.clone(), state.clone(), phase < 1.0, ease.clone());
    }
    

    // throws Exception
    pub fn apply(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut on: bool, mut ease: f64) {
        match self.kind {
            switch_value if switch_value == String::from("Flash") => {
                { let java_arguments = (on != self.original,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
                
            }
            switch_value if switch_value == String::from("FlashColor") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = (if on { self.tint.clone() } else { self.color.clone() });
                { let java_receiver = layer.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("FlashOpacity") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity = (((((self.opacity) as f64) + (self.target - ((self.opacity) as f64)) * ease)) as f32);
                jcall!(layer).updateGDObject(0_i64.clone());
                
            }
            switch_value if switch_value == String::from("FlashEffect") => {
                jcall!(jcall!(state).effects(layer.clone())).put(crate::java_into_object(self.effect.clone()), crate::java_into_object((on != self.original).to_string()));
                
            }
            _ => {}
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            kind: String::new(),
            halfPeriod: 0.0,
            elapsed: 0_i64,
            duration: 0_i64,
            running: false,
            original: false,
            opacity: 0.0_f32,
            target: 0.0,
            color: None,
            tint: None,
            effect: String::new(),
        }
    }
}

