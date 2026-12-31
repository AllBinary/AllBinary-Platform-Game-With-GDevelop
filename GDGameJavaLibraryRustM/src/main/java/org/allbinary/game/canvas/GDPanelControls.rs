// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Translate panel slider limits and steps to the native 0..100 thumb position. 
pub struct GDPanelControls {
    pub values: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Range>>>>>>>,
    pub pending: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<f64>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPanelControls
impl crate::java::lang::JavaCycles::JavaTrace for GDPanelControls {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.values, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pending, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.values);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pending);
    }
}


impl GDPanelControls {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            values: None,
            pending: None,
        };
        this.values = WeakHashMap::new();
        this.pending = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn update(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut sliders: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut min: f64, mut max: f64, mut step: f64, mut initial: f64) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(sliders)) }; java_bound }) {
            let mut slider: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(sliders), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if !jcall!(self.values).containsKey(slider.clone()) {
                let mut range: Option<Rc<RefCell<Range>>> = Range::new(min.clone(), max.clone(), step.clone());
                jcall!(self.values).put(slider.clone(), range.clone());
                { let java_receiver = range.clone(); let java_arguments = (slider.clone(), (if jcall!(self.pending).containsKey(slider.clone()) { jcall!(self.pending).remove(slider.clone()) } else { initial.clone() }),); jcall!(java_receiver).assign(java_arguments.0, java_arguments.1); };
            }
            let mut range: Option<Rc<RefCell<Range>>> = jcall!(self.values).get(slider.clone());
            if !jcall!(state).enabled(slider.clone(), String::from("PanelSpriteSlider")) {
                if jcall!(slider).Value() != ({ let java_field = jcall!(range).percent.clone(); java_field }) {
                    { let java_arguments = (({ let java_field = jcall!(range).percent.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setValue(jcall!(slider), java_arguments.0) };
                }
                continue;
            }
            if jcall!(state).pressing(slider.clone()) {
                let mut x: i32 = jcall!(state).pressingX(slider.clone());
                let mut width: i32 = (1).max(({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(slider)) }; java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(slider)) });
                { let java_receiver = range.clone(); let java_arguments = (slider.clone(), min + (max - min) * (((x - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(slider)) })) as f64) / ((width) as f64),); jcall!(java_receiver).assign(java_arguments.0, java_arguments.1); };
            } else if jcall!(slider).Value() != ({ let java_field = jcall!(range).percent.clone(); java_field }) {
                { let java_receiver = range.clone(); let java_arguments = (slider.clone(), min + (max - min) * ((jcall!(slider).Value()) as f64) / 100.0,); jcall!(java_receiver).assign(java_arguments.0, java_arguments.1); };
            }
        }
    }
    

    pub fn set(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        if jcall!(self.values).containsKey(layer.clone()) {
            jcall!({ let receiver = jcall!(self.values).get(layer.clone()); receiver }).assign(layer.clone(), value.clone());
        } else {
            jcall!(self.pending).put(layer.clone(), value.clone());
        }
    }
    

    pub fn get(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return (if jcall!(self.values).containsKey(layer.clone()) { ({ let java_field = jcall!(jcall!(self.values).get(layer.clone())).value.clone(); java_field }).clone() } else { jcall!(layer).Value() });
    }
    

    pub fn reset(&mut self) {
        jcall!(self.values).clear();
        jcall!(self.pending).clear();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            values: None,
            pending: None,
        }
    }
}

pub struct Range {
    pub min: f64,
    pub max: f64,
    pub step: f64,
    pub value: f64,
    pub percent: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Range
impl crate::java::lang::JavaCycles::JavaTrace for Range {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Range {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut min: f64, mut max: f64, mut step: f64) -> Self {
            let mut this = Self {
            min: 0.0,
            max: 0.0,
            step: 0.0,
            value: 0.0,
            percent: 0,
            };
            this.min = min.clone();
            this.max = max.clone();
            this.step = step.clone();
            this
        }

        pub fn new(mut min: f64, mut max: f64, mut step: f64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(min, max, step))))
        }
        

        pub fn assign(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut input: f64) {
            let mut normalized: f64 = (if self.step > 0.0 { self.min + (((((input - self.min) / self.step) as f64).round() as i64) as f64) * self.step } else { input.clone() });
            self.value = { let java_value = ((self.min).max((self.max).min(normalized))).clone(); java_value };
            self.percent = { let java_value = ((if self.max > self.min { (((((self.value - self.min) * 100.0 / (self.max - self.min)) as f64).round() as i64) as i32) } else { 0 })).clone(); java_value };
            { let java_arguments = (self.percent.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setValue(jcall!(layer), java_arguments.0) };
        }
}

