// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use super::GDObject::GDObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Per-instance aiming and post-event movement from the Turret behavior. 
pub struct GDTurret {
    pub name: String,
    pub minimum: f64,
    pub maximum: f64,
    pub speedMax: f64,
    pub acceleration: f64,
    pub deceleration: f64,
    pub rotate: bool,
    pub origin: f64,
    pub angle: f64,
    pub speed: f64,
    pub clockwise: bool,
    pub counterClockwise: bool,
    pub moved: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDTurret
impl crate::java::lang::JavaCycles::JavaTrace for GDTurret {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl GDTurret {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut name: String, mut minimum: f64, mut maximum: f64, mut speedMax: f64, mut acceleration: f64, mut deceleration: f64, mut rotate: bool) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut name: String, mut minimum: f64, mut maximum: f64, mut speedMax: f64, mut acceleration: f64, mut deceleration: f64, mut rotate: bool) {
        let this: &mut Self = self;
        this.name = name.clone();
        this.minimum = minimum.clone();
        this.maximum = maximum.clone();
        this.speedMax = speedMax.clone();
        this.acceleration = acceleration.clone();
        this.deceleration = deceleration.clone();
        this.rotate = rotate.clone();
        this.angle = { let java_arguments = ((minimum + maximum) / 2.0,); this.limit(java_arguments.0) };
        this.origin = (minimum + maximum) / 2.0 - 180.0;
    }

    pub fn new(mut name: String, mut minimum: f64, mut maximum: f64, mut speedMax: f64, mut acceleration: f64, mut deceleration: f64, mut rotate: bool) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this
    }
    

    pub fn degrees(mut value: f64) -> f64 {
        return value - 360.0 * ((value / 360.0) as f64).floor();
    }
    

    pub fn limit(&mut self, mut value: f64) -> f64 {
        if self.minimum == self.maximum {
            return GDTurret::degrees(value.clone());
        }
        if self.minimum < self.maximum {
            return (self.minimum).max((self.maximum).min(value));
        }
        return value.clone();
    }
    

    pub fn target(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: f64, mut y: f64) -> f64 {
        let mut direction: f64 = ((((y - ((jcall!(anyType).Y()) as f64)) as f64).atan2((x - ((jcall!(anyType).X()) as f64)) as f64)) as f64).to_degrees();
        return self.origin + GDTurret::degrees(direction - self.origin);
    }
    

    pub fn angle(&mut self) -> f64 {
        return self.angle.clone();
    }
    

    pub fn moving(&mut self) -> bool {
        return self.moved.clone();
    }
    

    pub fn moveClockwise(&mut self) {
        self.clockwise = true;
    }
    

    pub fn moveCounterClockwise(&mut self) {
        self.counterClockwise = true;
    }
    

    pub fn moveToward(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: f64, mut y: f64, mut margin: f64) {
        let mut target: f64 = self.target(anyType.clone(), x.clone(), y.clone());
        if self.minimum < self.maximum {
            if self.angle > target + margin {
                self.moveCounterClockwise();
            }
            if self.angle < target - margin {
                self.moveClockwise();
            }
        } else if self.minimum == self.maximum {
            if GDTurret::degrees(180.0 + target - self.angle) < 180.0 - margin {
                self.moveCounterClockwise();
            }
            if GDTurret::degrees(180.0 + self.angle - target) < 180.0 - margin {
                self.moveClockwise();
            }
        }
    }
    

    pub fn aimToward(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64) {
        { let java_arguments = (layer.clone(), { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), x.clone(), y.clone(),); self.target(java_arguments.0, java_arguments.1, java_arguments.2) },); self.aim(java_arguments.0, java_arguments.1) };
    }
    

    pub fn aim(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        self.angle = self.limit(value.clone());
        if self.rotate {
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).setAngle2(((self.angle) as i16), layer.clone());
        }
    }
    

    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut elapsedMillis: i64) {
        let mut seconds: f64 = ((elapsedMillis) as f64) / 1000.0;
        if self.clockwise == self.counterClockwise {
            if self.speed > 0.0 {
                self.speed = { let java_value = (((0) as f64).max((self.speed - self.deceleration * seconds) as f64)).clone(); java_value };
            } else if self.speed < 0.0 {
                self.speed = { let java_value = (((0) as f64).min((self.speed + self.deceleration * seconds) as f64)).clone(); java_value };
            }
        } else {
            self.speed += ((if self.clockwise { self.acceleration.clone() } else { -self.acceleration })) * seconds;
            self.speed = { let java_value = ((-self.speedMax).max((self.speedMax).min(self.speed))).clone(); java_value };
        }
        { let java_arguments = (layer.clone(), self.angle + self.speed * seconds,); self.aim(java_arguments.0, java_arguments.1) };
        self.moved = self.speed != 0.0;
        self.clockwise = false;
        self.counterClockwise = false;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDTurret ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            name: String::new(),
            minimum: 0.0,
            maximum: 0.0,
            speedMax: 0.0,
            acceleration: 0.0,
            deceleration: 0.0,
            rotate: false,
            origin: 0.0,
            angle: 0.0,
            speed: 0.0,
            clockwise: false,
            counterClockwise: false,
            moved: false,
        }
    }
}

