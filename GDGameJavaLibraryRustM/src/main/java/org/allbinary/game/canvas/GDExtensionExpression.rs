// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::lang::reflect::Array::Array;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Arrays::Arrays;
use crate::java::util::HashMap::HashMap;
use crate::java::util::Map::Map;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRichText::GDRichText;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDGlobals::GDGlobals;
use crate::org::allbinary::game::canvas::GDPhysicsWorld::Entry;
use super::GDInstruction::GDInstruction;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDExtensionObjectList::GDExtensionObjectList;
use super::GDInstructionVariables::GDInstructionVariables;
use super::GDInstructionOperands::GDInstructionOperands;
use super::GDShadowClones::GDShadowClones;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
pub struct GDExtensionExpression {
    pub base: GDNode,
    pub game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>,
    pub registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub names: Vec<String>,
    pub result: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDExtensionExpression
impl crate::java::lang::JavaCycles::JavaTrace for GDExtensionExpression {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.game, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.registry, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.result, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.game);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.registry);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.result);
    }
}


impl GDExtensionExpression {
    

    pub fn new_struct(mut id: i32, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut names: Vec<String>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(id, game, registry, names);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut id: i32, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut names: Vec<String>) {
        let this: &mut Self = self;
    this.base.init_struct(id.clone());
        this.result = 0;
        // super(...) is in the struct literal above
        this.game = game.clone();
        this.names = names.clone();
        this.registry = registry.clone();
    }

    pub fn new(mut id: i32, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut names: Vec<String>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(id, game, registry, names);
        this
    }
    

    pub fn processExtensionParams(&mut self, mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut ints: Vec<i32>, mut longs: Vec<i64>, mut floats: Vec<f32>) -> bool {
        let mut frame: Option<Rc<RefCell<Frame>>> = Frame::new({ let java_argument = GDSceneGlobals::current(); java_argument }, self.game.clone(), crate::java_into_object(self.registry.clone()));
        if !objects.is_empty() && (objects.len() as i32) > 0 && (objects[(0) as usize]).is_some() /* instanceof HashMap */ {
            {
                let java_iterable = (jcall!(({ let java_object = (objects[(0) as usize]).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).entrySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut entry: Option<Rc<RefCell<crate::java::util::Map::Entry>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if (jcall!(entry).getValue()).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
                    { let java_receiver = frame.clone(); let java_arguments = ({ let java_argument = ({ let java_argument = jcall!(entry).getKey(); java_argument }).to_string(); java_argument }, { let java_argument = crate::java_into_object(jcall!(entry).getValue()); java_argument },); jcall!(java_receiver).bind(java_arguments.0, java_arguments.1); };
                }
                }
            }
        }
        for i in (1..(self.names.len() as i32)) {
            if !objects.is_empty() && i < (objects.len() as i32) && !crate::java::lang::JavaSelf::java_is_null(&(objects[(i) as usize])) {
                jcall!(frame).bind(self.names[(i) as usize].clone(), crate::java_into_object(objects[(i) as usize].clone()));
            } else if !ints.is_empty() && i < (ints.len() as i32) {
                jcall!(frame).bind(self.names[(i) as usize].clone(), crate::java_into_object(ints[(i) as usize].clone()));
            }
        }
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            if !objects.is_empty() && (objects.len() as i32) > 0 && (objects[(0) as usize]).is_some() /* instanceof  */ {
                {
                    let java_iterable = ({ let java_object = (objects[(0) as usize]).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() }).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut entry: Vec<String> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    jcall!(frame).defaultValue(entry[(0) as usize].clone(), entry[(1) as usize].clone(), entry[(2) as usize].clone());
                    }
                }
            }
            self.evaluate(frame.clone());
            self.result = crate::java_into_object({ let java_value = ((if ({ let java_field = jcall!(frame).hasReturn.clone(); java_field }) { ({ let java_field = jcall!(frame).returned.clone(); java_field }).clone() } else { crate::java_into_object(Some((({ let java_field = jcall!(frame).result.clone(); java_field }).clone()) as f64)) })).clone(); java_value });
            return Some(true);
        })) {
            Ok(java_return) => java_return,
            Err(problem) => {
            let problem: String = crate::java::lang::Exception::java_panic_message(&problem);

            panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (problem.clone())));
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
    }
    

    // throws Exception
    pub fn applyTo(&mut self, mut caller: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut defaults: Vec<Vec<String>>) {
        let mut args: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![None; ((self.names.len() as i32)) as usize];
        args[(0) as usize] = crate::java_into_object(defaults.clone());
        args[(1) as usize] = crate::java::lang::JavaSelf::java_box_reference(layer.clone());
        args[(2) as usize] = crate::java_into_object(jcall!(caller).p(1));
        for i in (3..(args.len() as i32)) {
            let mut argument: String = jcall!(caller).p(i - 1);
            if self.numericParameter(i.clone()) {
                args[(i) as usize] = crate::java_into_object(Some((jcall!(caller).n(i - 1)) as f64));
            } else {
                args[(i) as usize] = crate::java_into_object(argument.clone());
            }
        }
        self.processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
    }
    

    // throws Exception
    pub fn processBehavior(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut params: Vec<String>, mut types: Vec<String>, mut index: i32, mut picks: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut factories: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>>) -> bool {
        let mut frame: Option<Rc<RefCell<Frame>>> = Frame::new(scene.clone(), self.game.clone(), crate::java_into_object(self.registry.clone()));
        let mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(frame).context = picks.clone();
        jcall!(frame).collect(params[(0) as usize].clone(), layers.clone());
        for i in (0..{ let java_bound = jcall!(layers).size(); java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(layers).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if index >= 0 && i != index {
                continue;
            }
            if ({ let java_value = (picks.len() as i32) > 0 && !GDExtensionExpression::contains(picks.clone(), layer.clone()); java_value }) && GDExtensionExpression::hasSelection(picks.clone(), layers.clone()) {
                continue;
            }
            let mut args: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![None; ((self.names.len() as i32)) as usize];
            args[(1) as usize] = crate::java::lang::JavaSelf::java_box_reference(layer.clone());
            {
                let mut p: i32 = 1;
                while p < (types.len() as i32) && p < (params.len() as i32) {
                if ((String::from("objectListOrEmptyIfJustDeclared") == types[(p) as usize].clone()) || (String::from("objectList") == types[(p) as usize].clone())) && (factories.len() as i32) > 0 {
                    args[(p + 1) as usize] = crate::java_into_object({ let java_value = (factories[(0) as usize]).clone(); java_value }.clone());
                } else if (String::from("expression") == types[(p) as usize].clone()) {
                    args[(p + 1) as usize] = crate::java_into_object(Some((jcall!(frame).number(params[(p) as usize].clone())) as f64));
                } else {
                    args[(p + 1) as usize] = crate::java_into_object(jcall!(frame).text(params[(p) as usize].clone()));
                }
                p += 1;
                }
            }
            if (args.len() as i32) == (types.len() as i32) + 2 && (String::from("Value") == self.names[((self.names.len() as i32) - 1) as usize].clone()) && (params.len() as i32) > (types.len() as i32) {
                let mut valueIndex: i32 = (if (String::from("=") == params[((types.len() as i32) - 1) as usize].clone()) { (types.len() as i32).clone() } else { (types.len() as i32) + 1 });
                if valueIndex < (params.len() as i32) {
                    { let java_index = ((args.len() as i32) - 1) as usize; args[java_index] = crate::java_into_object(jcall!(frame).number(params[(valueIndex) as usize].clone())); };
                }
            }
            self.processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
        }
        return true;
    }
    

    pub fn contains(mut picks: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        for mut picked in (picks).clone() {
            if match (&picked, &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return true;
            }
        }
        return false;
    }
    

    pub fn hasSelection(mut picks: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> bool {
        for mut picked in (picks).clone() {
            if jcall!(layers).contains(crate::java::lang::JavaSelf::java_box_reference(picked.clone())) {
                return true;
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn initializeBehavior(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behavior: String, mut defaults: Vec<Vec<String>>) {
        let mut variables: Option<Rc<RefCell<GDInstructionVariables>>> = ({ let java_field = jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).variables.clone(); java_field }).clone();
        let mut initialized: String = format!("{}{}", format!("{}{}", String::from("__behavior."), behavior), String::from(".__initialized"));
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if jcall!(variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), initialized.clone()) {
                continue;
            }
            let mut parameters: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(defaults.clone()), crate::java_into_object(layer.clone()), crate::java_into_object(behavior.clone())];
            self.processExtensionParams(parameters.clone(), vec![0; (3) as usize], vec![0_i64; (3) as usize], vec![0.0_f32; (3) as usize]);
            jcall!(variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), initialized.clone(), crate::java_into_object(true));
        }
    }
    

    pub fn stepBehavior(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behavior: String, mut defaults: Vec<Vec<String>>) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if !jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).enabled(layer.clone(), behavior.clone()) {
                continue;
            }
            let mut parameters: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(defaults.clone()), crate::java_into_object(layer.clone()), crate::java_into_object(behavior.clone())];
            self.processExtensionParams(parameters.clone(), vec![0; (3) as usize], vec![0_i64; (3) as usize], vec![0.0_f32; (3) as usize]);
        }
    }
    

    pub fn operatorGetter(&mut self) -> String {
        return String::from("");
    }
    

    pub fn numericParameter(&mut self, mut position: i32) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn evaluate(&mut self, mut frame: Option<Rc<RefCell<Frame>>>) {
        panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (String::from("Missing expression body"))));
    }
    

    pub fn getReturnValue(&mut self) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        return self.result.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDExtensionExpression GDNode ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDExtensionExpression GDNode ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDNode::default_struct(),
            game: None,
            registry: None,
            names: Vec::new(),
            result: None,
        }
    }
}
impl std::ops::Deref for GDExtensionExpression {
    type Target = GDNode;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDExtensionExpression {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layout::GDNode::GDNodeDyn for GDExtensionExpression {
    fn as_GDNode(&self) -> &crate::org::allbinary::game::layout::GDNode::GDNode { &self.base }
    fn as_GDNode_mut(&mut self) -> &mut crate::org::allbinary::game::layout::GDNode::GDNode { &mut self.base }
    fn processExtensionParams(&mut self, mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut ints: Vec<i32>, mut longs: Vec<i64>, mut floats: Vec<f32>) -> bool { Self::processExtensionParams(self, objects, ints, longs, floats) }
    fn getReturnValue(&mut self) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> { Self::getReturnValue(self) }
}


pub struct Frame {
    pub base: GDInstructionOperands,
    pub groups: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub factories: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub iterationCount: i32,
    pub result: f64,
    pub returned: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub hasReturn: bool,
    pub receiverDeleted: bool,
    pub registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
    pub extension: String,
    pub behaviorType: String,
    pub opacity: i32,
    pub outlineOpacity: i32,
    pub outlineWidth: i32,
    pub fillColor: String,
    pub outlineColor: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Frame
impl crate::java::lang::JavaCycles::JavaTrace for Frame {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.groups, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.factories, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.returned, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.registry, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.groups);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.factories);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.returned);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.registry);
    }
}


impl Frame {
        

        pub fn canContinue(&mut self) -> bool {
            if ({ self.iterationCount += 1; self.iterationCount }) > 1000000 {
                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (String::from("Extension loop did not finish"))));
            }
            return true;
        }
        

        // throws Exception
        pub fn repetitions(&mut self, mut expression: String) -> i32 {
            return ((0) as i32).max((((self.number(expression.clone())) as i32)) as i32);
        }
        

        // throws Exception
        pub fn indexedPath(&mut self, mut path: String) -> String {
            let mut start: i32 = path.find('[').map(|index| index as i32).unwrap_or(-1);
            if start < 0 {
                return path.clone();
            }
            let mut result: String = String::new();
            while start >= 0 {
                let mut end: i32 = { let java_from = (start + 1).max(0) as usize; path.get(java_from..).and_then(|java_rest| java_rest.find(']')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
                if end < 0 {
                    panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (path.clone())));
                }
                let mut key: String = path[(start + 1) as usize..(end) as usize].to_string();
                if key.contains(&String::from("GetArgumentAsString(")) {
                    { let java_builder = &mut result; java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", self.text(key.clone()))); };
                } else if (jcall!(self.arguments).get(crate::java_into_object(key.clone()))).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
                    { let java_builder = &mut result; java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", jcall!(self.arguments).get(crate::java_into_object(key.clone())))); };
                } else {
                    { let java_builder = &mut result; java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", ((self.number(key.clone())) as i32))); };
                }
                start = { let java_value = ({ let java_from = (end + 1).max(0) as usize; path.get(java_from..).and_then(|java_rest| java_rest.find('[')).map(|index| (index + java_from) as i32).unwrap_or(-1) }).clone(); java_value };
                { let java_start = (end + 1) as usize; let java_end = java_start + (((if start < 0 { (path.chars().count() as i32) } else { start.clone() })) as usize); result.extend(path[java_start..java_end].iter()); };
            }
            return (result).clone();
        }
        

        pub fn new_struct(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Self {
            let mut this = Self {
            base: GDInstructionOperands::new_struct(scene.clone(), game.clone()),
            groups: None,
            factories: None,
            iterationCount: 0,
            result: 0.0,
            returned: None,
            hasReturn: false,
            receiverDeleted: false,
            registry: None,
            extension: String::new(),
            behaviorType: String::new(),
            opacity: 0,
            outlineOpacity: 0,
            outlineWidth: 0,
            fillColor: String::new(),
            outlineColor: String::new(),
            };
        this.groups = HashMap::new();
        this.factories = HashMap::new();
        this.returned = 0;
        this.extension = String::from("");
        this.behaviorType = String::from("");
        this.opacity = 255;
        this.outlineOpacity = 255;
        this.fillColor = String::from("255;255;255");
        this.outlineColor = String::from("0;0;0");
            // super(...) is in the struct literal above
            this.registry = registry.clone();
            this
        }

        pub fn new(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(scene, game, registry)))))
        }
        

        pub fn bind(&mut self, mut name: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
            let mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::allbinary::game::canvas::GDExtensionObjectList::GDExtensionObjectList>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDExtensionObjectList::GDExtensionObjectList>>>>().is_some_and(Option::is_some)) {
                let mut factory: Option<Rc<RefCell<GDExtensionObjectList>>> = { let java_object = (value).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDExtensionObjectList>>>>().expect("ClassCastException").clone() }) };
                jcall!(self.factories).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(factory.clone()));
                { let java_arguments = (name.clone(), crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(factory).instances.clone(); java_field }).clone()),); self.bind(java_arguments.0, java_arguments.1) };
                return;
            }
            if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().is_some_and(Option::is_some)) {
                let mut group: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = { let erased = (value).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) };
                for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(group)) }; java_bound }) {
                    { let java_receiver = layers.clone(); let java_arguments = (crate::java_into_object({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(group), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }),); jcall!(java_receiver).add(java_arguments.0); };
                }
            } else if (value).is_some() /* instanceof  */ {
                {
                    let java_iterable = ({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>>().cloned().expect("ClassCastException")).unwrap_or_default() }).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    if !crate::java::lang::JavaSelf::java_is_null(&(layer)) {
                        jcall!(layers).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
                    }
                    }
                }
            } else if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
                jcall!(layers).add(crate::java_into_object({ let erased = (value).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }));
            } else {
                jcall!(self.arguments).put(crate::java_into_object(name.clone()), value.clone());
                return;
            }
            jcall!(self.groups).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(layers.clone()));
            if !jcall!(layers).isEmpty() {
                { let java_arguments = (name.clone(), { let java_argument = jcall!(layers).get(0); java_argument },); self.select(java_arguments.0, java_arguments.1) };
            }
        }
        

        pub fn layers(&mut self, mut name: String) -> Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> {
            if !jcall!(self.groups).containsKey(crate::java_into_object(name.clone())) {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("No object argument "), name))));
            }
            return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>(jcall!(self.groups).get(crate::java_into_object(name.clone())));
        }
        

        pub fn snapshot(&mut self, mut name: String) -> Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> {
            return ArrayList::new1({ let java_argument = self.layers(name.clone()); java_argument });
        }
        

        pub fn select(&mut self, mut name: String, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
            jcall!(self.arguments).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
        }
        

        // throws Exception
        pub fn collect(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
            if jcall!(self.groups).containsKey(crate::java_into_object(name.clone())) {
                jcall!(list).clear();
                if (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
                    { let java_receiver = list.clone(); let java_arguments = (crate::java_into_object({ let erased = (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }),); jcall!(java_receiver).add(java_arguments.0); };
                }
            } else {
                { let java_arguments = (name.clone(), list.clone(),); self.base.collect(java_arguments.0, java_arguments.1) };
            }
        }
        

        // throws Exception
        pub fn countInstances(&mut self, mut name: String, mut picked: bool) -> i32 {
            if jcall!(self.groups).containsKey(crate::java_into_object(name.clone())) {
                return jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>(jcall!(self.groups).get(crate::java_into_object(name.clone())))).size();
            }
            return { let java_arguments = (name.clone(), picked.clone(),); self.base.countInstances(java_arguments.0, java_arguments.1) };
        }
        

        // throws Exception
        pub fn childKeys(&mut self, mut source: String) -> Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> {
            let mut keys: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            let mut container: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), source.clone());
            if (container).is_some() /* instanceof Map */ {
                {
                    let java_iterable = (jcall!(({ let java_object = (container).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).keySet()).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    { let java_receiver = keys.clone(); let java_arguments = (crate::java_into_object(crate::java::lang::Object::java_object_string(&(key))),); jcall!(java_receiver).add(java_arguments.0); };
                    }
                }
            } else if crate::java::lang::Object::java_object_is_array(&(container)) {
                for i in (0..Array::getLength(container.clone())) {
                    { let java_receiver = keys.clone(); let java_arguments = (crate::java_into_object((i.clone()).to_string()),); jcall!(java_receiver).add(java_arguments.0); };
                }
            }
            return keys.clone();
        }
        

        // throws Exception
        pub fn bindChild(&mut self, mut source: String, mut key: String, mut keyName: String, mut valueName: String) {
            let mut container: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), source.clone());
            let mut child: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if (container).is_some() /* instanceof Map */ { jcall!(({ let java_object = (container).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).get(crate::java_into_object(key.clone())) } else { crate::java_into_object(Array::get(container.clone(), key.clone().parse::<i32>().unwrap())) }));
            if !keyName.is_empty() {
                jcall!(self.arguments).put(crate::java_into_object(keyName.clone()), crate::java_into_object(key.clone()));
            }
            if !valueName.is_empty() {
                jcall!(self.arguments).put(crate::java_into_object(valueName.clone()), child.clone());
            }
        }
        

        // throws Exception
        pub fn animateClones(&mut self) {
            let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(String::from("Object"));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                return;
            }
            let mut shadows: Option<Rc<RefCell<GDShadowClones>>> = { let java_object = (jcall!(({ let java_field = jcall!(self.state).shadows.clone(); java_field })).get(crate::java::lang::JavaSelf::java_box_reference(source.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<GDShadowClones>>>>().cloned().expect("ClassCastException")) };
            if crate::java::lang::JavaSelf::java_is_null(&(shadows)) {
                shadows = GDShadowClones::new(source.clone());
                jcall!(({ let java_field = jcall!(self.state).shadows.clone(); java_field })).put(crate::java::lang::JavaSelf::java_box_reference(source.clone()), crate::java::lang::JavaSelf::java_box_reference(shadows.clone()));
            }
            { let java_receiver = shadows.clone(); let java_arguments = (self.state.clone(), { let java_argument = jcall!(self.factories).get(crate::java_into_object(String::from("Clone"))); java_argument }, { let java_argument = ((self.number(String::from("ClonesCount"))) as i32); java_argument }, { let java_argument = ((self.number(String::from("FramesGap"))) as i32); java_argument }, { let java_argument = self.number(String::from("OpacityStart")); java_argument }, { let java_argument = self.number(String::from("OpacityEnd")); java_argument }, { let java_argument = self.number(String::from("ScaleEnd")); java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchScaleX")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchScaleY")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchAngle")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchAnimation")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchAnimationFrame")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchHorizontalFlip")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(String::from("MatchVerticalFlip")),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_argument },); jcall!(java_receiver).animate(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8, java_arguments.9, java_arguments.10, java_arguments.11, java_arguments.12, java_arguments.13); };
        }
        

        // throws Exception
        pub fn snapPointyGrid(&mut self) {
            let mut width: f64 = self.number(String::from("CellWidth"));
            let mut height: f64 = self.number(String::from("CellHeight"));
            if width <= 0.0 || height <= 0.0 {
                return;
            }
            let mut offsetX: f64 = self.number(String::from("OffsetX"));
            let mut offsetY: f64 = self.number(String::from("OffsetY"));
            {
                let java_iterable = (self.layers(String::from("Object"))).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                let mut z: f64 = (((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64) - offsetY) * 4.0 / (3.0 * height);
                let mut x: f64 = (((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64) - offsetX) / width - 0.5 * z;
                let mut y: f64 = -x - z;
                let mut column: f64 = ((x + 0.5) as f64).floor();
                let mut row: f64 = ((z + 0.5) as f64).floor();
                let mut diagonal: f64 = ((y + 0.5) as f64).floor();
                let mut dx: f64 = (column - x).abs();
                let mut dy: f64 = (diagonal - y).abs();
                let mut dz: f64 = (row - z).abs();
                if dx > dy && dx > dz {
                    column = -diagonal - row;
                } else if dy <= dz {
                    row = -column - diagonal;
                }
                let mut px: i32 = (((((column + row * 0.5) * width + offsetX) as f64).round() as i64) as i32);
                let mut py: i32 = ((((row * 0.75 * height + offsetY) as f64).round() as i64) as i32);
                { let java_arguments = (px.clone(), py.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(layer).updateGDObject(0_i64.clone());
                }
            }
        }
        

        pub fn setNoiseFrequency(&mut self) {
            let mut name: String = format!("{}{}", format!("{}{}", self.extension, String::from("/")), crate::java::lang::Object::java_object_string(&jcall!(self.arguments).get(crate::java_into_object(String::from("Name")))));
            { let java_receiver = ({ let java_field = jcall!(self.state).noiseFrequencies.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(name.clone()), crate::java_into_object(crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(String::from("Frequency"))); java_argument })).parse::<f64>().unwrap()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        

        pub fn readNoiseFrequency(&mut self) {
            let mut name: String = format!("{}{}", format!("{}{}", self.extension, String::from("/")), crate::java::lang::Object::java_object_string(&jcall!(self.arguments).get(crate::java_into_object(String::from("Name")))));
            self.result = { let java_value = (jcall!(({ let java_field = jcall!(self.state).noiseFrequencies.clone(); java_field })).getOrDefault(name.clone(), 0.0)).clone(); java_value };
        }
        

        // throws Exception
        pub fn assign(&mut self, mut path: String, mut op: String, mut source: String) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.indexedPath(path.clone()), op.clone(), source.clone(),); self.assign4(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }
        

        // throws Exception
        // Java overloaded method: Rust needs a different name
        pub fn assign4(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String, mut op: String, mut source: String) {
            let mut right: f64 = self.number(source.clone());
            if (String::from("=") == op.clone()) {
                jcall!(self.variables).set(owner.clone(), path.clone(), crate::java_into_object(right.clone()));
                return;
            }
            let mut left: f64 = (if jcall!(self.variables).has(owner.clone(), path.clone()) { crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(owner.clone(), path.clone())).clone() /* as Number */))) } else { ((0) as f64) });
            match op {
                switch_value if switch_value == String::from("+") => {
                    jcall!(self.variables).set(owner.clone(), path.clone(), crate::java_into_object(left + right));
                    
                }
                switch_value if switch_value == String::from("-") => {
                    jcall!(self.variables).set(owner.clone(), path.clone(), crate::java_into_object(left - right));
                    
                }
                switch_value if switch_value == String::from("*") => {
                    jcall!(self.variables).set(owner.clone(), path.clone(), crate::java_into_object(left * right));
                    
                }
                switch_value if switch_value == String::from("/") => {
                    jcall!(self.variables).set(owner.clone(), path.clone(), crate::java_into_object(left / right));
                    
                }
                _ => {
                    panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Assignment "), op))));
                }
            }
        }
        

        // throws Exception
        pub fn firstStep(&mut self, mut event: String) -> bool {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(String::from("Object"));
            let mut key: String = { let java_arguments = (crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(String::from("Behavior"))); java_argument })), format!("{}{}", String::from("firstStep"), event),); self.propertyPath(java_arguments.0, java_arguments.1) };
            if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), key.clone()) {
                return false;
            }
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), key.clone(), crate::java_into_object(true));
            return true;
        }
        

        // throws Exception
        pub fn timerSeconds(&mut self, mut params: Vec<String>) -> f64 {
            return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(params[(0) as usize].clone()); java_argument }, self.text(params[(1) as usize].clone()),); let java_result = jcall!(java_receiver).objectSeconds(java_arguments.0, java_arguments.1); java_result };
        }
        

        // throws Exception
        pub fn dispatch(&mut self, mut r#type: String, mut parameters: Vec<String>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
            let mut function: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = { let java_receiver = self.game.clone(); let java_arguments = (format!("{}{}", r#type.replace(&(String::from("::")).to_string(), &(String::from("__")).to_string()), String::from("GDNode")), crate::java_into_object(self.registry.clone()),); let java_result = jcall!(java_receiver).extensionNode(java_arguments.0, java_arguments.1); java_result };
            let mut callerSlot: bool = ({ let java_value = crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::canvas::GDExtensionExpression::GDExtensionExpression, _>(&(function)).is_some() && (r#type.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1) == r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1)) && (parameters.len() as i32) > (({ let java_field = jcall!(((function).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDExtensionExpression>() }, "ClassCastException: not a GDExtensionExpression"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDExtensionExpression>) } }))).names.clone(); java_field }).len() as i32); java_value }) && (jcall!(self.arguments).get(crate::java_into_object(parameters[(0) as usize].clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some));
            let mut start: i32 = (if (parameters.len() as i32) > 0 && (jcall!(parameters[(0) as usize]).isEmpty() || callerSlot) { 1 } else { 0 });
            let mut args: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![None; ((parameters.len() as i32) + 1) as usize];
            for i in (start..(parameters.len() as i32)) {
                let mut token: String = parameters[(i) as usize].clone();
                let mut dot: i32 = token.find('.').map(|index| index as i32).unwrap_or(-1);
                if jcall!(self.factories).containsKey(crate::java_into_object(token.clone())) {
                    args[(i - start + 1) as usize] = jcall!(self.factories).get(crate::java_into_object(token.clone()));
                } else if dot > 0 && ({ let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(token[(0) as usize..(dot) as usize].to_string()),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).is_some() /* instanceof Map */ {
                    args[(i - start + 1) as usize] = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(token[(0) as usize..(dot) as usize].to_string()),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }); java_argument }, token[(dot + 1) as usize..].to_string(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                } else if jcall!(self.arguments).containsKey(crate::java_into_object(token.clone())) {
                    args[(i - start + 1) as usize] = jcall!(self.arguments).get(crate::java_into_object(token.clone()));
                } else if ({ let java_value = crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::canvas::GDExtensionExpression::GDExtensionExpression, _>(&(function)).is_some() && jcall!(((function).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDExtensionExpression>() }, "ClassCastException: not a GDExtensionExpression"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDExtensionExpression>) } }))).numericParameter(i - start + 1); java_value }) && !token.is_empty() {
                    args[(i - start + 1) as usize] = crate::java_into_object(self.number(token.clone()));
                } else if token.contains(&String::from("::")) {
                    args[(i - start + 1) as usize] = { let java_arguments = (token.replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string()),); self.property(java_arguments.0) };
                } else {
                    args[(i - start + 1) as usize] = crate::java_into_object(self.text(token.clone()));
                }
            }
            if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::canvas::GDExtensionExpression::GDExtensionExpression, _>(&(function)).is_some() {
                let mut action: Option<Rc<RefCell<GDExtensionExpression>>> = (function).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDExtensionExpression>() }, "ClassCastException: not a GDExtensionExpression"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDExtensionExpression>) } });
                let mut getterName: String = jcall!(action).operatorGetter();
                if !getterName.is_empty() && (args.len() as i32) > 2 && (parameters.len() as i32) >= start + 2 {
                    let mut operator: String = parameters[(start) as usize].clone();
                    let mut operand: f64 = self.number(parameters[(start + 1) as usize].clone());
                    let mut target: i32 = (({ let java_field = jcall!(action).names.clone(); java_field }).len() as i32) - 1;
                    
                { let java_copy_source = args[(3) as usize..(3 + target - 1) as usize].to_vec(); let java_copy_start = (1) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); args[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
                    let mut value: f64 = operand.clone();
                    if !(String::from("=") == operator.clone()) {
                        let mut getter: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = jcall!(self.game).extensionNode(getterName.clone(), crate::java_into_object(self.registry.clone()));
                        jcall!(getter).processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
                        let mut previous: f64 = crate::java::lang::Number::java_number_double(&(((jcall!(getter).getReturnValue()).clone() /* as Number */)));
                        match operator {
                            switch_value if switch_value == String::from("+") => {
                                value = previous + operand;
                                
                            }
                            switch_value if switch_value == String::from("-") => {
                                value = previous - operand;
                                
                            }
                            switch_value if switch_value == String::from("*") => {
                                value = previous * operand;
                                
                            }
                            switch_value if switch_value == String::from("/") => {
                                value = previous / operand;
                                
                            }
                            _ => {
                                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unsupported operator "), operator))));
                            }
                        }
                    }
                    args[(target) as usize] = crate::java_into_object(value.clone());
                }
            }
            jcall!(function).processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
            return jcall!(function).getReturnValue();
        }
        

        // throws Exception
        pub fn condition(&mut self, mut r#type: String, mut inverted: bool, mut parameters: Vec<String>) -> bool {
            if self.receiverDeleted {
                return false;
            }
            if r#type.starts_with(&String::from("PlayingCard::PlayingCard::Check")) {
                return inverted != { let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, r#type.clone(), { let java_argument = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(parameters[(1) as usize].clone(), parameters[(1) as usize].clone()); java_argument })); java_argument }, parameters[(2) as usize].clone(),); self.checkCard(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
            }
            if (String::from("GlobalVolume") == r#type.clone()) {
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = jcall!(self.game).masterVolume(); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
            }
            if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") == r#type.clone()) || (String::from("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") == r#type.clone()) {
                return inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = r#type.ends_with(&String::from("BeenChecked")); java_argument },); let java_result = jcall!(java_receiver).justSwitched(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") == r#type.clone()) {
                let mut button: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                return inverted != (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(button)) }; java_value }) && { let java_receiver = self.state.clone(); let java_arguments = (button.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result });
            }
            if (String::from("ObjectTimer") == r#type.clone()) {
                return inverted != (({ let java_value = self.timerSeconds(parameters.clone()); java_value }) > self.number(parameters[(2) as usize].clone()));
            }
            if (String::from("CompareObjectTimer") == r#type.clone()) {
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = self.timerSeconds(parameters.clone()); java_argument }, parameters[(2) as usize].clone(), self.number(parameters[(3) as usize].clone())); java_value });
            }
            match r#type {
                switch_value if switch_value == String::from("VarGlobal") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), self.indexedPath(parameters[(0) as usize].clone()),); self.numericVariable(java_arguments.0, java_arguments.1) }; java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("NumberVariable") || switch_value == String::from("BuiltinCommonInstructions::CompareNumbers") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = self.number(parameters[(0) as usize].clone()); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("BehaviorActivated") => {
                    return inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(parameters[(1) as usize].clone(), parameters[(1) as usize].clone()); java_argument })); java_argument },); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result }; java_value });
                }
                switch_value if switch_value == String::from("Speed") || switch_value == String::from("Vitesse") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (self.target(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).speed(java_arguments.0); java_result }; java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("MouseButtonPressed") => {
                    return inverted != jcall!(self.state).pointerDown();
                }
                switch_value if switch_value == String::from("IsCursorOnObject") => {
                    return inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = jcall!(self.util).MouseX(); java_argument }, { let java_argument = jcall!(self.util).MouseY(); java_argument },); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result }; java_value });
                }
                switch_value if switch_value == String::from("CompareObjectText") || switch_value == String::from("TextObject::String") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((jcall!(self.target(parameters[(0) as usize].clone())).Text().cmp(&self.text(parameters[(2) as usize].clone())) as i32)) as f64); java_argument }, parameters[(1) as usize].clone(), 0.0); java_value });
                }
                switch_value if switch_value == String::from("VarObjet") => {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut path: String = self.indexedPath(parameters[(1) as usize].clone());
                    let mut current: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) { jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) } else { crate::java_into_object(0) }));
                    let mut numericText: String = jcall!(crate::java::lang::Object::java_object_string(&(current))).trim();
                    let mut number: f64 = (if numericText.is_empty() { 0 } else { numericText.clone().parse::<f64>().unwrap() });
                    return inverted != ({ let java_value = GDInstructionOperands::compare(number.clone(), parameters[(2) as usize].clone(), self.number(parameters[(3) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("VariableChildExists2") => {
                    if jcall!(self.arguments).containsKey(crate::java_into_object(parameters[(0) as usize].clone())) {
                        return inverted != ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(self.arguments).get(crate::java_into_object(parameters[(0) as usize].clone()))); java_argument }, self.text(parameters[(1) as usize].clone()),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value });
                    }
                    
                }
                switch_value if switch_value == String::from("BooleanVariable") => {
                    if jcall!(parameters[(0) as usize]).contains(String::from("[")) {
                        return inverted != (({ let java_value = { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.indexedPath(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }; java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value }) == self.truth(parameters[(1) as usize].clone()));
                    }
                    if jcall!(self.arguments).containsKey(crate::java_into_object(parameters[(0) as usize].clone())) {
                        return inverted != (({ let java_value = { let java_arguments = (crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(parameters[(0) as usize].clone())); java_argument })),); self.truth(java_arguments.0) }; java_value }) == self.truth(parameters[(1) as usize].clone()));
                    }
                    if self.hasBehaviorField(parameters[(0) as usize].clone()) {
                        return inverted != (({ let java_value = { let java_receiver = true.clone(); let java_arguments = (self.behaviorField(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value }) == self.truth(parameters[(1) as usize].clone()));
                    }
                    
                }
                switch_value if switch_value == String::from("StringVariable") => {
                    if ({ let java_value = jcall!(self.arguments).containsKey(crate::java_into_object(parameters[(0) as usize].clone())); java_value }) || self.hasBehaviorField(parameters[(0) as usize].clone()) {
                        let mut source: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if jcall!(self.arguments).containsKey(crate::java_into_object(parameters[(0) as usize].clone())) { jcall!(self.arguments).get(crate::java_into_object(parameters[(0) as usize].clone())) } else { self.behaviorField(parameters[(0) as usize].clone()) }));
                        return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = ((jcall!(crate::java::lang::Object::java_object_string(&(source))).compareTo(self.text(parameters[(2) as usize].clone()))) as f64); java_argument }, parameters[(1) as usize].clone(), 0.0); java_value });
                    }
                    
                }
                switch_value if switch_value == String::from("CompareArgumentAsString") => {
                    let mut argument: String = crate::java::lang::Object::java_object_string(&({ let java_argument = { let java_receiver = self.arguments.clone(); let java_arguments = (self.text(parameters[(0) as usize].clone()), String::from(""),); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }; java_argument }));
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((argument.cmp(&self.text(parameters[(2) as usize].clone())) as i32)) as f64); java_argument }, parameters[(1) as usize].clone(), 0.0); java_value });
                }
                switch_value if switch_value == String::from("TiledSpriteObject::Opacity") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = ((({ let java_field = jcall!(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as f64).clone(); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("SceneVariableAsBoolean") => {
                    return inverted != (({ let java_value = { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), parameters[(0) as usize].clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value }) == self.truth(parameters[(1) as usize].clone()));
                }
                switch_value if switch_value == String::from("DepartScene") => {
                    return inverted != ({ let java_field = jcall!(self.state).sceneStarted.clone(); java_field });
                }
                switch_value if switch_value == String::from("KeyFromTextPressed") => {
                    return inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.text(parameters[(1) as usize].clone()),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result }; java_value });
                }
                switch_value if switch_value == String::from("KeyFromTextReleased") => {
                    return inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.text(parameters[(1) as usize].clone()),); let java_result = jcall!(java_receiver).justReleased(java_arguments.0); java_result }; java_value });
                }
                switch_value if switch_value == String::from("CollisionNP") => {
                    return inverted != self.collides(parameters[(0) as usize].clone(), parameters[(1) as usize].clone());
                }
                switch_value if switch_value == String::from("FlippableCapability::FlippableBehavior::FlippedY") || switch_value == String::from("FlippedY") => {
                    return inverted != (({ let java_field = jcall!(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }) < 0.0_f32);
                }
                switch_value if switch_value == String::from("FlippableCapability::FlippableBehavior::FlippedX") || switch_value == String::from("FlippedX") => {
                    return inverted != (({ let java_field = jcall!(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }) < 0.0_f32);
                }
                switch_value if switch_value == String::from("Distance") => {
                    let mut dx: f64 = ({ let java_value = self.number(format!("{}{}", parameters[(0) as usize], String::from(".CenterX()"))); java_value }) - self.number(format!("{}{}", parameters[(1) as usize], String::from(".CenterX()")));
                    let mut dy: f64 = ({ let java_value = self.number(format!("{}{}", parameters[(0) as usize], String::from(".CenterY()"))); java_value }) - self.number(format!("{}{}", parameters[(1) as usize], String::from(".CenterY()")));
                    return inverted != (({ let java_value = ((dx) as f64).hypot((dy) as f64); java_value }) <= self.number(parameters[(2) as usize].clone()));
                }
                switch_value if switch_value == String::from("ObjectVariableAsBoolean") => {
                    let mut flag: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), parameters[(1) as usize].clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                    return inverted != (({ let java_value = jcall!(true).equals(flag.clone()); java_value }) == self.truth(parameters[(2) as usize].clone()));
                }
                switch_value if switch_value == String::from("PosX") || switch_value == String::from("PosY") => {
                    let mut position: f64 = { let java_arguments = (format!("{}{}", format!("{}{}", format!("{}{}", parameters[(0) as usize], String::from(".")), r#type[(3) as usize..].to_string()), String::from("()")),); self.number(java_arguments.0) };
                    return inverted != ({ let java_value = GDInstructionOperands::compare(position.clone(), parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("BoundingBoxCenterX") || switch_value == String::from("BoundingBoxLeft") || switch_value == String::from("BoundingBoxRight") || switch_value == String::from("BoundingBoxCenterY") || switch_value == String::from("BoundingBoxTop") || switch_value == String::from("BoundingBoxBottom") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = GDInstructionOperands::property(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), r#type.clone()); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("PickedInstancesCount") => {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = ((jcall!(self.layers(parameters[(0) as usize].clone())).size()) as f64); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                switch_value if switch_value == String::from("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") => {
                    return inverted != ({ let java_value = { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(self.scene).as_GDSceneGlobals_mut().instructions.clone(); java_field })).platforms.clone(); java_field }).clone(); let java_arguments = (self.target(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).moving(java_arguments.0); java_result }; java_value });
                }
                switch_value if switch_value == String::from("PlatformBehavior::CanJump") => {
                    return inverted != ({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (self.target(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).canJump(java_arguments.0); java_result }; java_value });
                }
                switch_value if switch_value == String::from("PlatformBehavior::IsJumping") => {
                    return inverted != ({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (self.target(parameters[(0) as usize].clone()),); let java_result = jcall!(java_receiver).jumping(java_arguments.0); java_result }; java_value });
                }
                switch_value if switch_value == String::from("GetArgumentAsBoolean") => {
                    return inverted != { let java_arguments = (crate::java::lang::Object::java_object_string(&({ let java_argument = { let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(GDInstructionOperands::unquote(parameters[(0) as usize].clone())),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }; java_argument })),); self.truth(java_arguments.0) };
                }
                _ => {
                    
                }
            }
            if (r#type == String::from("LayerVisible")) {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(String::from("Object"));
                return inverted != (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }; java_value }) && ({ let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }) == self.text(parameters[(1) as usize].clone())); java_value }));
            }
            if (r#type == String::from("Visible")) {
                return inverted != ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(self.target(parameters[(0) as usize].clone()))) }; java_value });
            }
            if (r#type == String::from("SourisX")) || (r#type == String::from("SourisY")) {
                let mut layer: String = self.text(parameters[(3) as usize].clone());
                let mut coordinate: f64 = (((if (r#type == String::from("SourisX")) { ({ let java_value = jcall!(self.util).MouseX(); java_value }) + jcall!(self.state).cameraLeft(layer.clone()) } else { ({ let java_value = jcall!(self.util).MouseY(); java_value }) + jcall!(self.state).cameraTop(layer.clone()) })) as f64);
                return inverted != ({ let java_value = GDInstructionOperands::compare(coordinate.clone(), parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
            }
            if (r#type == String::from("SourisBouton")) {
                return inverted != ({ let java_field = jcall!(self.state).touchStarted.clone(); java_field });
            }
            if (r#type == String::from("Egal")) {
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = self.number(parameters[(0) as usize].clone()); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
            }
            let mut property: i32 = r#type.rfind(&String::from("::Property")).map(|index| index as i32).unwrap_or(-1);
            if property > 0 {
                let mut name: String = { let java_arguments = ({ let java_argument = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(parameters[(1) as usize].clone())); java_argument })); java_argument }, r#type[(property + 10) as usize..].to_string(),); self.propertyPath(java_arguments.0, java_arguments.1) };
                let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), name.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                if (parameters.len() as i32) == 2 {
                    return inverted != jcall!(true).equals(value.clone());
                }
                if (value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((({ let java_object = (value).clone(); java_object.map(|object| object.borrow().downcast_ref::<String>().cloned().expect("ClassCastException: not a String")).unwrap_or_default() }).cmp(&self.text(parameters[(3) as usize].clone())) as i32)) as f64); java_argument }, parameters[(2) as usize].clone(), 0.0); java_value });
                }
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = crate::java::lang::Number::java_number_double(&(((value).clone() /* as Number */))); java_argument }, parameters[(2) as usize].clone(), self.number(parameters[(3) as usize].clone())); java_value });
            }
            if r#type.starts_with(&format!("{}{}", self.extension, String::from("::"))) {
                return inverted != ({ let java_value = { let java_receiver = true.clone(); let java_arguments = (self.dispatch(r#type.clone(), parameters.clone()),); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value });
            }
            if (String::from("VarScene") == r#type.clone()) {
                if jcall!(parameters[(0) as usize]).endsWith(String::from("]")) {
                    return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = self.number(parameters[(0) as usize].clone()); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
                }
                let mut path: String = self.indexedPath(parameters[(0) as usize].clone());
                let mut left: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), path.clone()) { jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), path.clone()) } else { crate::java_into_object(0) }));
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = crate::java::lang::Number::java_number_double(&(((left).clone() /* as Number */))); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
            }
            if (String::from("Angle") == r#type.clone()) {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = (jcall!(self.arguments).get(crate::java_into_object(parameters[(0) as usize].clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                return inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64); java_argument }, parameters[(1) as usize].clone(), self.number(parameters[(2) as usize].clone())); java_value });
            }
            let mut instruction: Option<Rc<RefCell<GDInstruction>>> = GDInstruction::new(self.scene.clone(), self.game.clone(), vec![None; (0) as usize], r#type.clone(), inverted.clone(), parameters.clone());
            jcall!(({ let java_field = jcall!(instruction).arguments.clone(); java_field })).putAll(self.arguments.clone());
            return jcall!(instruction).execute();
        }
        

        pub fn truth(&mut self, mut value: String) -> bool {
            return ({ let java_value = String::from("true").eq_ignore_ascii_case(&value.clone()) || String::from("yes").eq_ignore_ascii_case(&value.clone()); java_value }) || (String::from("1") == value.clone());
        }
        

        pub fn overlap(&mut self, mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
            return ({ let java_value = ({ let java_value = ({ let java_value = !match (&a, &b) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && ({ let java_value = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) < jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).X2(); java_value }) && ({ let java_value = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).X2(); java_value }) > jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) && ({ let java_value = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y(); java_value }) < jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y2(); java_value }) && ({ let java_value = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y2(); java_value }) > jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y();
        }
        

        pub fn collides(&mut self, mut first: String, mut second: String) -> bool {
            if !jcall!(self.arguments).containsKey(crate::java_into_object(first.clone())) {
                return false;
            }
            let mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(first.clone());
            {
                let java_iterable = (self.layers(second.clone())).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if self.overlap(a.clone(), b.clone()) {
                    return true;
                }
                }
            }
            return false;
        }
        

        pub fn separate(&mut self, mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
            if !self.overlap(a.clone(), b.clone()) {
                return;
            }
            let mut left: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).X(); java_value }) - jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).X2();
            let mut right: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).X2(); java_value }) - jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).X();
            let mut top: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y(); java_value }) - jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y2();
            let mut bottom: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(b).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y2(); java_value }) - jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y();
            let mut dx: i32 = (if ({ let java_value = (left.clone()).abs(); java_value }) < (right.clone()).abs() { left.clone() } else { right.clone() });
            let mut dy: i32 = (if ({ let java_value = (top.clone()).abs(); java_value }) < (bottom.clone()).abs() { top.clone() } else { bottom.clone() });
            let mut horizontal: bool = ({ let java_value = (dx.clone()).abs(); java_value }) < (dy.clone()).abs();
            { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() + ((if horizontal { dx.clone() } else { 0 })); java_argument }, { let java_argument = jcall!(({ let java_field = jcall!(a).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() + ((if horizontal { 0 } else { dy.clone() })); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(a)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(a), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(a).updateGDObject(0_i64.clone());
        }
        

        pub fn target(&mut self, mut name: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.arguments).get(crate::java_into_object(name.clone()));
            if !((value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some))) {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Missing object "), name))));
            }
            return { let erased = (value).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        }
        

        pub fn propertyPath(&mut self, mut behavior: String, mut property: String) -> String {
            return format!("{}{}", format!("{}{}", format!("{}{}", String::from("__behavior."), behavior), String::from(".")), property);
        }
        

        // throws Exception
        pub fn defaultValue(&mut self, mut key: String, mut r#type: String, mut value: String) {
            let mut path: String = { let java_arguments = (crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(String::from("Behavior"))); java_argument })), key.clone(),); self.propertyPath(java_arguments.0, java_arguments.1) };
            let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(String::from("Object"));
            if !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) {
                let mut initial: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = None;
                if (r#type == String::from("Number")) {
                    initial = crate::java_into_object({ let java_value = ((if value.is_empty() { 0.0 } else { value.replace(&(',').to_string(), &('.').to_string()).parse::<f64>().unwrap() })).clone(); java_value });
                } else if (r#type == String::from("Boolean")) {
                    initial = crate::java_into_object({ let java_value = (Some((value.clone()).eq_ignore_ascii_case("true"))).clone(); java_value });
                } else {
                    initial = crate::java_into_object(value.clone());
                }
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone(), initial.clone());
            }
        }
        

        pub fn fieldPath(&mut self, mut key: String) -> String {
            return { let java_arguments = (crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).get(crate::java_into_object(String::from("Behavior"))); java_argument })), key.clone(),); self.propertyPath(java_arguments.0, java_arguments.1) };
        }
        

        // throws Exception
        pub fn hasBehaviorField(&mut self, mut key: String) -> bool {
            return ({ let java_value = jcall!(self.arguments).containsKey(crate::java_into_object(String::from("Behavior"))) && (jcall!(self.arguments).get(crate::java_into_object(String::from("Object")))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(String::from("Object"))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, self.fieldPath(key.clone()),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value });
        }
        

        // throws Exception
        pub fn behaviorField(&mut self, mut key: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
            return { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(String::from("Object"))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, self.fieldPath(key.clone()),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
        }
        

        // throws Exception
        pub fn text(&mut self, mut value: String) -> String {
            let mut expression: String = value.trim().to_string();
            if ({ let java_value = !jcall!(self.arguments).containsKey(crate::java_into_object(expression.clone())); java_value }) && self.hasBehaviorField(expression.clone()) {
                let mut field: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.behaviorField(expression.clone());
                if (field).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
                    return { let java_object = (field).clone(); java_object.map(|object| object.borrow().downcast_ref::<String>().cloned().expect("ClassCastException: not a String")).unwrap_or_default() };
                }
            }
            let mut dot: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
            let mut separator: i32 = expression.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1);
            if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = dot > 0 && separator > dot && expression.ends_with(&String::from("()")); java_value }) && expression.find('(').map(|index| index as i32).unwrap_or(-1) == (expression.chars().count() as i32) - 2; java_value }) && ({ let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(expression[(0) as usize..(dot) as usize].to_string()),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)); java_value }) && expression.find(' ').map(|index| index as i32).unwrap_or(-1) < 0; java_value }) && expression.find('+').map(|index| index as i32).unwrap_or(-1) < 0 {
                return ({ let java_arguments = (expression.replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string()),); self.property(java_arguments.0) }).to_string();
            }
            return { let java_arguments = (value.clone(),); self.base.text(java_arguments.0) };
        }
        

        // throws Exception
        pub fn property(&mut self, mut expression: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
            let mut dot: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
            let mut marker: i32 = expression.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1);
            let mut name: String = expression[(dot + 1) as usize..(marker) as usize].to_string();
            let mut behavior: String = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(name.clone(), name.clone()); java_argument }));
            let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (expression[(0) as usize..(dot) as usize].to_string(),); self.target(java_arguments.0) };
            let mut member: String = expression[(marker + 2) as usize..((expression.chars().count() as i32) - 2) as usize].to_string();
            if (String::from("PlayingCard") == behavior.clone()) || ((String::from("Behavior") == name.clone()) && (String::from("PlayingCard") == self.behaviorType.clone())) {
                if ({ let java_value = (String::from("Value") == member.clone()) || (String::from("SuiteId") == member.clone()); java_value }) || (String::from("Id") == member.clone()) {
                    return crate::java_into_object(GDInstructionOperands::cardNumber(self.cardId(owner.clone(), behavior.clone()), member.clone()));
                }
            }
            if (member == String::from("MaxSpeed")) {
                return crate::java_into_object(jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).maximumSpeed(owner.clone()));
            }
            if member.starts_with(&String::from("Property")) {
                return { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_arguments = (behavior.clone(), member[(8) as usize..].to_string(),); self.propertyPath(java_arguments.0, java_arguments.1) },); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
            }
            let mut r#type: String = (if (String::from("Behavior") == name.clone()) && !self.behaviorType.is_empty() { self.behaviorType.clone() } else { behavior.clone() });
            let mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = jcall!(self.game).extensionNode(format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", self.extension, String::from("__")), r#type), String::from("__")), member), String::from("GDNode")), crate::java_into_object(self.registry.clone()));
            jcall!(node).processExtensionParams(vec![crate::java_into_object(self), crate::java_into_object(owner.clone()), crate::java_into_object(behavior.clone())], vec![0; (3) as usize], vec![0_i64; (3) as usize], vec![0.0_f32; (3) as usize]);
            return jcall!(node).getReturnValue();
        }
        

        // throws Exception
        pub fn number(&mut self, mut source: String) -> f64 {
            let mut expression: String = source.trim().to_string().replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string()).replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string());
            if expression.starts_with(&String::from("PlayingCard::")) {
                return { let java_arguments = (expression.clone(),); self.base.number(java_arguments.0) };
            }
            if ({ let java_value = self.hasBehaviorField(expression.clone()); java_value }) && crate::java::lang::Number::java_is_number(&(self.behaviorField(expression.clone()))) {
                return crate::java::lang::Number::java_number_double(&(((self.behaviorField(expression.clone())).clone() /* as Number */)));
            }
            if expression.starts_with(&String::from("Inventories[")) {
                return { let java_arguments = (self.structurePath(expression.clone()),); self.base.number(java_arguments.0) };
            }
            if expression.starts_with(&String::from("round(")) && expression.ends_with(&String::from(")")) {
                return (((({ let java_arguments = (expression[(6) as usize..((expression.chars().count() as i32) - 1) as usize].to_string(),); self.number(java_arguments.0) }) as f64).round() as i64) as f64);
            }
            if expression.starts_with(&String::from("RandomFloatInRange(")) && expression.ends_with(&String::from(")")) {
                let mut args: String = expression[(19) as usize..((expression.chars().count() as i32) - 1) as usize].to_string();
                let mut split: i32 = GDInstructionOperands::operator(args.clone(), String::from(","));
                return (({ let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (args[(0) as usize..(split) as usize].to_string(),); self.number(java_arguments.0) }; java_argument }, { let java_arguments = (args[(split + 1) as usize..].to_string(),); self.number(java_arguments.0) },); let java_result = jcall!(java_receiver).RandomFloatInRange(java_arguments.0, java_arguments.1); java_result }) as f64);
            }
            if expression.starts_with(&String::from("max(")) && expression.ends_with(&String::from(")")) {
                let mut args: String = expression[(4) as usize..((expression.chars().count() as i32) - 1) as usize].to_string();
                let mut split: i32 = GDInstructionOperands::operator(args.clone(), String::from(","));
                return (({ let java_arguments = (args[(0) as usize..(split) as usize].to_string(),); self.number(java_arguments.0) }) as f64).max(({ let java_arguments = (args[(split + 1) as usize..].to_string(),); self.number(java_arguments.0) }) as f64);
            }
            let mut dot: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
            if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = dot > 0 && expression.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1) > dot; java_value }) && ({ let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(expression[(0) as usize..(dot) as usize].to_string()),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)); java_value }) && expression.ends_with(&String::from("()")); java_value }) && expression.find('(').map(|index| index as i32).unwrap_or(-1) == (expression.chars().count() as i32) - 2; java_value }) && expression.find('*').map(|index| index as i32).unwrap_or(-1) < 0; java_value }) && expression.find('/').map(|index| index as i32).unwrap_or(-1) < 0; java_value }) && expression.find('+').map(|index| index as i32).unwrap_or(-1) < 0; java_value }) && expression.find('-').map(|index| index as i32).unwrap_or(-1) < 0 {
                return crate::java::lang::Number::java_number_double(&(((self.property(expression.clone())).clone() /* as Number */)));
            }
            return { let java_arguments = (expression.clone(),); self.base.number(java_arguments.0) };
        }
        

        pub fn paintColor(&mut self, mut drawing: Option<Rc<RefCell<GDPrimitiveDrawing>>>, mut color: String, mut alpha: i32) {
            let mut first: i32 = color.find(';').map(|index| index as i32).unwrap_or(-1);
            let mut last: i32 = color.rfind(';').map(|index| index as i32).unwrap_or(-1);
            let mut rgb: i32 = ({ let java_value = ({ let java_value = color[(0) as usize..(first) as usize].to_string().parse::<i32>().unwrap() * 65536; java_value }) + color[(first + 1) as usize..(last) as usize].to_string().parse::<i32>().unwrap() * 256; java_value }) + color[(last + 1) as usize..].to_string().parse::<i32>().unwrap();
            { let java_receiver = drawing.clone(); let java_arguments = ({ let java_argument = jcall!(BasicColorFactory::getInstance()).createInstanceA(alpha << 24, rgb.clone()); java_argument },); jcall!(java_receiver).addFillColor(java_arguments.0); };
        }
        

        // throws Exception
        pub fn draw(&mut self, mut kind: String, mut args: Vec<String>) {
            let mut drawing: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(self.target(args[(0) as usize].clone())).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
            match kind {
                switch_value if switch_value == String::from("FillOpacity") => {
                    self.opacity = ((self.number(args[(2) as usize].clone())) as i32);
                    return;
                }
                switch_value if switch_value == String::from("OutlineOpacity") => {
                    self.outlineOpacity = ((self.number(args[(2) as usize].clone())) as i32);
                    return;
                }
                switch_value if switch_value == String::from("OutlineSize") => {
                    self.outlineWidth = ((self.number(args[(2) as usize].clone())) as i32);
                    return;
                }
                switch_value if switch_value == String::from("FillColor") => {
                    self.fillColor = self.color(args[(1) as usize].clone());
                    return;
                }
                switch_value if switch_value == String::from("OutlineColor") => {
                    self.outlineColor = self.color(args[(1) as usize].clone());
                    return;
                }
                switch_value if switch_value == String::from("Rectangle") => {
                    let mut x: i32 = ((self.number(args[(1) as usize].clone())) as i32);
                    let mut y: i32 = ((self.number(args[(2) as usize].clone())) as i32);
                    let mut right: i32 = ((self.number(args[(3) as usize].clone())) as i32);
                    let mut bottom: i32 = ((self.number(args[(4) as usize].clone())) as i32);
                    let mut border: i32 = self.outlineWidth.clone();
                    if border > 0 {
                        { let java_arguments = (drawing.clone(), self.outlineColor.clone(), self.outlineOpacity.clone(),); self.paintColor(java_arguments.0, java_arguments.1, java_arguments.2) };
                        jcall!(drawing).addFillRectangle(x.clone(), y.clone(), right.clone(), bottom.clone());
                    }
                    { let java_arguments = (drawing.clone(), self.fillColor.clone(), self.opacity.clone(),); self.paintColor(java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(drawing).addFillRectangle(x + border, y + border, right - border, bottom - border);
                    return;
                }
                switch_value if switch_value == String::from("Circle") => {
                    let mut cx: i32 = ((self.number(args[(1) as usize].clone())) as i32);
                    let mut cy: i32 = ((self.number(args[(2) as usize].clone())) as i32);
                    let mut radius: i32 = ((self.number(args[(3) as usize].clone())) as i32);
                    { let java_arguments = (drawing.clone(), self.fillColor.clone(), self.opacity.clone(),); self.paintColor(java_arguments.0, java_arguments.1, java_arguments.2) };
                    for row in (-radius..=radius) {
                        let mut chord: i32 = ((((((radius) as f64) * ((radius) as f64) - ((row) as f64) * ((row) as f64)) as f64).sqrt()) as i32);
                        jcall!(drawing).addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                    }
                    return;
                }
                _ => {
                    panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (format!("{}{}", String::from("Primitive drawing "), kind))));
                }
            }
        }
        

        // throws Exception
        pub fn color(&mut self, mut arg: String) -> String {
            return (if arg.contains(&String::from("::")) { ({ let java_arguments = (arg.replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string()),); self.property(java_arguments.0) }).to_string() } else { self.text(arg.clone()) });
        }
        

        // throws Exception
        pub fn action(&mut self, mut r#type: String, mut inverted: bool, mut parameters: Vec<String>) {
            if self.receiverDeleted {
                return;
            }
            match r#type {
                switch_value if switch_value == String::from("PlayingCard::PlayingCard::SetCardId") => {
                    { let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(parameters[(1) as usize].clone(), parameters[(1) as usize].clone()); java_argument })); java_argument }, self.number(parameters[(2) as usize].clone()),); self.setCardId(java_arguments.0, java_arguments.1, java_arguments.2) };
                    return;
                }
                switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectWidthTween2") || switch_value == String::from("Tween::TweenBehavior::AddObjectHeightTween2") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = self.text(parameters[(2) as usize].clone()); java_argument }, { let java_argument = r#type.ends_with(&String::from("WidthTween2")); java_argument }, { let java_argument = self.number(parameters[(3) as usize].clone()); java_argument }, { let java_argument = self.text(parameters[(4) as usize].clone()); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((1000.0 * self.number(parameters[(5) as usize].clone()))) as i64); java_argument }, self.truth(parameters[(6) as usize].clone()),); jcall!(java_receiver).startSize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                    return;
                }
                switch_value if switch_value == String::from("TextObject::ChangeColor") => {
                    jcall!(jcall!(self.target(parameters[(0) as usize].clone())).textStyle()).color = GDRichText::rgb(self.text(parameters[(1) as usize].clone()));
                    return;
                }
                switch_value if switch_value == String::from("TextObject::ShowShadow") => {
                    jcall!(jcall!(self.target(parameters[(0) as usize].clone())).textStyle()).shadow = (String::from("yes") == parameters[(1) as usize].clone()) || parameters[(1) as usize].clone().eq_ignore_ascii_case("true");
                    return;
                }
                switch_value if switch_value == String::from("TextObject::SetOutline") => {
                    let mut outline: Option<Rc<RefCell<GDRichText>>> = jcall!(self.target(parameters[(0) as usize].clone())).textStyle();
                    jcall!(outline).outline = GDRichText::rgb(self.text(parameters[(1) as usize].clone()));
                    jcall!(outline).outlineWidth = ((self.number(parameters[(2) as usize].clone())) as i32);
                    return;
                }
                switch_value if switch_value == String::from("TextObject::SetShadow") => {
                    let mut shadow: Option<Rc<RefCell<GDRichText>>> = jcall!(self.target(parameters[(0) as usize].clone())).textStyle();
                    jcall!(shadow).shadowColor = GDRichText::rgb(self.text(parameters[(1) as usize].clone()));
                    jcall!(shadow).distance = ((self.number(parameters[(3) as usize].clone())) as i32);
                    jcall!(shadow).direction = self.number(parameters[(4) as usize].clone());
                    return;
                }
                switch_value if switch_value == String::from("TextObject::Text::SetFontSize") => {
                    jcall!(jcall!(self.target(parameters[(0) as usize].clone())).textStyle()).size = ((1) as i32).max((((self.number(parameters[(2) as usize].clone())) as i32)) as i32);
                    return;
                }
                switch_value if switch_value == String::from("TextObject::String") => {
                    let mut label: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut content: String = self.text(parameters[(2) as usize].clone());
                    { let java_receiver = label.clone(); let java_arguments = ((if (String::from("+") == parameters[(1) as usize].clone()) { format!("{}{}", jcall!(label).Text(), content) } else { content.clone() }),); jcall!(java_receiver).as_GDGameLayer_mut().setText_String(java_arguments.0); };
                    return;
                }
                switch_value if switch_value == String::from("TiledSpriteObject::Opacity") || switch_value == String::from("SetX") || switch_value == String::from("SetY") => {
                    let mut eventAction: String = (if (r#type == String::from("SetX")) { String::from("MettreX") } else { (if (r#type == String::from("SetY")) { String::from("MettreY") } else { (if (r#type == String::from("TiledSpriteObject::Opacity")) { String::from("Opacity") } else { r#type.clone() }) }) });
                    let mut actionArgs: Vec<String> = { let mut copied = (parameters).clone(); let count = (parameters.len() as i32); assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied };
                    if (r#type == String::from("SetX")) || (r#type == String::from("SetY")) {
                        actionArgs[(2) as usize] = (self.number(parameters[(2) as usize].clone())).to_string();
                    }
                    let mut action: Option<Rc<RefCell<GDInstruction>>> = GDInstruction::new(self.scene.clone(), self.game.clone(), vec![None; (0) as usize], eventAction.clone(), false, actionArgs.clone());
                    jcall!(({ let java_field = jcall!(action).arguments.clone(); java_field })).putAll(self.arguments.clone());
                    jcall!(action).execute();
                    return;
                }
                switch_value if switch_value == String::from("RotateTowardAngle") => {
                    let mut turning: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut difference: f64 = { let x = (({ let java_value = self.number(parameters[(1) as usize].clone()); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(turning).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64); java_value })) as f64; let d = ((360.0) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                    let mut speedLimit: f64 = (self.number(parameters[(2) as usize].clone())).abs();
                    let mut maxTurn: f64 = (if speedLimit == 0.0 { ((180) as f64) } else { speedLimit * jcall!(self.util).TimeDelta() });
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (turning.clone(), ((-maxTurn) as f64).max((((maxTurn) as f64).min((difference) as f64)) as f64),); jcall!(java_receiver).rotate(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("SetAngle") => {
                    let mut rotated: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    { let java_receiver = ({ let java_field = jcall!(rotated).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((self.number(parameters[(2) as usize].clone())) as f64).round() as i64) as i16), rotated.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("AddForceTowardPosition") || switch_value == String::from("RotateTowardPosition") => {
                    let mut aimed: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut dx: f64 = ({ let java_value = self.number(parameters[(1) as usize].clone()); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(aimed).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_value });
                    let mut dy: f64 = ({ let java_value = self.number(parameters[(2) as usize].clone()); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(aimed).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64); java_value });
                    if dx == 0.0 && dy == 0.0 {
                        return;
                    }
                    let mut direction: f64 = ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
                    if (String::from("AddForceTowardPosition") == r#type.clone()) {
                        { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (aimed.clone(), direction.clone(), self.number(parameters[(3) as usize].clone()),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2); };
                    } else {
                        let mut current: f64 = ((jcall!(({ let java_field = jcall!(aimed).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64);
                        let mut speed: f64 = (self.number(parameters[(3) as usize].clone())).abs();
                        let mut limit: f64 = (if speed == 0.0 { ((180) as f64) } else { speed * jcall!(self.util).TimeDelta() });
                        let mut turn: f64 = { let x = (direction - current) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                        { let java_receiver = ({ let java_field = jcall!(aimed).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((current + ((-limit) as f64).max((((limit) as f64).min((turn) as f64)) as f64)) as f64).round() as i64) as i16), aimed.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                    }
                    return;
                }
                switch_value if switch_value == String::from("AddForceAL") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = self.number(parameters[(1) as usize].clone()); java_argument }, self.number(parameters[(2) as usize].clone()),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                switch_value if switch_value == String::from("ClearForces") || switch_value == String::from("Arreter") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (self.target(parameters[(0) as usize].clone()),); jcall!(java_receiver).stop(java_arguments.0); };
                    return;
                }
                switch_value if switch_value == String::from("SetNumberVariable") => {
                    if self.hasBehaviorField(parameters[(0) as usize].clone()) {
                        { let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(String::from("Object"))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, self.fieldPath(parameters[(0) as usize].clone()), parameters[(1) as usize].clone(), parameters[(2) as usize].clone(),); self.assign4(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
                        return;
                    }
                    self.assign(parameters[(0) as usize].clone(), parameters[(1) as usize].clone(), parameters[(2) as usize].clone());
                    return;
                }
                switch_value if switch_value == String::from("SetBooleanVariable") => {
                    if self.hasBehaviorField(parameters[(0) as usize].clone()) {
                        { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(String::from("Object"))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, { let java_argument = self.fieldPath(parameters[(0) as usize].clone()); java_argument }, crate::java_into_object(self.truth(parameters[(1) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                        return;
                    }
                    
                }
                switch_value if switch_value == String::from("SetStringVariable") => {
                    if ({ let java_value = !self.hasBehaviorField(parameters[(0) as usize].clone()); java_value }) && ({ let java_value = (String::from("=") == parameters[(1) as usize].clone()); java_value }) {
                        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), { let java_argument = self.indexedPath(parameters[(0) as usize].clone()); java_argument }, crate::java_into_object(self.text(parameters[(2) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                        return;
                    }
                    if self.hasBehaviorField(parameters[(0) as usize].clone()) {
                        let mut prefix: String = (if (String::from("+") == parameters[(1) as usize].clone()) { (self.behaviorField(parameters[(0) as usize].clone())).to_string() } else { String::from("") });
                        { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(String::from("Object"))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, { let java_argument = self.fieldPath(parameters[(0) as usize].clone()); java_argument }, crate::java_into_object(format!("{}{}", prefix, self.text(parameters[(2) as usize].clone()))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                        return;
                    }
                    
                }
                switch_value if switch_value == String::from("SceneVariablePushNumber") || switch_value == String::from("SceneVariableRemoveAt") || switch_value == String::from("GlobalVariableRemoveAt") || switch_value == String::from("GlobalVariablePushString") || switch_value == String::from("PushStringToObjectVariable") || switch_value == String::from("CopyVariableToArgument") || switch_value == String::from("CopyVariableToArgument2") || switch_value == String::from("CopyArgumentToVariable") || switch_value == String::from("CopyArgumentToVariable2") || switch_value == String::from("PlaySound") => {
                    jcall!(self.game).playExtensionSound(parameters[(1) as usize].clone());
                    return;
                }
                switch_value if switch_value == String::from("SetZOrder") || switch_value == String::from("VariableRemoveChild") => {
                    let mut operation: String = (if (String::from("CopyArgumentToVariable") == r#type.clone()) { String::from("CopyArgumentToVariable2") } else { r#type.clone() });
                    let mut copyOut: bool = (r#type == String::from("CopyVariableToArgument")) || (r#type == String::from("CopyVariableToArgument2"));
                    let mut operands: Vec<String> = (if copyOut { vec![parameters[(0) as usize].clone(), self.indexedPath(parameters[(1) as usize].clone())] } else { parameters.clone() });
                    let mut instruction: Option<Rc<RefCell<GDInstruction>>> = GDInstruction::new(self.scene.clone(), self.game.clone(), vec![None; (0) as usize], operation.clone(), false, operands.clone());
                    jcall!(({ let java_field = jcall!(instruction).arguments.clone(); java_field })).putAll(self.arguments.clone());
                    jcall!(instruction).execute();
                    return;
                }
                switch_value if switch_value == String::from("ResetTimer") => {
                    { let java_receiver = self.state.clone(); let java_arguments = (self.text(parameters[(1) as usize].clone()),); jcall!(java_receiver).resetTimer(java_arguments.0); };
                    return;
                }
                switch_value if switch_value == String::from("RemoveTimer") => {
                    { let java_receiver = self.state.clone(); let java_arguments = (self.text(parameters[(1) as usize].clone()),); jcall!(java_receiver).removeTimer(java_arguments.0); };
                    return;
                }
                switch_value if switch_value == String::from("ModVarGlobal") => {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), self.indexedPath(parameters[(0) as usize].clone()), parameters[(1) as usize].clone(), parameters[(2) as usize].clone(),); self.assign4(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
                    return;
                }
                switch_value if switch_value == String::from("ModVarGlobalTxt") => {
                    {
                        let mut path: String = self.indexedPath(parameters[(0) as usize].clone());
                        let mut before: String = (if (String::from("+") == parameters[(1) as usize].clone()) && jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), path.clone()) { { let java_object = ({ let receiver = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), path.clone()); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } } } else { String::from("") });
                        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), path.clone(), crate::java_into_object(format!("{}{}", before, self.text(parameters[(2) as usize].clone()))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                        return;
                    }
                }
                switch_value if switch_value == String::from("SetGlobalVariableAsBoolean") => {
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), { let java_argument = self.indexedPath(parameters[(0) as usize].clone()); java_argument }, crate::java_into_object(self.truth(parameters[(1) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                switch_value if switch_value == String::from("ResetObjectTimer") => {
                    { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, self.text(parameters[(1) as usize].clone()),); jcall!(java_receiver).resetObjectTimer(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("RemoveObjectTimer") => {
                    { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, self.text(parameters[(1) as usize].clone()),); jcall!(java_receiver).removeObjectTimer(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("SetReturnBoolean") => {
                    self.returned = crate::java_into_object(self.truth(parameters[(0) as usize].clone()));
                    self.hasReturn = true;
                    return;
                }
                switch_value if switch_value == String::from("SetReturnString") => {
                    self.returned = crate::java_into_object(self.text(parameters[(0) as usize].clone()));
                    self.hasReturn = true;
                    return;
                }
                switch_value if switch_value == String::from("EnableEffect") || switch_value == String::from("SetEffectStringParameter") => {
                    let mut effect: Option<Rc<RefCell<GDInstruction>>> = GDInstruction::new(self.scene.clone(), self.game.clone(), vec![None; (0) as usize], r#type.clone(), false, parameters.clone());
                    jcall!(({ let java_field = jcall!(effect).arguments.clone(); java_field })).putAll(self.arguments.clone());
                    jcall!(effect).execute();
                    return;
                }
                switch_value if switch_value == String::from("SetSceneVariableAsBoolean") => {
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), { let java_argument = self.indexedPath(parameters[(0) as usize].clone()); java_argument }, crate::java_into_object(self.truth(parameters[(1) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                switch_value if switch_value == String::from("Create") => {
                    let mut name: String = parameters[(1) as usize].clone();
                    if !jcall!(self.factories).containsKey(crate::java_into_object(name.clone())) {
                        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("No creation binding for "), name))));
                    }
                    let mut created: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!({ let receiver = jcall!(self.factories).get(crate::java_into_object(name.clone())); receiver }).create(self.state.clone(), { let java_argument = ((self.number(parameters[(2) as usize].clone())) as i32); java_argument }, { let java_argument = ((self.number(parameters[(3) as usize].clone())) as i32); java_argument }, self.text(parameters[(4) as usize].clone()));
                    jcall!(self.layers(name.clone())).add(crate::java::lang::JavaSelf::java_box_reference(created.clone()));
                    self.select(name.clone(), created.clone());
                    return;
                }
                switch_value if switch_value == String::from("ChangeWidth") || switch_value == String::from("ChangeHeight") => {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut size: i32 = ((self.number(parameters[(2) as usize].clone())) as i32);
                    if !(String::from("=") == parameters[(1) as usize].clone()) {
                        panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (format!("{}{}", format!("{}{}", r#type, String::from(" ")), parameters[(1) as usize]))));
                    }
                    { let java_receiver = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = (if (r#type == String::from("ChangeWidth")) { size.clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() }); java_argument }, (if (r#type == String::from("ChangeHeight")) { size.clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() }),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
                    jcall!(target).updateSize();
                    return;
                }
                switch_value if switch_value == String::from("Delete") => {
                    {
                        let java_iterable = (self.layers(parameters[(0) as usize].clone())).clone();
                        let java_iterator = jcall!(java_iterable).iterator();
                        while jcall!(java_iterator).hasNext() {
                            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                        if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(anyType)) } {
                            jcall!(anyType).setDestroyed(true);
                        }
                        }
                    }
                    jcall!(self.layers(parameters[(0) as usize].clone())).clear();
                    if (String::from("Object") == parameters[(0) as usize].clone()) && jcall!(self.arguments).containsKey(crate::java_into_object(String::from("Behavior"))) {
                        self.receiverDeleted = true;
                    }
                    jcall!(self.arguments).remove(crate::java_into_object(parameters[(0) as usize].clone()));
                    return;
                }
                switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateLeftKey") || switch_value == String::from("TopDownMovementBehavior::SimulateRightKey") || switch_value == String::from("TopDownMovementBehavior::SimulateUpKey") || switch_value == String::from("TopDownMovementBehavior::SimulateDownKey") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = r#type[(r#type.find(&String::from("::Simulate")).map(|index| index as i32).unwrap_or(-1) + 10) as usize..((r#type.chars().count() as i32) - 3) as usize].to_string(); java_argument },); jcall!(java_receiver).control(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("PlatformBehavior::SimulateRightKey") || switch_value == String::from("PlatformBehavior::SimulateLeftKey") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, (if r#type.ends_with(&String::from("RightKey")) { String::from("Right") } else { String::from("Left") }),); jcall!(java_receiver).control(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("PlatformBehavior::MaxSpeed") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, self.number(parameters[(3) as usize].clone()),); jcall!(java_receiver).setMaximumSpeed(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("PlatformBehavior::IgnoreDefaultControls") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, self.truth(parameters[(2) as usize].clone()),); jcall!(java_receiver).ignoreControls(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("PlatformBehavior::ChangePlatformType") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.target(parameters[(0) as usize].clone()); java_argument }, { let java_argument = (String::from("Jumpthru") == self.text(parameters[(2) as usize].clone())); java_argument },); jcall!(java_receiver).jumpThrough(java_arguments.0, java_arguments.1); };
                    return;
                }
                switch_value if switch_value == String::from("SetBooleanObjectVariable") || switch_value == String::from("SetObjectVariableAsBoolean") => {
                    { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, parameters[(1) as usize].clone(), crate::java_into_object(self.truth(parameters[(2) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                switch_value if switch_value == String::from("SeparateFromObjects") => {
                    {
                        let java_iterable = (self.layers(parameters[(1) as usize].clone())).clone();
                        let java_iterator = jcall!(java_iterable).iterator();
                        while jcall!(java_iterator).hasNext() {
                            let mut other: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                        { let java_arguments = (self.target(parameters[(0) as usize].clone()), other.clone(),); self.separate(java_arguments.0, java_arguments.1) };
                        }
                    }
                    return;
                }
                switch_value if switch_value == String::from("SetStringObjectVariable") => {
                    let mut ownerLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.target(parameters[(0) as usize].clone());
                    let mut fieldName: String = self.indexedPath(parameters[(1) as usize].clone());
                    let mut prefix: String = (if (String::from("+") == parameters[(2) as usize].clone()) && jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(ownerLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), fieldName.clone()) { ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(ownerLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), fieldName.clone()); java_argument }).to_string() } else { String::from("") });
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(ownerLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), fieldName.clone(), crate::java_into_object(format!("{}{}", prefix, self.text(parameters[(3) as usize].clone()))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                switch_value if switch_value == String::from("SetNumberObjectVariable") || switch_value == String::from("ModVarObjet") => {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), parameters[(1) as usize].clone(), parameters[(2) as usize].clone(), parameters[(3) as usize].clone(),); self.assign4(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
                    return;
                }
                _ => {
                    
                }
            }
            if r#type.starts_with(&String::from("PrimitiveDrawing::")) {
                { let java_arguments = (r#type[((String::from("PrimitiveDrawing::").chars().count() as i32)) as usize..].to_string(), parameters.clone(),); self.draw(java_arguments.0, java_arguments.1) };
                return;
            }
            if ({ let java_value = ({ let java_value = (r#type == String::from("Montre")) || (r#type == String::from("Cache")); java_value }) || (r#type == String::from("Show")); java_value }) || (r#type == String::from("Hide")) {
                { let java_arguments = ((r#type == String::from("Montre")) || (r#type == String::from("Show")),); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(self.target(parameters[(0) as usize].clone())), java_arguments.0) };
                return;
            }
            let mut separator: i32 = r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1);
            if separator > 0 {
                let mut member: String = r#type[(separator + 2) as usize..].to_string();
                if member.starts_with(&String::from("SetProperty")) && (parameters.len() as i32) == 3 {
                    let mut behavior: String = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(parameters[(1) as usize].clone(), parameters[(1) as usize].clone()); java_argument }));
                    let mut path: String = { let java_arguments = (behavior.clone(), member[((String::from("SetProperty").chars().count() as i32)) as usize..].to_string(),); self.propertyPath(java_arguments.0, java_arguments.1) };
                    { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, path.clone(), crate::java_into_object(self.truth(parameters[(2) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return;
                }
                if member.starts_with(&String::from("SetProperty")) && (parameters.len() as i32) == 4 {
                    let mut behavior: String = crate::java::lang::Object::java_object_string(&({ let java_argument = jcall!(self.arguments).getOrDefault(parameters[(1) as usize].clone(), parameters[(1) as usize].clone()); java_argument }));
                    let mut path: String = { let java_arguments = (behavior.clone(), member[((String::from("SetProperty").chars().count() as i32)) as usize..].to_string(),); self.propertyPath(java_arguments.0, java_arguments.1) };
                    let mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(self.target(parameters[(0) as usize].clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
                    if (jcall!(self.variables).get(owner.clone(), path.clone())).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
                        { let java_receiver = self.variables.clone(); let java_arguments = (owner.clone(), path.clone(), crate::java_into_object(self.text(parameters[(3) as usize].clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    } else {
                        self.assign4(owner.clone(), path.clone(), parameters[(2) as usize].clone(), parameters[(3) as usize].clone());
                    }
                    return;
                }
                if (parameters.len() as i32) >= 4 && { let java_receiver = (parameters[(2) as usize]).clone(); let java_argument: crate::JavaObject = crate::java_into_object(String::from("=")); assert!(java_receiver.is_some(), "NullPointerException"); crate::java_object_equals(&java_receiver, &java_argument) } {
                    let mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = { let java_receiver = self.game.clone(); let java_arguments = (format!("{}{}", r#type.replace(&(String::from("::")).to_string(), &(String::from("__")).to_string()), String::from("GDNode")), crate::java_into_object(self.registry.clone()),); let java_result = jcall!(java_receiver).extensionNode(java_arguments.0, java_arguments.1); java_result };
                    let mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(self), crate::java_into_object(self.target(parameters[(0) as usize].clone())), crate::java_into_object(parameters[(1) as usize].clone()), crate::java_into_object(Some((self.number(parameters[(3) as usize].clone())) as f64))];
                    jcall!(node).processExtensionParams(objects.clone(), vec![0; (4) as usize], vec![0_i64; (4) as usize], vec![0.0_f32; (4) as usize]);
                    return;
                }
            }
            if r#type.starts_with(&format!("{}{}", self.extension, String::from("::"))) {
                self.dispatch(r#type.clone(), parameters.clone());
                return;
            }
            panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (format!("{}{}", String::from("Extension action "), r#type))));
        }
        

        // throws Exception
        pub fn setResult(&mut self, mut expression: String) {
            self.result = self.number(expression.clone());
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Frame GDInstructionOperands ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Frame GDInstructionOperands ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>));
        }
        this
    }
}
impl std::ops::Deref for Frame {
    type Target = GDInstructionOperands;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for Frame {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn for Frame {
    fn as_GDInstructionOperands(&self) -> &crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperands { &self.base }
    fn as_GDInstructionOperands_mut(&mut self) -> &mut crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperands { &mut self.base }
    fn countInstances(&mut self, mut name: String, mut picked: bool) -> i32 { Self::countInstances(self, name, picked) }
    fn collect(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) { Self::collect(self, name, list) }
    fn text(&mut self, mut value: String) -> String { Self::text(self, value) }
    fn number(&mut self, mut source: String) -> f64 { Self::number(self, source) }
}


