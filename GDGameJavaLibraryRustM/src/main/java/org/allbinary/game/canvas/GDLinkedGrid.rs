// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDInstruction::GDInstruction;
use super::GDInstanceSelection::GDInstanceSelection;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// LinkTools searches expand from the targets through the caller's eligible objects. 
pub struct GDLinkedGrid {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDLinkedGrid
impl crate::java::lang::JavaCycles::JavaTrace for GDLinkedGrid {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDLinkedGrid_DISTANCE: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("__linkTools.weightSum"));

impl GDLinkedGrid {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn enqueue(mut open: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut node: Option<Rc<RefCell<Node>>>) {
        let mut left: i32 = 0;
        let mut right: i32 = jcall!(open).size();
        while left < right {
            let mut middle: i32 = (left + right) / 2;
            let mut current: Option<Rc<RefCell<Node>>> = { let java_object = (jcall!(open).get(middle.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Node>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_field = jcall!(current).cost.clone(); java_field }) < ({ let java_field = jcall!(node).cost.clone(); java_field }) || (({ let java_field = jcall!(current).cost.clone(); java_field }) == ({ let java_field = jcall!(node).cost.clone(); java_field }) && ({ let java_field = jcall!(current).depth.clone(); java_field }) < ({ let java_field = jcall!(node).depth.clone(); java_field })) {
                right = middle.clone();
            } else {
                left = middle + 1;
            }
        }
        { let java_list = (open).clone(); let java_index = left; let java_item = (node).clone(); jcall!(java_list).insertElementAt(crate::java_into_object(java_item), java_index); };
    }
    

    // throws Exception
    pub fn pathAction(mut data: Option<Rc<RefCell<GDInstruction>>>, mut operation: String) -> bool {
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(0), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        let mut terrain: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        let mut destinations: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        if (operation == String::from("MoveTo")) {
            { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2), terrain.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
            { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(3), destinations.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        }
        let mut result: bool = false;
        {
            jcall!(data).selected = 0;
            while ({ let java_field = jcall!(data).selected.clone(); java_field }) < jcall!(({ let java_field = jcall!(data).selection.clone(); java_field })).size() {
                'java_next_N68727: {
            let mut actor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(({ let java_field = jcall!(data).selection.clone(); java_field })).get(({ let java_field = jcall!(data).selected.clone(); java_field }).clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(actor)) } {
                break 'java_next_N68727;
            }
            if (operation == String::from("MoveTo")) {
                let mut motion: Option<Rc<RefCell<Motion>>> = Motion::new();
                if { let java_receiver = motion.clone(); let java_arguments = (data.clone(), actor.clone(), terrain.clone(), destinations.clone(), { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(4),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result },); let java_result = jcall!(java_receiver).route(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); java_result } {
                    jcall!(({ let java_field = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).linkMotion.clone(); java_field })).put(actor.clone(), motion.clone());
                    result = true;
                } else {
                    jcall!(({ let java_field = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).linkMotion.clone(); java_field })).remove(actor.clone());
                }
                break 'java_next_N68727;
            }
            let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(({ let java_field = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).linkMotion.clone(); java_field })).get(actor.clone());
            if crate::java::lang::JavaSelf::java_is_null(&(motion)) {
                break 'java_next_N68727;
            }
            if (operation == String::from("ForgetPath")) {
                jcall!(({ let java_field = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).linkMotion.clone(); java_field })).remove(actor.clone());
                result = true;
            } else if ({ let java_value = ({ let java_value = (operation == String::from("HasReachedNode")) && ({ let java_field = jcall!(motion).atNode.clone(); java_field }); java_value }) || (operation == String::from("HasReachedDestination")) && jcall!(motion).arrived(); java_value }) || (operation == String::from("IsMoving")) && jcall!(motion).moving() {
                result = true;
            }
                }
            jcall!(data).selected += 1;
            }
        }
        return result.clone();
    }
    

    // throws Exception
    pub fn reach(mut data: Option<Rc<RefCell<GDInstruction>>>, mut node: i32, mut weighted: bool) -> bool {
        let mut matches: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).picks(node.clone());
        jcall!(matches).reset();
        let mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), candidates.clone(),); jcall!(java_receiver).collectScene(java_arguments.0, java_arguments.1); };
        {
            let java_list = (candidates).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(matches).consider(layer.clone());
            }
        }
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), candidates.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        let mut available: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>> = IdentityHashMap::new();
        {
            let java_list = (candidates).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                jcall!(available).put(layer.clone(), true);
            }
            }
        }
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2), targets.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        if jcall!(targets).isEmpty() || jcall!(available).isEmpty() {
            return false;
        }
        let mut initial: String = (if weighted { { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(3),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result } } else { String::from("") });
        let mut limit: f64 = jcall!(data).n((if weighted { 4 } else { 3 }));
        let mut costClass: String = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p((if weighted { 5 } else { 4 })),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result };
        let mut maxDepth: f64 = (if weighted { jcall!(data).n(6) } else { i32::MAX.clone() });
        let mut skipFirst: bool = weighted && (String::from("yes").eq_ignore_ascii_case(&jcall!(data).p(7)) || String::from("true").eq_ignore_ascii_case(&jcall!(data).p(7)));
        let mut path: String = format!("{}{}", String::from("linktools_Cost."), costClass);
        let mut open: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        {
            let java_list = (targets).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
                continue;
            }
            let mut start: f64 = (if initial.is_empty() { ((0) as f64) } else { jcall!(data).numericVariable(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), initial.clone()) });
            jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), GDLinkedGrid_DISTANCE.with(Clone::clone).clone(), crate::java_into_object(start.clone()));
            GDLinkedGrid::enqueue(open.clone(), Node::new(target.clone(), start.clone(), 0));
            }
        }
        let mut found: bool = false;
        while !jcall!(open).isEmpty() {
            let mut current: Option<Rc<RefCell<Node>>> = { let java_object = (jcall!(open).removeIndex(jcall!(open).size() - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Node>>>>().cloned().expect("ClassCastException")) };
            if ((({ let java_field = jcall!(current).depth.clone(); java_field })) as f64) >= maxDepth {
                continue;
            }
            let mut links: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = ({ let java_field = jcall!(({ let java_field = jcall!(current).layer.clone(); java_field })).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field }).clone();
            for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(links)) }; java_bound }) {
                let mut next: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(links), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                if !jcall!(available).containsKey(next.clone()) {
                    continue;
                }
                if ({ let java_value = !costClass.is_empty(); java_value }) && !jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(next).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) {
                    continue;
                }
                let mut terrain: f64 = (if costClass.is_empty() { ((1) as f64) } else { jcall!(data).numericVariable(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(next).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) });
                let mut cost: f64 = (if terrain == 0.0 || weighted { terrain.clone() } else { ((1) as f64) });
                if ({ let java_field = jcall!(current).cost.clone(); java_field }) + cost > limit {
                    continue;
                }
                let mut sum: f64 = (if skipFirst && ({ let java_field = jcall!(current).depth.clone(); java_field }) == 0 { ({ let java_field = jcall!(current).cost.clone(); java_field }).clone() } else { ({ let java_field = jcall!(current).cost.clone(); java_field }) + cost });
                jcall!(available).remove(next.clone());
                jcall!(matches).include(next.clone());
                found = true;
                jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(next).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), GDLinkedGrid_DISTANCE.with(Clone::clone).clone(), crate::java_into_object(sum.clone()));
                GDLinkedGrid::enqueue(open.clone(), Node::new(next.clone(), sum.clone(), ({ let java_field = jcall!(current).depth.clone(); java_field }) + 1));
            }
        }
        return found.clone();
    }
    

    // throws Exception
    pub fn snap(mut data: Option<Rc<RefCell<GDInstruction>>>) -> bool {
        let mut width: f64 = jcall!(data).n(2);
        let mut height: f64 = jcall!(data).n(3);
        if !(width > 0.0 && height > 0.0) {
            return false;
        }
        let mut offsetX: f64 = jcall!(data).n(4);
        let mut offsetY: f64 = jcall!(data).n(5);
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        {
            let java_iterable = (({ let java_field = jcall!(data).selection.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut x: f64 = (((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64) - offsetX) / width;
            let mut y: f64 = (((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64) - offsetY) / height;
            let mut col: i64 = ((2.0 * x) as f64).round() as i64;
            let mut row: i64 = ((2.0 * y) as f64).round() as i64;
            if (col + row) % 2_i64 != 0_i64 {
                let mut dx: f64 = x - ((col) as f64) * 0.5;
                let mut dy: f64 = y - ((row) as f64) * 0.5;
                if ({ let java_value = (dx.clone()).abs(); java_value }) > (dy.clone()).abs() {
                    col += (((if dx > 0.0 { 1 } else { -1 })) as i64);
                } else {
                    row += (((if dy > 0.0 { 1 } else { -1 })) as i64);
                }
            }
            { let java_arguments = ({ let java_argument = ((((offsetX + ((col) as f64) * 0.5 * width) as f64).round() as i64) as i32); java_argument }, { let java_argument = ((((offsetY + ((row) as f64) * 0.5 * height) as f64).round() as i64) as i32); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(layer).updateGDObject(0_i64.clone());
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn linkIsometric(mut data: Option<Rc<RefCell<GDInstruction>>>) -> bool {
        let mut width: f64 = jcall!(data).n(3);
        let mut height: f64 = jcall!(data).n(4);
        if !(width > 0.0 && height > 0.0) {
            return false;
        }
        let mut diagonal: bool = String::from("yes").eq_ignore_ascii_case(&jcall!(data).p(5)) || String::from("true").eq_ignore_ascii_case(&jcall!(data).p(5));
        let mut neighbors: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2), neighbors.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        {
            let java_iterable = (({ let java_field = jcall!(data).selection.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                continue;
            }
            {
                let java_list = (neighbors).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut neighbor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&source, &neighbor) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(neighbor)) } {
                    continue;
                }
                let mut x: f64 = (((({ let java_value = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) - jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()).abs()) as f64);
                let mut y: f64 = (((({ let java_value = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y(); java_value }) - jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()).abs()) as f64);
                if ({ let java_value = GDLinkedGrid::inCell(x - width * 0.5, y - height * 0.5, width.clone(), height.clone()); java_value }) || (diagonal && (({ let java_value = GDLinkedGrid::inCell(x - width, y.clone(), width.clone(), height.clone()); java_value }) || GDLinkedGrid::inCell(x.clone(), y - height, width.clone(), height.clone()))) {
                    GDInstruction::link(source.clone(), neighbor.clone());
                }
                }
            }
            }
        }
        return true;
    }
    

    pub fn inCell(mut x: f64, mut y: f64, mut width: f64, mut height: f64) -> bool {
        return ({ let java_value = (x.clone()).abs() / width; java_value }) + (y.clone()).abs() / height < 0.5;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

pub struct Node {
    pub layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub cost: f64,
    pub depth: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Node
impl crate::java::lang::JavaCycles::JavaTrace for Node {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layer, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layer);
    }
}


impl Node {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cost: f64, mut depth: i32) -> Self {
            let mut this = Self {
            layer: None,
            cost: 0.0,
            depth: 0,
            };
            this.layer = layer.clone();
            this.cost = cost.clone();
            this.depth = depth.clone();
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cost: f64, mut depth: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, cost, depth))))
        }
}

pub struct Motion {
    pub path: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub next: i32,
    pub x: f64,
    pub y: f64,
    pub speed: f64,
    pub atNode: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Motion
impl crate::java::lang::JavaCycles::JavaTrace for Motion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.path, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.path);
    }
}


impl Motion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            path: None,
            next: 0,
            x: 0.0,
            y: 0.0,
            speed: 0.0,
            atNode: false,
        };
        this.path = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn moving(&mut self) -> bool {
            return self.next < jcall!(self.path).size();
        }
        

        pub fn arrived(&mut self) -> bool {
            return self.atNode && !self.moving();
        }
        

        // throws Exception
        pub fn route(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut actor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut terrain: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut destinations: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut costClass: String) -> bool {
            jcall!(self.path).clear();
            self.next = 0;
            self.atNode = false;
            self.speed = 0.0;
            self.x = { let java_value = (((jcall!(({ let java_field = jcall!(actor).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64)).clone(); java_value };
            self.y = { let java_value = (((jcall!(({ let java_field = jcall!(actor).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64)).clone(); java_value };
            let mut toward: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>>>> = IdentityHashMap::new();
            let mut available: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>> = IdentityHashMap::new();
            {
                let java_list = (terrain).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut cell: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(cell)) } {
                    jcall!(available).put(cell.clone(), true);
                }
                }
            }
            let mut open: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            {
                let java_list = (destinations).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut destination: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(destination)) } {
                    jcall!(open).add(crate::java::lang::JavaSelf::java_box_reference(Node::new(destination.clone(), 0.0, 0)));
                    jcall!(available).remove(destination.clone());
                }
                }
            }
            let mut field: String = format!("{}{}", String::from("linktools_Cost."), costClass);
            while ({ let java_value = !jcall!(open).isEmpty(); java_value }) && !jcall!(toward).containsKey(actor.clone()) {
                let mut current: Option<Rc<RefCell<Node>>> = { let java_object = (jcall!(open).removeIndex(jcall!(open).size() - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Node>>>>().cloned().expect("ClassCastException")) };
                let mut linked: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = ({ let java_field = jcall!(({ let java_field = jcall!(current).layer.clone(); java_field })).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field }).clone();
                for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(linked)) }; java_bound }) {
                    let mut adjacent: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(linked), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                    if match (&adjacent, &actor) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        jcall!(toward).put(actor.clone(), ({ let java_field = jcall!(current).layer.clone(); java_field }).clone());
                        break;
                    }
                    if crate::java::lang::JavaSelf::java_is_null(&(jcall!(available).remove(adjacent.clone()))) {
                        continue;
                    }
                    if ({ let java_value = !costClass.is_empty(); java_value }) && !jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(adjacent).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone()) {
                        continue;
                    }
                    let mut weight: f64 = (if costClass.is_empty() { ((1) as f64) } else { jcall!(data).numericVariable(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(adjacent).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone()) });
                    jcall!(toward).put(adjacent.clone(), ({ let java_field = jcall!(current).layer.clone(); java_field }).clone());
                    GDLinkedGrid::GDLinkedGrid::enqueue(open.clone(), Node::new(adjacent.clone(), ({ let java_field = jcall!(current).cost.clone(); java_field }) + weight, ({ let java_field = jcall!(current).depth.clone(); java_field }) + 1));
                }
            }
            let mut step: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = actor.clone();
            while jcall!(toward).containsKey(step.clone()) {
                let mut destination: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(toward).get(step.clone());
                if ({ let java_value = ({ let java_value = jcall!(({ let java_field = jcall!(destination).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) != jcall!(({ let java_field = jcall!(step).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) || ({ let java_value = jcall!(({ let java_field = jcall!(destination).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y(); java_value }) != jcall!(({ let java_field = jcall!(step).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() {
                    { let java_receiver = self.path.clone(); let java_arguments = (crate::java_into_object(vec![jcall!(({ let java_field = jcall!(destination).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(), jcall!(({ let java_field = jcall!(destination).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()]),); jcall!(java_receiver).add(java_arguments.0); };
                }
                step = destination.clone();
            }
            return self.moving();
        }
        

        // throws Exception
        pub fn step(&mut self, mut actor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut millis: i64, mut acceleration: f64, mut maximum: f64, mut rotate: bool, mut rotationSpeed: f64, mut offset: f64) {
            if !self.moving() {
                return;
            }
            let mut dt: f64 = ((millis) as f64) / 1000.0;
            self.speed = { let java_value = (((maximum) as f64).min((self.speed + acceleration * dt) as f64)).clone(); java_value };
            let mut target: Vec<i32> = jcall!(self.path).get(self.next.clone());
            let mut dx: f64 = ((target[(0) as usize]) as f64) - self.x;
            let mut dy: f64 = ((target[(1) as usize]) as f64) - self.y;
            let mut remaining: f64 = ((dx) as f64).hypot((dy) as f64);
            let mut travel: f64 = self.speed * dt;
            self.atNode = remaining <= travel;
            if self.atNode {
                self.x = { let java_value = (((target[(0) as usize]) as f64)).clone(); java_value }.clone();
                self.y = { let java_value = (((target[(1) as usize]) as f64)).clone(); java_value }.clone();
                self.next += 1;
                if !self.moving() {
                    self.speed = 0.0;
                }
            } else {
                self.x += dx * travel / remaining;
                self.y += dy * travel / remaining;
            }
            if rotate {
                let mut heading: f64 = ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees() + offset;
                let mut angle: f64 = ((jcall!(({ let java_field = jcall!(actor).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64);
                let mut turn: f64 = { let x = (heading - angle) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                let mut maxTurn: f64 = rotationSpeed * dt;
                { let java_receiver = ({ let java_field = jcall!(actor).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((angle + ((-maxTurn) as f64).max((((maxTurn) as f64).min((turn) as f64)) as f64)) as f64).round() as i64) as i16), actor.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
            }
            { let java_arguments = ({ let java_argument = ((((self.x.clone()) as f64).round() as i64) as i32); java_argument }, { let java_argument = ((((self.y.clone()) as f64).round() as i64) as i32); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(actor)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(actor), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(actor).updateGDObject(0_i64.clone());
        }
}

