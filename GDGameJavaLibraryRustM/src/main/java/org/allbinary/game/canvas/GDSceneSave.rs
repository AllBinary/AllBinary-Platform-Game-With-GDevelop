// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDExtensionObjectList::GDExtensionObjectList;
use super::GDInstructionVariables::GDInstructionVariables;
use super::GDInstructionState::GDInstructionState;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGlobals::GDGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Local save slots for primitive scene variables and sprite placements. 
pub struct GDSceneSave {
    pub settings: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub saveFrame: i64,
    pub loadFrame: i64,
    pub lastSave: i64,
    pub lastLoad: i64,
    pub saved: bool,
    pub loaded: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDSceneSave
impl crate::java::lang::JavaCycles::JavaTrace for GDSceneSave {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.settings, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.settings);
    }
}

pub static GDSceneSave_DEFAULT: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("default"));

impl GDSceneSave {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            settings: None,
            saveFrame: 0_i64,
            loadFrame: 0_i64,
            lastSave: 0_i64,
            lastLoad: 0_i64,
            saved: false,
            loaded: false,
        };
        this.settings = HashMap::new();
        this.saveFrame = ((-1) as i64);
        this.loadFrame = ((-1) as i64);
        this.lastSave = ((-1) as i64);
        this.lastLoad = ((-1) as i64);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn clear(&mut self) {
        self.saveFrame = ((-1) as i64);
        self.loadFrame = ((-1) as i64);
        self.lastSave = ((-1) as i64);
        self.lastLoad = ((-1) as i64);
        jcall!(self.settings).clear();
    }
    

    pub fn configure(&mut self, mut name: String, mut standard: bool, mut profiles: String) {
        jcall!(self.settings).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(Profiles::new(standard.clone(), profiles.clone())));
    }
    

    pub fn completed(&mut self, mut save: bool, mut success: bool, mut frame: i64) -> bool {
        return (if save { self.saveFrame == frame && self.saved == success } else { self.loadFrame == frame && self.loaded == success });
    }
    

    pub fn elapsed(&mut self, mut save: bool, mut now: i64) -> f64 {
        let mut then: i64 = (if save { self.lastSave.clone() } else { self.lastLoad.clone() });
        return (if then < 0_i64 { ((-1) as f64) } else { (((now - then)) as f64) * 0.001 });
    }
    

    pub fn allowed(&mut self, mut variable: String, mut profile: String) -> bool {
        if jcall!(self.settings).containsKey(crate::java_into_object(variable.clone())) {
            return jcall!({ let receiver = jcall!(self.settings).get(crate::java_into_object(variable.clone())); receiver }).allows(profile.clone());
        }
        return profile.is_empty() || (GDSceneSave_DEFAULT.with(Clone::clone) == profile.clone());
    }
    

    // throws Exception
    pub fn variables(&mut self, mut vars: Option<Rc<RefCell<GDInstructionVariables>>>, mut scope: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut names: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut profile: String, mut data: Option<Rc<RefCell<JSONObject>>>, mut save: bool) {
        {
            let java_list = (names).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut name: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !self.allowed(name.clone(), profile.clone()) {
                continue;
            }
            if save {
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(vars).get(scope.clone(), name.clone());
                if crate::java::lang::Number::java_is_number(&(value)) || (value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) || (value).is_some() /* instanceof Boolean */ {
                    jcall!(data).put_String_Any(name.clone(), value.clone());
                }
            } else if jcall!(data).has(name.clone()) {
                { let java_receiver = vars.clone(); let java_arguments = (scope.clone(), name.clone(), { let java_argument = crate::java_into_object(jcall!(data).get(name.clone())); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            }
            }
        }
    }
    

    // throws Exception
    pub fn capture(mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>) -> Option<Rc<RefCell<JSONArray>>> {
        let mut records: Option<Rc<RefCell<JSONArray>>> = JSONArray::new();
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field }))) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut row: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
            { let java_receiver = row.clone(); let java_arguments = (String::from("x"), jcall!(anyType).X(),); jcall!(java_receiver).put_String_int(java_arguments.0, java_arguments.1); };
            { let java_receiver = row.clone(); let java_arguments = (String::from("y"), jcall!(anyType).Y(),); jcall!(java_receiver).put_String_int(java_arguments.0, java_arguments.1); };
            { let java_receiver = row.clone(); let java_arguments = (String::from("angle"), ((jcall!(anyType).Angle()) as i32),); jcall!(java_receiver).put_String_int(java_arguments.0, java_arguments.1); };
            jcall!(row).put_String_int(String::from("animation"), ({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }).clone());
            jcall!(row).put_String_int(String::from("z"), ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }).clone());
            jcall!(row).put_String_Any(String::from("layer"), crate::java_into_object(({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()));
            { let java_receiver = row.clone(); let java_arguments = (String::from("visible"), { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) },); jcall!(java_receiver).put_String_boolean(java_arguments.0, java_arguments.1); };
            jcall!(records).put_Any(crate::java::lang::JavaSelf::java_box_reference(row.clone()));
        }
        return records.clone();
    }
    

    // throws Exception
    pub fn restore(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut records: Option<Rc<RefCell<JSONArray>>>) {
        for i in ({ let java_bound = jcall!(records).length(); java_bound }..={ let java_bound = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field }))) }) - 1; java_bound }).rev() {
            jcall!(({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) })).setDestroyed(true);
        }
        for i in (0..{ let java_bound = jcall!(records).length(); java_bound }) {
            let mut row: Option<Rc<RefCell<JSONObject>>> = jcall!(records).getJSONObject(i.clone());
            let mut x: i32 = jcall!(row).getInt(String::from("x"));
            let mut y: i32 = jcall!(row).getInt(String::from("y"));
            let mut layerName: String = jcall!(row).getString(String::from("layer"));
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = (if i < { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field }))) } { { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }.map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) } else { (jcall!(factory).create(state.clone(), x.clone(), y.clone(), layerName.clone())).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) });
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            jcall!(anyType).as_GDObject_mut().gdLayerName = layerName.clone();
            jcall!(anyType).as_GDObject_mut().zOrder = jcall!(row).getInt(String::from("z"));
            { let java_arguments = (x.clone(), y.clone(), ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(layer).updateGDObject(0_i64.clone());
            if { let java_receiver = anyType.clone(); let java_arguments = ({ let java_argument = jcall!(row).getInt(String::from("animation")); java_argument },); let java_result = jcall!(java_receiver).setAnimationByIndex(java_arguments.0); java_result } {
                jcall!(layer).resetAnimation();
            }
            { let java_receiver = anyType.clone(); let java_arguments = (((jcall!(row).getInt(String::from("angle"))) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
            if jcall!(state).hasPhysics() {
                jcall!(jcall!(state).physics()).restorePlacement(layer.clone());
            }
            { let java_arguments = ({ let java_argument = jcall!(row).getBoolean(String::from("visible")); java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
        }
    }
    

    pub fn run(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut globals: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut definition: Option<Rc<RefCell<Definition>>>, mut slot: String, mut profile: String, mut save: bool, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) -> bool {
        let mut name: String = format!("{}{}", String::from("GDState_"), slot.replace(&('/').to_string(), &('_').to_string()).replace(&('\\').to_string(), &('_').to_string()));
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut data: Option<Rc<RefCell<JSONObject>>> = None;
            if save {
                data = JSONObject::new();
                jcall!(data).put_String_Any(String::from("globals"), crate::java::lang::JavaSelf::java_box_reference(JSONObject::new()));
                jcall!(data).put_String_Any(String::from("scene"), crate::java::lang::JavaSelf::java_box_reference(JSONObject::new()));
                jcall!(data).put_String_Any(String::from("sprites"), crate::java::lang::JavaSelf::java_box_reference(JSONObject::new()));
            } else {
                data = { let java_value = (jcall!({ let receiver = jcall!(jcall!(state).load(name.clone(), client.clone(), false)).getJSONObject(String::from("snapshot")); receiver }).getJSONObject(String::from("value"))).clone(); java_value };
            }
            { let java_arguments = (({ let java_field = jcall!(state).variables.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(globals.clone()), ({ let java_field = jcall!(definition).globals.clone(); java_field }).clone(), profile.clone(), { let java_argument = jcall!(data).getJSONObject(String::from("globals")); java_argument }, save.clone(),); self.variables(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            { let java_arguments = (({ let java_field = jcall!(state).variables.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(scene.clone()), ({ let java_field = jcall!(definition).locals.clone(); java_field }).clone(), profile.clone(), { let java_argument = jcall!(data).getJSONObject(String::from("scene")); java_argument }, save.clone(),); self.variables(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            let mut sprites: Option<Rc<RefCell<JSONObject>>> = jcall!(data).getJSONObject(String::from("sprites"));
            {
                let java_iterable = (jcall!(({ let java_field = jcall!(definition).types.clone(); java_field })).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut r#type: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !jcall!({ let receiver = jcall!(({ let java_field = jcall!(definition).profiles.clone(); java_field })).get(crate::java_into_object(r#type.clone())); receiver }).allows(profile.clone()) {
                    continue;
                }
                let mut factory: Option<Rc<RefCell<GDExtensionObjectList>>> = { let java_object = (jcall!(({ let java_field = jcall!(definition).types.clone(); java_field })).get(crate::java_into_object(r#type.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<GDExtensionObjectList>>>>().cloned().expect("ClassCastException")) };
                if save {
                    { let java_receiver = sprites.clone(); let java_arguments = (r#type.clone(), crate::java::lang::JavaSelf::java_box_reference(GDSceneSave::capture(factory.clone())),); jcall!(java_receiver).put_String_Any(java_arguments.0, java_arguments.1); };
                } else if jcall!(sprites).has(r#type.clone()) {
                    GDSceneSave::restore(state.clone(), factory.clone(), { let java_argument = jcall!(sprites).getJSONArray(r#type.clone()); java_argument });
                }
                }
            }
            if save {
                jcall!(state).storeValue(name.clone(), JSONObject::new(), String::from("snapshot"), crate::java::lang::JavaSelf::java_box_reference(data.clone()), client.clone());
                self.lastSave = { let java_value = (jcall!(state).sceneTime()).clone(); java_value };
                self.saved = true;
            } else {
                self.lastLoad = { let java_value = (jcall!(state).sceneTime()).clone(); java_value };
                self.loaded = true;
            }
        })) {
            Ok(_) => {}
            Err(failure) => {
            let failure: String = crate::java::lang::Exception::java_panic_message(&failure);

            if save {
                self.saved = false;
            } else {
                self.loaded = false;
            }
            }
        }
        if save {
            self.saveFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        } else {
            self.loadFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        }
        return (if save { self.saved.clone() } else { self.loaded.clone() });
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            settings: None,
            saveFrame: 0_i64,
            loadFrame: 0_i64,
            lastSave: 0_i64,
            lastLoad: 0_i64,
            saved: false,
            loaded: false,
        }
    }
}

pub struct Profiles {
    pub standard: bool,
    pub names: Vec<String>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Profiles
impl crate::java::lang::JavaCycles::JavaTrace for Profiles {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Profiles {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut standard: bool, mut names: String) -> Self {
            let mut this = Self {
            standard: false,
            names: Vec::new(),
            };
            this.standard = standard.clone();
            this.names = { let java_value = (names.split(&String::from(",")).map(String::from).collect::<Vec<String>>()).clone(); java_value };
            this
        }

        pub fn new(mut standard: bool, mut names: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(standard, names))))
        }
        

        pub fn allows(&mut self, mut profile: String) -> bool {
            for mut candidate in (profile.split(&String::from(",")).map(String::from).collect::<Vec<String>>()).clone() {
                let mut value: String = candidate.trim().to_string();
                if (value.is_empty() || (GDSceneSave_DEFAULT.with(Clone::clone) == value.clone())) && self.standard {
                    return true;
                }
                if value.is_empty() {
                    continue;
                }
                for mut name in (self.names).clone() {
                    if (value == name.trim().to_string()) {
                        return true;
                    }
                }
            }
            return false;
        }
}

pub struct Definition {
    pub profiles: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub types: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub globals: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub locals: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Definition
impl crate::java::lang::JavaCycles::JavaTrace for Definition {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.profiles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.types, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.globals, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.locals, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.profiles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.types);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.globals);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.locals);
    }
}


impl Definition {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            profiles: None,
            types: None,
            globals: None,
            locals: None,
        };
        this.profiles = HashMap::new();
        this.types = HashMap::new();
        this.globals = ArrayList::new();
        this.locals = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn variable(&mut self, mut name: String, mut global: bool) {
            if global {
                jcall!(self.globals).add(crate::java_into_object(name.clone()));
            } else {
                jcall!(self.locals).add(crate::java_into_object(name.clone()));
            }
        }
        

        pub fn anyType(&mut self, mut name: String, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut standard: bool, mut profiles: String) {
            jcall!(self.profiles).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(Profiles::new(standard.clone(), profiles.clone())));
            jcall!(self.types).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(factory.clone()));
        }
}

