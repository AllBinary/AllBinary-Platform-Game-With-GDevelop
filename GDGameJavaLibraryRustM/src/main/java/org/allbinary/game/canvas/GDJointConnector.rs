// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
pub struct GDJointConnector {
    pub joint: i32,
    pub distance: f64,
    pub frequency: f64,
    pub damping: f64,
    pub breakingForce: f64,
    pub motor: bool,
    pub speed: f64,
    pub torque: f64,
    pub limits: bool,
    pub lower: f64,
    pub upper: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDJointConnector
impl crate::java::lang::JavaCycles::JavaTrace for GDJointConnector {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDJointConnector_ID: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("JointID"));
pub static GDJointConnector_WELD_FREQUENCY: crate::JavaStatic<f64> = crate::JavaStatic::new(|| 30.0);
pub static GDJointConnector_WELD_DAMPING: crate::JavaStatic<f64> = crate::JavaStatic::new(|| 1.0);

impl GDJointConnector {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            joint: 0,
            distance: 0.0,
            frequency: 0.0,
            damping: 0.0,
            breakingForce: 0.0,
            motor: false,
            speed: 0.0,
            torque: 0.0,
            limits: false,
            lower: 0.0,
            upper: 0.0,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn configure(&mut self, mut distance: f64, mut frequency: f64, mut damping: f64, mut breakingForce: f64, mut motor: bool, mut speed: f64, mut torque: f64, mut limits: bool, mut lower: f64, mut upper: f64) {
        self.distance = distance.clone();
        self.frequency = frequency.clone();
        self.damping = damping.clone();
        self.breakingForce = breakingForce.clone();
        self.motor = motor.clone();
        self.speed = speed.clone();
        self.torque = torque.clone();
        self.limits = limits.clone();
        self.lower = lower.clone();
        self.upper = upper.clone();
    }
    

    pub fn contains(mut area: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> bool {
        let mut angle: f64 = ((jcall!(area).Angle()) as f64).to_radians();
        let mut cos: f64 = ((angle.clone()) as f64).cos();
        let mut sin: f64 = ((angle.clone()) as f64).sin();
        let mut dx: f64 = ((({ let java_value = jcall!(point).CenterX(); java_value }) - jcall!(area).CenterX()) as f64);
        let mut dy: f64 = ((({ let java_value = jcall!(point).CenterY(); java_value }) - jcall!(area).CenterY()) as f64);
        return ({ let java_value = (dx * cos + dy * sin).abs() <= ((({ let java_field = jcall!(area).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_value }) && (dy * cos - dx * sin).abs() <= ((({ let java_field = jcall!(area).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5;
    }
    

    pub fn number(mut value: f64) -> String {
        return (value.clone()).to_string();
    }
    

    // throws Exception
    pub fn create(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut operation: String, mut marker: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut commonAnchor: bool) -> i32 {
        let mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = (if commonAnchor { ({ let java_field = jcall!(marker).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>) } else { (({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>) });
        let mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = (if commonAnchor { ({ let java_field = jcall!(marker).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>) } else { (({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>) });
        let mut x1: String = (jcall!(a).CenterX()).to_string();
        let mut y1: String = (jcall!(a).CenterY()).to_string();
        let mut x2: String = (jcall!(b).CenterX()).to_string();
        let mut y2: String = (jcall!(b).CenterY()).to_string();
        let mut angle: String = (({ let java_value = ((jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32); java_value }) - ((jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32)).to_string();
        let mut args: Vec<String> = Vec::new();
        let mut r#type: String = String::new();
        match operation {
            switch_value if switch_value == String::from("CreateRevoluteJoints") => {
                r#type = String::from("Physics2::AddRevoluteJointBetweenTwoBodies");
                args = { let java_value = (vec![String::from(""), String::from(""), x1.clone(), y1.clone(), String::from(""), x2.clone(), y2.clone(), (self.limits.clone()).to_string(), angle.clone(), GDJointConnector::number(self.lower.clone()), GDJointConnector::number(self.upper.clone()), (self.motor.clone()).to_string(), GDJointConnector::number(self.speed.clone()), GDJointConnector::number(self.torque.clone()), String::from("no"), String::from("")]).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("CreateWeldJoints") => {
                r#type = String::from("Physics2::AddWeldJoint");
                args = { let java_value = (vec![String::from(""), String::from(""), x1.clone(), y1.clone(), String::from(""), x2.clone(), y2.clone(), angle.clone(), GDJointConnector::number(GDJointConnector_WELD_FREQUENCY.with(Clone::clone).clone()), GDJointConnector::number(GDJointConnector_WELD_DAMPING.with(Clone::clone).clone()), String::from("no"), String::from("")]).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("CreateDistanceJoints") => {
                r#type = String::from("Physics2::AddDistanceJoint");
                args = { let java_value = (vec![String::from(""), String::from(""), x1.clone(), y1.clone(), String::from(""), x2.clone(), y2.clone(), GDJointConnector::number(self.distance.clone()), GDJointConnector::number(self.frequency.clone()), GDJointConnector::number(self.damping.clone()), String::from("no"), String::from("")]).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("CreateRopeJoints") => {
                r#type = String::from("Physics2::AddRopeJoint");
                args = { let java_value = (vec![String::from(""), String::from(""), x1.clone(), y1.clone(), String::from(""), x2.clone(), y2.clone(), GDJointConnector::number(self.distance.clone()), String::from("no"), String::from("")]).clone(); java_value };
                
            }
            _ => {
                return 0;
            }
        }
        let mut action: Option<Rc<RefCell<GDInstruction>>> = GDInstruction::new(({ let java_field = jcall!(data).scene.clone(); java_field }).clone(), ({ let java_field = jcall!(data).game.clone(); java_field }).clone(), vec![None; (0) as usize], r#type.clone(), false, args.clone());
        return jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).physics()).connect(r#type.clone(), first.clone(), second.clone(), action.clone());
    }
    

    // throws Exception
    pub fn connect(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut operation: String, mut marker: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut bodies: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        if self.joint != 0 || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(marker)) } {
            return;
        }
        let mut common: bool = (operation == String::from("CreateWeldJoints")) || (operation == String::from("CreateRevoluteJoints"));
        let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = marker.clone();
        {
            let java_list = (bodies).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if match (&candidate, &first) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || match (&candidate, &marker) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(candidate)) } {
                continue;
            }
            if !((if common { GDJointConnector::contains(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), ({ let java_field = jcall!(marker).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) } else { GDJointConnector::contains(({ let java_field = jcall!(marker).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), ({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) })) {
                continue;
            }
            if match (&first, &marker) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                first = candidate.clone();
                GDInstruction::link(first.clone(), marker.clone());
            } else {
                self.joint = self.create(data.clone(), operation.clone(), marker.clone(), first.clone(), candidate.clone(), common.clone());
                if self.joint != 0 {
                    GDInstruction::link(candidate.clone(), marker.clone());
                    jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(marker).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), GDJointConnector_ID.with(Clone::clone).clone(), crate::java_into_object(self.joint.clone()));
                }
                break;
            }
            }
        }
    }
    

    // throws Exception
    pub fn update(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut operation: String) -> bool {
        match operation {
            switch_value if switch_value == String::from("SetBreakingForce") => {
                self.breakingForce = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetEnableMotor") || switch_value == String::from("SetMotorEnabled") => {
                self.motor = { let java_value = (GDPhysicsJoints::GDPhysicsJoints::enabled(jcall!(data).p(2))).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetMotorStrength") => {
                self.torque = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetMotorSpeed") => {
                self.speed = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetEnableAngleLimits") => {
                self.limits = { let java_value = (GDPhysicsJoints::GDPhysicsJoints::enabled(jcall!(data).p(2))).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetClockwiseAngleLimit") => {
                self.upper = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetCounterClockwiseAngleLimit") => {
                self.lower = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetFrequency") => {
                self.frequency = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetDampingRatio") => {
                self.damping = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("SetMaxDistance") => {
                self.distance = { let java_value = (jcall!(data).n(2)).clone(); java_value };
                
            }
            switch_value if switch_value == String::from("BreakJointIfNeeded") => {
                if self.joint > 0 && jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).physics()).reactionForce(self.joint.clone()) >= self.breakingForce {
                    jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).physics()).remove(self.joint.clone());
                    self.joint = -1;
                }
                
            }
            _ => {
                return false;
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn execute(mut data: Option<Rc<RefCell<GDInstruction>>>, mut r#type: String, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut index: i32) -> bool {
        let mut operation: String = r#type[(r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        if operation.starts_with(&String::from("Create")) {
            let mut bodies: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), bodies.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
            { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(3), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
            {
                let java_iterable = (({ let java_field = jcall!(data).selection.clone(); java_field })).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut marker: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).jointConnector(marker.clone())).connect(data.clone(), operation.clone(), marker.clone(), bodies.clone());
                }
            }
            return true;
        }
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(0), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        if index >= 0 {
            return ({ let java_value = index < jcall!(({ let java_field = jcall!(data).selection.clone(); java_field })).size(); java_value }) && jcall!({ let java_receiver = ({ let java_field = jcall!(data).state.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(data).selection.clone(); java_field })).get(index.clone()); java_argument },); let java_result = jcall!(java_receiver).jointConnector(java_arguments.0); java_result }).update(data.clone(), operation.clone());
        }
        for mut marker in (picked).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(marker)) && jcall!(({ let java_field = jcall!(data).selection.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(marker.clone())) {
                return jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).jointConnector(marker.clone())).update(data.clone(), operation.clone());
            }
        }
        {
            let java_iterable = (({ let java_field = jcall!(data).selection.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut marker: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !jcall!(jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).jointConnector(marker.clone())).update(data.clone(), operation.clone()) {
                return false;
            }
            }
        }
        return true;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            joint: 0,
            distance: 0.0,
            frequency: 0.0,
            damping: 0.0,
            breakingForce: 0.0,
            motor: false,
            speed: 0.0,
            torque: 0.0,
            limits: false,
            lower: 0.0,
            upper: 0.0,
        }
    }
}

