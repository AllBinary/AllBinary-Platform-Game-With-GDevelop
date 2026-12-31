// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Fixed-step ground and air motion on a Tiled polygon profile. 
pub struct GDHedgehogMotion {
    pub bodies: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Body>>>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDHedgehogMotion
impl crate::java::lang::JavaCycles::JavaTrace for GDHedgehogMotion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bodies, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bodies);
    }
}


impl GDHedgehogMotion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            bodies: None,
        };
        this.bodies = IdentityHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn body(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Body>>> {
        if !jcall!(self.bodies).containsKey(layer.clone()) {
            jcall!(self.bodies).put(layer.clone(), Body::new(layer.clone()));
        }
        return jcall!(self.bodies).get(layer.clone());
    }
    

    pub fn reset(&mut self) {
        jcall!(self.bodies).clear();
    }
    

    pub fn control(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut control: String) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if (String::from("Left") == control.clone()) {
            jcall!(body).left = true;
        } else if (String::from("Right") == control.clone()) {
            jcall!(body).right = true;
        } else if (String::from("Jump") == control.clone()) {
            jcall!(body).jump = true;
        }
    }
    

    pub fn approach(mut value: f64, mut target: f64, mut change: f64) -> f64 {
        return (if value < target { (target).min(value + change) } else { (target).max(value - change) });
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut profile: Option<Rc<RefCell<Profile>>>, mut milliseconds: i64, mut name: String, mut controls: bool, mut gravity: f64, mut jump: f64, mut maxSpeed: f64, mut fallLimit: f64, mut acceleration: f64, mut airAcceleration: f64, mut friction: f64, mut braking: f64, mut jumpReducer: f64, mut originToFoot: f64, mut sensor: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut foot: f64 = ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64).clone();
        if controls {
            jcall!(body).left |= jcall!(state).held(String::from("Left"));
            jcall!(body).right |= jcall!(state).held(String::from("Right"));
            jcall!(body).jump |= jcall!(state).held(String::from("Space"));
        }
        if ({ let java_value = ({ let java_value = ((({ let java_field = jcall!(body).x.clone(); java_field }).clone()) as f64).round() as i64; java_value }) != (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as i64); java_value }) || ({ let java_value = ((({ let java_field = jcall!(body).y.clone(); java_field }).clone()) as f64).round() as i64; java_value }) != (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as i64) {
            jcall!(body).x = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64);
            jcall!(body).y = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64);
            jcall!(body).grounded = false;
        }
        if !({ let java_field = jcall!(body).placed.clone(); java_field }) {
            jcall!(body).y -= foot - originToFoot;
            jcall!(body).placed = true;
        }
        let mut direction: i32 = ((if ({ let java_field = jcall!(body).right.clone(); java_field }) { 1 } else { 0 })) - ((if ({ let java_field = jcall!(body).left.clone(); java_field }) { 1 } else { 0 }));
        if !({ let java_field = jcall!(body).jump.clone(); java_field }) && ({ let java_field = jcall!(body).previousJump.clone(); java_field }) && ({ let java_field = jcall!(body).vy.clone(); java_field }) < -jump * jumpReducer {
            jcall!(body).vy = -jump * jumpReducer;
        }
        let mut steps: i32 = (1).max(((((((((100) as i64).min((milliseconds) as i64)) as f64) / 8.0) as f64).ceil()) as i32));
        let mut dt: f64 = ((((100) as i64).min((milliseconds) as i64)) as f64) * 0.001 / ((steps) as f64);
        for i in (0..steps) {
            let mut bottom: f64 = ({ let java_field = jcall!(body).y.clone(); java_field }) + foot;
            let mut rate: f64 = (if ({ let java_field = jcall!(body).grounded.clone(); java_field }) { ((if direction == 0 { friction.clone() } else { ((if ({ let java_field = jcall!(body).vx.clone(); java_field }) * ((direction) as f64) < 0.0 { braking.clone() } else { acceleration.clone() })) })) } else { airAcceleration.clone() });
            if direction != 0 || ({ let java_field = jcall!(body).grounded.clone(); java_field }) {
                jcall!(body).vx = { let assigned = GDHedgehogMotion::approach(({ let java_field = jcall!(body).vx.clone(); java_field }).clone(), ((direction) as f64) * maxSpeed, rate * dt); assigned };
            }
            if ({ let java_field = jcall!(body).grounded.clone(); java_field }) && ({ let java_field = jcall!(body).jump.clone(); java_field }) && !({ let java_field = jcall!(body).previousJump.clone(); java_field }) {
                jcall!(body).vy = -jump;
                jcall!(body).grounded = false;
            }
            let mut dx: f64 = ({ let java_field = jcall!(body).vx.clone(); java_field }) * dt;
            jcall!(body).x += dx.clone();
            jcall!(body).vy = { let assigned = (fallLimit).min(({ let java_field = jcall!(body).vy.clone(); java_field }) + gravity * dt); assigned };
            let mut dy: f64 = ({ let java_field = jcall!(body).vy.clone(); java_field }) * dt;
            let mut snap: f64 = (if ({ let java_field = jcall!(body).grounded.clone(); java_field }) { ((3) as f64).max(((dx.clone()).abs() + 1.0) as f64) } else { ((1) as f64) });
            let mut surface: f64 = { let java_receiver = profile.clone(); let java_arguments = (({ let java_field = jcall!(body).x.clone(); java_field }) + sensor, bottom.clone(), snap.clone(), (snap).max(dy),); let java_result = jcall!(java_receiver).support(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
            if ({ let java_field = jcall!(body).vy.clone(); java_field }) >= 0.0 && (surface.clone()).is_finite() {
                jcall!(body).y = surface - foot;
                jcall!(body).vy = 0.0;
                jcall!(body).grounded = true;
            } else {
                jcall!(body).grounded = false;
                jcall!(body).y += dy.clone();
            }
        }
        { let java_receiver = anyType.clone(); let java_arguments = (((((({ let java_field = jcall!(body).x.clone(); java_field }).clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
        { let java_receiver = anyType.clone(); let java_arguments = (((((({ let java_field = jcall!(body).y.clone(); java_field }).clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
        jcall!(layer).updatePosition();
        let mut prefix: String = format!("{}{}", format!("{}{}", String::from("__behavior."), name), String::from("."));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("GroundSpeed")), crate::java_into_object(({ let java_field = jcall!(body).vx.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("SpeedX")), crate::java_into_object(({ let java_field = jcall!(body).vx.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("SpeedY")), crate::java_into_object(({ let java_field = jcall!(body).vy.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("IsOnFloor")), crate::java_into_object(({ let java_field = jcall!(body).grounded.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("IsJumping")), crate::java_into_object(!({ let java_field = jcall!(body).grounded.clone(); java_field }) && ({ let java_field = jcall!(body).vy.clone(); java_field }) < 0.0));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("IsLeftKeyPressed")), crate::java_into_object(({ let java_field = jcall!(body).left.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), format!("{}{}", prefix, String::from("IsRightKeyPressed")), crate::java_into_object(({ let java_field = jcall!(body).right.clone(); java_field }).clone()));
        jcall!(body).previousJump = { let assigned = ({ let java_field = jcall!(body).jump.clone(); java_field }).clone(); assigned };
        jcall!(body).left = false;
        jcall!(body).right = false;
        jcall!(body).jump = false;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            bodies: None,
        }
    }
}

pub struct Body {
    pub x: f64,
    pub y: f64,
    pub vx: f64,
    pub vy: f64,
    pub grounded: bool,
    pub placed: bool,
    pub left: bool,
    pub right: bool,
    pub jump: bool,
    pub previousJump: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Body
impl crate::java::lang::JavaCycles::JavaTrace for Body {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Body {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Self {
            let mut this = Self {
            x: 0.0,
            y: 0.0,
            vx: 0.0,
            vy: 0.0,
            grounded: false,
            placed: false,
            left: false,
            right: false,
            jump: false,
            previousJump: false,
            };
            this.x = { let java_value = ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64)).clone(); java_value };
            this.y = { let java_value = ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64)).clone(); java_value };
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer))))
        }
}

pub struct Profile {
    pub edges: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Profile
impl crate::java::lang::JavaCycles::JavaTrace for Profile {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.edges, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.edges);
    }
}


impl Profile {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut encoded: String) -> Self {
            let mut this = Self {
            edges: None,
            };
        this.edges = ArrayList::new();
            let mut index: i32 = 0;
            while index < (encoded.chars().count() as i32) {
                let mut edge: Vec<i32> = vec![0; (4) as usize];
                for i in (0..(edge.len() as i32)) {
                    let mut end: i32 = { let java_from = (index).max(0) as usize; encoded.get(java_from..).and_then(|java_rest| java_rest.find(',')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
                    edge[(i) as usize] = encoded[(index) as usize..(end) as usize].to_string().parse::<i32>().unwrap();
                    index = end + 1;
                }
                jcall!(this.edges).add(crate::java_into_object(edge.clone()));
            }
            this
        }

        pub fn new(mut encoded: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(encoded))))
        }
        

        pub fn support(&mut self, mut x: f64, mut bottom: f64, mut above: f64, mut below: f64) -> f64 {
            let mut nearest: f64 = f64::INFINITY.clone();
            for i in (0..{ let java_bound = jcall!(self.edges).size(); java_bound }) {
                let mut edge: Vec<i32> = jcall!(self.edges).get(i.clone());
                if x < ((edge[(0) as usize]) as f64) || x >= ((edge[(2) as usize]) as f64) {
                    continue;
                }
                let mut y: f64 = ((edge[(1) as usize]) as f64) + (x - ((edge[(0) as usize]) as f64)) * (((edge[(3) as usize] - edge[(1) as usize])) as f64) / (((edge[(2) as usize] - edge[(0) as usize])) as f64);
                if bottom - above <= y && y <= bottom + below {
                    nearest = { let java_value = ((nearest).min(y)).clone(); java_value };
                }
            }
            return nearest.clone();
        }
}

