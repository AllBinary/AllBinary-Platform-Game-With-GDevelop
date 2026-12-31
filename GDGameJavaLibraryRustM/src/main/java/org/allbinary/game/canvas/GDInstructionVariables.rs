// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::lang::reflect::Array::Array;
use crate::java::lang::reflect::Field::Field;
// use crate::java::lang::reflect::Modifier::Modifier;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Arrays::Arrays;
use crate::java::util::HashMap::HashMap;
use crate::java::util::Map::Map;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDVariableNames::GDVariableNames;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDInstructionVariables {
    pub dynamic: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<Box<dyn std::any::Any>>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub fields: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub removed: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionVariables
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionVariables {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dynamic, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fields, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.removed, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dynamic);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fields);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.removed);
    }
}


impl GDInstructionVariables {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            dynamic: None,
            fields: None,
            removed: None,
        };
        this.dynamic = WeakHashMap::new();
        this.fields = HashMap::new();
        this.removed = Some(Rc::new(RefCell::new(Box::new(()) as Box<dyn std::any::Any>)));
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.dynamic).clear();
    }
    

    pub fn field(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut key: String) -> Option<Rc<RefCell<Field>>> {
        let mut r#type: &'static str = std::any::type_name_of_val(&owner);
        if !jcall!(self.fields).containsKey(crate::java_into_object(r#type.clone())) {
            let mut names: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = HashMap::new();
            {
                let java_iterable = (crate::java::lang::reflect::Field::java_class_get_declared_fields(r#type)).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !(({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 8 != 0) {
                    let mut previous: Option<Rc<RefCell<Field>>> = { let java_object = ({ let java_receiver = names.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(field).getName()); java_argument },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Field>>>>().cloned().expect("ClassCastException")) };
                    if crate::java::lang::JavaSelf::java_is_null(&(previous)) || jcall!({ let receiver = jcall!(previous).getDeclaringClass(); receiver }).isAssignableFrom({ let java_argument = jcall!(field).getDeclaringClass(); java_argument }) {
                        { let java_receiver = names.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(field).getName()); java_argument }, crate::java::lang::JavaSelf::java_box_reference(field.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    }
                }
                }
            }
            jcall!(self.fields).put(crate::java_into_object(r#type.clone()), crate::java::lang::JavaSelf::java_box_reference(names.clone()));
        }
        if ({ let java_value = !key.is_empty(); java_value }) && (key.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            return jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>(jcall!(self.fields).get(crate::java_into_object(r#type.clone())))).get(crate::java_into_object(format!("{}{}", String::from("_"), key)));
        }
        return jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>(jcall!(self.fields).get(crate::java_into_object(r#type.clone())))).get(crate::java_into_object(key.clone()));
    }
    

    // throws Exception
    pub fn get(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if crate::java::lang::JavaSelf::java_is_null(&(owner)) || match (&owner, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return self.removed.clone();
        }
        let mut dot: i32 = path.find('.').map(|index| index as i32).unwrap_or(-1);
        if dot > 0 {
            return { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (owner.clone(), path[(0) as usize..(dot) as usize].to_string(),); self.get(java_arguments.0, java_arguments.1) }); java_argument }, { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument },); self.get(java_arguments.0, java_arguments.1) };
        }
        if ({ let java_value = crate::java::lang::Object::java_object_is_array(&(owner)) && !path.is_empty(); java_value }) && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if index >= 0 && index < Array::getLength(owner.clone()) {
                return crate::java_into_object(Array::get(owner.clone(), index.clone()));
            }
        }
        if ({ let java_value = ((owner).is_some() /* instanceof ArrayList */ || (owner).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some))) && !path.is_empty(); java_value }) && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if (owner).is_some() /* instanceof ArrayList */ {
                let mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = { let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
                return crate::java_into_object((if index < jcall!(list).size() { jcall!(list).get(index.clone()) } else { self.removed.clone() }));
            }
            let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = { let erased = (owner).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) };
            return crate::java_into_object((if index < { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) } { { let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) } } else { self.removed.clone() }));
        }
        if (owner).is_some() /* instanceof Map */ {
            return jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).get(crate::java_into_object(path.clone()));
        }
        if jcall!(self.dynamic).containsKey(owner.clone()) && jcall!({ let receiver = jcall!(self.dynamic).get(owner.clone()); receiver }).containsKey(path.clone()) {
            return crate::java_into_object(jcall!({ let receiver = jcall!(self.dynamic).get(owner.clone()); receiver }).get(path.clone()));
        }
        let mut field: Option<Rc<RefCell<Field>>> = self.field(owner.clone(), path.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(field)) {
            if (owner).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::canvas::GDVariableNames::GDVariableNames>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDVariableNames::GDVariableNames>>>>().is_some_and(Option::is_some)) {
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn GDVariableNames>>>>().expect("ClassCastException").clone() }) })).getVariableByName(path.clone());
                if !match (&value, &({ let java_field = jcall!(GDVariableNameUtil::GDVariableNameUtil::getInstance()).NOT_FOUND.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    return value.clone();
                }
            }
            return self.removed.clone();
        }
        return crate::java_into_object(jcall!(field).get(owner.clone()));
    }
    

    // throws Exception
    pub fn has(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> bool {
        if path.find('.').map(|index| index as i32).unwrap_or(-1) > 0 {
            let mut dot: i32 = path.find('.').map(|index| index as i32).unwrap_or(-1);
            return ({ let java_value = { let java_arguments = (owner.clone(), path[(0) as usize..(dot) as usize].to_string(),); self.has(java_arguments.0, java_arguments.1) }; java_value }) && { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (owner.clone(), path[(0) as usize..(dot) as usize].to_string(),); self.get(java_arguments.0, java_arguments.1) }); java_argument }, { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument },); self.has(java_arguments.0, java_arguments.1) };
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), path.clone());
        return !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !crate::java::lang::JavaSelf::java_is_null(&(value));
    }
    

    pub fn convert(mut r#type: &'static str, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if (r#type == "java.lang.String") {
            return crate::java_into_object({ let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } });
        }
        if crate::java::lang::Number::java_is_number(&(value)) {
            let mut number: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = (value).clone() /* as Number */;
            if (r#type == "int") {
                return crate::java_into_object(crate::java::lang::Number::java_number_int(&(number)));
            }
            if (r#type == "long") {
                return crate::java_into_object(crate::java::lang::Number::java_number_long(&(number)));
            }
            if (r#type == "float") {
                return crate::java_into_object(crate::java::lang::Number::java_number_float(&(number)));
            }
            if (r#type == "double") {
                return crate::java_into_object(crate::java::lang::Number::java_number_double(&(number)));
            }
            if (r#type == "short") {
                return crate::java_into_object(crate::java::lang::Number::java_number_short(&(number)));
            }
        }
        return value.clone();
    }
    

    // throws Exception
    pub fn set(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
        if path.is_empty() {
            return;
        }
        let mut dot: i32 = path.find('.').map(|index| index as i32).unwrap_or(-1);
        if dot > 0 {
            let mut name: String = path[(0) as usize..(dot) as usize].to_string();
            if !self.has(owner.clone(), name.clone()) {
                self.set(owner.clone(), name.clone(), crate::java::lang::JavaSelf::java_box_reference(HashMap::new()));
            }
            { let java_arguments = ({ let java_argument = crate::java_into_object(self.get(owner.clone(), name.clone())); java_argument }, { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument }, value.clone(),); self.set(java_arguments.0, java_arguments.1, java_arguments.2) };
            return;
        }
        if crate::java::lang::Object::java_object_is_array(&(owner)) && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if index >= 0 && index < Array::getLength(owner.clone()) {
                Array::set(owner.clone(), index.clone(), GDInstructionVariables::convert({ let java_argument = jcall!(std::any::type_name_of_val(&owner)).getComponentType(); java_argument }, value.clone()));
                return;
            }
        }
        if (owner).is_some() /* instanceof Map */ {
            let mut values: Option<Rc<RefCell<dyn Map<String, Option<Rc<RefCell<Box<dyn std::any::Any>>>>>>>> = { let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
            if match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(values).remove(crate::java_into_object(path.clone()));
            } else {
                jcall!(values).put(crate::java_into_object(path.clone()), value.clone());
            }
            return;
        }
        let mut field: Option<Rc<RefCell<Field>>> = self.field(owner.clone(), path.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(field)) && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (owner).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::canvas::GDVariableNames::GDVariableNames>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDVariableNames::GDVariableNames>>>>().is_some_and(Option::is_some)) && jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn GDVariableNames>>>>().expect("ClassCastException").clone() }) })).setVariableByName(path.clone(), value.clone()) {
            return;
        }
        if ({ let java_value = ({ let java_value = !crate::java::lang::JavaSelf::java_is_null(&(field)) && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !(({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 16 != 0); java_value }) && (!jcall!({ let receiver = jcall!(field).getType(); receiver }).isPrimitive() || !((value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()))); java_value }) && (({ let java_value = !crate::java::lang::Object::java_object_is_array(&(value)); java_value }) || jcall!({ let receiver = jcall!(field).getType(); receiver }).isAssignableFrom({ let java_argument = std::any::type_name_of_val(&value); java_argument })) {
            { let java_receiver = field.clone(); let java_arguments = (owner.clone(), GDInstructionVariables::convert({ let java_argument = jcall!(field).getType(); java_argument }, value.clone()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
            if jcall!(self.dynamic).containsKey(owner.clone()) {
                jcall!({ let receiver = jcall!(self.dynamic).get(owner.clone()); receiver }).remove(path.clone());
            }
        } else {
            self.putDynamic(owner.clone(), path.clone(), value.clone());
        }
    }
    

    pub fn putDynamic(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
        if !jcall!(self.dynamic).containsKey(owner.clone()) {
            jcall!(self.dynamic).put(owner.clone(), HashMap::new());
        }
        jcall!({ let receiver = jcall!(self.dynamic).get(owner.clone()); receiver }).put(path.clone(), value.clone());
    }
    

    // throws Exception
    pub fn appendAll(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut source: String, mut name: String) {
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), source.clone());
        let mut target: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), name.clone());
        if (array).is_some() /* instanceof  */ && (target).is_some() /* instanceof  */ {
            let mut rows: Vec<Vec<String>> = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() };
            let mut previous: Vec<Vec<String>> = { let java_object = (target).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() };
            let mut joined: Vec<Vec<String>> = vec![Vec::new(); ((previous.len() as i32) + (rows.len() as i32)) as usize];
            
                { let java_copy_source = previous[(0) as usize..(0 + (previous.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); joined[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            for index in (0..(rows.len() as i32)) {
                joined[((previous.len() as i32) + index) as usize] = { let mut copied = (rows[(index) as usize]).clone(); let count = (rows[(index) as usize].len() as i32); assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied };
            }
            self.set(owner.clone(), name.clone(), crate::java_into_object(joined.clone()));
            return;
        }
        let mut start: i32 = Array::getLength(target.clone());
        let mut size: i32 = Array::getLength(array.clone());
        let mut result: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::newInstance({ let java_argument = jcall!(std::any::type_name_of_val(&target)).getComponentType(); java_argument }, start + size));
        
                { let java_copy_source = { let java_object = (target).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + start) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        for i in (0..size) {
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(array.clone(), i.clone()));
            if (value).is_some() /* instanceof  */ {
                Array::set(result.clone(), start + i, { let mut copied = ({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<String>>().cloned().expect("ClassCastException")).unwrap_or_default() }).clone(); let count = (({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<String>>().cloned().expect("ClassCastException")).unwrap_or_default() }).len() as i32); assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied });
            } else {
                Array::set(result.clone(), start + i, value.clone());
            }
        }
        self.set(owner.clone(), name.clone(), result.clone());
    }
    

    // throws Exception
    pub fn reorder(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String, mut shuffle: bool) {
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), name.clone());
        for i in ((0) + 1..=Array::getLength(array.clone()) - 1).rev() {
            if shuffle {
                let mut pick: i32 = (((crate::java::lang::Number::java_random() * (((i + 1)) as f64))) as i32);
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(array.clone(), i.clone()));
                Array::set(array.clone(), i.clone(), { let java_argument = Array::get(array.clone(), pick.clone()); java_argument });
                Array::set(array.clone(), pick.clone(), value.clone());
            } else {
                let mut minimum: i32 = i.clone();
                for j in (0..i) {
                    if ({ let java_argument = jcall!(Array::get(array.clone(), j.clone())).toString(); java_argument }.parse::<f64>().unwrap()) < { let java_argument = jcall!(Array::get(array.clone(), minimum.clone())).toString(); java_argument }.parse::<f64>().unwrap() {
                        minimum = j.clone();
                    }
                }
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(array.clone(), i.clone()));
                Array::set(array.clone(), i.clone(), { let java_argument = Array::get(array.clone(), minimum.clone()); java_argument });
                Array::set(array.clone(), minimum.clone(), value.clone());
            }
        }
    }
    

    // throws Exception
    pub fn pushString(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut value: String) {
        let mut current: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), path.clone());
        let mut size: i32 = (if !crate::java::lang::JavaSelf::java_is_null(&(current)) && crate::java::lang::Object::java_object_is_array(&(current)) { Array::getLength(current.clone()) } else { 0 });
        let mut result: Vec<String> = vec![String::new(); (size + 1) as usize];
        for index in (0..size) {
            result[(index) as usize] = ({ let java_argument = Array::get(current.clone(), index.clone()); java_argument }).to_string();
        }
        result[(size) as usize] = value.clone();
        self.set(owner.clone(), path.clone(), crate::java_into_object(result.clone()));
    }
    

    // throws Exception
    pub fn removeChild(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut child: String) {
        if self.has(owner.clone(), path.clone()) {
            { let java_arguments = ({ let java_argument = crate::java_into_object(self.get(owner.clone(), path.clone())); java_argument }, child.clone(), crate::java_into_object(self.removed.clone()),); self.set(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
    }
    

    // throws Exception
    pub fn childKeys(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> Vec<String> {
        if !self.has(owner.clone(), path.clone()) {
            return vec![String::new(); (0) as usize];
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), path.clone());
        if (value).is_some() /* instanceof Map */ {
            let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            {
                let java_iterable = (jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                { let java_receiver = names.clone(); let java_arguments = (crate::java_into_object(crate::java::lang::Object::java_object_string(&(key))),); jcall!(java_receiver).add(java_arguments.0); };
                }
            }
            return { let java_list = (names).clone(); let java_size = jcall!(java_list).size(); (0..java_size).map(|i| crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(java_list).get(i))).collect::<Vec<String>>() };
        }
        if crate::java::lang::Object::java_object_is_array(&(value)) || (value).is_some() /* instanceof ArrayList */ || (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some)) {
            let mut indices: Vec<String> = vec![String::new(); (self.count(owner.clone(), path.clone())) as usize];
            for index in (0..(indices.len() as i32)) {
                indices[(index) as usize] = (index.clone()).to_string();
            }
            return indices.clone();
        }
        if (value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) || (value).is_some() /* instanceof Boolean */ || crate::java::lang::Number::java_is_number(&(value)) {
            return vec![String::new(); (0) as usize];
        }
        let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        {
            let java_iterable = (jcall!(std::any::type_name_of_val(&value)).getFields()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !(({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 8 != 0) {
                { let java_receiver = names.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(field).getName()); java_argument },); jcall!(java_receiver).add(java_arguments.0); };
            }
            }
        }
        return { let java_arguments = (value.clone(), { let java_list = (names).clone(); let java_size = jcall!(java_list).size(); (0..java_size).map(|i| crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(java_list).get(i))).collect::<Vec<String>>() },); self.structureKeys(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn structureKeys(&mut self, mut structure: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut declared: Vec<String>) -> Vec<String> {
        let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        for mut name in (declared).clone() {
            if self.has(structure.clone(), name.clone()) {
                jcall!(names).add(crate::java_into_object(name.clone()));
            }
        }
        if jcall!(self.dynamic).containsKey(structure.clone()) {
            {
                let java_iterable = (jcall!({ let receiver = jcall!(self.dynamic).get(structure.clone()); receiver }).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut name: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if ({ let java_value = !jcall!(names).contains(crate::java_into_object(name.clone())); java_value }) && self.has(structure.clone(), name.clone()) {
                    jcall!(names).add(crate::java_into_object(name.clone()));
                }
                }
            }
        }
        return { let java_list = (names).clone(); let java_size = jcall!(java_list).size(); (0..java_size).map(|i| crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(java_list).get(i))).collect::<Vec<String>>() };
    }
    

    // throws Exception
    pub fn count(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String) -> i32 {
        if !self.has(owner.clone(), name.clone()) {
            return 0;
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), name.clone());
        if crate::java::lang::Object::java_object_is_array(&(value)) {
            return Array::getLength(value.clone());
        }
        if (value).is_some() /* instanceof Map */ {
            return jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).size();
        }
        if (value).is_some() /* instanceof ArrayList */ {
            return jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).size();
        }
        if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some)) {
            return { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let erased = (value).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) }))) };
        }
        if crate::java::lang::Number::java_is_number(&(value)) || (value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) || (value).is_some() /* instanceof Boolean */ {
            return 0;
        }
        let mut count: i32 = 0;
        {
            let java_iterable = (jcall!(std::any::type_name_of_val(&value)).getDeclaredFields()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = (({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 1 != 0) && !(({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 8 != 0); java_value }) && { let java_arguments = (value.clone(), { let java_argument = jcall!(field).getName(); java_argument },); self.has(java_arguments.0, java_arguments.1) } {
                count += 1;
            }
            }
        }
        return count.clone();
    }
    

    // throws Exception
    pub fn removeAt(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut index: i32) {
        if !self.has(owner.clone(), path.clone()) {
            return;
        }
        let mut current: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), path.clone());
        if !crate::java::lang::Object::java_object_is_array(&(current)) && !((current).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some))) && !((current).is_some() /* instanceof ArrayList */) {
            return;
        }
        let mut size: i32 = self.count(owner.clone(), path.clone());
        let mut position: i32 = (if index < 0 { ((0) as i32).max((size + index) as i32) } else { index.clone() });
        if position >= size {
            return;
        }
        if (current).is_some() /* instanceof ArrayList */ {
            jcall!(({ let java_object = (current).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).removeIndex(position);
            return;
        }
        self.resize(owner.clone(), path.clone(), position.clone(), 0.0, false);
    }
    

    // throws Exception
    pub fn resize(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String, mut index: i32, mut number: f64, mut push: bool) {
        if !self.has(owner.clone(), name.clone()) {
            if push {
                self.set(owner.clone(), name.clone(), crate::java_into_object(vec![number.clone()]));
            }
            return;
        }
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(owner.clone(), name.clone());
        let mut size: i32 = self.count(owner.clone(), name.clone());
        if !push && (index < 0 || index >= size) {
            return;
        }
        if (array).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some)) {
            let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = { let erased = (array).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) };
            if push {
                { let java_arguments = (crate::java_into_object(Some((number.clone()) as f64)),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
            } else {
                jcall!(list).remove(crate::java_into_object(index.clone()));
            }
            return;
        }
        let mut r#type: &'static str = jcall!(std::any::type_name_of_val(&array)).getComponentType();
        if r#type.is_empty() {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Expected array "), name))));
        }
        let mut result: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::newInstance(r#type.clone(), (if push { size + 1 } else { size - 1 })));
        if push {
            
                { let java_copy_source = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + size) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            Array::set(result.clone(), size.clone(), GDInstructionVariables::convert(r#type.clone(), crate::java_into_object(number.clone())));
        } else {
            
                { let java_copy_source = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + index) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            
                { let java_copy_source = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(index + 1) as usize..(index + 1 + size - index - 1) as usize].to_vec(); let java_copy_start = (index) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        }
        self.set(owner.clone(), name.clone(), result.clone());
    }
    

    // throws Exception
    pub fn collect(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut anyType: String, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        let mut list: String = format!("{}{}", anyType, String::from("GDGameLayerList"));
        if self.has(owner.clone(), list.clone()) {
            { let java_arguments = ({ let erased = (self.get(owner.clone(), list.clone())).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) }, layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
        } else if self.has(owner.clone(), format!("{}{}", list, String::from("OfList"))) {
            { let java_arguments = ({ let erased = (self.get(owner.clone(), format!("{}{}", list, String::from("OfList")))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) }, layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
        } else if (owner).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>>().is_some_and(Option::is_some)) {
            let mut state: Option<Rc<RefCell<GDInstructionState>>> = ({ let java_field = jcall!(({ let erased = (owner).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>) }) })).as_GDSceneGlobals_mut().instructions.clone(); java_field }).clone();
            if jcall!(({ let java_field = jcall!(state).layerListMap.clone(); java_field })).containsKey(crate::java_into_object(anyType.clone())) {
                { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(state).layerListMap.clone(); java_field })).get(crate::java_into_object(anyType.clone())); java_argument }, layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
            }
        }
    }
    

    pub fn collectList(&mut self, mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) }; java_bound }) {
            let mut element: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) };
            if (element).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
                jcall!(layers).add(crate::java_into_object({ let erased = (element).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }));
            } else if (element).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some)) {
                self.collectList({ let erased = (element).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) }, layers.clone());
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            dynamic: None,
            fields: None,
            removed: None,
        }
    }
}

