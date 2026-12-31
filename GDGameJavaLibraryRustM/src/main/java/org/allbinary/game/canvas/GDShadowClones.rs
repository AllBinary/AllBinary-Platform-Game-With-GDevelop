// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDExtensionObjectList::GDExtensionObjectList;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Per-emitter history in update frames, independent of render frequency. 
pub struct GDShadowClones {
    pub owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub clones: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub history: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub head: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDShadowClones
impl crate::java::lang::JavaCycles::JavaTrace for GDShadowClones {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.owner, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.clones, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.history, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.owner);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.clones);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.history);
    }
}


impl GDShadowClones {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Self {
        let mut this = Self {
            owner: None,
            clones: None,
            history: None,
            head: 0,
        };
        this.clones = ArrayList::new();
        this.history = ArrayList::new();
        this.owner = owner.clone();
        this
    }

    pub fn new(mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(owner))))
    }
    

    // throws Exception
    pub fn trim(&mut self, mut count: i32) {
        while jcall!(self.clones).size() > count {
            let mut clone: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.clones).removeIndex(jcall!(self.clones).size() - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            jcall!(({ let java_field = jcall!(self.owner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(clone.clone()));
            jcall!(({ let java_field = jcall!(clone).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(self.owner.clone()));
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(clone)) } {
                jcall!(clone).setDestroyed(true);
            }
        }
    }
    

    // throws Exception
    pub fn expired(&mut self) -> bool {
        if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(self.owner)) } {
            return false;
        }
        self.trim(0);
        return true;
    }
    

    pub fn scale(mut value: f32, mut end: f64, mut ratio: f64, mut copyScale: bool, mut copyFlip: bool) -> f32 {
        let mut magnitude: f64 = (if end != 1.0 { (((value.clone()).abs()) as f64) * (1.0 - ratio) + end * ratio } else { (if copyScale { (value.clone()).abs() } else { ((1) as f32) }) });
        return ((((if copyFlip && value < 0.0_f32 { -magnitude } else { magnitude.clone() }))) as f32);
    }
    

    // throws Exception
    pub fn animate(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut count: i32, mut gap: i32, mut start: f64, mut end: f64, mut targetScale: f64, mut scaleX: bool, mut scaleY: bool, mut angle: bool, mut animation: bool, mut frame: bool, mut horizontal: bool, mut vertical: bool) {
        if count < 0 || gap < 0 || ((count) as i64) * ((((gap) as i32).max((1) as i32)) as i64) >= i32::MAX {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid shadow history size"))));
        }
        let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(self.owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut size: i32 = count * gap + 1;
        if jcall!(self.history).size() != size {
            jcall!(self.history).clear();
            self.head = 0;
            for i in (0..size) {
                let mut initial: Option<Rc<RefCell<Pose>>> = Pose::new();
                jcall!(initial).read(self.owner.clone());
                jcall!(self.history).add(crate::java::lang::JavaSelf::java_box_reference(initial.clone()));
            }
        }
        jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Pose>>>>(jcall!(self.history).get(self.head.clone()))).read(self.owner.clone());
        self.trim(count.clone());
        let mut lastOpacity: f64 = ((end) as f64).max(((start - end) / (((count + 1)) as f64)) as f64);
        let mut lastScale: f64 = ((targetScale) as f64).max((1.0 / (((count + 1)) as f64)) as f64);
        for i in (0..count) {
            let mut pose: Option<Rc<RefCell<Pose>>> = { let java_object = (jcall!(self.history).get((self.head + size - (i + 1) * gap) % size)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Pose>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = jcall!(self.clones).size() == i; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.clones).get(i.clone())))) } {
                let mut next: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(factory).create(state.clone(), ({ let java_field = jcall!(pose).x.clone(); java_field }).clone(), ({ let java_field = jcall!(pose).y.clone(); java_field }).clone(), ({ let java_field = jcall!(source).as_GDObject_mut().gdLayerName.clone(); java_field }).clone());
                if jcall!(self.clones).size() == i {
                    jcall!(self.clones).add(crate::java::lang::JavaSelf::java_box_reference(next.clone()));
                } else {
                    { let java_receiver = ({ let java_field = jcall!(self.owner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(jcall!(self.clones).set(i.clone(), next.clone())),); jcall!(java_receiver).remove(java_arguments.0); };
                }
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(next.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(self.owner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.owner.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(next).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(({ let java_field = jcall!(next).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ({ let java_field = jcall!(source).as_GDObject_mut().zOrder.clone(); java_field }) - 1;
                { let java_arguments = (0, 0, ({ let java_field = jcall!(({ let java_field = jcall!(next).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(next)) },); crate::org::allbinary::layer::Layer::LayerDyn::moveDXYZ(jcall!(next), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(state).updateDepth(next.clone());
            }
            let mut clone: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.clones).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(clone).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut ratio: f64 = (((i) as f64) + 1.0) / ((count) as f64);
            { let java_arguments = (({ let java_field = jcall!(pose).x.clone(); java_field }).clone(), ({ let java_field = jcall!(pose).y.clone(); java_field }).clone(), ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(clone), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(anyType).as_GDObject_mut().opacity = (((((({ let java_field = jcall!(source).as_GDObject_mut().opacity.clone(); java_field })) as f64) * (start * (1.0 - ratio) + lastOpacity * ratio))) as f32);
            jcall!(anyType).as_GDObject_mut().scaleX = GDShadowClones::scale(({ let java_field = jcall!(pose).scaleX.clone(); java_field }).clone(), lastScale.clone(), ratio.clone(), scaleX.clone(), horizontal.clone());
            jcall!(anyType).as_GDObject_mut().scaleY = GDShadowClones::scale(({ let java_field = jcall!(pose).scaleY.clone(); java_field }).clone(), lastScale.clone(), ratio.clone(), scaleY.clone(), vertical.clone());
            if angle {
                jcall!(anyType).setAngle2(({ let java_field = jcall!(pose).angle.clone(); java_field }).clone(), clone.clone());
            }
            if animation && jcall!(anyType).setAnimationByIndex(({ let java_field = jcall!(pose).animation.clone(); java_field }).clone()) {
                jcall!(clone).resetAnimation();
            }
            if frame {
                jcall!(clone).pauseAnimation();
                jcall!(clone).changeFrame(({ let java_field = jcall!(pose).frame.clone(); java_field }).clone());
            }
            jcall!(clone).updateGDObject(0_i64.clone());
        }
        self.head = (self.head + 1) % size;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            owner: None,
            clones: None,
            history: None,
            head: 0,
        }
    }
}

pub struct Pose {
    pub x: i32,
    pub y: i32,
    pub angle: i16,
    pub scaleX: f32,
    pub scaleY: f32,
    pub animation: i32,
    pub frame: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Pose
impl crate::java::lang::JavaCycles::JavaTrace for Pose {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Pose {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            x: 0,
            y: 0,
            angle: 0,
            scaleX: 0.0_f32,
            scaleY: 0.0_f32,
            animation: 0,
            frame: 0,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn read(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            self.x = { let java_value = (jcall!(anyType).X()).clone(); java_value };
            self.y = { let java_value = (jcall!(anyType).Y()).clone(); java_value };
            self.angle = { let java_value = (jcall!(anyType).Angle()).clone(); java_value };
            self.scaleX = { let java_value = (({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })).clone(); java_value }.clone();
            self.scaleY = { let java_value = (({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })).clone(); java_value }.clone();
            self.animation = { let java_value = (({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })).clone(); java_value }.clone();
            self.frame = { let java_value = ({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!({ let receiver = jcall!(owner).getIndexedAnimationInterface(); receiver })) }).clone(); java_value };
        }
}

