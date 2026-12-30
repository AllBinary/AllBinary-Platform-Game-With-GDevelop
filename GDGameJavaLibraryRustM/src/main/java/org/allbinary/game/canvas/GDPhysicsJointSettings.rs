// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::HashMap::HashMap;
use crate::org::jbox2d::common::Vec2::Vec2;
use crate::org::jbox2d::dynamics::joints::Joint::Joint;
use crate::org::jbox2d::dynamics::joints::DistanceJoint::DistanceJoint;
use crate::org::jbox2d::dynamics::joints::FrictionJoint::FrictionJoint;
use crate::org::jbox2d::dynamics::joints::GearJoint::GearJoint;
use crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint;
use crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint;
use crate::org::jbox2d::dynamics::joints::PulleyJoint::PulleyJoint;
use crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint;
use crate::org::jbox2d::dynamics::joints::RopeJoint::RopeJoint;
use crate::org::jbox2d::dynamics::joints::WeldJoint::WeldJoint;
use crate::org::jbox2d::dynamics::joints::WheelJoint::WheelJoint;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
pub struct GDPhysicsJointSettings {
}


impl GDPhysicsJointSettings {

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
    

    pub fn axisAngle(mut axis: Option<Rc<RefCell<Vec2>>>) -> f64 {
        return ((((({ let java_field = jcall!(axis).y.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(axis).x.clone(); java_field })) as f64)) as f64).to_degrees();
    }
    

    pub fn id(mut joints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut joint: Option<Rc<RefCell<Joint>>>) -> i32 {
        {
            let java_iterable = (jcall!(joints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut key: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if match (&joint, &jcall!(joints).get(crate::java_into_object((key.clone()).expect("NullPointerException")))) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return key.clone();
            }
            }
        }
        return 0;
    }
    

    pub fn read(mut joints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut joint: Option<Rc<RefCell<Joint>>>, mut property: String, mut scale: f32, mut inverseDt: f32) -> f64 {
        if (joint).is_some() /* instanceof DistanceJoint */ {
            let mut current: Option<Rc<RefCell<DistanceJoint>>> = (joint).clone() /* as DistanceJoint */;
            match property {
                switch_value if switch_value == String::from("DistanceJointDampingRatio") => {
                    return jcall!(current).getDampingRatio();
                }
                switch_value if switch_value == String::from("DistanceJointFrequency") => {
                    return jcall!(current).getFrequency();
                }
                switch_value if switch_value == String::from("DistanceJointLength") => {
                    return jcall!(current).getLength() * scale;
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof RevoluteJoint */ {
            let mut current: Option<Rc<RefCell<RevoluteJoint>>> = (joint).clone() /* as RevoluteJoint */;
            match property {
                switch_value if switch_value == String::from("RevoluteJointReferenceAngle") => {
                    return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointAngle") => {
                    return (({ let java_argument = jcall!(current).getJointAngle(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointSpeed") => {
                    return (({ let java_argument = jcall!(current).getJointSpeed(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointMinAngle") => {
                    return (({ let java_argument = jcall!(current).getLowerLimit(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointMaxAngle") => {
                    return (({ let java_argument = jcall!(current).getUpperLimit(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointMaxMotorTorque") => {
                    return jcall!(current).getMaxMotorTorque();
                }
                switch_value if switch_value == String::from("RevoluteJointMotorTorque") => {
                    return jcall!(current).getMotorTorque(inverseDt.clone());
                }
                switch_value if switch_value == String::from("RevoluteJointMotorSpeed") => {
                    return (({ let java_argument = jcall!(current).getMotorSpeed(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("RevoluteJointMotorEnabled") => {
                    return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
                }
                switch_value if switch_value == String::from("RevoluteJointLimitsEnabled") => {
                    return (((if jcall!(current).isLimitEnabled() { 1 } else { 0 })) as f64);
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof PrismaticJoint */ {
            let mut current: Option<Rc<RefCell<PrismaticJoint>>> = (joint).clone() /* as PrismaticJoint */;
            match property {
                switch_value if switch_value == String::from("PrismaticJointAxisAngle") => {
                    return GDPhysicsJointSettings::axisAngle({ let java_argument = jcall!(current).getLocalAxisA(); java_argument });
                }
                switch_value if switch_value == String::from("PrismaticJointSpeed") => {
                    return jcall!(current).getJointSpeed() * scale;
                }
                switch_value if switch_value == String::from("PrismaticJointTranslation") => {
                    return jcall!(current).getJointTranslation() * scale;
                }
                switch_value if switch_value == String::from("PrismaticJointReferenceAngle") => {
                    return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("PrismaticJointMinTranslation") => {
                    return jcall!(current).getLowerLimit() * scale;
                }
                switch_value if switch_value == String::from("PrismaticJointMaxTranslation") => {
                    return jcall!(current).getUpperLimit() * scale;
                }
                switch_value if switch_value == String::from("PrismaticJointMotorForce") => {
                    return jcall!(current).getMotorForce(inverseDt.clone());
                }
                switch_value if switch_value == String::from("PrismaticJointMotorSpeed") => {
                    return jcall!(current).getMotorSpeed() * scale;
                }
                switch_value if switch_value == String::from("PrismaticJointMaxMotorForce") => {
                    return jcall!(current).getMaxMotorForce();
                }
                switch_value if switch_value == String::from("PrismaticJointMotorEnabled") => {
                    return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
                }
                switch_value if switch_value == String::from("PrismaticJointLimitsEnabled") => {
                    return (((if jcall!(current).isLimitEnabled() { 1 } else { 0 })) as f64);
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof PulleyJoint */ {
            let mut current: Option<Rc<RefCell<PulleyJoint>>> = (joint).clone() /* as PulleyJoint */;
            match property {
                switch_value if switch_value == String::from("PulleyJointFirstLength") => {
                    return jcall!(current).getLengthA() * scale;
                }
                switch_value if switch_value == String::from("PulleyJointSecondLength") => {
                    return jcall!(current).getLengthB() * scale;
                }
                switch_value if switch_value == String::from("PulleyJointFirstGroundAnchorX") => {
                    return ({ let java_field = jcall!(jcall!(current).getGroundAnchorA()).x.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("PulleyJointFirstGroundAnchorY") => {
                    return ({ let java_field = jcall!(jcall!(current).getGroundAnchorA()).y.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("PulleyJointSecondGroundAnchorX") => {
                    return ({ let java_field = jcall!(jcall!(current).getGroundAnchorB()).x.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("PulleyJointSecondGroundAnchorY") => {
                    return ({ let java_field = jcall!(jcall!(current).getGroundAnchorB()).y.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("PulleyJointRatio") => {
                    return jcall!(current).getRatio();
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof GearJoint */ {
            let mut current: Option<Rc<RefCell<GearJoint>>> = (joint).clone() /* as GearJoint */;
            match property {
                switch_value if switch_value == String::from("GearJointRatio") => {
                    return jcall!(current).getRatio();
                }
                switch_value if switch_value == String::from("GearJointFirstJoint") => {
                    return ((GDPhysicsJointSettings::id(joints.clone(), { let java_argument = jcall!(current).getJoint1(); java_argument })) as f64);
                }
                switch_value if switch_value == String::from("GearJointSecondJoint") => {
                    return ((GDPhysicsJointSettings::id(joints.clone(), { let java_argument = jcall!(current).getJoint2(); java_argument })) as f64);
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof MouseJoint */ {
            let mut current: Option<Rc<RefCell<MouseJoint>>> = (joint).clone() /* as MouseJoint */;
            match property {
                switch_value if switch_value == String::from("MouseJointTargetX") => {
                    return ({ let java_field = jcall!(jcall!(current).getTarget()).x.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("MouseJointTargetY") => {
                    return ({ let java_field = jcall!(jcall!(current).getTarget()).y.clone(); java_field }) * scale;
                }
                switch_value if switch_value == String::from("MouseJointMaxForce") => {
                    return jcall!(current).getMaxForce();
                }
                switch_value if switch_value == String::from("MouseJointFrequency") => {
                    return jcall!(current).getFrequency();
                }
                switch_value if switch_value == String::from("MouseJointDampingRatio") => {
                    return jcall!(current).getDampingRatio();
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof WheelJoint */ {
            let mut current: Option<Rc<RefCell<WheelJoint>>> = (joint).clone() /* as WheelJoint */;
            match property {
                switch_value if switch_value == String::from("WheelJointAxisAngle") => {
                    return GDPhysicsJointSettings::axisAngle({ let java_argument = jcall!(current).getLocalAxisA(); java_argument });
                }
                switch_value if switch_value == String::from("WheelJointTranslation") => {
                    return jcall!(current).getJointTranslation() * scale;
                }
                switch_value if switch_value == String::from("WheelJointSpeed") => {
                    return (({ let java_argument = jcall!(current).getJointSpeed(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("WheelJointMaxMotorTorque") => {
                    return jcall!(current).getMaxMotorTorque();
                }
                switch_value if switch_value == String::from("WheelJointMotorTorque") => {
                    return jcall!(current).getMotorTorque(inverseDt.clone());
                }
                switch_value if switch_value == String::from("WheelJointMotorSpeed") => {
                    return (({ let java_argument = jcall!(current).getMotorSpeed(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("WheelJointFrequency") => {
                    return jcall!(current).getSpringFrequencyHz();
                }
                switch_value if switch_value == String::from("WheelJointDampingRatio") => {
                    return jcall!(current).getSpringDampingRatio();
                }
                switch_value if switch_value == String::from("WheelJointMotorEnabled") => {
                    return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof FrictionJoint */ {
            let mut current: Option<Rc<RefCell<FrictionJoint>>> = (joint).clone() /* as FrictionJoint */;
            match property {
                switch_value if switch_value == String::from("FrictionJointMaxForce") => {
                    return jcall!(current).getMaxForce();
                }
                switch_value if switch_value == String::from("FrictionJointMaxTorque") => {
                    return jcall!(current).getMaxTorque();
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof RopeJoint */ {
            let mut current: Option<Rc<RefCell<RopeJoint>>> = (joint).clone() /* as RopeJoint */;
            match property {
                switch_value if switch_value == String::from("RopeJointMaxLength") => {
                    return jcall!(current).getMaxLength() * scale;
                }
                _ => {
                    return 0.0;
                }
            }
        }
        if (joint).is_some() /* instanceof WeldJoint */ {
            let mut current: Option<Rc<RefCell<WeldJoint>>> = (joint).clone() /* as WeldJoint */;
            match property {
                switch_value if switch_value == String::from("WeldJointReferenceAngle") => {
                    return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("WeldJointFrequency") => {
                    return jcall!(current).getFrequency();
                }
                switch_value if switch_value == String::from("WeldJointDampingRatio") => {
                    return jcall!(current).getDampingRatio();
                }
                _ => {
                    return 0.0;
                }
            }
        }
        return 0.0;
    }
    

    pub fn update(mut joint: Option<Rc<RefCell<Joint>>>, mut property: String, mut value: f64, mut scale: f32) {
        if !Double::Double::isFinite(value.clone()) {
            return;
        }
        let mut v: f32 = ((value) as f32);
        if (joint).is_some() /* instanceof DistanceJoint */ {
            let mut target: Option<Rc<RefCell<DistanceJoint>>> = (joint).clone() /* as DistanceJoint */;
            if (property == String::from("DistanceJointLength")) && v > 0.0_f32 {
                jcall!(target).setLength(v / scale);
            } else if (property == String::from("DistanceJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("DistanceJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            }
        } else if (joint).is_some() /* instanceof RevoluteJoint */ {
            let mut target: Option<Rc<RefCell<RevoluteJoint>>> = (joint).clone() /* as RevoluteJoint */;
            if (property == String::from("RevoluteJointMaxMotorTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorTorque(v.clone());
            } else if (property == String::from("RevoluteJointMotorSpeed")) {
                { let java_receiver = target.clone(); let java_arguments = (((((value.clone()) as f64).to_radians()) as f32),); jcall!(java_receiver).setMotorSpeed(java_arguments.0); };
            }
        } else if (joint).is_some() /* instanceof PrismaticJoint */ {
            let mut target: Option<Rc<RefCell<PrismaticJoint>>> = (joint).clone() /* as PrismaticJoint */;
            if (property == String::from("PrismaticJointMaxMotorForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorForce(v.clone());
            } else if (property == String::from("PrismaticJointMotorSpeed")) {
                jcall!(target).setMotorSpeed(v / scale);
            }
        } else if (joint).is_some() /* instanceof MouseJoint */ {
            let mut target: Option<Rc<RefCell<MouseJoint>>> = (joint).clone() /* as MouseJoint */;
            if (property == String::from("MouseJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("MouseJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            } else if (property == String::from("MouseJointMaxForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxForce(v.clone());
            }
        } else if (joint).is_some() /* instanceof WheelJoint */ {
            let mut target: Option<Rc<RefCell<WheelJoint>>> = (joint).clone() /* as WheelJoint */;
            if (property == String::from("WheelJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setSpringFrequencyHz(v.clone());
            } else if (property == String::from("WheelJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setSpringDampingRatio(v.clone());
            } else if (property == String::from("WheelJointMaxMotorTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorTorque(v.clone());
            } else if (property == String::from("WheelJointMotorSpeed")) {
                { let java_receiver = target.clone(); let java_arguments = (((((value.clone()) as f64).to_radians()) as f32),); jcall!(java_receiver).setMotorSpeed(java_arguments.0); };
            }
        } else if (joint).is_some() /* instanceof WeldJoint */ {
            let mut target: Option<Rc<RefCell<WeldJoint>>> = (joint).clone() /* as WeldJoint */;
            if (property == String::from("WeldJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("WeldJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            }
        } else if (joint).is_some() /* instanceof FrictionJoint */ {
            let mut target: Option<Rc<RefCell<FrictionJoint>>> = (joint).clone() /* as FrictionJoint */;
            if (property == String::from("FrictionJointMaxTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxTorque(v.clone());
            } else if (property == String::from("FrictionJointMaxForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxForce(v.clone());
            }
        } else if (joint).is_some() /* instanceof GearJoint */ && (property == String::from("GearJointRatio")) {
            jcall!(((joint).clone() /* as GearJoint */)).setRatio(v.clone());
        } else if (joint).is_some() /* instanceof RopeJoint */ && (property == String::from("RopeJointMaxLength")) && v > 0.0_f32 {
            jcall!(((joint).clone() /* as RopeJoint */)).setMaxLength(v / scale);
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

