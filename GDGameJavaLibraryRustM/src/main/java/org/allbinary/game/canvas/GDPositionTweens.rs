// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashSet::HashSet;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDInstructionVariables::GDInstructionVariables;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Updates position relative to the layer's current position, including camera scrolling. 
pub struct GDPositionTweens {
    pub lockObject: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub active: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub sceneTransitions: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub cameraTransitions: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub completed: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPositionTweens
impl crate::java::lang::JavaCycles::JavaTrace for GDPositionTweens {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lockObject, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.active, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sceneTransitions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraTransitions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.completed, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lockObject);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.active);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sceneTransitions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraTransitions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.completed);
    }
}


impl GDPositionTweens {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            lockObject: None,
            active: None,
            sceneTransitions: None,
            cameraTransitions: None,
            completed: None,
        };
        this.lockObject = Some(Rc::new(RefCell::new(Box::new(()) as Box<dyn std::any::Any>)));
        this.active = ArrayList::new();
        this.sceneTransitions = ArrayList::new();
        this.cameraTransitions = ArrayList::new();
        this.completed = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn eased(mut t: f64, mut easing: String) -> f64 {
        let mut progress: f64 = 0.0;
        if (String::from("swingFrom") == easing.clone()) || (String::from("easeInBack") == easing.clone()) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if (String::from("swingTo") == easing.clone()) || (String::from("easeOutBack") == easing.clone()) {
            let mut u: f64 = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if (String::from("bouncePast") == easing.clone()) {
            let mut center: f64 = (if t < 1.0 / 2.75 { ((0) as f64) } else { (if t < 2.0 / 2.75 { 1.5 } else { (if t < 2.5 / 2.75 { 2.25 } else { 2.625 }) }) });
            let mut distance: f64 = 2.75 * t - center;
            progress = (if center == 0.0 { distance * distance } else { ((if center == 1.5 { 1.25 } else { (if center == 2.25 { 1.0625 } else { 1.015625 }) })) - distance * distance });
        } else if (String::from("easeOutQuad") == easing.clone()) {
            progress = t * (2.0 - t);
        } else if (String::from("easeInOutQuad") == easing.clone()) {
            progress = (if t < 0.5 { 2.0 * t * t } else { 1.0 - 2.0 * (1.0 - t) * (1.0 - t) });
        } else if (String::from("easeInOutCubic") == easing.clone()) {
            progress = (if t < 0.5 { 4.0 * t * t * t } else { 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) });
        } else if (String::from("easeInOutSine") == easing.clone()) {
            progress = { let java_value = ((1.0 - ((t * std::f64::consts::PI) as f64).cos()) / 2.0).clone(); java_value };
        } else if (String::from("easeOutSine") == easing.clone()) {
            progress = { let java_value = (((t * std::f64::consts::PI / 2.0) as f64).sin()).clone(); java_value };
        } else if (String::from("easeOutExpo") == easing.clone()) {
            progress = { let java_value = ((if t >= 1.0 { ((1) as f64) } else { 1.0 - ((2) as f64).powf((((-10) as f64) * t) as f64) })).clone(); java_value };
        } else if (String::from("easeOutCubic") == easing.clone()) {
            let mut inverse: f64 = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (String::from("easeInCirc") == easing.clone()) {
            progress = { let java_value = (1.0 - ((((0) as f64).max((1.0 - t * t) as f64)) as f64).sqrt()).clone(); java_value };
        } else if (String::from("easeInCubic") == easing.clone()) {
            progress = t * t * t;
        } else {
            progress = t.clone();
        }
        return progress.clone();
    }
    

    pub fn startCamera(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut name: String, mut layer: String, mut x: f64, mut y: f64, mut easing: String, mut duration: i64) {
        { // synchronized (self.lockObject)
            for i in (0..={ let java_bound = jcall!(self.cameraTransitions).size() - 1; java_bound }).rev() {
                let mut prior: Option<Rc<RefCell<CameraTransition>>> = { let java_object = (jcall!(self.cameraTransitions).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<CameraTransition>>>>().cloned().expect("ClassCastException")) };
                if (({ let java_field = jcall!(prior).name.clone(); java_field }) == name.clone()) || (({ let java_field = jcall!(prior).layer.clone(); java_field }) == layer.clone()) {
                    jcall!(self.cameraTransitions).removeIndex(i);
                }
            }
            let mut camera: Option<Rc<RefCell<CameraTransition>>> = CameraTransition::new(state.clone(), name.clone(), layer.clone(), x.clone(), y.clone(), easing.clone(), duration.clone());
            if !{ let java_receiver = camera.clone(); let java_arguments = (({ let java_field = jcall!(camera).start.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).update(java_arguments.0); java_result } {
                jcall!(self.cameraTransitions).add(crate::java::lang::JavaSelf::java_box_reference(camera.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn startSceneVariable(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut name: String, mut path: String, mut target: f64, mut easing: String, mut start: i64, mut duration: i64) {
        { // synchronized (self.lockObject)
            for index in (0..={ let java_bound = jcall!(self.sceneTransitions).size() - 1; java_bound }).rev() {
                if (({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<SceneTransition>>>>(jcall!(self.sceneTransitions).get(index.clone()))).name.clone(); java_field }) == name.clone()) {
                    jcall!(self.sceneTransitions).removeIndex(index);
                }
            }
            let mut transition: Option<Rc<RefCell<SceneTransition>>> = SceneTransition::new(scene.clone(), variables.clone(), name.clone(), path.clone(), target.clone(), easing.clone(), start.clone(), duration.clone());
            if !jcall!(transition).update(start.clone()) {
                jcall!(self.sceneTransitions).add(crate::java::lang::JavaSelf::java_box_reference(transition.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn startVariable(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut path: String, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut target: f64, mut easing: String, mut start: i64, mut duration: i64, mut destroy: bool) {
        self.schedule(VariableTransition::new(layer.clone(), name.clone(), path.clone(), variables.clone(), target.clone(), easing.clone(), start.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>));
    }
    

    // throws Exception
    pub fn stop(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut finish: bool) {
        { // synchronized (self.lockObject)
            for index in (0..={ let java_bound = jcall!(self.active).size() - 1; java_bound }).rev() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = { let java_object = (jcall!(self.active).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>>>().cloned().expect("ClassCastException")) };
                if match (&({ let java_field = jcall!(item).as_Transition_mut().layer.clone(); java_field }), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (({ let java_field = jcall!(item).as_Transition_mut().name.clone(); java_field }) == name.clone()) {
                    jcall!(self.active).removeIndex(index);
                    if finish && { let java_arguments = (({ let java_field = jcall!(item).as_Transition_mut().start.clone(); java_field }) + ({ let java_field = jcall!(item).as_Transition_mut().duration.clone(); java_field }),); crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn::update(jcall!(item), java_arguments.0) } {
                        self.complete(item.clone());
                    }
                }
            }
        }
    }
    

    pub fn clear(&mut self) {
        { // synchronized (self.lockObject)
            jcall!(self.active).clear();
            jcall!(self.sceneTransitions).clear();
            jcall!(self.cameraTransitions).clear();
            jcall!(self.completed).clear();
        }
    }
    

    pub fn finished(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> bool {
        { // synchronized (self.lockObject)
            return jcall!(self.completed).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) && jcall!({ let receiver = jcall!(self.completed).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).contains(name.clone());
        }
    }
    

    // throws Exception
    pub fn complete(&mut self, mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>>) {
        if !match (&({ let java_field = jcall!(({ let java_field = jcall!(transition).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }), &({ let java_field = jcall!(transition).as_Transition_mut().owner.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(({ let java_field = jcall!(transition).as_Transition_mut().layer.clone(); java_field }))) } {
            jcall!(self.completed).remove(({ let java_field = jcall!(transition).as_Transition_mut().owner.clone(); java_field }).clone());
            return;
        }
        if !jcall!(self.completed).containsKey(({ let java_field = jcall!(({ let java_field = jcall!(transition).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.completed).put(({ let java_field = jcall!(({ let java_field = jcall!(transition).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), HashSet::new());
        }
        jcall!({ let receiver = jcall!(self.completed).get(({ let java_field = jcall!(({ let java_field = jcall!(transition).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).add(({ let java_field = jcall!(transition).as_Transition_mut().name.clone(); java_field }).clone());
    }
    

    pub fn progress(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut now: i64) -> f64 {
        { // synchronized (self.lockObject)
            {
                let java_list = (self.active).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&({ let java_field = jcall!(item).as_Transition_mut().layer.clone(); java_field }), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && match (&({ let java_field = jcall!(item).as_Transition_mut().owner.clone(); java_field }), &({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (({ let java_field = jcall!(item).as_Transition_mut().name.clone(); java_field }) == name.clone()) {
                    return jcall!(item).progress(now.clone());
                }
                }
            }
            return (if self.finished(layer.clone(), name.clone()) { 1.0 } else { 0.0 });
        }
    }
    

    pub fn playing(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> bool {
        { // synchronized (self.lockObject)
            {
                let java_list = (self.active).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&({ let java_field = jcall!(item).as_Transition_mut().layer.clone(); java_field }), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && match (&({ let java_field = jcall!(item).as_Transition_mut().owner.clone(); java_field }), &({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (({ let java_field = jcall!(item).as_Transition_mut().name.clone(); java_field }) == name.clone()) {
                    return true;
                }
                }
            }
            return false;
        }
    }
    

    // throws Exception
    pub fn start(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut horizontal: bool, mut target: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        self.schedule(Transition::new(layer.clone(), name.clone(), horizontal.clone(), target.clone(), easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>));
    }
    

    // throws Exception
    pub fn startSize(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut width: bool, mut target: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = Transition::new(layer.clone(), name.clone(), width.clone(), target.clone(), easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>);
        jcall!(item).as_Transition_mut().resizing = true;
        jcall!(item).as_Transition_mut().initialSize = (if width { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() });
        jcall!(item).as_Transition_mut().distance = { let assigned = target - ((({ let java_field = jcall!(item).as_Transition_mut().initialSize.clone(); java_field })) as f64); assigned };
        self.schedule(item.clone());
    }
    

    // throws Exception
    pub fn startOpacity(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut target: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        let mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = Transition::new(layer.clone(), name.clone(), true, { let java_argument = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>);
        jcall!(transition).as_Transition_mut().alpha = true;
        jcall!(transition).as_Transition_mut().initialOpacity = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field }).clone();
        jcall!(transition).as_Transition_mut().distance = { let assigned = ((0) as f64).max((((255) as f64).min((target) as f64)) as f64) - ((({ let java_field = jcall!(transition).as_Transition_mut().initialOpacity.clone(); java_field })) as f64); assigned };
        self.schedule(transition.clone());
    }
    

    // throws Exception
    pub fn startScale(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut x: f64, mut y: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        let mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = Transition::new(layer.clone(), name.clone(), true, { let java_argument = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>);
        jcall!(transition).as_Transition_mut().scaling = true;
        jcall!(transition).as_Transition_mut().initialScaleX = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone();
        jcall!(transition).as_Transition_mut().initialScaleY = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone();
        jcall!(transition).as_Transition_mut().distance = { let assigned = x - ((({ let java_field = jcall!(transition).as_Transition_mut().initialScaleX.clone(); java_field })) as f64); assigned };
        jcall!(transition).as_Transition_mut().otherDistance = { let assigned = y - ((({ let java_field = jcall!(transition).as_Transition_mut().initialScaleY.clone(); java_field })) as f64); assigned };
        jcall!(layer).setScalable();
        self.schedule(transition.clone());
    }
    

    // throws Exception
    pub fn startAngle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut target: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        let mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = Transition::new(layer.clone(), name.clone(), true, { let java_argument = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>);
        jcall!(transition).as_Transition_mut().angular = true;
        jcall!(transition).as_Transition_mut().initialAngle = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32);
        jcall!(transition).as_Transition_mut().distance = { let assigned = target - ((({ let java_field = jcall!(transition).as_Transition_mut().initialAngle.clone(); java_field })) as f64); assigned };
        self.schedule(transition.clone());
    }
    

    // throws Exception
    pub fn startPosition(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut x: f64, mut y: f64, mut easing: String, mut now: i64, mut duration: i64, mut destroy: bool) {
        let mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = Transition::new(layer.clone(), name.clone(), true, x.clone(), easing.clone(), now.clone(), duration.clone(), destroy.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>);
        jcall!(transition).as_Transition_mut().otherDistance = y - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64);
        self.schedule(transition.clone());
    }
    

    // throws Exception
    pub fn schedule(&mut self, mut next: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>>) {
        { // synchronized (self.lockObject)
            for index in (0..={ let java_bound = jcall!(self.active).size() - 1; java_bound }).rev() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = { let java_object = (jcall!(self.active).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>>>().cloned().expect("ClassCastException")) };
                if match (&({ let java_field = jcall!(item).as_Transition_mut().layer.clone(); java_field }), &({ let java_field = jcall!(next).as_Transition_mut().layer.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (({ let java_field = jcall!(item).as_Transition_mut().name.clone(); java_field }) == ({ let java_field = jcall!(next).as_Transition_mut().name.clone(); java_field }).clone()) {
                    jcall!(self.active).removeIndex(index);
                }
            }
            if jcall!(self.completed).containsKey(({ let java_field = jcall!(({ let java_field = jcall!(next).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
                jcall!({ let receiver = jcall!(self.completed).get(({ let java_field = jcall!(({ let java_field = jcall!(next).as_Transition_mut().layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).remove(({ let java_field = jcall!(next).as_Transition_mut().name.clone(); java_field }).clone());
            }
            if { let java_arguments = (({ let java_field = jcall!(next).as_Transition_mut().start.clone(); java_field }).clone(),); crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn::update(jcall!(next), java_arguments.0) } {
                self.complete(next.clone());
            } else {
                jcall!(self.active).add(crate::java::lang::JavaSelf::java_box_reference(next.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn update(&mut self, mut now: i64) {
        { // synchronized (self.lockObject)
            for index in (0..={ let java_bound = jcall!(self.cameraTransitions).size() - 1; java_bound }).rev() {
                if jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<CameraTransition>>>>(jcall!(self.cameraTransitions).get(index.clone()))).update(now.clone()) {
                    jcall!(self.cameraTransitions).removeIndex(index);
                }
            }
            for index in (0..={ let java_bound = jcall!(self.sceneTransitions).size() - 1; java_bound }).rev() {
                if jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<SceneTransition>>>>(jcall!(self.sceneTransitions).get(index.clone()))).update(now.clone()) {
                    jcall!(self.sceneTransitions).removeIndex(index);
                }
            }
            for index in (0..={ let java_bound = jcall!(self.active).size() - 1; java_bound }).rev() {
                let mut transition: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>> = { let java_object = (jcall!(self.active).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>>>().cloned().expect("ClassCastException")) };
                if { let java_arguments = (now.clone(),); crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn::update(jcall!(transition), java_arguments.0) } {
                    jcall!(self.active).removeIndex(index);
                    self.complete(transition.clone());
                }
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            lockObject: None,
            active: None,
            sceneTransitions: None,
            cameraTransitions: None,
            completed: None,
        }
    }
}

pub struct CameraTransition {
    pub state: Option<Rc<RefCell<GDInstructionState>>>,
    pub name: String,
    pub layer: String,
    pub easing: String,
    pub fromX: i32,
    pub fromY: i32,
    pub toX: f64,
    pub toY: f64,
    pub start: i64,
    pub duration: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of CameraTransition
impl crate::java::lang::JavaCycles::JavaTrace for CameraTransition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.state, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.state);
    }
}


impl CameraTransition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut name: String, mut layer: String, mut x: f64, mut y: f64, mut easing: String, mut duration: i64) -> Self {
            let mut this = Self {
            state: None,
            name: String::new(),
            layer: String::new(),
            easing: String::new(),
            fromX: 0,
            fromY: 0,
            toX: 0.0,
            toY: 0.0,
            start: 0_i64,
            duration: 0_i64,
            };
            this.state = state.clone();
            this.name = name.clone();
            this.layer = layer.clone();
            this.easing = easing.clone();
            this.fromX = { let java_value = (jcall!(state).cameraLeft(layer.clone())).clone(); java_value };
            this.fromY = { let java_value = (jcall!(state).cameraTop(layer.clone())).clone(); java_value };
            this.toX = x.clone();
            this.toY = y.clone();
            this.start = { let java_value = (jcall!(state).sceneTime()).clone(); java_value };
            this.duration = duration.clone();
            this
        }

        pub fn new(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut name: String, mut layer: String, mut x: f64, mut y: f64, mut easing: String, mut duration: i64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(state, name, layer, x, y, easing, duration))))
        }
        

        pub fn update(&mut self, mut now: i64) -> bool {
            let mut t: f64 = (if self.duration <= 0_i64 { ((1) as f64) } else { ((0) as f64).max((((1) as f64).min(((((now - self.start)) as f64) / ((self.duration) as f64)) as f64)) as f64) });
            let mut progress: f64 = (if t >= 1.0 { ((1) as f64) } else { GDPositionTweens::eased(t.clone(), self.easing.clone()) });
            { let java_receiver = self.state.clone(); let java_arguments = (self.layer.clone(), { let java_argument = ((((((self.fromX) as f64) + (self.toX - ((self.fromX) as f64)) * progress) as f64).round() as i64) as i32); java_argument }, ((((((self.fromY) as f64) + (self.toY - ((self.fromY) as f64)) * progress) as f64).round() as i64) as i32),); jcall!(java_receiver).centerWorldView(java_arguments.0, java_arguments.1, java_arguments.2); };
            return t >= 1.0;
        }
}

pub struct SceneTransition {
    pub scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>,
    pub variables: Option<Rc<RefCell<GDInstructionVariables>>>,
    pub name: String,
    pub path: String,
    pub easing: String,
    pub initial: f64,
    pub target: f64,
    pub start: i64,
    pub duration: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of SceneTransition
impl crate::java::lang::JavaCycles::JavaTrace for SceneTransition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.scene, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.variables, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.scene);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.variables);
    }
}


impl SceneTransition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut name: String, mut path: String, mut target: f64, mut easing: String, mut start: i64, mut duration: i64) -> Self {
            let mut this = Self {
            scene: None,
            variables: None,
            name: String::new(),
            path: String::new(),
            easing: String::new(),
            initial: 0.0,
            target: 0.0,
            start: 0_i64,
            duration: 0_i64,
            };
            this.scene = scene.clone();
            this.variables = variables.clone();
            this.name = name.clone();
            this.path = path.clone();
            this.target = target.clone();
            this.easing = easing.clone();
            this.start = start.clone();
            this.duration = duration.clone();
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(variables).get(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), path.clone());
            this.initial = { let java_value = ((if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_double(&(((value).clone() /* as Number */))) } else { ((0) as f64) })).clone(); java_value };
            this
        }

        pub fn new(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut name: String, mut path: String, mut target: f64, mut easing: String, mut start: i64, mut duration: i64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(scene, variables, name, path, target, easing, start, duration))))
        }
        

        // throws Exception
        pub fn update(&mut self, mut now: i64) -> bool {
            let mut t: f64 = (if self.duration <= 0_i64 { ((1) as f64) } else { ((1) as f64).min((((0) as f64).max(((((now - self.start)) as f64) / ((self.duration) as f64)) as f64)) as f64) });
            let mut value: f64 = (if t >= 1.0 { self.target.clone() } else { self.initial + (self.target - self.initial) * GDPositionTweens::eased(t.clone(), self.easing.clone()) });
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.path.clone(), crate::java_into_object(value.clone()));
            return t >= 1.0;
        }
}

pub struct Transition {
    pub layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>,
    pub name: String,
    pub horizontal: bool,
    pub distance: f64,
    pub angular: bool,
    pub resizing: bool,
    pub scaling: bool,
    pub initialScaleX: f32,
    pub initialScaleY: f32,
    pub initialSize: i32,
    pub alpha: bool,
    pub initialOpacity: f32,
    pub initialAngle: i32,
    pub easing: String,
    pub start: i64,
    pub duration: i64,
    pub destroy: bool,
    pub advanced: i32,
    pub otherDistance: f64,
    pub otherAdvanced: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Transition
impl crate::java::lang::JavaCycles::JavaTrace for Transition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.owner, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.owner);
    }
}


impl Transition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut horizontal: bool, mut target: f64, mut easing: String, mut start: i64, mut duration: i64, mut destroy: bool) -> Self {
            let mut this = Self {
            layer: None,
            owner: None,
            name: String::new(),
            horizontal: false,
            distance: 0.0,
            angular: false,
            resizing: false,
            scaling: false,
            initialScaleX: 0.0_f32,
            initialScaleY: 0.0_f32,
            initialSize: 0,
            alpha: false,
            initialOpacity: 0.0_f32,
            initialAngle: 0,
            easing: String::new(),
            start: 0_i64,
            duration: 0_i64,
            destroy: false,
            advanced: 0,
            otherDistance: 0.0,
            otherAdvanced: 0,
            };
            this.layer = layer.clone();
            this.owner = { let java_value = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
            this.name = name.clone();
            this.horizontal = horizontal.clone();
            this.distance = { let java_value = (target - ((((if horizontal { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } }))) as f64)).clone(); java_value };
            this.easing = easing.clone();
            this.start = start.clone();
            this.duration = duration.clone();
            this.destroy = destroy.clone();
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut horizontal: bool, mut target: f64, mut easing: String, mut start: i64, mut duration: i64, mut destroy: bool) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, name, horizontal, target, easing, start, duration, destroy))))
        }
        

        pub fn progress(&mut self, mut now: i64) -> f64 {
            return (if self.duration <= 0_i64 { 1.0 } else { ((0) as f64).max((((1) as f64).min(((((now - self.start)) as f64) / ((self.duration) as f64)) as f64)) as f64) });
        }
        

        // throws Exception
        pub fn update(&mut self, mut now: i64) -> bool {
            if !match (&({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field }), &self.owner) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(self.layer)) } {
                return true;
            }
            let mut t: f64 = self.progress(now.clone());
            { let java_arguments = (GDPositionTweens::eased(t.clone(), self.easing.clone()),); self.apply(java_arguments.0) };
            if t >= 1.0 && self.destroy {
                jcall!(self.layer).setDestroyed(true);
            }
            return t >= 1.0;
        }
        

        // throws Exception
        pub fn apply(&mut self, mut progress: f64) {
            let mut amount: i32 = ((((self.distance * progress) as f64).round() as i64) as i32);
            let mut delta: i32 = amount - self.advanced;
            self.advanced = amount.clone();
            let mut otherAmount: i32 = ((((self.otherDistance * progress) as f64).round() as i64) as i32);
            let mut otherDelta: i32 = otherAmount - self.otherAdvanced;
            self.otherAdvanced = otherAmount.clone();
            if self.scaling {
                jcall!(self.owner).as_GDObject_mut().scaleX = (((((self.initialScaleX) as f64) + self.distance * progress)) as f32);
                jcall!(self.owner).as_GDObject_mut().scaleY = (((((self.initialScaleY) as f64) + self.otherDistance * progress)) as f32);
                jcall!(self.layer).updateGDObject(0_i64.clone());
            } else if self.resizing {
                let mut dimension: i32 = ((0) as i32).max((self.initialSize + amount) as i32);
                { let java_receiver = ({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ((if self.horizontal { dimension.clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() }), (if self.horizontal { ({ let java_field = jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() } else { dimension.clone() }),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
                jcall!(self.layer).updateSize();
            } else if self.alpha {
                jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity = (((((self.initialOpacity) as f64) + self.distance * progress)) as f32);
                jcall!(self.layer).updateGDObject(0_i64.clone());
            } else if self.angular {
                if delta != 0 {
                    jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).setAngle2((((self.initialAngle + amount)) as i16), self.layer.clone());
                }
            } else if delta != 0 || otherDelta != 0 {
                { let java_arguments = ({ let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(self.layer)) }) + ((if self.horizontal { delta.clone() } else { otherDelta.clone() })); java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(self.layer)) }) + ((if self.horizontal { otherDelta.clone() } else { delta.clone() })); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(self.layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(self.layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(self.layer).updateGDObject(0_i64.clone());
            }
        }
}
pub trait TransitionDyn: std::any::Any {
    fn as_Transition(&self) -> &Transition;
    fn as_Transition_mut(&mut self) -> &mut Transition;
    fn progress(&mut self, mut now: i64) -> f64 { Transition::progress(self.as_Transition_mut(), now) }
    fn update(&mut self, mut now: i64) -> bool { Transition::update(self.as_Transition_mut(), now) }
    fn apply(&mut self, mut progress: f64) { Transition::apply(self.as_Transition_mut(), progress) }
}
impl TransitionDyn for Transition {
    fn as_Transition(&self) -> &Transition { self }
    fn as_Transition_mut(&mut self) -> &mut Transition { self }
}


pub struct VariableTransition {
    pub base: Transition,
    pub variables: Option<Rc<RefCell<GDInstructionVariables>>>,
    pub path: String,
    pub initial: f64,
    pub target: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of VariableTransition
impl crate::java::lang::JavaCycles::JavaTrace for VariableTransition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.variables, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.variables);
    }
}


impl VariableTransition {
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut path: String, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut target: f64, mut easing: String, mut start: i64, mut duration: i64, mut destroy: bool) -> Self {
            let mut this = Self {
            base: Transition::new_struct(layer.clone(), name.clone(), true, { let java_argument = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, easing.clone(), start.clone(), duration.clone(), destroy.clone()),
            variables: None,
            path: String::new(),
            initial: 0.0,
            target: 0.0,
            };
            // super(...) is in the struct literal above
            this.variables = variables.clone();
            this.path = path.clone();
            this.target = target.clone();
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(variables).get(crate::java::lang::JavaSelf::java_box_reference(this.owner.clone()), path.clone());
            this.initial = { let java_value = ((if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_double(&(((value).clone() /* as Number */))) } else { 0.0 })).clone(); java_value };
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut path: String, mut variables: Option<Rc<RefCell<GDInstructionVariables>>>, mut target: f64, mut easing: String, mut start: i64, mut duration: i64, mut destroy: bool) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, name, path, variables, target, easing, start, duration, destroy)))))
        }
        

        // throws Exception
        pub fn apply(&mut self, mut progress: f64) {
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.owner.clone()), self.path.clone(), crate::java_into_object((if progress == 1.0 { self.target.clone() } else { self.initial + (self.target - self.initial) * progress })));
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " VariableTransition Transition ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " VariableTransition Transition ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn>>));
        }
        this
    }
}
impl std::ops::Deref for VariableTransition {
    type Target = Transition;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for VariableTransition {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::canvas::GDPositionTweens::TransitionDyn for VariableTransition {
    fn as_Transition(&self) -> &crate::org::allbinary::game::canvas::GDPositionTweens::Transition { &self.base }
    fn as_Transition_mut(&mut self) -> &mut crate::org::allbinary::game::canvas::GDPositionTweens::Transition { &mut self.base }
    fn apply(&mut self, mut progress: f64) { Self::apply(self, progress) }
}


