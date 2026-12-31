// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::IdentityHashMap::IdentityHashMap;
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

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
pub struct GDFlock {
    pub flock: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Bird>>>>>>>,
    pub stepped: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, Option<i64>>>>>,
    pub birds: Vec<Option<Rc<RefCell<Bird>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDFlock
impl crate::java::lang::JavaCycles::JavaTrace for GDFlock {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.flock, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stepped, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.birds, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.flock);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stepped);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.birds);
    }
}


impl GDFlock {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            flock: None,
            stepped: None,
            birds: Vec::new(),
        };
        this.flock = WeakHashMap::new();
        this.stepped = IdentityHashMap::new();
        this.birds = vec![None; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn bird(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Bird>>> {
        if !jcall!(self.flock).containsKey(layer.clone()) {
            let mut bird: Option<Rc<RefCell<Bird>>> = Bird::new();
            jcall!(bird).x = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64);
            jcall!(bird).y = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64);
            jcall!(self.flock).put(layer.clone(), bird.clone());
        }
        return jcall!(self.flock).get(layer.clone());
    }
    

    pub fn set(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut key: String, mut value: f64) {
        let mut bird: Option<Rc<RefCell<Bird>>> = self.bird(layer.clone());
        jcall!(bird).changed |= GDFlock::settingMask(key.clone());
        GDFlock::apply(bird.clone(), key.clone(), value.clone());
    }
    

    pub fn settingMask(mut key: String) -> i32 {
        match key {
            switch_value if switch_value == String::from("MaxSpeed") => {
                return 1;
            }
            switch_value if switch_value == String::from("MaxAcceleration") => {
                return 2;
            }
            switch_value if switch_value == String::from("AlignmentWeight") => {
                return 4;
            }
            switch_value if switch_value == String::from("SeparationWeight") => {
                return 8;
            }
            switch_value if switch_value == String::from("CohesionWeight") => {
                return 16;
            }
            switch_value if switch_value == String::from("AlignmentRadius") => {
                return 32;
            }
            switch_value if switch_value == String::from("SeparationRadius") => {
                return 64;
            }
            switch_value if switch_value == String::from("CohesionRadius") => {
                return 128;
            }
            _ => {
                return 0;
            }
        }
    }
    

    pub fn needsConfiguration(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return !({ let java_field = jcall!(self.bird(layer.clone())).configured.clone(); java_field });
    }
    

    pub fn initial(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut key: String, mut value: f64) {
        let mut bird: Option<Rc<RefCell<Bird>>> = self.bird(layer.clone());
        if (({ let java_field = jcall!(bird).changed.clone(); java_field }) & GDFlock::settingMask(key.clone())) == 0 {
            GDFlock::apply(bird.clone(), key.clone(), value.clone());
        }
    }
    

    pub fn apply(mut bird: Option<Rc<RefCell<Bird>>>, mut key: String, mut value: f64) {
        match key {
            switch_value if switch_value == String::from("MaxSpeed") => {
                jcall!(bird).speed = ((0) as f64).max((value) as f64);
                
            }
            switch_value if switch_value == String::from("MaxAcceleration") => {
                jcall!(bird).acceleration = ((0) as f64).max((value) as f64);
                
            }
            switch_value if switch_value == String::from("AlignmentWeight") => {
                jcall!(bird).alignment = value.clone();
                
            }
            switch_value if switch_value == String::from("SeparationWeight") => {
                jcall!(bird).separation = value.clone();
                
            }
            switch_value if switch_value == String::from("CohesionWeight") => {
                jcall!(bird).cohesion = value.clone();
                
            }
            switch_value if switch_value == String::from("AlignmentRadius") => {
                jcall!(bird).alignmentRadius = ((0) as f64).max((value) as f64);
                
            }
            switch_value if switch_value == String::from("SeparationRadius") => {
                jcall!(bird).separationRadius = ((0) as f64).max((value) as f64);
                
            }
            switch_value if switch_value == String::from("CohesionRadius") => {
                jcall!(bird).cohesionRadius = ((0) as f64).max((value) as f64);
                
            }
            _ => {}
        }
    }
    

    pub fn seek(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut weight: f64) {
        { let java_arguments = (layer.clone(), { let java_argument = ((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_argument }, ((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64), weight.clone(),); self.seek4(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn seek4(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut weight: f64) {
        jcall!(self.bird(layer.clone())).point({ let java_argument = x - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_argument }, y - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64), weight.clone());
    }
    

    pub fn avoid(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut radius: f64, mut weight: f64) {
        let mut bird: Option<Rc<RefCell<Bird>>> = self.bird(layer.clone());
        let mut speed: f64 = ((({ let java_field = jcall!(bird).vx.clone(); java_field })) as f64).hypot((({ let java_field = jcall!(bird).vy.clone(); java_field })) as f64);
        if speed == 0.0 || radius <= 0.0 {
            return;
        }
        let mut dx: f64 = x - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
        let mut dy: f64 = y - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
        let mut distance: f64 = (({ let java_field = jcall!(bird).vy.clone(); java_field }) * dx - ({ let java_field = jcall!(bird).vx.clone(); java_field }) * dy) / speed;
        if distance > 0.0 && distance < radius {
            jcall!(bird).point(-dy, dx.clone(), weight.clone());
        } else if distance < 0.0 && distance > -radius {
            jcall!(bird).point(dy.clone(), -dx, weight.clone());
        }
    }
    

    // throws Exception
    pub fn step(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut frame: i64, mut elapsed: i64, mut rotate: bool) {
        if jcall!(self.stepped).containsKey(layers.clone()) && jcall!(self.stepped).get(layers.clone()) == frame {
            return;
        }
        jcall!(self.stepped).put(layers.clone(), frame.clone());
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) };
        if (self.birds.len() as i32) < size {
            self.birds = vec![None; (size) as usize];
        }
        for i in (0..size) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            let mut bird: Option<Rc<RefCell<Bird>>> = self.bird(layer.clone());
            if ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as i64); java_value }) != ((({ let java_field = jcall!(bird).x.clone(); java_field }).clone()) as f64).round() as i64 {
                jcall!(bird).x = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64);
            }
            if ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as i64); java_value }) != ((({ let java_field = jcall!(bird).y.clone(); java_field }).clone()) as f64).round() as i64 {
                jcall!(bird).y = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64);
            }
            jcall!(bird).rotate = rotate.clone();
            jcall!(bird).configured = true;
            { let java_index = (i) as usize; self.birds[java_index] = bird.clone(); };
        }
        for i in (0..size) {
            jcall!(self.birds[(i) as usize]).steer(self.birds.clone(), size.clone());
        }
        let mut seconds: f64 = ((((0) as i64).max((elapsed) as i64)) as f64) * 0.001;
        for i in (0..size) {
            { let java_receiver = self.birds[(i) as usize].clone(); let java_arguments = ({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }, seconds.clone(),); jcall!(java_receiver).r#move(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn remove(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.flock).remove(layer.clone());
    }
    

    pub fn clear(&mut self) {
        jcall!(self.flock).clear();
        jcall!(self.stepped).clear();
        self.birds = vec![None; (0) as usize];
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            flock: None,
            stepped: None,
            birds: Vec::new(),
        }
    }
}

pub struct Bird {
    pub x: f64,
    pub y: f64,
    pub vx: f64,
    pub vy: f64,
    pub ax: f64,
    pub ay: f64,
    pub requestX: f64,
    pub requestY: f64,
    pub speed: f64,
    pub acceleration: f64,
    pub cohesion: f64,
    pub separation: f64,
    pub alignment: f64,
    pub cohesionRadius: f64,
    pub separationRadius: f64,
    pub alignmentRadius: f64,
    pub rotate: bool,
    pub configured: bool,
    pub changed: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Bird
impl crate::java::lang::JavaCycles::JavaTrace for Bird {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Bird {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            x: 0.0,
            y: 0.0,
            vx: 0.0,
            vy: 0.0,
            ax: 0.0,
            ay: 0.0,
            requestX: 0.0,
            requestY: 0.0,
            speed: 0.0,
            acceleration: 0.0,
            cohesion: 0.0,
            separation: 0.0,
            alignment: 0.0,
            cohesionRadius: 0.0,
            separationRadius: 0.0,
            alignmentRadius: 0.0,
            rotate: false,
            configured: false,
            changed: 0,
        };
        this.speed = 360.0;
        this.acceleration = 360.0;
        this.cohesion = 1.0;
        this.separation = 10.0;
        this.alignment = 1.0;
        this.cohesionRadius = 64.0;
        this.separationRadius = 32.0;
        this.alignmentRadius = 48.0;
        this.rotate = true;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn point(&mut self, mut dx: f64, mut dy: f64, mut weight: f64) {
            let mut length: f64 = ((dx) as f64).hypot((dy) as f64);
            if length > 0.0 {
                self.requestX += weight * dx / length;
                self.requestY += weight * dy / length;
            }
        }
        

        pub fn steer(&mut self, mut neighbors: Vec<Option<Rc<RefCell<Bird>>>>, mut size: i32) {
            let mut separateX: f64 = 0.0;
            let mut separateY: f64 = 0.0;
            let mut alignX: f64 = 0.0;
            let mut alignY: f64 = 0.0;
            let mut gatherX: f64 = 0.0;
            let mut gatherY: f64 = 0.0;
            let mut close: f64 = self.separationRadius * self.separationRadius;
            let mut parallel: f64 = self.alignmentRadius * self.alignmentRadius;
            let mut gather: f64 = self.cohesionRadius * self.cohesionRadius;
            for i in (0..size) {
                let mut other: Option<Rc<RefCell<Bird>>> = neighbors[(i) as usize].clone();
                if match &(other) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
                    continue;
                }
                let mut dx: f64 = ({ let java_field = jcall!(other).x.clone(); java_field }) - self.x;
                let mut dy: f64 = ({ let java_field = jcall!(other).y.clone(); java_field }) - self.y;
                let mut distance: f64 = dx * dx + dy * dy;
                if distance < close && distance > 0.0 {
                    separateX -= dx / distance;
                    separateY -= dy / distance;
                }
                if distance < parallel {
                    alignX += ({ let java_field = jcall!(other).vx.clone(); java_field }).clone();
                    alignY += ({ let java_field = jcall!(other).vy.clone(); java_field }).clone();
                }
                if distance < gather {
                    gatherX += dx.clone();
                    gatherY += dy.clone();
                }
            }
            { let java_arguments = (separateX.clone(), separateY.clone(), self.separation.clone(),); self.point(java_arguments.0, java_arguments.1, java_arguments.2) };
            { let java_arguments = (alignX.clone(), alignY.clone(), self.alignment.clone(),); self.point(java_arguments.0, java_arguments.1, java_arguments.2) };
            { let java_arguments = (gatherX.clone(), gatherY.clone(), self.cohesion.clone(),); self.point(java_arguments.0, java_arguments.1, java_arguments.2) };
            let mut desired: f64 = ((self.requestX) as f64).hypot((self.requestY) as f64);
            let mut factor: f64 = (if desired > 0.0 { self.speed / desired } else { ((0) as f64) });
            self.ax = self.requestX * factor - self.vx;
            self.ay = self.requestY * factor - self.vy;
            let mut length: f64 = ((self.ax) as f64).hypot((self.ay) as f64);
            if length > self.acceleration {
                self.ax *= self.acceleration / length;
                self.ay *= self.acceleration / length;
            }
            self.requestX = 0.0;
            self.requestY = 0.0;
        }
        

        // throws Exception
        pub fn r#move(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut seconds: f64) {
            let mut oldX: f64 = self.vx.clone();
            let mut oldY: f64 = self.vy.clone();
            self.vx += self.ax * seconds;
            self.vy += self.ay * seconds;
            let mut length: f64 = ((self.vx) as f64).hypot((self.vy) as f64);
            if length > self.speed {
                self.vx *= self.speed / length;
                self.vy *= self.speed / length;
            }
            self.x += (oldX + self.vx) * seconds * 0.5;
            self.y += (oldY + self.vy) * seconds * 0.5;
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            { let java_receiver = anyType.clone(); let java_arguments = (((((self.x.clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
            { let java_receiver = anyType.clone(); let java_arguments = (((((self.y.clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
            if self.rotate && length > 0.0 {
                let mut heading: i16 = (({ let x = (((((((((self.vy) as f64).atan2((self.vx) as f64)) as f64).to_degrees()) as f64).round() as i64) as i32)) as i32; let y = (360) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) }) as i16);
                if (({ let java_field = jcall!(layer).as_GDGameLayer_mut().worldImage.clone(); java_field }).len() as i32) > 0 {
                    jcall!(anyType).setAngle(heading.clone());
                } else {
                    jcall!(anyType).setAngle2(heading.clone(), layer.clone());
                }
            }
            jcall!(layer).updatePosition();
        }
}

