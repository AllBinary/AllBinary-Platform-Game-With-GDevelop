// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::lang::reflect::Array::Array;
// use crate::java::lang::reflect::Field::Field;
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
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.dynamic).clear();
    }
    

    pub fn field(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut key: String) -> Option<Rc<RefCell<Field>>> {
        let mut r#type: &'static str = std::any::type_name_of_val(&owner);
        if !jcall!(self.fields).containsKey(crate::java_into_object(r#type.clone())) {
            let mut names: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = HashMap::new();
            {
                let java_iterable = (jcall!(r#type).getFields()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !Modifier::isStatic(jcall!(field).getModifiers()) {
                    let mut previous: Option<Rc<RefCell<Field>>> = jcall!(names).get(crate::java_into_object(jcall!(field).getName()));
                    if previous.is_none() || jcall!(jcall!(previous).getDeclaringClass()).isAssignableFrom(jcall!(field).getDeclaringClass()) {
                        jcall!(names).put(crate::java_into_object(jcall!(field).getName()), crate::java_into_object(field.clone()));
                    }
                }
                }
            }
            jcall!(self.fields).put(crate::java_into_object(r#type.clone()), crate::java_into_object(names.clone()));
        }
        if !key.is_empty() && (key.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            return jcall!(jcall!(self.fields).get(crate::java_into_object(r#type.clone()))).get(format!("{}{}", String::from("_"), key));
        }
        return jcall!(jcall!(self.fields).get(crate::java_into_object(r#type.clone()))).get(key.clone());
    }
    

    // throws Exception
    pub fn get(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if owner.is_none() || match (&owner, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return self.removed.clone();
        }
        let mut dot: i32 = path.find('.').map(|index| index as i32).unwrap_or(-1);
        if dot > 0 {
            return { let java_arguments = (crate::java_into_object({ let java_arguments = (crate::java_into_object(owner.clone()), path[(0) as usize..(dot) as usize].to_string(),); self.get(java_arguments.0, java_arguments.1) }), { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument },); self.get(java_arguments.0, java_arguments.1) };
        }
        if crate::java::lang::Object::java_object_is_array(&(owner)) && !path.is_empty() && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if index >= 0 && index < Array::getLength(owner.clone()) {
                return crate::java_into_object(Array::get(crate::java_into_object(owner.clone()), index.clone()));
            }
        }
        if ((owner).is_some() /* instanceof ArrayList */ || (owner).is_some() /* instanceof BasicArrayList */) && !path.is_empty() && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if (owner).is_some() /* instanceof ArrayList */ {
                let mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = { let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
                return crate::java_into_object((if index < jcall!(list).size() { jcall!(list).get(index.clone()) } else { self.removed.clone() }));
            }
            let mut list: Option<Rc<RefCell<BasicArrayList>>> = (owner).clone() /* as BasicArrayList */;
            return crate::java_into_object((if index < jcall!(list).size() { crate::java_into_object(jcall!(list).get(index.clone())) } else { self.removed.clone() }));
        }
        if (owner).is_some() /* instanceof Map */ {
            return jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone()) })).get(crate::java_into_object(path.clone()));
        }
        if jcall!(self.dynamic).containsKey(owner.clone()) && jcall!(jcall!(self.dynamic).get(owner.clone())).containsKey(path.clone()) {
            return crate::java_into_object(jcall!(jcall!(self.dynamic).get(owner.clone())).get(path.clone()));
        }
        let mut field: Option<Rc<RefCell<Field>>> = self.field(crate::java_into_object(owner.clone()), path.clone());
        if field.is_none() {
            if (owner).is_some() /* instanceof GDVariableNames */ {
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn GDVariableNames>>>>().expect("ClassCastException").clone()) })).getVariableByName(path.clone());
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
            return { let java_arguments = (crate::java_into_object(owner.clone()), path[(0) as usize..(dot) as usize].to_string(),); self.has(java_arguments.0, java_arguments.1) } && { let java_arguments = (crate::java_into_object({ let java_arguments = (crate::java_into_object(owner.clone()), path[(0) as usize..(dot) as usize].to_string(),); self.get(java_arguments.0, java_arguments.1) }), { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument },); self.has(java_arguments.0, java_arguments.1) };
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), path.clone());
        return !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && value.is_some();
    }
    

    pub fn convert(mut r#type: &'static str, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if match (&r#type, &"java.lang.String") { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return crate::java_into_object({ let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } });
        }
        if crate::java::lang::Number::java_is_number(&(value)) {
            let mut number: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = (value).clone() /* as Number */;
            if match (&r#type, &unsafe { Integer_TYPE.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return crate::java_into_object(crate::java::lang::Number::java_number_int(&(number)));
            }
            if match (&r#type, &unsafe { Long_TYPE.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return crate::java_into_object(crate::java::lang::Number::java_number_long(&(number)));
            }
            if match (&r#type, &unsafe { Float_TYPE.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return crate::java_into_object(crate::java::lang::Number::java_number_float(&(number)));
            }
            if match (&r#type, &unsafe { Double_TYPE.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return crate::java_into_object(crate::java::lang::Number::java_number_double(&(number)));
            }
            if match (&r#type, &unsafe { Short_TYPE.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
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
            if !self.has(crate::java_into_object(owner.clone()), name.clone()) {
                self.set(crate::java_into_object(owner.clone()), name.clone(), crate::java_into_object(HashMap::new()));
            }
            { let java_arguments = (crate::java_into_object(self.get(crate::java_into_object(owner.clone()), name.clone())), { let java_argument = path[(dot + 1) as usize..].to_string(); java_argument }, crate::java_into_object(value.clone()),); self.set(java_arguments.0, java_arguments.1, java_arguments.2) };
            return;
        }
        if crate::java::lang::Object::java_object_is_array(&(owner)) && (path.chars().nth((0) as usize).unwrap()).is_ascii_digit() && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut index: i32 = path.clone().parse::<i32>().unwrap();
            if index >= 0 && index < Array::getLength(owner.clone()) {
                Array::set(crate::java_into_object(owner.clone()), index.clone(), crate::java_into_object(GDInstructionVariables::convert(jcall!(std::any::type_name_of_val(&owner)).getComponentType(), crate::java_into_object(value.clone()))));
                return;
            }
        }
        if (owner).is_some() /* instanceof Map */ {
            let mut values: Option<Rc<RefCell<dyn Map<String, Option<Rc<RefCell<Box<dyn std::any::Any>>>>>>>> = { let java_object = (owner).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone()) };
            if match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(values).remove(crate::java_into_object(path.clone()));
            } else {
                jcall!(values).put(crate::java_into_object(path.clone()), value.clone());
            }
            return;
        }
        let mut field: Option<Rc<RefCell<Field>>> = self.field(crate::java_into_object(owner.clone()), path.clone());
        if field.is_none() && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (owner).is_some() /* instanceof GDVariableNames */ && jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn GDVariableNames>>>>().expect("ClassCastException").clone()) })).setVariableByName(path.clone(), crate::java_into_object(value.clone())) {
            return;
        }
        if field.is_some() && !match (&value, &self.removed) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !Modifier::isFinal(jcall!(field).getModifiers()) && (!jcall!(jcall!(field).getType()).isPrimitive() || !((value).is_some() /* instanceof String */)) && (!crate::java::lang::Object::java_object_is_array(&(value)) || jcall!(jcall!(field).getType()).isAssignableFrom(std::any::type_name_of_val(&value))) {
            jcall!(field).set(owner.clone(), GDInstructionVariables::convert(jcall!(field).getType(), crate::java_into_object(value.clone())));
            if jcall!(self.dynamic).containsKey(owner.clone()) {
                jcall!(jcall!(self.dynamic).get(owner.clone())).remove(path.clone());
            }
        } else {
            self.putDynamic(crate::java_into_object(owner.clone()), path.clone(), crate::java_into_object(value.clone()));
        }
    }
    

    pub fn putDynamic(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
        if !jcall!(self.dynamic).containsKey(owner.clone()) {
            jcall!(self.dynamic).put(owner.clone(), HashMap::new());
        }
        jcall!(jcall!(self.dynamic).get(owner.clone())).put(path.clone(), value.clone());
    }
    

    // throws Exception
    pub fn appendAll(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut source: String, mut name: String) {
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), source.clone());
        let mut target: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), name.clone());
        if (array).is_some() /* instanceof  */ && (target).is_some() /* instanceof  */ {
            let mut rows: Vec<Vec<String>> = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() };
            let mut previous: Vec<Vec<String>> = { let java_object = (target).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() };
            let mut joined: Vec<Vec<String>> = vec![Vec::new(); ((previous.len() as i32) + (rows.len() as i32)) as usize];
            
                { let java_copy_source = previous[(0) as usize..(0 + (previous.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); joined[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            for index in (0..(rows.len() as i32)) {
                joined[((previous.len() as i32) + index) as usize] = Arrays::copyOf(rows[(index) as usize].clone(), (rows[(index) as usize].len() as i32).clone());
            }
            self.set(crate::java_into_object(owner.clone()), name.clone(), crate::java_into_object(joined.clone()));
            return;
        }
        let mut start: i32 = Array::getLength(target.clone());
        let mut size: i32 = Array::getLength(array.clone());
        let mut result: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::newInstance(jcall!(std::any::type_name_of_val(&target)).getComponentType(), start + size));
        
                { let java_copy_source = { let java_object = (target).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + start) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        for i in (0..size) {
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(crate::java_into_object(array.clone()), i.clone()));
            if (value).is_some() /* instanceof  */ {
                Array::set(crate::java_into_object(result.clone()), start + i, crate::java_into_object(Arrays::copyOf({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<String>>().cloned().expect("ClassCastException")).unwrap_or_default() }, (({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<String>>().cloned().expect("ClassCastException")).unwrap_or_default() }).len() as i32).clone())));
            } else {
                Array::set(crate::java_into_object(result.clone()), start + i, crate::java_into_object(value.clone()));
            }
        }
        self.set(crate::java_into_object(owner.clone()), name.clone(), crate::java_into_object(result.clone()));
    }
    

    // throws Exception
    pub fn reorder(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String, mut shuffle: bool) {
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), name.clone());
        for i in ((0) + 1..=Array::getLength(array.clone()) - 1).rev() {
            if shuffle {
                let mut pick: i32 = (((rand::random::<f64>() * (((i + 1)) as f64))) as i32);
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(crate::java_into_object(array.clone()), i.clone()));
                Array::set(crate::java_into_object(array.clone()), i.clone(), crate::java_into_object(Array::get(crate::java_into_object(array.clone()), pick.clone())));
                Array::set(crate::java_into_object(array.clone()), pick.clone(), crate::java_into_object(value.clone()));
            } else {
                let mut minimum: i32 = i.clone();
                for j in (0..i) {
                    if jcall!(Array::get(crate::java_into_object(array.clone()), j.clone())).toString().parse::<f64>().unwrap() < jcall!(Array::get(crate::java_into_object(array.clone()), minimum.clone())).toString().parse::<f64>().unwrap() {
                        minimum = j.clone();
                    }
                }
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(crate::java_into_object(array.clone()), i.clone()));
                Array::set(crate::java_into_object(array.clone()), i.clone(), crate::java_into_object(Array::get(crate::java_into_object(array.clone()), minimum.clone())));
                Array::set(crate::java_into_object(array.clone()), minimum.clone(), crate::java_into_object(value.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn pushString(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut value: String) {
        let mut current: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), path.clone());
        let mut size: i32 = (if current.is_some() && crate::java::lang::Object::java_object_is_array(&(current)) { Array::getLength(current.clone()) } else { 0 });
        let mut result: Vec<String> = vec![String::new(); (size + 1) as usize];
        for index in (0..size) {
            result[(index) as usize] = (Array::get(crate::java_into_object(current.clone()), index.clone())).to_string();
        }
        result[(size) as usize] = value.clone();
        self.set(crate::java_into_object(owner.clone()), path.clone(), crate::java_into_object(result.clone()));
    }
    

    // throws Exception
    pub fn removeChild(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut child: String) {
        if self.has(crate::java_into_object(owner.clone()), path.clone()) {
            { let java_arguments = (crate::java_into_object(self.get(crate::java_into_object(owner.clone()), path.clone())), child.clone(), crate::java_into_object(self.removed.clone()),); self.set(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
    }
    

    // throws Exception
    pub fn childKeys(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> Vec<String> {
        if !self.has(crate::java_into_object(owner.clone()), path.clone()) {
            return vec![String::new(); (0) as usize];
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), path.clone());
        if (value).is_some() /* instanceof Map */ {
            let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            {
                let java_iterable = (jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone()) })).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                jcall!(names).add(crate::java_into_object(crate::java::lang::Object::java_object_string(&(key))));
                }
            }
            return jcall!(names).toArray(vec![String::new(); (0) as usize]);
        }
        if crate::java::lang::Object::java_object_is_array(&(value)) || (value).is_some() /* instanceof ArrayList */ || (value).is_some() /* instanceof BasicArrayList */ {
            let mut indices: Vec<String> = vec![String::new(); (self.count(crate::java_into_object(owner.clone()), path.clone())) as usize];
            for index in (0..(indices.len() as i32)) {
                indices[(index) as usize] = (index.clone()).to_string();
            }
            return indices.clone();
        }
        if (value).is_some() /* instanceof String */ || (value).is_some() /* instanceof Boolean */ || crate::java::lang::Number::java_is_number(&(value)) {
            return vec![String::new(); (0) as usize];
        }
        let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        {
            let java_iterable = (jcall!(std::any::type_name_of_val(&value)).getFields()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !Modifier::isStatic(jcall!(field).getModifiers()) {
                jcall!(names).add(crate::java_into_object(jcall!(field).getName()));
            }
            }
        }
        return { let java_arguments = (crate::java_into_object(value.clone()), jcall!(names).toArray(vec![String::new(); (0) as usize]),); self.structureKeys(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn structureKeys(&mut self, mut structure: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut declared: Vec<String>) -> Vec<String> {
        let mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        for mut name in (declared).clone() {
            if self.has(crate::java_into_object(structure.clone()), name.clone()) {
                jcall!(names).add(crate::java_into_object(name.clone()));
            }
        }
        if jcall!(self.dynamic).containsKey(structure.clone()) {
            {
                let java_iterable = (jcall!(jcall!(self.dynamic).get(structure.clone())).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut name: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !jcall!(names).contains(crate::java_into_object(name.clone())) && self.has(crate::java_into_object(structure.clone()), name.clone()) {
                    jcall!(names).add(crate::java_into_object(name.clone()));
                }
                }
            }
        }
        return jcall!(names).toArray(vec![String::new(); (0) as usize]);
    }
    

    // throws Exception
    pub fn count(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String) -> i32 {
        if !self.has(crate::java_into_object(owner.clone()), name.clone()) {
            return 0;
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), name.clone());
        if crate::java::lang::Object::java_object_is_array(&(value)) {
            return Array::getLength(value.clone());
        }
        if (value).is_some() /* instanceof Map */ {
            return jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone()) })).size();
        }
        if (value).is_some() /* instanceof ArrayList */ {
            return jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).size();
        }
        if (value).is_some() /* instanceof BasicArrayList */ {
            return jcall!(((value).clone() /* as BasicArrayList */)).size();
        }
        if crate::java::lang::Number::java_is_number(&(value)) || (value).is_some() /* instanceof String */ || (value).is_some() /* instanceof Boolean */ {
            return 0;
        }
        let mut count: i32 = 0;
        {
            let java_iterable = (jcall!(std::any::type_name_of_val(&value)).getDeclaredFields()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if Modifier::isPublic(jcall!(field).getModifiers()) && !Modifier::isStatic(jcall!(field).getModifiers()) && { let java_arguments = (crate::java_into_object(value.clone()), jcall!(field).getName(),); self.has(java_arguments.0, java_arguments.1) } {
                count += 1;
            }
            }
        }
        return count.clone();
    }
    

    // throws Exception
    pub fn removeAt(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut index: i32) {
        if !self.has(crate::java_into_object(owner.clone()), path.clone()) {
            return;
        }
        let mut current: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), path.clone());
        if !crate::java::lang::Object::java_object_is_array(&(current)) && !((current).is_some() /* instanceof BasicArrayList */) && !((current).is_some() /* instanceof ArrayList */) {
            return;
        }
        let mut size: i32 = self.count(crate::java_into_object(owner.clone()), path.clone());
        let mut position: i32 = (if index < 0 { (0).max(size + index) } else { index.clone() });
        if position >= size {
            return;
        }
        if (current).is_some() /* instanceof ArrayList */ {
            jcall!(({ let java_object = (current).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).removeIndex(position);
            return;
        }
        self.resize(crate::java_into_object(owner.clone()), path.clone(), position.clone(), 0.0, false);
    }
    

    // throws Exception
    pub fn resize(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut name: String, mut index: i32, mut number: f64, mut push: bool) {
        if !self.has(crate::java_into_object(owner.clone()), name.clone()) {
            if push {
                self.set(crate::java_into_object(owner.clone()), name.clone(), crate::java_into_object(vec![number.clone()]));
            }
            return;
        }
        let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.get(crate::java_into_object(owner.clone()), name.clone());
        let mut size: i32 = self.count(crate::java_into_object(owner.clone()), name.clone());
        if !push && (index < 0 || index >= size) {
            return;
        }
        if (array).is_some() /* instanceof BasicArrayList */ {
            let mut list: Option<Rc<RefCell<BasicArrayList>>> = (array).clone() /* as BasicArrayList */;
            if push {
                jcall!(list).add(Some((number.clone()) as f64));
            } else {
                jcall!(list).remove(index.clone());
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
            Array::set(crate::java_into_object(result.clone()), size.clone(), crate::java_into_object(GDInstructionVariables::convert(r#type.clone(), crate::java_into_object(number.clone()))));
        } else {
            
                { let java_copy_source = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + index) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            
                { let java_copy_source = { let java_object = (array).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(index + 1) as usize..(index + 1 + size - index - 1) as usize].to_vec(); let java_copy_start = (index) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); result[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        }
        self.set(crate::java_into_object(owner.clone()), name.clone(), crate::java_into_object(result.clone()));
    }
    

    // throws Exception
    pub fn collect(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut anyType: String, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        let mut list: String = format!("{}{}", anyType, String::from("GDGameLayerList"));
        if self.has(crate::java_into_object(owner.clone()), list.clone()) {
            { let java_arguments = ((self.get(crate::java_into_object(owner.clone()), list.clone())).clone() /* as BasicArrayList */, layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
        } else if self.has(crate::java_into_object(owner.clone()), format!("{}{}", list, String::from("OfList"))) {
            { let java_arguments = ((self.get(crate::java_into_object(owner.clone()), format!("{}{}", list, String::from("OfList")))).clone() /* as BasicArrayList */, layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
        } else if (owner).is_some() /* instanceof GDSceneGlobals */ {
            let mut state: Option<Rc<RefCell<GDInstructionState>>> = ({ let java_field = jcall!(({ let java_object = (owner).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDSceneGlobals>>>>().expect("ClassCastException").clone() }) })).instructions.clone(); java_field }).clone();
            if jcall!(({ let java_field = jcall!(state).layerListMap.clone(); java_field })).containsKey(crate::java_into_object(anyType.clone())) {
                { let java_arguments = (jcall!(({ let java_field = jcall!(state).layerListMap.clone(); java_field })).get(crate::java_into_object(anyType.clone())), layers.clone(),); self.collectList(java_arguments.0, java_arguments.1) };
            }
        }
    }
    

    pub fn collectList(&mut self, mut list: Option<Rc<RefCell<BasicArrayList>>>, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        for index in (0..{ let java_bound = jcall!(list).size(); java_bound }) {
            let mut element: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(jcall!(list).get(index.clone()));
            if (element).is_some() /* instanceof GDGameLayer */ {
                jcall!(layers).add(crate::java_into_object({ let java_object = (element).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDGameLayer>>>>().expect("ClassCastException").clone() }) }));
            } else if (element).is_some() /* instanceof BasicArrayList */ {
                self.collectList((element).clone() /* as BasicArrayList */, layers.clone());
            }
        }
    }
}

