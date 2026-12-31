// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::jbox2d::common::Vec2::Vec2;
use crate::org::jbox2d::dynamics::Body::Body;
use crate::org::jbox2d::dynamics::joints::DistanceJointDef::DistanceJointDef;
use crate::org::jbox2d::dynamics::joints::FrictionJointDef::FrictionJointDef;
use crate::org::jbox2d::dynamics::joints::JointDef::JointDef;
use crate::org::jbox2d::dynamics::joints::PrismaticJointDef::PrismaticJointDef;
use crate::org::jbox2d::dynamics::joints::PulleyJointDef::PulleyJointDef;
use crate::org::jbox2d::dynamics::joints::RevoluteJointDef::RevoluteJointDef;
use crate::org::jbox2d::dynamics::joints::RopeJointDef::RopeJointDef;
use crate::org::jbox2d::dynamics::joints::WeldJointDef::WeldJointDef;
use crate::org::jbox2d::dynamics::joints::WheelJointDef::WheelJointDef;
use crate::java::lang::Exception::*;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
pub struct GDPhysicsJoints {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPhysicsJoints
impl crate::java::lang::JavaCycles::JavaTrace for GDPhysicsJoints {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl GDPhysicsJoints {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn enabled(mut value: String) -> bool {
        return ({ let java_value = String::from("yes").eq_ignore_ascii_case(&value.clone()) || (String::from("1") == value.clone()); java_value }) || value.clone().eq_ignore_ascii_case("true");
    }
    

    pub fn angle(mut degrees: f64) -> f32 {
        return ((((degrees.clone()) as f64).to_radians()) as f32);
    }
    

    pub fn axis(mut owner: Option<Rc<RefCell<Body>>>, mut degrees: f64) -> Option<Rc<RefCell<Vec2>>> {
        let mut angle: f64 = ({ let java_value = ((degrees.clone()) as f64).to_radians(); java_value }) - ((jcall!(owner).getAngle()) as f64);
        return Vec2::of({ let java_argument = ((((angle.clone()) as f64).cos()) as f32); java_argument }, ((((angle.clone()) as f64).sin()) as f32));
    }
    

    // throws Exception
    pub fn position(mut action: Option<Rc<RefCell<GDInstruction>>>, mut index: i32, mut scale: f32) -> Option<Rc<RefCell<Vec2>>> {
        return Vec2::of({ let java_argument = ((jcall!(action).n(index.clone())) as f32) / scale; java_argument }, ((jcall!(action).n(index + 1)) as f32) / scale);
    }
    

    // throws Exception
    pub fn create(mut r#type: String, mut a: Option<Rc<RefCell<Body>>>, mut b: Option<Rc<RefCell<Body>>>, mut data: Option<Rc<RefCell<GDInstruction>>>, mut scale: f32) -> Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>> {
        let mut first: Option<Rc<RefCell<Vec2>>> = GDPhysicsJoints::position(data.clone(), 2, scale.clone());
        let mut second: Option<Rc<RefCell<Vec2>>> = GDPhysicsJoints::position(data.clone(), 5, scale.clone());
        let mut localA: Option<Rc<RefCell<Vec2>>> = jcall!(a).getLocalPoint(first.clone());
        let mut localB: Option<Rc<RefCell<Vec2>>> = jcall!(b).getLocalPoint(second.clone());
        let mut result: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>> = None;
        if (String::from("Physics2::AddDistanceJoint") == r#type.clone()) {
            let mut distance: Option<Rc<RefCell<DistanceJointDef>>> = DistanceJointDef::new();
            jcall!(distance).initialize(a.clone(), b.clone(), first.clone(), second.clone());
            if jcall!(data).n(7) > 0.0 {
                jcall!(distance).length = ((((jcall!(data).n(7)) as f32) / scale) as i32);
            }
            jcall!(distance).frequencyHz = ((((0) as f64).max((jcall!(data).n(8)) as f64)) as f32);
            jcall!(distance).dampingRatio = (if (jcall!(data).p(9).chars().count() as i32) == 0 { ((1) as f32) } else { ((((0) as f64).max((jcall!(data).n(9)) as f64)) as f32) });
            result = distance.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddRevoluteJointBetweenTwoBodies") == r#type.clone()) {
            let mut pivot: Option<Rc<RefCell<RevoluteJointDef>>> = RevoluteJointDef::new();
            jcall!(({ let java_field = jcall!(pivot).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(pivot).localAnchorB.clone(); java_field })).set(localB.clone());
            jcall!(pivot).enableLimit = GDPhysicsJoints::enabled(jcall!(data).p(7));
            jcall!(pivot).referenceAngle = GDPhysicsJoints::angle(jcall!(data).n(8));
            jcall!(pivot).lowerAngle = GDPhysicsJoints::angle(jcall!(data).n(9));
            jcall!(pivot).upperAngle = GDPhysicsJoints::angle(jcall!(data).n(10));
            jcall!(pivot).enableMotor = GDPhysicsJoints::enabled(jcall!(data).p(11));
            jcall!(pivot).motorSpeed = GDPhysicsJoints::angle(jcall!(data).n(12));
            jcall!(pivot).maxMotorTorque = ((((0) as f64).max((jcall!(data).n(13)) as f64)) as f32);
            result = pivot.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddPrismaticJoint") == r#type.clone()) {
            let mut slider: Option<Rc<RefCell<PrismaticJointDef>>> = PrismaticJointDef::new();
            jcall!(({ let java_field = jcall!(slider).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(slider).localAnchorB.clone(); java_field })).set(localB.clone());
            { let java_receiver = ({ let java_field = jcall!(slider).localAxisA.clone(); java_field }).clone(); let java_arguments = (GDPhysicsJoints::axis(a.clone(), jcall!(data).n(7)),); jcall!(java_receiver).set(java_arguments.0); };
            jcall!(slider).referenceAngle = GDPhysicsJoints::angle(jcall!(data).n(8));
            jcall!(slider).enableLimit = GDPhysicsJoints::enabled(jcall!(data).p(9));
            jcall!(slider).lowerTranslation = ((jcall!(data).n(10)) as f32) / scale;
            jcall!(slider).upperTranslation = ((jcall!(data).n(11)) as f32) / scale;
            jcall!(slider).enableMotor = GDPhysicsJoints::enabled(jcall!(data).p(12));
            jcall!(slider).motorSpeed = ((jcall!(data).n(13)) as f32) / scale;
            jcall!(slider).maxMotorForce = ((((0) as f64).max((jcall!(data).n(14)) as f64)) as f32);
            result = slider.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddPulleyJoint") == r#type.clone()) {
            let mut pulley: Option<Rc<RefCell<PulleyJointDef>>> = PulleyJointDef::new();
            let mut ratio: f32 = ((jcall!(data).n(13)) as f32);
            { let java_receiver = pulley.clone(); let java_arguments = (a.clone(), b.clone(), { let java_argument = GDPhysicsJoints::position(data.clone(), 7, scale.clone()); java_argument }, GDPhysicsJoints::position(data.clone(), 9, scale.clone()), first.clone(), second.clone(), (if ratio > 0.0_f32 { ratio.clone() } else { ((1) as f32) }),); jcall!(java_receiver).initialize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
            if jcall!(data).n(11) > 0.0 {
                jcall!(pulley).lengthA = ((jcall!(data).n(11)) as f32) / scale;
            }
            if jcall!(data).n(12) > 0.0 {
                jcall!(pulley).lengthB = ((jcall!(data).n(12)) as f32) / scale;
            }
            result = pulley.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddWheelJoint") == r#type.clone()) {
            let mut wheel: Option<Rc<RefCell<WheelJointDef>>> = WheelJointDef::new();
            jcall!(({ let java_field = jcall!(wheel).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(wheel).localAnchorB.clone(); java_field })).set(localB.clone());
            { let java_receiver = ({ let java_field = jcall!(wheel).localAxisA.clone(); java_field }).clone(); let java_arguments = (GDPhysicsJoints::axis(a.clone(), jcall!(data).n(7)),); jcall!(java_receiver).set(java_arguments.0); };
            jcall!(wheel).frequencyHz = (if jcall!(data).n(8) > 0.0 { ((jcall!(data).n(8)) as f32) } else { ((1) as f32) });
            jcall!(wheel).dampingRatio = ((((0) as f64).max((jcall!(data).n(9)) as f64)) as f32);
            jcall!(wheel).enableMotor = GDPhysicsJoints::enabled(jcall!(data).p(10));
            jcall!(wheel).motorSpeed = GDPhysicsJoints::angle(jcall!(data).n(11));
            jcall!(wheel).maxMotorTorque = ((((0) as f64).max((jcall!(data).n(12)) as f64)) as f32);
            result = wheel.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddWeldJoint") == r#type.clone()) {
            let mut weld: Option<Rc<RefCell<WeldJointDef>>> = WeldJointDef::new();
            jcall!(({ let java_field = jcall!(weld).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(weld).localAnchorB.clone(); java_field })).set(localB.clone());
            jcall!(weld).referenceAngle = GDPhysicsJoints::angle(jcall!(data).n(7));
            jcall!(weld).frequencyHz = (if jcall!(data).n(8) > 0.0 { ((jcall!(data).n(8)) as f32) } else { ((1) as f32) });
            jcall!(weld).dampingRatio = ((((0) as f64).max((jcall!(data).n(9)) as f64)) as f32);
            result = weld.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddRopeJoint") == r#type.clone()) {
            let mut rope: Option<Rc<RefCell<RopeJointDef>>> = RopeJointDef::new();
            jcall!(({ let java_field = jcall!(rope).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(rope).localAnchorB.clone(); java_field })).set(localB.clone());
            jcall!(rope).maxLength = (if jcall!(data).n(7) > 0.0 { ((jcall!(data).n(7)) as f32) / scale } else { ((jcall!(jcall!(second).sub(first.clone())).length()) as f32) });
            result = rope.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else if (String::from("Physics2::AddFrictionJoint") == r#type.clone()) {
            let mut friction: Option<Rc<RefCell<FrictionJointDef>>> = FrictionJointDef::new();
            jcall!(({ let java_field = jcall!(friction).localAnchorA.clone(); java_field })).set(localA.clone());
            jcall!(({ let java_field = jcall!(friction).localAnchorB.clone(); java_field })).set(localB.clone());
            jcall!(friction).maxForce = ((((0) as f64).max((jcall!(data).n(7)) as f64)) as f32);
            jcall!(friction).maxTorque = ((((0) as f64).max((jcall!(data).n(8)) as f64)) as f32);
            result = friction.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>);
        } else {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (r#type.clone())));
        }
        jcall!(result).as_JointDef_mut().bodyA = a.clone();
        jcall!(result).as_JointDef_mut().bodyB = b.clone();
        jcall!(result).as_JointDef_mut().collideConnected = GDPhysicsJoints::enabled({ let java_receiver = data.clone(); let java_arguments = (jcall!(data).parameterCount() - 2,); let java_result = jcall!(java_receiver).p(java_arguments.0); java_result });
        return result.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

