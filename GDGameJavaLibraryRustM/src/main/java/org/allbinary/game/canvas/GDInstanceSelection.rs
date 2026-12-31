// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::IdentityHashMap::IdentityHashMap;
// use crate::java::util::Random::Random;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;

// java.util.Random's seeded 48-bit linear congruential generator.
pub struct Random { seed: u64 }
impl Random {
    pub fn new(seed: i64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self { seed: (seed as u64 ^ 0x5DEECE66D) & ((1u64 << 48) - 1) })))
    }
    pub fn nextInt(&mut self) -> i32 {
        self.seed = self.seed.wrapping_mul(0x5DEECE66D).wrapping_add(11) & ((1u64 << 48) - 1);
        (self.seed >> 16) as u32 as i32
    }
    pub fn nextIntBounded(&mut self, bound: i32) -> i32 {
        assert!(bound > 0, "IllegalArgumentException: bound must be positive");
        let mask = bound - 1;
        loop {
            let bits = (self.nextInt() as u32 >> 1) as i32;
            if bound & mask == 0 {
                return ((bits as i64 * bound as i64) >> 31) as i32;
            }
            let value = bits % bound;
            if (bits - value).checked_add(mask).is_some() {
                return value;
            }
        }
    }
    pub fn nextDouble(&mut self) -> f64 {
        let high = (self.nextInt() as u32 >> 6) as u64;
        let low = (self.nextInt() as u32 >> 5) as u64;
        ((high << 27) | low) as f64 / 9007199254740992.0
    }
    // Java nextBytes(bytes) fills the array: the converted code assigns the array these count random bytes
    pub fn java_next_bytes(&mut self, count: usize) -> Vec<i8> {
        let mut bytes: Vec<i8> = Vec::with_capacity(count);
        while bytes.len() < count {
            let value = self.nextInt();
            for shift in 0..4 { if bytes.len() < count { bytes.push((value >> (8 * shift)) as i8); } }
        }
        bytes
    }
}
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
pub struct GDInstanceSelection {
    pub members: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstanceSelection
impl crate::java::lang::JavaCycles::JavaTrace for GDInstanceSelection {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.members, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.members);
    }
}


impl GDInstanceSelection {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            members: None,
        };
        this.members = IdentityHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.members).clear();
    }
    

    pub fn include(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.members).put(layer.clone(), true);
    }
    

    pub fn includes(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.members).get(layer.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result };
    }
    

    pub fn consider(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !jcall!(self.members).containsKey(layer.clone()) {
            jcall!(self.members).put(layer.clone(), false);
        }
    }
    

    pub fn restrict(&mut self, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        for i in (0..={ let java_bound = jcall!(layers).size() - 1; java_bound }).rev() {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(layers).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if { let java_receiver = false.clone(); let java_arguments = ({ let java_argument = jcall!(self.members).get(layer.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result } {
                jcall!(layers).removeIndex(i);
            }
        }
    }
    

    // throws Exception
    pub fn choose(&mut self, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut random: Option<Rc<RefCell<Random>>>) -> bool {
        let mut live: i32 = 0;
        {
            let java_list = (layers).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            self.consider(layer.clone());
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                live += 1;
            }
            }
        }
        if live == 0 {
            return false;
        }
        let mut index: i32 = { let java_random = (random).clone(); let java_bound = live.clone(); jcall!(java_random).nextIntBounded(java_bound) };
        {
            let java_list = (layers).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } && ({ let value = index; index -= 1; value }) == 0 {
                self.include(layer.clone());
                return true;
            }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn facing(&mut self, mut subjects: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut tolerance: f64, mut inverted: bool) -> bool {
        let mut matched: bool = false;
        if !inverted {
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                self.consider(layer.clone());
                }
            }
        }
        {
            let java_list = (subjects).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            self.consider(first.clone());
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) } {
                continue;
            }
            let mut subject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut x: f64 = ((jcall!(subject).X()) as f64) + ((({ let java_field = jcall!(subject).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5;
            let mut y: f64 = ((jcall!(subject).Y()) as f64) + ((({ let java_field = jcall!(subject).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5;
            let mut any: bool = false;
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
                    continue;
                }
                let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut dx: f64 = ((jcall!(target).X()) as f64) + ((({ let java_field = jcall!(target).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5 - x;
                let mut dy: f64 = ((jcall!(target).Y()) as f64) + ((({ let java_field = jcall!(target).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5 - y;
                let mut angle: f64 = ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
                let mut delta: f64 = { let x = (((jcall!(subject).Angle()) as f64) - angle) as f64; let d = ((360.0) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                if (delta.clone()).abs() <= tolerance * 0.5 {
                    any = true;
                    if !inverted {
                        self.include(second.clone());
                    }
                }
                }
            }
            if any != inverted {
                self.include(first.clone());
                matched = true;
            }
            }
        }
        return matched.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            members: None,
        }
    }
}

