// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
pub struct GDEventForces {
    pub motions: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, Option<Rc<RefCell<Motion>>>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDEventForces
impl crate::java::lang::JavaCycles::JavaTrace for GDEventForces {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.motions, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.motions);
    }
}


impl GDEventForces {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            motions: None,
        };
        this.motions = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn setVelocity(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64) {
        let mut motion: Option<Rc<RefCell<Motion>>> = Motion::new();
        jcall!(motion).vx = x.clone();
        jcall!(motion).vy = y.clone();
        jcall!(self.motions).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), motion.clone());
    }
    

    pub fn add(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut degrees: f64, mut speed: f64) {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.motions).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), Motion::new());
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        jcall!(motion).vx += ((((degrees.clone()) as f64).to_radians()) as f64).cos() * speed;
        jcall!(motion).vy += ((((degrees.clone()) as f64).to_radians()) as f64).sin() * speed;
    }
    

    pub fn speed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            return 0.0;
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        return ((({ let java_field = jcall!(motion).vx.clone(); java_field })) as f64).hypot((({ let java_field = jcall!(motion).vy.clone(); java_field })) as f64);
    }
    

    pub fn angle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).ForceAngle()) as f64);
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        return (360.0 + ((((({ let java_field = jcall!(motion).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(motion).vx.clone(); java_field })) as f64)) as f64).to_degrees()) % 360.0;
    }
    

    pub fn reflectNormal(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut nx: f64, mut ny: f64) {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            return;
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        let mut dot: f64 = ({ let java_field = jcall!(motion).vx.clone(); java_field }) * nx + ({ let java_field = jcall!(motion).vy.clone(); java_field }) * ny;
        if dot >= 0.0 {
            return;
        }
        jcall!(motion).vx -= 2.0 * dot * nx;
        jcall!(motion).vy -= 2.0 * dot * ny;
        jcall!(motion).xFraction = 0.0;
        jcall!(motion).yFraction = 0.0;
    }
    

    pub fn reflect(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool, mut sign: i32) {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            return;
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        if horizontal {
            jcall!(motion).vx = { let assigned = ((sign) as f64) * (({ let java_field = jcall!(motion).vx.clone(); java_field }).clone()).abs(); assigned };
            jcall!(motion).xFraction = 0.0;
        } else {
            jcall!(motion).vy = { let assigned = ((sign) as f64) * (({ let java_field = jcall!(motion).vy.clone(); java_field }).clone()).abs(); assigned };
            jcall!(motion).yFraction = 0.0;
        }
    }
    

    pub fn stop(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.motions).remove(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        jcall!(layer).StopForce();
    }
    

    // throws Exception
    pub fn impulse(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut degrees: f64, mut speed: f64, mut elapsed: i64) {
        if elapsed <= 0_i64 || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
            return;
        }
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.motions).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), Motion::new());
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        let mut distance: f64 = speed * ((elapsed) as f64) / 1000.0;
        { let java_arguments = (layer.clone(), motion.clone(), { let java_argument = ((((degrees.clone()) as f64).to_radians()) as f64).cos() * distance; java_argument }, ((((degrees.clone()) as f64).to_radians()) as f64).sin() * distance, elapsed.clone(),); self.advance(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
    }
    

    pub fn component(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool, mut frame: i64) -> f64 {
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        if crate::java::lang::JavaSelf::java_is_null(&(motion)) {
            return 0.0;
        }
        let mut base: f64 = (if horizontal { ({ let java_field = jcall!(motion).vx.clone(); java_field }).clone() } else { ({ let java_field = jcall!(motion).vy.clone(); java_field }).clone() });
        if ({ let java_field = jcall!(motion).impulseFrame.clone(); java_field }) != frame {
            return base.clone();
        }
        return base + ((if horizontal { ({ let java_field = jcall!(motion).frameX.clone(); java_field }).clone() } else { ({ let java_field = jcall!(motion).frameY.clone(); java_field }).clone() }));
    }
    

    pub fn impulseXY(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut vx: f64, mut vy: f64, mut elapsed: i64) {
        self.moveBy(layer.clone(), vx * ((elapsed) as f64) / 1000.0, vy * ((elapsed) as f64) / 1000.0, elapsed.clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn impulseXY5(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut vx: f64, mut vy: f64, mut elapsed: i64, mut frame: i64) {
        self.impulseXY(layer.clone(), vx.clone(), vy.clone(), elapsed.clone());
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        if ({ let java_field = jcall!(motion).impulseFrame.clone(); java_field }) != frame {
            jcall!(motion).frameX = 0.0;
            jcall!(motion).frameY = 0.0;
            jcall!(motion).impulseFrame = frame.clone();
        }
        jcall!(motion).frameX += vx.clone();
        jcall!(motion).frameY += vy.clone();
    }
    

    pub fn moveBy(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut dx: f64, mut dy: f64, mut elapsed: i64) {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.motions).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), Motion::new());
        }
        { let java_arguments = (layer.clone(), { let java_argument = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, dx.clone(), dy.clone(), elapsed.clone(),); self.advance(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
    }
    

    // throws Exception
    pub fn rotate(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut degrees: f64) {
        if !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.motions).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), Motion::new());
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        jcall!(motion).angleFraction += degrees.clone();
        let mut turn: i32 = ((((({ let java_field = jcall!(motion).angleFraction.clone(); java_field }).clone()) as f64).round() as i64) as i32);
        jcall!(motion).angleFraction -= ((turn) as f64).clone();
        if turn != 0 {
            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ((((((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) + turn)) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn advance(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut motion: Option<Rc<RefCell<Motion>>>, mut x: f64, mut y: f64, mut elapsed: i64) {
        jcall!(motion).xFraction += x.clone();
        jcall!(motion).yFraction += y.clone();
        let mut dx: i32 = ((((({ let java_field = jcall!(motion).xFraction.clone(); java_field }).clone()) as f64).round() as i64) as i32);
        let mut dy: i32 = ((((({ let java_field = jcall!(motion).yFraction.clone(); java_field }).clone()) as f64).round() as i64) as i32);
        jcall!(motion).xFraction -= ((dx) as f64).clone();
        jcall!(motion).yFraction -= ((dy) as f64).clone();
        { let java_arguments = ({ let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + dx; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + dy; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(layer).updateGDObject(elapsed.clone());
    }
    

    // throws Exception
    pub fn step(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut elapsed: i64) {
        if elapsed <= 0_i64 {
            return;
        }
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = !jcall!(self.motions).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
            { let java_arguments = (layer.clone(), motion.clone(), ({ let java_field = jcall!(motion).vx.clone(); java_field }) * ((elapsed) as f64) / 1000.0, ({ let java_field = jcall!(motion).vy.clone(); java_field }) * ((elapsed) as f64) / 1000.0, elapsed.clone(),); self.advance(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
        }
    }
    

    pub fn reset(&mut self) {
        jcall!(self.motions).clear();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            motions: None,
        }
    }
}

pub struct Motion {
    pub vx: f64,
    pub vy: f64,
    pub xFraction: f64,
    pub yFraction: f64,
    pub angleFraction: f64,
    pub impulseFrame: i64,
    pub frameX: f64,
    pub frameY: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Motion
impl crate::java::lang::JavaCycles::JavaTrace for Motion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Motion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            vx: 0.0,
            vy: 0.0,
            xFraction: 0.0,
            yFraction: 0.0,
            angleFraction: 0.0,
            impulseFrame: 0_i64,
            frameX: 0.0,
            frameY: 0.0,
        };
        this.impulseFrame = ((-1) as i64);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

