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
use super::GDPhysicsWorld::GDPhysicsWorld;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Native implementation of the supplied Absorbus event functions. 
pub struct GDAbsorbus {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDAbsorbus
impl crate::java::lang::JavaCycles::JavaTrace for GDAbsorbus {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDAbsorbus_REFERENCE_DIAMETER: crate::JavaStatic<f32> = crate::JavaStatic::new(|| 124.0_f32);

impl GDAbsorbus {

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
    

    pub fn selected(mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut slot: i32, mut newest: bool) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        if slot >= 0 && slot < (picked.len() as i32) && jcall!(candidates).contains(crate::java_into_object(picked[(slot) as usize].clone())) {
            return picked[(slot) as usize].clone();
        }
        for mut candidate in (picked).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(candidate)) && jcall!(candidates).contains(crate::java::lang::JavaSelf::java_box_reference(candidate.clone())) {
                return candidate.clone();
            }
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>({ let java_receiver = candidates.clone(); let java_arguments = ((if newest { jcall!(candidates).size() - 1 } else { 0 }),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result });
    }
    

    // throws Exception
    pub fn execute(mut data: Option<Rc<RefCell<GDInstruction>>>, mut action: String, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut sourceSlot: i32, mut targetSlot: i32) -> bool {
        let mut place: bool = (action == String::from("Absorbus::PlaceImage"));
        let mut remove: bool = (action == String::from("Absorbus::RemoveWithImage"));
        let mut sources: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), sources.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p((if place || remove { 2 } else { 3 })), targets.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        if jcall!(sources).isEmpty() || jcall!(targets).isEmpty() {
            return false;
        }
        let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = GDAbsorbus::selected(sources.clone(), picked.clone(), sourceSlot.clone(), place.clone());
        if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) } {
            return false;
        }
        if remove {
            let mut attached: bool = false;
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut image: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(image)) }; java_value }) && jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).attached(image.clone(), first.clone()) {
                    jcall!(image).setDestroyed(true);
                    attached = true;
                }
                }
            }
            if attached {
                jcall!(first).setDestroyed(true);
            }
            return attached.clone();
        }
        let mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = GDAbsorbus::selected(targets.clone(), picked.clone(), targetSlot.clone(), place.clone());
        if match (&second, &first) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
            return false;
        }
        if place {
            let mut scale: f32 = ((({ let java_field = jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f32) / GDAbsorbus_REFERENCE_DIAMETER.with(Clone::clone);
            jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = scale.clone();
            jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = scale.clone();
            jcall!(second).setScalable();
            GDAbsorbus::center(second.clone(), { let java_argument = jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_argument }, jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY());
            return true;
        }
        let mut physics: Option<Rc<RefCell<GDPhysicsWorld>>> = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).physics();
        if !jcall!(physics).ready() {
            return false;
        }
        let mut dx: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
        let mut dy: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
        let mut vx: f64 = jcall!(physics).velocity(first.clone(), true);
        let mut vy: f64 = jcall!(physics).velocity(first.clone(), false);
        let mut otherX: f64 = jcall!(physics).velocity(second.clone(), true);
        let mut otherY: f64 = jcall!(physics).velocity(second.clone(), false);
        if (action == String::from("Absorbus::AreGoingNearer")) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        let mut diameter: f64 = ((({ let java_field = jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f64).clone();
        let mut other: f64 = ((({ let java_field = jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f64).clone();
        let mut reduced: f64 = ((0) as f64).max((2.0 * ((dx) as f64).hypot((dy) as f64) - diameter) as f64);
        if reduced >= other || diameter <= 0.0 {
            return false;
        }
        let mut original: f64 = diameter * diameter;
        let mut transferred: f64 = other * other - reduced * reduced;
        let mut total: f64 = original + transferred;
        GDAbsorbus::resize(physics.clone(), first.clone(), ((((((total.clone()) as f64).sqrt()) as f64).round() as i64) as i32));
        GDAbsorbus::resize(physics.clone(), second.clone(), ((((reduced.clone()) as f64).round() as i64) as i32));
        jcall!(physics).velocity3(first.clone(), (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }
    

    // throws Exception
    pub fn center(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) {
        { let java_arguments = ({ let java_argument = ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + x; java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_argument }, { let java_argument = ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + y; java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(layer).updateGDObject(0_i64.clone());
    }
    

    // throws Exception
    pub fn resize(mut physics: Option<Rc<RefCell<GDPhysicsWorld>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut size: i32) {
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut x: i32 = jcall!(anyType).CenterX();
        let mut y: i32 = jcall!(anyType).CenterY();
        jcall!(anyType).as_GDObject_mut().scaleX *= ((size) as f32) / (((1).max(({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field }))) as f32);
        jcall!(anyType).as_GDObject_mut().scaleY *= ((size) as f32) / (((1).max(({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field }))) as f32);
        jcall!(anyType).updateSize(size.clone(), size.clone());
        jcall!(layer).updateSize();
        jcall!(layer).setScalable();
        GDAbsorbus::center(layer.clone(), x.clone(), y.clone());
        jcall!(physics).resizeCircle(layer.clone(), size.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

