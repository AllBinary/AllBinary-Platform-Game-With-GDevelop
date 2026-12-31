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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPhysicsJointSettings
impl crate::java::lang::JavaCycles::JavaTrace for GDPhysicsJointSettings {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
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
    

    pub fn id(mut joints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>) -> i32 {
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
    

    pub fn read(mut joints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>, mut property: String, mut scale: f32, mut inverseDt: f32) -> f64 {
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::DistanceJoint::DistanceJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<DistanceJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<DistanceJoint>() }, "ClassCastException: not a DistanceJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<DistanceJoint>) } });
            if (String::from("DistanceJointDampingRatio") == property.clone()) {
                return ((jcall!(current).getDampingRatio()) as f64);
            }
            if (String::from("DistanceJointFrequency") == property.clone()) {
                return ((jcall!(current).getFrequency()) as f64);
            }
            if (String::from("DistanceJointLength") == property.clone()) {
                return ((jcall!(current).getLength() * scale) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<RevoluteJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RevoluteJoint>() }, "ClassCastException: not a RevoluteJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RevoluteJoint>) } });
            if (String::from("RevoluteJointReferenceAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getJointAngle(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointSpeed") == property.clone()) {
                return (({ let java_argument = jcall!(current).getJointSpeed(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointMinAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getLowerLimit(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointMaxAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getUpperLimit(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointMaxMotorTorque") == property.clone()) {
                return ((jcall!(current).getMaxMotorTorque()) as f64);
            }
            if (String::from("RevoluteJointMotorTorque") == property.clone()) {
                return ((jcall!(current).getMotorTorque(inverseDt.clone())) as f64);
            }
            if (String::from("RevoluteJointMotorSpeed") == property.clone()) {
                return (({ let java_argument = jcall!(current).getMotorSpeed(); java_argument }) as f64).to_degrees();
            }
            if (String::from("RevoluteJointMotorEnabled") == property.clone()) {
                return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
            }
            if (String::from("RevoluteJointLimitsEnabled") == property.clone()) {
                return (((if jcall!(current).isLimitEnabled() { 1 } else { 0 })) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<PrismaticJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PrismaticJoint>() }, "ClassCastException: not a PrismaticJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PrismaticJoint>) } });
            if (String::from("PrismaticJointAxisAngle") == property.clone()) {
                return GDPhysicsJointSettings::axisAngle({ let java_argument = jcall!(current).getLocalAxisA(); java_argument });
            }
            if (String::from("PrismaticJointSpeed") == property.clone()) {
                return ((jcall!(current).getJointSpeed() * scale) as f64);
            }
            if (String::from("PrismaticJointTranslation") == property.clone()) {
                return ((jcall!(current).getJointTranslation() * scale) as f64);
            }
            if (String::from("PrismaticJointReferenceAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
            }
            if (String::from("PrismaticJointMinTranslation") == property.clone()) {
                return ((jcall!(current).getLowerLimit() * scale) as f64);
            }
            if (String::from("PrismaticJointMaxTranslation") == property.clone()) {
                return ((jcall!(current).getUpperLimit() * scale) as f64);
            }
            if (String::from("PrismaticJointMotorForce") == property.clone()) {
                return ((jcall!(current).getMotorForce(inverseDt.clone())) as f64);
            }
            if (String::from("PrismaticJointMotorSpeed") == property.clone()) {
                return ((jcall!(current).getMotorSpeed() * scale) as f64);
            }
            if (String::from("PrismaticJointMaxMotorForce") == property.clone()) {
                return ((jcall!(current).getMaxMotorForce()) as f64);
            }
            if (String::from("PrismaticJointMotorEnabled") == property.clone()) {
                return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
            }
            if (String::from("PrismaticJointLimitsEnabled") == property.clone()) {
                return (((if jcall!(current).isLimitEnabled() { 1 } else { 0 })) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PulleyJoint::PulleyJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<PulleyJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PulleyJoint>() }, "ClassCastException: not a PulleyJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PulleyJoint>) } });
            if (String::from("PulleyJointFirstLength") == property.clone()) {
                return ((jcall!(current).getLengthA() * scale) as f64);
            }
            if (String::from("PulleyJointSecondLength") == property.clone()) {
                return ((jcall!(current).getLengthB() * scale) as f64);
            }
            if (String::from("PulleyJointFirstGroundAnchorX") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getGroundAnchorA()).x.clone(); java_field }) * scale) as f64);
            }
            if (String::from("PulleyJointFirstGroundAnchorY") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getGroundAnchorA()).y.clone(); java_field }) * scale) as f64);
            }
            if (String::from("PulleyJointSecondGroundAnchorX") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getGroundAnchorB()).x.clone(); java_field }) * scale) as f64);
            }
            if (String::from("PulleyJointSecondGroundAnchorY") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getGroundAnchorB()).y.clone(); java_field }) * scale) as f64);
            }
            if (String::from("PulleyJointRatio") == property.clone()) {
                return ((jcall!(current).getRatio()) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::GearJoint::GearJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<GearJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GearJoint>() }, "ClassCastException: not a GearJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GearJoint>) } });
            if (String::from("GearJointRatio") == property.clone()) {
                return ((jcall!(current).getRatio()) as f64);
            }
            if (String::from("GearJointFirstJoint") == property.clone()) {
                return ((GDPhysicsJointSettings::id(joints.clone(), { let java_argument = jcall!(current).getJoint1(); java_argument })) as f64);
            }
            if (String::from("GearJointSecondJoint") == property.clone()) {
                return ((GDPhysicsJointSettings::id(joints.clone(), { let java_argument = jcall!(current).getJoint2(); java_argument })) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<MouseJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<MouseJoint>() }, "ClassCastException: not a MouseJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<MouseJoint>) } });
            if (String::from("MouseJointTargetX") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getTarget()).x.clone(); java_field }) * scale) as f64);
            }
            if (String::from("MouseJointTargetY") == property.clone()) {
                return ((({ let java_field = jcall!(jcall!(current).getTarget()).y.clone(); java_field }) * scale) as f64);
            }
            if (String::from("MouseJointMaxForce") == property.clone()) {
                return ((jcall!(current).getMaxForce()) as f64);
            }
            if (String::from("MouseJointFrequency") == property.clone()) {
                return ((jcall!(current).getFrequency()) as f64);
            }
            if (String::from("MouseJointDampingRatio") == property.clone()) {
                return ((jcall!(current).getDampingRatio()) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::WheelJoint::WheelJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<WheelJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<WheelJoint>() }, "ClassCastException: not a WheelJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<WheelJoint>) } });
            if (String::from("WheelJointAxisAngle") == property.clone()) {
                return GDPhysicsJointSettings::axisAngle({ let java_argument = jcall!(current).getLocalAxisA(); java_argument });
            }
            if (String::from("WheelJointTranslation") == property.clone()) {
                return ((jcall!(current).getJointTranslation() * scale) as f64);
            }
            if (String::from("WheelJointSpeed") == property.clone()) {
                return (({ let java_argument = jcall!(current).getJointSpeed(); java_argument }) as f64).to_degrees();
            }
            if (String::from("WheelJointMaxMotorTorque") == property.clone()) {
                return ((jcall!(current).getMaxMotorTorque()) as f64);
            }
            if (String::from("WheelJointMotorTorque") == property.clone()) {
                return ((jcall!(current).getMotorTorque(inverseDt.clone())) as f64);
            }
            if (String::from("WheelJointMotorSpeed") == property.clone()) {
                return (({ let java_argument = jcall!(current).getMotorSpeed(); java_argument }) as f64).to_degrees();
            }
            if (String::from("WheelJointFrequency") == property.clone()) {
                return ((jcall!(current).getSpringFrequencyHz()) as f64);
            }
            if (String::from("WheelJointDampingRatio") == property.clone()) {
                return ((jcall!(current).getSpringDampingRatio()) as f64);
            }
            if (String::from("WheelJointMotorEnabled") == property.clone()) {
                return (((if jcall!(current).isMotorEnabled() { 1 } else { 0 })) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::FrictionJoint::FrictionJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<FrictionJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<FrictionJoint>() }, "ClassCastException: not a FrictionJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<FrictionJoint>) } });
            if (String::from("FrictionJointMaxForce") == property.clone()) {
                return ((jcall!(current).getMaxForce()) as f64);
            }
            if (String::from("FrictionJointMaxTorque") == property.clone()) {
                return ((jcall!(current).getMaxTorque()) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RopeJoint::RopeJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<RopeJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RopeJoint>() }, "ClassCastException: not a RopeJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RopeJoint>) } });
            if (String::from("RopeJointMaxLength") == property.clone()) {
                return ((jcall!(current).getMaxLength() * scale) as f64);
            }
            return 0.0;
        }
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::WeldJoint::WeldJoint, _>(&(joint)).is_some() {
            let mut current: Option<Rc<RefCell<WeldJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<WeldJoint>() }, "ClassCastException: not a WeldJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<WeldJoint>) } });
            if (String::from("WeldJointReferenceAngle") == property.clone()) {
                return (({ let java_argument = jcall!(current).getReferenceAngle(); java_argument }) as f64).to_degrees();
            }
            if (String::from("WeldJointFrequency") == property.clone()) {
                return ((jcall!(current).getFrequency()) as f64);
            }
            if (String::from("WeldJointDampingRatio") == property.clone()) {
                return ((jcall!(current).getDampingRatio()) as f64);
            }
            return 0.0;
        }
        return 0.0;
    }
    

    pub fn update(mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>, mut property: String, mut value: f64, mut scale: f32) {
        if (value.clone()).is_nan() || (value.clone()).is_infinite() {
            return;
        }
        let mut v: f32 = ((value) as f32);
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::DistanceJoint::DistanceJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<DistanceJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<DistanceJoint>() }, "ClassCastException: not a DistanceJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<DistanceJoint>) } });
            if (property == String::from("DistanceJointLength")) && v > 0.0_f32 {
                jcall!(target).setLength(v / scale);
            } else if (property == String::from("DistanceJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("DistanceJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<RevoluteJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RevoluteJoint>() }, "ClassCastException: not a RevoluteJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RevoluteJoint>) } });
            if (property == String::from("RevoluteJointMaxMotorTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorTorque(v.clone());
            } else if (property == String::from("RevoluteJointMotorSpeed")) {
                { let java_receiver = target.clone(); let java_arguments = (((((value.clone()) as f64).to_radians()) as f32),); jcall!(java_receiver).setMotorSpeed(java_arguments.0); };
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<PrismaticJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PrismaticJoint>() }, "ClassCastException: not a PrismaticJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PrismaticJoint>) } });
            if (property == String::from("PrismaticJointMaxMotorForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorForce(v.clone());
            } else if (property == String::from("PrismaticJointMotorSpeed")) {
                jcall!(target).setMotorSpeed(v / scale);
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<MouseJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<MouseJoint>() }, "ClassCastException: not a MouseJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<MouseJoint>) } });
            if (property == String::from("MouseJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("MouseJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            } else if (property == String::from("MouseJointMaxForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxForce(v.clone());
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::WheelJoint::WheelJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<WheelJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<WheelJoint>() }, "ClassCastException: not a WheelJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<WheelJoint>) } });
            if (property == String::from("WheelJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setSpringFrequencyHz(v.clone());
            } else if (property == String::from("WheelJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setSpringDampingRatio(v.clone());
            } else if (property == String::from("WheelJointMaxMotorTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxMotorTorque(v.clone());
            } else if (property == String::from("WheelJointMotorSpeed")) {
                { let java_receiver = target.clone(); let java_arguments = (((((value.clone()) as f64).to_radians()) as f32),); jcall!(java_receiver).setMotorSpeed(java_arguments.0); };
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::WeldJoint::WeldJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<WeldJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<WeldJoint>() }, "ClassCastException: not a WeldJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<WeldJoint>) } });
            if (property == String::from("WeldJointFrequency")) && v >= 0.0_f32 {
                jcall!(target).setFrequency(v.clone());
            } else if (property == String::from("WeldJointDampingRatio")) && v >= 0.0_f32 {
                jcall!(target).setDampingRatio(v.clone());
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::FrictionJoint::FrictionJoint, _>(&(joint)).is_some() {
            let mut target: Option<Rc<RefCell<FrictionJoint>>> = (joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<FrictionJoint>() }, "ClassCastException: not a FrictionJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<FrictionJoint>) } });
            if (property == String::from("FrictionJointMaxTorque")) && v >= 0.0_f32 {
                jcall!(target).setMaxTorque(v.clone());
            } else if (property == String::from("FrictionJointMaxForce")) && v >= 0.0_f32 {
                jcall!(target).setMaxForce(v.clone());
            }
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::GearJoint::GearJoint, _>(&(joint)).is_some() && (property == String::from("GearJointRatio")) {
            jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GearJoint>() }, "ClassCastException: not a GearJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GearJoint>) } }))).setRatio(v.clone());
        } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RopeJoint::RopeJoint, _>(&(joint)).is_some() && (property == String::from("RopeJointMaxLength")) && v > 0.0_f32 {
            jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RopeJoint>() }, "ClassCastException: not a RopeJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RopeJoint>) } }))).setMaxLength(v / scale);
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

