// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::java::lang::reflect::Array::Array;
use crate::java::text::NumberFormat::NumberFormat;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRichText::GDRichText;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use crate::java::lang::Character::*;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGlobals::GDGlobals;
use super::GDInstructionState::GDInstructionState;
use super::GDInstructionVariables::GDInstructionVariables;
use super::GDDialogueBox::GDDialogueBox;
use super::GDShopDialog::GDShopDialog;
use super::GDFieldPath::GDFieldPath;
use crate::org::allbinary::game::canvas::GDRecolorizer::Hsl;
use crate::org::allbinary::game::canvas::GDGlobals::Channel;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Resolve operands against the selected instance and the generated scene and game globals. 
pub struct GDInstructionOperands {
    pub scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>,
    pub game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>,
    pub state: Option<Rc<RefCell<GDInstructionState>>>,
    pub variables: Option<Rc<RefCell<GDInstructionVariables>>>,
    pub util: Option<Rc<RefCell<GDUtil>>>,
    pub arguments: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub selection: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub other: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub context: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>,
    pub selected: i32,
    pub nearestNode: i32,
    pub instanceFilters: Vec<i32>,
    pub pointerSource: bool,
    pub pointerSelection: String,
    pub countLayers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub positionFilters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub pointOffsetX: i32,
    pub pointOffsetY: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionOperands
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionOperands {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.scene, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.game, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.state, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.variables, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.util, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.arguments, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.selection, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.other, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.context, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.countLayers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.positionFilters, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.scene);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.game);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.state);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.variables);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.util);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.arguments);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.selection);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.other);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.context);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.countLayers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.positionFilters);
    }
}

pub static GDInstructionOperands_RANKS_PER_SUIT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 13);
pub static GDInstructionOperands_SUITS: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 4);
pub static GDInstructionOperands_GRID_NEIGHBORS: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("__Minesweeper.Neighbors"));
pub static GDInstructionOperands_NO_FILTERS: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![0; (0) as usize]);

impl GDInstructionOperands {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn cardColor(mut id: f64) -> String {
        return (if id <= ((2 * GDInstructionOperands_RANKS_PER_SUIT.with(Clone::clone) - 1) as f64) { String::from("Red") } else { String::from("Black") });
    }
    

    // throws Exception
    pub fn cardId(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> f64 {
        let mut path: String = format!("{}{}", format!("{}{}", String::from("__behavior."), behavior), String::from(".CardId"));
        if !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) {
            return 0.0;
        }
        return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn setCardId(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut id: f64) {
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", format!("{}{}", String::from("__behavior."), behavior), String::from(".CardId")), crate::java_into_object(id.clone()));
    }
    

    pub fn cardNumber(mut id: f64, mut member: String) -> f64 {
        if (String::from("Value") == member.clone()) {
            return id % ((GDInstructionOperands_RANKS_PER_SUIT.with(Clone::clone)) as f64);
        }
        if (String::from("SuiteId") == member.clone()) {
            return ((id / ((GDInstructionOperands_RANKS_PER_SUIT.with(Clone::clone)) as f64)) as f64).floor();
        }
        if (String::from("Id") == member.clone()) {
            return id.clone();
        }
        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unknown card property "), member))));
    }
    

    // throws Exception
    pub fn checkCard(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut r#type: String, mut behavior: String, mut expression: String) -> bool {
        let mut id: f64 = { let java_arguments = (layer.clone(), behavior.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cardId(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        if r#type.ends_with(&String::from("::CheckColor")) {
            return (GDInstructionOperands::cardColor(id.clone()) == { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
        }
        return ({ let java_value = GDInstructionOperands::cardNumber(id.clone(), r#type[(r#type.rfind(&String::from("::Check")).map(|index| index as i32).unwrap_or(-1) + 7) as usize..].to_string()); java_value }) == { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn sourceLayer(&mut self, mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        if self.pointerSource {
            {
                let java_list = (candidates).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if { let java_receiver = self.state.clone(); let java_arguments = (candidate.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                    return candidate.clone();
                }
                }
            }
        }
        if self.nearestNode >= 0 && jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).containsKey(crate::java_into_object(self.nearestNode.clone())) {
            let mut nearest: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).get(crate::java_into_object(self.nearestNode.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if jcall!(candidates).contains(crate::java::lang::JavaSelf::java_box_reference(nearest.clone())) {
                return nearest.clone();
            }
        }
        if ({ let java_value = self.selected < jcall!(self.selection).size(); java_value }) && { let java_receiver = candidates.clone(); let java_arguments = (crate::java_into_object(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))),); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result } {
            return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()));
        }
        for mut candidate in (self.context).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(candidate)) && jcall!(candidates).contains(crate::java::lang::JavaSelf::java_box_reference(candidate.clone())) {
                return candidate.clone();
            }
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(candidates).get(0));
    }
    

    pub fn addPositionFilter(&mut self, mut target: String, mut horizontal: bool, mut op: String, mut threshold: String, mut inverted: bool) {
        jcall!(self.positionFilters).add(crate::java::lang::JavaSelf::java_box_reference(PositionFilter::new(target.clone(), horizontal.clone(), op.clone(), threshold.clone(), inverted.clone())));
    }
    

    // throws Exception
    pub fn pickedCount(&mut self, mut target: String, mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> i32 {
        if jcall!(self.positionFilters).isEmpty() {
            return jcall!(candidates).size();
        }
        let mut count: i32 = 0;
        {
            let java_list = (candidates).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut picked: bool = true;
            {
                let java_list = (self.positionFilters).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut filter: Option<Rc<RefCell<PositionFilter>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if (({ let java_field = jcall!(filter).target.clone(); java_field }) == target.clone()) {
                    let mut position: f64 = (((if ({ let java_field = jcall!(filter).horizontal.clone(); java_field }) { jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() } else { jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() })) as f64);
                    if ({ let java_field = jcall!(filter).inverted.clone(); java_field }) == ({ let java_value = GDInstructionOperands::compare(position.clone(), ({ let java_field = jcall!(filter).op.clone(); java_field }).clone(), { let java_arguments = (({ let java_field = jcall!(filter).threshold.clone(); java_field }).clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_value }) {
                        picked = false;
                        break;
                    }
                }
                }
            }
            if picked {
                count += 1;
            }
            }
        }
        return count.clone();
    }
    

    // throws Exception
    pub fn countInstances(&mut self, mut target: String, mut picked: bool) -> i32 {
        if picked {
            { let java_arguments = (target.clone(), self.countLayers.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        } else {
            { let java_arguments = (target.clone(), self.countLayers.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collectScene(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        }
        return (if picked { { let java_arguments = (target.clone(), self.countLayers.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::pickedCount(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } } else { jcall!(self.countLayers).size() });
    }
    

    pub fn new_struct(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>) -> Self {
        let mut this = Self {
            scene: None,
            game: None,
            state: None,
            variables: None,
            util: None,
            arguments: None,
            selection: None,
            other: None,
            context: Vec::new(),
            selected: 0,
            nearestNode: 0,
            instanceFilters: Vec::new(),
            pointerSource: false,
            pointerSelection: String::new(),
            countLayers: None,
            positionFilters: None,
            pointOffsetX: 0,
            pointOffsetY: 0,
        };
        this.util = GDUtil::getInstance();
        this.arguments = HashMap::new();
        this.selection = ArrayList::new();
        this.other = ArrayList::new();
        this.context = vec![None; (0) as usize];
        this.nearestNode = -1;
        this.instanceFilters = GDInstructionOperands_NO_FILTERS.with(Clone::clone).clone();
        this.pointerSelection = String::from("");
        this.countLayers = ArrayList::new();
        this.positionFilters = ArrayList::new();
        this.scene = scene.clone();
        this.game = game.clone();
        this.state = { let java_value = (({ let java_field = jcall!(scene).as_GDSceneGlobals_mut().instructions.clone(); java_field })).clone(); java_value }.clone();
        this.variables = { let java_value = (({ let java_field = jcall!(this.state).variables.clone(); java_field })).clone(); java_value }.clone();
        this
    }

    pub fn new(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(scene, game))))
    }
    

    // throws Exception
    pub fn collect(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        { let java_arguments = (name.clone(), list.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collectScene(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        if ({ let java_value = !self.pointerSelection.is_empty(); java_value }) && (self.pointerSelection == name.clone()) {
            for n in (0..={ let java_bound = jcall!(list).size() - 1; java_bound }).rev() {
                if !{ let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(list).get(n.clone())); java_argument }, { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                    jcall!(list).removeIndex(n);
                }
            }
        }
        for mut node in (self.instanceFilters).clone() {
            jcall!(jcall!(self.state).picks(node.clone())).restrict(list.clone());
        }
    }
    

    // throws Exception
    pub fn copyGridFields(&mut self, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut fields: Vec<Vec<String>>) -> bool {
        if ({ let java_value = crate::java::lang::JavaSelf::java_is_null(&(source)) || crate::java::lang::JavaSelf::java_is_null(&(target)) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
            return false;
        }
        for mut field in (fields).clone() {
            if !(({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }) == field[(0) as usize].clone()) {
                continue;
            }
            let mut path: String = field[(1) as usize].clone();
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) { jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone()) } else { crate::java_into_object(field[(2) as usize].clone()) }));
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), path.clone(), value.clone());
        }
        return true;
    }
    

    // throws Exception
    pub fn collectScene(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        jcall!(list).clear();
        if jcall!(({ let java_field = jcall!(self.state).releasedGroups.clone(); java_field })).containsKey(crate::java_into_object(name.clone())) {
            let mut picked: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(({ let java_field = jcall!(self.state).releasedGroups.clone(); java_field })).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(picked)) } {
                jcall!(list).add(crate::java::lang::JavaSelf::java_box_reference(picked.clone()));
            }
            return;
        }
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone(), list.clone());
        if jcall!(list).isEmpty() {
            jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone(), list.clone());
        }
    }
    

    // throws Exception
    pub fn owner(&mut self, mut path: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        let mut dot: i32 = path.find('.').map(|index| index as i32).unwrap_or(-1);
        let mut bracket: i32 = path.find('[').map(|index| index as i32).unwrap_or(-1);
        let mut end: i32 = (if bracket < 0 { dot.clone() } else { (if dot < 0 { bracket.clone() } else { ((dot) as i32).min((bracket) as i32) }) });
        let mut root: String = (if end < 0 { path.clone() } else { path[(0) as usize..(end) as usize].to_string() });
        if ({ let java_value = !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), root.clone()); java_value }) && jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), root.clone()) {
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(self.game.clone());
        }
        return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(self.scene.clone());
    }
    

    pub fn unquote(mut value: String) -> String {
        if ({ let java_value = ({ let java_value = (value.chars().count() as i32) >= 2; java_value }) && value.starts_with(&String::from("\"")); java_value }) && value.ends_with(&String::from("\"")) {
            let mut literal: String = value[(1) as usize..((value.chars().count() as i32) - 1) as usize].to_string();
            if literal.find('\\').map(|index| index as i32).unwrap_or(-1) < 0 {
                return literal.clone();
            }
            let mut text: String = String::new();
            for i in (0..(literal.chars().count() as i32)) {
                let mut ch: char = literal.chars().nth((i.clone()) as usize).unwrap();
                if ch == '\\' && i + 1 < (literal.chars().count() as i32) {
                    let mut escaped: char = literal.chars().nth(({ i += 1; i }) as usize).unwrap();
                    if escaped != '\\' && escaped != '"' {
                        { let java_builder = &mut text; java_builder.push_str(&format!("{}", '\\')); };
                    }
                    { let java_builder = &mut text; java_builder.push_str(&format!("{}", escaped)); };
                } else {
                    { let java_builder = &mut text; java_builder.push_str(&format!("{}", ch)); };
                }
            }
            return (text).clone();
        }
        return value.clone();
    }
    

    pub fn compare(mut left: f64, mut op: String, mut right: f64) -> bool {
        match op {
            switch_value if switch_value == String::from("=") || switch_value == String::from("==") => {
                return left == right;
            }
            switch_value if switch_value == String::from("!=") || switch_value == String::from("<>") => {
                return left != right;
            }
            switch_value if switch_value == String::from("<") => {
                return left < right;
            }
            switch_value if switch_value == String::from("<=") => {
                return left <= right;
            }
            switch_value if switch_value == String::from(">") => {
                return left > right;
            }
            switch_value if switch_value == String::from(">=") => {
                return left >= right;
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Comparison "), op))));
            }
        }
    }
    

    pub fn expressionProperty(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut name: String) -> f64 {
        return GDInstructionOperands::property(anyType.clone(), name.clone());
    }
    

    pub fn halfExtent(mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut horizontal: bool) -> f64 {
        let mut width: f64 = (((if horizontal { ({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field }).clone() } else { ({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field }).clone() })) as f64);
        let mut height: f64 = (((if horizontal { ({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field }).clone() } else { ({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field }).clone() })) as f64);
        let mut angle: i32 = ((jcall!(anyType).Angle()) as i32) % 180;
        if angle == 0 {
            return width * 0.5;
        }
        if (angle.clone()).abs() == 90 {
            return height * 0.5;
        }
        let mut radians: f64 = ((angle.clone()) as f64).to_radians();
        return (({ let java_value = (((radians.clone()) as f64).cos()).abs() * width; java_value }) + (((radians.clone()) as f64).sin()).abs() * height) * 0.5;
    }
    

    pub fn edgeCoordinate(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut side: String) -> f64 {
        let mut horizontal: bool = (String::from("BoundingBoxLeft") == side.clone()) || (String::from("BoundingBoxRight") == side.clone());
        return ({ let java_value = GDInstructionOperands::property(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), side.clone()); java_value }) - ((((if horizontal { jcall!(layer).spriteOriginX() } else { jcall!(layer).spriteOriginY() }))) as f64);
    }
    

    pub fn movingCenter(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool) -> f64 {
        let mut origin: i32 = (if horizontal { jcall!(layer).spriteOriginX() } else { jcall!(layer).spriteOriginY() });
        if origin == 0 {
            return GDInstructionOperands::property(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), (if horizontal { String::from("BoundingBoxCenterX") } else { String::from("BoundingBoxCenterY") }));
        }
        return ((if horizontal { ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64) + ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5 } else { ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64) + ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5 })) - ((origin) as f64);
    }
    

    pub fn distanceToClosestEdge(mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut moving: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        let mut x: f64 = GDInstructionOperands::movingCenter(moving.clone(), true);
        let mut y: f64 = GDInstructionOperands::movingCenter(moving.clone(), false);
        let mut left: f64 = GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxLeft"));
        let mut right: f64 = GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxRight"));
        let mut top: f64 = GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxTop"));
        let mut bottom: f64 = GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxBottom"));
        if x >= left && x <= right && y >= top && y <= bottom {
            return ((((x - left) as f64).min((right - x) as f64)) as f64).min((((y - top) as f64).min((bottom - y) as f64)) as f64);
        }
        return ((x - ((left) as f64).max((((right) as f64).min((x) as f64)) as f64)) as f64).hypot((y - ((top) as f64).max((((bottom) as f64).min((y) as f64)) as f64)) as f64);
    }
    

    // throws Exception
    pub fn rectangleObjects(&mut self, mut name: String) {
        if (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
            jcall!(self.other).clear();
            { let java_receiver = self.other.clone(); let java_arguments = (crate::java_into_object({ let erased = (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }),); jcall!(java_receiver).add(java_arguments.0); };
        } else {
            { let java_arguments = (name.clone(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        }
    }
    

    pub fn property(mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut name: String) -> f64 {
        match name {
            switch_value if switch_value == String::from("Opacity") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().opacity.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("CurrentTime") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).time();
            }
            switch_value if switch_value == String::from("Duration") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).duration();
            }
            switch_value if switch_value == String::from("Volume") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).volume();
            }
            switch_value if switch_value == String::from("PlaybackSpeed") => {
                return 1.0;
            }
            switch_value if switch_value == String::from("Width") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("Height") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("X") => {
                return ((jcall!(anyType).X()) as f64);
            }
            switch_value if switch_value == String::from("Y") => {
                return ((jcall!(anyType).Y()) as f64);
            }
            switch_value if switch_value == String::from("BoundingBoxLeft") => {
                return ({ let java_value = ((jcall!(anyType).X()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_value }) - GDInstructionOperands::halfExtent(anyType.clone(), true);
            }
            switch_value if switch_value == String::from("BoundingBoxTop") => {
                return ({ let java_value = ((jcall!(anyType).Y()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5; java_value }) - GDInstructionOperands::halfExtent(anyType.clone(), false);
            }
            switch_value if switch_value == String::from("CenterX") || switch_value == String::from("BoundingBoxCenterX") => {
                return ((jcall!(anyType).X()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64) * (0.5 - ({ let java_field = jcall!(anyType).as_GDObject_mut().maskAnchorX.clone(); java_field }));
            }
            switch_value if switch_value == String::from("CenterY") || switch_value == String::from("BoundingBoxCenterY") => {
                return ((jcall!(anyType).Y()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64) * (0.5 - ({ let java_field = jcall!(anyType).as_GDObject_mut().maskAnchorY.clone(); java_field }));
            }
            switch_value if switch_value == String::from("BoundingBoxRight") => {
                return ({ let java_value = ((jcall!(anyType).X()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_value }) + GDInstructionOperands::halfExtent(anyType.clone(), true);
            }
            switch_value if switch_value == String::from("BoundingBoxBottom") => {
                return ({ let java_value = ((jcall!(anyType).Y()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5; java_value }) + GDInstructionOperands::halfExtent(anyType.clone(), false);
            }
            switch_value if switch_value == String::from("Animation") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("AnimationSpeedScale") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().timeScale.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("SpineObject::Animation") || switch_value == String::from("SpineObject::SpineObject::Animation") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().animationMixingDuration.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("ZOrder") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) - ({ let java_field = jcall!(anyType).as_GDObject_mut().placementDepthBase.clone(); java_field })) as f64);
            }
            switch_value if switch_value == String::from("Direction") => {
                return ((jcall!(anyType).directionOrAngle()) as f64);
            }
            switch_value if switch_value == String::from("ScaleX") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("ScaleY") => {
                return ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })) as f64).clone();
            }
            switch_value if switch_value == String::from("Angle") => {
                return ((jcall!(anyType).Angle()) as f64);
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Object property "), name))));
            }
        }
    }
    

    pub fn operator(mut expression: String, mut operators: String) -> i32 {
        let mut depth: i32 = 0;
        let mut last: i32 = -1;
        let mut quoted: bool = false;
        {
            let mut i: i32 = 0;
            while i < (expression.chars().count() as i32) {
                'java_next_N72744: {
            let mut ch: char = expression.chars().nth((i.clone()) as usize).unwrap();
            if quoted && ch == '\\' {
                i += 1;
                break 'java_next_N72744;
            }
            if ch == '"' {
                quoted = !quoted;
            }
            if quoted {
                break 'java_next_N72744;
            }
            if ch == '(' || ch == '[' {
                depth += 1;
            }
            if ch == ')' || ch == ']' {
                depth -= 1;
            }
            if depth < 0 {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unbalanced expression "), expression))));
            }
            if depth == 0 && operators.find(ch.clone()).map(|index| index as i32).unwrap_or(-1) >= 0 {
                let mut previous: i32 = i - 1;
                while previous >= 0 && (expression.chars().nth((previous.clone()) as usize).unwrap()).is_whitespace() {
                    previous -= 1;
                }
                if previous < 0 || String::from("+-*/(").find(expression.chars().nth((previous.clone()) as usize).unwrap()).map(|index| index as i32).unwrap_or(-1) >= 0 {
                    break 'java_next_N72744;
                }
                if ({ let java_value = previous > 0 && String::from("eE").find(expression.chars().nth((previous.clone()) as usize).unwrap()).map(|index| index as i32).unwrap_or(-1) >= 0; java_value }) && (expression.chars().nth((previous - 1) as usize).unwrap()).is_ascii_digit() && (ch == '+' || ch == '-') {
                    break 'java_next_N72744;
                }
                last = i.clone();
            }
                }
            i += 1;
            }
        }
        if depth != 0 || quoted {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unbalanced expression "), expression))));
        }
        return last.clone();
    }
    

    pub fn term(mut value: String) -> String {
        let mut term: String = value.trim().to_string();
        if term.starts_with(&String::from("this.gdUtil.")) {
            return term[((String::from("this.gdUtil.").chars().count() as i32)) as usize..].to_string();
        }
        if term.starts_with(&String::from("gdUtil.")) {
            return term[((String::from("gdUtil.").chars().count() as i32)) as usize..].to_string();
        }
        return term.clone();
    }
    

    pub fn path(mut value: String) -> String {
        let mut name: String = value.trim().to_string();
        if name.starts_with(&String::from("this.globals.")) {
            return name[((String::from("this.globals.").chars().count() as i32)) as usize..].to_string();
        }
        if name.starts_with(&String::from("this.gameGlobals.")) {
            return name[((String::from("this.gameGlobals.").chars().count() as i32)) as usize..].to_string();
        }
        if name.starts_with(&String::from("globals.")) {
            return name[((String::from("globals.").chars().count() as i32)) as usize..].to_string();
        }
        if name.starts_with(&String::from("gameGlobals.")) {
            return name[((String::from("gameGlobals.").chars().count() as i32)) as usize..].to_string();
        }
        if name.starts_with(&String::from("this.")) {
            return name[((String::from("this.").chars().count() as i32)) as usize..].to_string();
        }
        return name.clone();
    }
    

    // throws Exception
    pub fn scope(&mut self, mut expression: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if expression.starts_with(&String::from("this.gameGlobals.")) || expression.starts_with(&String::from("gameGlobals.")) {
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(self.game.clone());
        }
        if expression.starts_with(&String::from("this.")) || expression.starts_with(&String::from("globals.")) {
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(self.scene.clone());
        }
        return { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::owner(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn stringValue(mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> String {
        if crate::java::lang::Number::java_is_number(&(value)) {
            let mut number: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = (value).clone() /* as Number */;
            if ({ let java_value = crate::java::lang::Number::java_number_double(&(number)); java_value }) == ((crate::java::lang::Number::java_number_long(&(number))) as f64) {
                return (crate::java::lang::Number::java_number_long(&(number))).to_string();
            }
        }
        return crate::java::lang::Object::java_object_string(&(value));
    }
    

    // throws Exception
    pub fn variableText(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> String {
        let mut open: i32 = path.find('[').map(|index| index as i32).unwrap_or(-1);
        if ({ let java_value = open > 0 && path.ends_with(&String::from("]")); java_value }) && !path.contains(&String::from("][")) {
            let mut base: String = path[(0) as usize..(open) as usize].to_string();
            if jcall!(self.variables).has(owner.clone(), base.clone()) {
                let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(owner.clone(), base.clone());
                if crate::java::lang::Object::java_object_is_array(&(array)) {
                    let mut index: i32 = (({ let java_arguments = (path[(open + 1) as usize..((path.chars().count() as i32) - 1) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                    if index < 0 || index >= Array::getLength(array.clone()) {
                        return String::from("");
                    }
                    return GDInstructionOperands::stringValue({ let java_argument = crate::java_into_object(Array::get(array.clone(), index.clone())); java_argument });
                }
            }
        }
        if !jcall!(self.variables).has(owner.clone(), path.clone()) {
            return String::from("");
        }
        return GDInstructionOperands::stringValue({ let java_argument = crate::java_into_object(jcall!(self.variables).get(owner.clone(), path.clone())); java_argument });
    }
    

    pub fn channel(mut hue: f64, mut saturation: f64, mut lightness: f64, mut offset: i32) -> i32 {
        let mut k: f64 = (((offset) as f64) + hue / 30.0) % 12.0;
        let mut amplitude: f64 = saturation * ((lightness) as f64).min((1.0 - lightness) as f64);
        let mut factor: f64 = ((-1) as f64).max((((1) as f64).min((((k - 3.0) as f64).min((9.0 - k) as f64)) as f64)) as f64);
        return ((((255.0 * (lightness - amplitude * factor)) as f64).round() as i64) as i32);
    }
    

    // throws Exception
    pub fn rgbMean(&mut self, mut arguments: String) -> String {
        let mut last: i32 = GDInstructionOperands::operator(arguments.clone(), String::from(","));
        let mut first: i32 = GDInstructionOperands::operator(arguments[(0) as usize..(last) as usize].to_string(), String::from(","));
        let mut low: i32 = GDRichText::rgb({ let java_arguments = (arguments[(0) as usize..(first) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
        let mut high: i32 = GDRichText::rgb({ let java_arguments = (arguments[(first + 1) as usize..(last) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
        let mut ratio: f64 = { let java_arguments = (arguments[(last + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        let mut color: String = String::new();
        for shift in (0..=16).rev().step_by((8) as usize) {
            if shift < 16 {
                { let java_builder = &mut color; java_builder.push_str(&format!("{}", ';')); };
            }
            let mut a: i32 = (((((low) as u32) >> (shift)) as i32)) & 255;
            let mut b: i32 = (((((high) as u32) >> (shift)) as i32)) & 255;
            { let java_builder = &mut color; java_builder.push_str(&format!("{}", ((0) as i32).max((((255) as i32).min((((((((a) as f64) + ratio * (((b - a)) as f64)) as f64).round() as i64) as i32)) as i32)) as i32))); };
        }
        return (color).clone();
    }
    

    // throws Exception
    pub fn hslToRgb(&mut self, mut arguments: String) -> String {
        let mut last: i32 = GDInstructionOperands::operator(arguments.clone(), String::from(","));
        if last <= 0 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Expected HSL components"))));
        }
        let mut first: i32 = GDInstructionOperands::operator(arguments[(0) as usize..(last) as usize].to_string(), String::from(","));
        if first <= 0 || GDInstructionOperands::operator(arguments[(0) as usize..(first) as usize].to_string(), String::from(",")) >= 0 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Expected three HSL components"))));
        }
        let mut hue: f64 = (({ let java_arguments = (arguments[(0) as usize..(first) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) % 360.0 + 360.0) % 360.0;
        let mut saturation: f64 = ({ let java_value = ((0) as f64).max((((100) as f64).min(({ let java_arguments = (arguments[(first + 1) as usize..(last) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64)) as f64); java_value }) / 100.0;
        let mut lightness: f64 = ({ let java_value = ((0) as f64).max((((100) as f64).min(({ let java_arguments = (arguments[(last + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64)) as f64); java_value }) / 100.0;
        return format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 0), String::from(";")), GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 8)), String::from(";")), GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 4));
    }
    

    // throws Exception
    pub fn cameraLayer(&mut self, mut arguments: String) -> String {
        let mut comma: i32 = GDInstructionOperands::operator(arguments.clone(), String::from(","));
        return { let java_arguments = ((if comma < 0 { arguments.clone() } else { arguments[(0) as usize..(comma) as usize].to_string() }),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn structurePath(&mut self, mut raw: String) -> String {
        let mut path: String = GDInstructionOperands::path(raw.clone());
        let mut result: String = String::new();
        let mut start: i32 = 0;
        let mut open: i32 = path.find('[').map(|index| index as i32).unwrap_or(-1);
        while open >= 0 {
            let mut end: i32 = { let java_from = (open).max(0) as usize; path.get(java_from..).and_then(|java_rest| java_rest.find(']')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
            if end == -1 {
                return path.clone();
            }
            let mut identifier: String = path[(open + 1) as usize..(end) as usize].to_string();
            let mut base: String = path[(0) as usize..(open) as usize].to_string();
            let mut arrayOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_arguments = (base.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::owner(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            if ({ let java_value = start == 0 && jcall!(self.variables).has(arrayOwner.clone(), base.clone()); java_value }) && crate::java::lang::Object::java_object_is_array(&(jcall!(self.variables).get(arrayOwner.clone(), base.clone()))) {
                { let java_builder = &mut result; java_builder.push_str(&format!("{}", base)); java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", (({ let java_arguments = (identifier.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32))); };
            } else if ({ let java_value = identifier.find('.').map(|index| index as i32).unwrap_or(-1) > 0; java_value }) && !identifier.starts_with(&String::from("\"")) {
                { let java_builder = &mut jcall!(result).append(path.clone(), start.clone(), open.clone()); java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", { let java_arguments = (identifier.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) })); };
            } else if jcall!(self.arguments).containsKey(crate::java_into_object(identifier.clone())) {
                { let java_builder = &mut jcall!(result).append(path.clone(), start.clone(), open.clone()); java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", jcall!(self.arguments).get(crate::java_into_object(identifier.clone())))); };
            } else if identifier.starts_with(&String::from("\"")) || identifier.ends_with(&String::from(")")) {
                { let java_builder = &mut jcall!(result).append(path.clone(), start.clone(), open.clone()); java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", { let java_arguments = (identifier.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) })); };
            } else {
                { let java_builder = &mut jcall!(result).append(path.clone(), start.clone(), open.clone()); java_builder.push_str(&format!("{}", '.')); java_builder.push_str(&format!("{}", identifier)); };
            }
            start = end + 1;
            open = { let java_value = ({ let java_from = (start).max(0) as usize; path.get(java_from..).and_then(|java_rest| java_rest.find('[')).map(|index| (index + java_from) as i32).unwrap_or(-1) }).clone(); java_value };
        }
        return jcall!(result).append({ let java_argument = path[(start.clone()) as usize..].to_string(); java_argument }).toString();
    }
    

    // throws Exception
    pub fn objectText(&mut self, mut name: String, mut field: String) -> String {
        { let java_arguments = (name.clone(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        if jcall!(self.other).isEmpty() {
            return String::from("");
        }
        let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        return (if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), field.clone()) { { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(owner.clone()), field.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } } else { String::from("") });
    }
    

    // throws Exception
    pub fn choose(&mut self, mut argument: String) -> String {
        let mut choices: Vec<String> = { let java_arguments = (argument.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }.split(&String::from(",")).map(String::from).collect::<Vec<String>>();
        return choices[(jcall!(self.util).Random((choices.len() as i32) - 1)) as usize].clone();
    }
    

    pub fn parseChoice(mut raw: String) -> f64 {
        let mut value: String = raw.trim().to_string();
        let mut index: i32 = (if value.starts_with(&String::from("+")) || value.starts_with(&String::from("-")) { 1 } else { 0 });
        let mut start: i32 = index.clone();
        while ({ let java_value = ({ let java_value = index < (value.chars().count() as i32); java_value }) && value.chars().nth((index.clone()) as usize).unwrap() >= '0'; java_value }) && value.chars().nth((index.clone()) as usize).unwrap() <= '9' {
            index += 1;
        }
        let mut digits: i32 = index - start;
        if ({ let java_value = index < (value.chars().count() as i32); java_value }) && value.chars().nth((index.clone()) as usize).unwrap() == '.' {
            index += 1;
            while ({ let java_value = ({ let java_value = index < (value.chars().count() as i32); java_value }) && value.chars().nth((index.clone()) as usize).unwrap() >= '0'; java_value }) && value.chars().nth((index.clone()) as usize).unwrap() <= '9' {
                index += 1;
                digits += 1;
            }
        }
        if digits == 0 {
            return f64::NAN.clone();
        }
        if ({ let java_value = index < (value.chars().count() as i32); java_value }) && (({ let java_value = value.chars().nth((index.clone()) as usize).unwrap() == 'E'; java_value }) || value.chars().nth((index.clone()) as usize).unwrap() == 'e') {
            let mut exp: i32 = { let value = index; index += 1; value };
            if ({ let java_value = index < (value.chars().count() as i32); java_value }) && (({ let java_value = value.chars().nth((index.clone()) as usize).unwrap() == '-'; java_value }) || value.chars().nth((index.clone()) as usize).unwrap() == '+') {
                index += 1;
            }
            let mut after: i32 = index.clone();
            while ({ let java_value = ({ let java_value = index < (value.chars().count() as i32); java_value }) && value.chars().nth((index.clone()) as usize).unwrap() >= '0'; java_value }) && value.chars().nth((index.clone()) as usize).unwrap() <= '9' {
                index += 1;
            }
            if index == after {
                index = exp.clone();
            }
        }
        return value[(0) as usize..(index) as usize].to_string().parse::<f64>().unwrap();
    }
    

    pub fn digits(&mut self, mut value: i64, mut size: i32) -> String {
        let mut text: String = (value.clone()).to_string();
        return (if (text.chars().count() as i32) < size { format!("{}{}", String::from("000")[(0) as usize..(size - (text.chars().count() as i32)) as usize].to_string(), text) } else { text.clone() });
    }
    

    // throws Exception
    pub fn text(&mut self, mut value: String) -> String {
        let mut expression: String = GDInstructionOperands::term(value.clone());
        if expression.is_empty() || (expression == String::from("EMPTY_STRING")) {
            return String::from("");
        }
        let mut plus: i32 = GDInstructionOperands::operator(expression.clone(), String::from("+"));
        if plus > 0 {
            return format!("{}{}", { let java_arguments = (expression[(0) as usize..(plus) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }, { let java_arguments = (expression[(plus + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
        }
        if expression.starts_with(&String::from("\"")) {
            return GDInstructionOperands::unquote(expression.clone());
        }
        if expression.ends_with(&String::from(".ClickedButtonId()")) {
            let mut objectName: String = GDInstructionOperands::path(expression[(0) as usize..(expression.find(&String::from(".ClickedButtonId()")).map(|index| index as i32).unwrap_or(-1)) as usize].to_string());
            return jcall!(({ let java_field = jcall!(self.state).titleClicks.clone(); java_field })).getOrDefault(objectName.clone(), String::from(""));
        }
        let mut open: i32 = expression.find('(').map(|index| index as i32).unwrap_or(-1);
        if open >= 0 && expression.ends_with(&String::from(")")) {
            let mut function: String = expression[(0) as usize..(open) as usize].to_string();
            let mut arg: String = expression[(open + 1) as usize..((expression.chars().count() as i32) - 1) as usize].to_string().trim().to_string();
            if function.starts_with(&String::from("DialogueTree::")) {
                let mut operation: String = GDInstructionOperands::term(function[((String::from("DialogueTree::").chars().count() as i32)) as usize..].to_string());
                if (String::from("Option") == operation.clone()) {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).dialogue.clone(); java_field }).clone(); let java_arguments = ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).option(java_arguments.0); java_result };
                }
                if (String::from("OptionsCount") == operation.clone()) {
                    return (jcall!(({ let java_field = jcall!(self.state).dialogue.clone(); java_field })).optionCount()).to_string();
                }
                return { let java_receiver = ({ let java_field = jcall!(self.state).dialogue.clone(); java_field }).clone(); let java_arguments = (operation.clone(), GDInstructionOperands::unquote(arg.clone()),); let java_result = jcall!(java_receiver).expression(java_arguments.0, java_arguments.1); java_result };
            }
            if ({ let java_value = ({ let java_value = function.ends_with(&String::from(".PickedChoice")) || function.ends_with(&String::from(".FocusedChoice")); java_value }) || function.ends_with(&String::from(".Speaker")); java_value }) || function.ends_with(&String::from(".Portrait")) {
                { let java_arguments = (function[(0) as usize..(function.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                if !jcall!(self.other).isEmpty() {
                    let mut r#box: Option<Rc<RefCell<GDDialogueBox>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().dialogueBox.clone(); java_field }).clone();
                    if !match (&r#box, &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        if function.ends_with(&String::from(".PickedChoice")) {
                            return { let java_receiver = r#box.clone(); let java_arguments = (jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).picked(java_arguments.0); java_result };
                        }
                        if function.ends_with(&String::from(".FocusedChoice")) {
                            return jcall!(r#box).focusedChoice();
                        }
                        if function.ends_with(&String::from(".Speaker")) {
                            return jcall!(r#box).speaker();
                        }
                        return jcall!(r#box).portrait();
                    }
                }
            }
            if ({ let java_value = function.ends_with(&String::from(".SelectedItem")) || function.ends_with(&String::from(".LockedItemChoice")); java_value }) || function.ends_with(&String::from(".FocusedItem")) {
                { let java_arguments = (function[(0) as usize..(function.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                if jcall!(self.other).isEmpty() {
                    return String::from("");
                }
                let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                if !match (&({ let java_field = jcall!(owner).as_GDGameLayer_mut().characterSelector.clone(); java_field }), &crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    if function.ends_with(&String::from(".LockedItemChoice")) {
                        return jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().characterSelector.clone(); java_field })).lockedChoice();
                    }
                    if function.ends_with(&String::from(".FocusedItem")) {
                        return jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().characterSelector.clone(); java_field })).focused();
                    }
                    return jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().characterSelector.clone(); java_field })).selected();
                }
                return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("SelectedItemId"),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
            if ({ let java_value = function.ends_with(&String::from(".ItemIcon")) || function.ends_with(&String::from(".EquippedItem")); java_value }) || function.ends_with(&String::from(".FailureReason")) {
                { let java_arguments = (function[(0) as usize..(function.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                if jcall!(self.other).isEmpty() {
                    return String::from("");
                }
                let mut shop: Option<Rc<RefCell<GDShopDialog>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).as_GDGameLayer_mut().shop.clone(); java_field }).clone();
                if function.ends_with(&String::from(".FailureReason")) {
                    return jcall!(shop).failure();
                }
                return (if function.ends_with(&String::from(".ItemIcon")) { { let java_receiver = shop.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).image(java_arguments.0); java_result } } else { { let java_receiver = shop.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).equipped(java_arguments.0); java_result } });
            }
            if (function == String::from("SettingsDialog::ChoiceValue")) || (function == String::from("SettingsDialog::this.gdUtil.ChoiceValue")) {
                return { let java_receiver = ({ let java_field = jcall!(self.state).dialogs.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).label(java_arguments.0); java_result };
            }
            if function.contains(&String::from(".Swipe::")) && function.ends_with(&String::from("Average4Direction")) {
                return jcall!(({ let java_field = jcall!(self.state).objectSwipe.clone(); java_field })).average(false);
            }
            if function.contains(&String::from(".Swipe::")) && function.ends_with(&String::from("Average8Direction")) {
                return jcall!(({ let java_field = jcall!(self.state).objectSwipe.clone(); java_field })).average(true);
            }
            match function {
                switch_value if switch_value == String::from("") => {
                    return { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                switch_value if switch_value == String::from("FileSystem.DesktopPath") || switch_value == String::from("FileSystem::DesktopPath") || switch_value == String::from("FileSystem::this.gdUtil.DesktopPath") => {
                    return jcall!(GDDirectories::GDDirectories::getInstance()).desktopPath();
                }
                switch_value if switch_value == String::from("FileSystem.DocumentsPath") || switch_value == String::from("FileSystem::DocumentsPath") || switch_value == String::from("FileSystem::this.gdUtil.DocumentsPath") => {
                    return jcall!(GDDirectories::GDDirectories::getInstance()).documentsPath();
                }
                switch_value if switch_value == String::from("FileSystem.PathDelimiter") || switch_value == String::from("FileSystem::PathDelimiter") || switch_value == String::from("FileSystem::this.gdUtil.PathDelimiter") => {
                    return (FileSystem::PathDelimiter()).to_string();
                }
                switch_value if switch_value == String::from("LastPressedKey") => {
                    return jcall!(self.state).lastPressedKey();
                }
                switch_value if switch_value == String::from("Toolbar::SelectedTool") || switch_value == String::from("Toolbar::this.gdUtil.SelectedTool") => {
                    return ({ let java_field = jcall!(self.state).selectedTool.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("NewLine") => {
                    return String::from("\n");
                }
                switch_value if switch_value == String::from("GetArgumentAsString") => {
                    return GDInstructionOperands::stringValue({ let java_argument = crate::java_into_object({ let java_receiver = self.arguments.clone(); let java_arguments = (GDInstructionOperands::unquote(arg.clone()), String::from(""),); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }); java_argument });
                }
                switch_value if switch_value == String::from("VariableString") => {
                    return { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, (if arg.contains(&String::from("[")) { { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) } } else { GDInstructionOperands::path(arg.clone()) }),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("GlobalVariableString") => {
                    let mut globalTextPath: String = (if arg.contains(&String::from("][")) || arg.contains(&String::from(".")) { { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) } } else { GDInstructionOperands::path(arg.clone()) });
                    if jcall!(({ let java_field = jcall!(self.game).as_GDGlobals_mut().implicitStructureStrings.clone(); java_field })).containsKey(crate::java_into_object(globalTextPath.clone())) {
                        return jcall!(({ let java_field = jcall!(self.game).as_GDGlobals_mut().implicitStructureStrings.clone(); java_field })).get(crate::java_into_object(globalTextPath.clone()));
                    }
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), globalTextPath.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("Choose::RandomString") || switch_value == String::from("Choose::this.gdUtil.RandomString") => {
                    return { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::choose(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                switch_value if switch_value == String::from("ArrayTools::Join") || switch_value == String::from("ArrayTools::this.gdUtil.Join") => {
                    let mut comma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut source: String = arg[(0) as usize..(comma) as usize].to_string().trim().to_string();
                    let mut values: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (source.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, { let java_argument = GDInstructionOperands::path(source.clone()); java_argument },); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                    if !((values).is_some() /* instanceof  */) {
                        return String::from("");
                    }
                    return String::join({ let java_arguments = (arg[(comma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }, { let java_object = (values).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<String>>().cloned().expect("ClassCastException")).unwrap_or_default() });
                }
                switch_value if switch_value == String::from("SubStr") => {
                    let mut end: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut split: i32 = GDInstructionOperands::operator(arg[(0) as usize..(end) as usize].to_string(), String::from(","));
                    let mut original: String = { let java_arguments = (arg[(0) as usize..(split) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    let mut begin: i32 = (((original.chars().count() as i32)) as i32).min((((0) as i32).max(((({ let java_arguments = (arg[(split + 1) as usize..(end) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32)) as i32)) as i32);
                    let mut length: i32 = ((0) as i32).max(((({ let java_arguments = (arg[(end + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32)) as i32);
                    return original[(begin) as usize..(begin + ((length) as i32).min(((original.chars().count() as i32) - begin) as i32)) as usize].to_string();
                }
                switch_value if switch_value == String::from("VoiceRecognition::RetrieveStatus") || switch_value == String::from("VoiceRecognition::this.gdUtil.RetrieveStatus") => {
                    return jcall!(({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field })).status();
                }
                switch_value if switch_value == String::from("VoiceRecognition::RetrieveError") || switch_value == String::from("VoiceRecognition::this.gdUtil.RetrieveError") => {
                    return jcall!(({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field })).error();
                }
                switch_value if switch_value == String::from("VoiceRecognition::RetrievetResultText") || switch_value == String::from("VoiceRecognition::this.gdUtil.RetrievetResultText") => {
                    return jcall!(({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field })).result();
                }
                switch_value if switch_value == String::from("Gamepads::this.gdUtil.GamepadType") => {
                    return { let java_receiver = self.state.clone(); let java_arguments = ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).gamepadType(java_arguments.0); java_result };
                }
                switch_value if switch_value == String::from("Gamepads::this.gdUtil.LastButtonString") => {
                    let mut layoutComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(layoutComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_arguments = (arg[(layoutComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).lastGamepadButton(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("CommonUtils::this.gdUtil.ToLocaleString") => {
                    return jcall!(NumberFormat::getNumberInstance()).format({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
                }
                switch_value if switch_value == String::from("TimeFormatter::ClipTime") || switch_value == String::from("TimeFormatter::this.gdUtil.ClipTime") => {
                    {
                        let mut seconds: i64 = ((0_i64) as i64).max(((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).round() as i64) as i64);
                        let mut partial: String = format!("{}{}", format!("{}{}", { let java_arguments = (seconds / 60_i64 % 60_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }, String::from(":")), { let java_arguments = (seconds % 60_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) });
                        return (if seconds < 3600_i64 { partial.clone() } else { format!("{}{}", format!("{}{}", { let java_arguments = (seconds / 3600_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }, String::from(":")), partial) });
                    }
                }
                switch_value if switch_value == String::from("TimeFormatter::this.gdUtil.SecondsToHHMMSS000") => {
                    let mut millis: i64 = { let x = ((((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) * 1000.0)) as i64)) as i64; let y = (86400000_i64) as i64; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
                    let mut clock: String = format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", { let java_arguments = (millis / 3600000_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }, String::from(":")), { let java_arguments = (millis / 60000_i64 % 60_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }), String::from(":")), { let java_arguments = (millis / 1000_i64 % 60_i64, 2,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }), String::from(".")), { let java_arguments = (millis % 1000_i64, 3,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::digits(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) });
                    return (if millis < 3600000_i64 { clock[(3) as usize..].to_string() } else { clock.clone() });
                }
                switch_value if switch_value == String::from("PlayerAuthentication::this.gdUtil.Username") => {
                    return String::from("");
                }
                switch_value if switch_value == String::from("SwipeGesture::Layer") || switch_value == String::from("SwipeGesture::this.gdUtil.Layer") => {
                    return ({ let java_field = jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).layer.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("LargeNumberToString") || switch_value == String::from("ToString") => {
                    return GDInstructionOperands::stringValue(crate::java_into_object({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }));
                }
                switch_value if switch_value == String::from("PlayingCard::Color") || switch_value == String::from("PlayingCard::this.gdUtil.Color") => {
                    return GDInstructionOperands::cardColor({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
                }
                switch_value if switch_value == String::from("ColorConversion::HslToRgb") || switch_value == String::from("ColorConversion::this.gdUtil.HslToRgb") => {
                    return { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::hslToRgb(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                switch_value if switch_value == String::from("ColorConversion::RgbMean") || switch_value == String::from("ColorConversion::this.gdUtil.RgbMean") => {
                    return { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::rgbMean(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                _ => {
                    if function.ends_with(&String::from(".VariableString")) && self.selected < jcall!(self.selection).size() {
                        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                        if (function == format!("{}{}", ({ let java_field = jcall!(anyType).as_GDObject_mut().name.clone(); java_field }), String::from(".VariableString"))) {
                            return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), GDInstructionOperands::path(arg.clone()),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        }
                    }
                    if function.ends_with(&String::from(".AnimationName")) {
                        { let java_arguments = (function[(0) as usize..(({ let java_value = (function.chars().count() as i32); java_value }) - (String::from(".AnimationName").chars().count() as i32)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        if jcall!(self.other).isEmpty() {
                            return String::from("");
                        }
                        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                        return { let java_receiver = anyType.clone(); let java_arguments = (({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result };
                    }
                    if function.ends_with(&String::from(".ObjectName")) {
                        { let java_arguments = (function[(0) as usize..(({ let java_value = (function.chars().count() as i32); java_value }) - (String::from(".ObjectName").chars().count() as i32)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        return (if jcall!(self.other).isEmpty() { String::from("") } else { ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone() });
                    }
                    if function.ends_with(&String::from(".String")) {
                        { let java_arguments = (function[(0) as usize..(({ let java_value = (function.chars().count() as i32); java_value }) - (String::from(".String").chars().count() as i32)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        return (if jcall!(self.other).isEmpty() { String::from("") } else { jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).Text() });
                    }
                    if function.ends_with(&String::from("GDGameLayer.Text")) {
                        { let java_arguments = (function[(0) as usize..(({ let java_value = (function.chars().count() as i32); java_value }) - (String::from("GDGameLayer.Text").chars().count() as i32)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        return (if jcall!(self.other).isEmpty() { String::from("") } else { jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).Text() });
                    }
                    if function.ends_with(&String::from(".VariableString")) {
                        return { let java_arguments = (function[(0) as usize..(function.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(), arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::objectText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    }
                    if function.ends_with(&String::from(".Animation::Name")) || function.ends_with(&String::from(".Animation::this.gdUtil.Name")) {
                        { let java_arguments = (function[(0) as usize..(function.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        if jcall!(self.other).isEmpty() {
                            return String::from("");
                        }
                        let mut animated: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                        return { let java_receiver = animated.clone(); let java_arguments = (({ let java_field = jcall!(animated).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result };
                    }
                    if function.ends_with(&String::from(".AnimationName")) {
                        { let java_arguments = (function[(0) as usize..(({ let java_value = (function.chars().count() as i32); java_value }) - (String::from(".AnimationName").chars().count() as i32)) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        if jcall!(self.other).isEmpty() {
                            return String::from("");
                        }
                        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                        return { let java_receiver = anyType.clone(); let java_arguments = (({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result };
                    }
                    if function.ends_with(&String::from(".ObjectName")) {
                        if !({ let java_field = jcall!(self.state).clickedObject.clone(); java_field }).is_empty() {
                            return ({ let java_field = jcall!(self.state).clickedObject.clone(); java_field }).clone();
                        }
                        { let java_arguments = (function[(0) as usize..((function.chars().count() as i32) - 11) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        return (if jcall!(self.other).isEmpty() { String::from("") } else { ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone() });
                    }
                    if function.ends_with(&String::from(".Layer")) {
                        let mut name: String = function[(0) as usize..((function.chars().count() as i32) - 6) as usize].to_string();
                        if (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
                            return ({ let java_field = jcall!(({ let java_field = jcall!(({ let erased = (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) })).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
                        }
                        if ({ let java_value = self.selected < jcall!(self.selection).size(); java_value }) && (name == ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()) {
                            return ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
                        }
                        { let java_arguments = (name.clone(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        return (if jcall!(self.other).isEmpty() { String::from("") } else { ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone() });
                    }
                    return GDInstructionOperands::stringValue(crate::java_into_object({ let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }));
                }
            }
        }
        if jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).containsKey(crate::java_into_object(expression.clone())) {
            return GDInstructionOperands::stringValue({ let java_argument = crate::java_into_object(jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).get(crate::java_into_object(expression.clone()))); java_argument });
        }
        if jcall!(self.arguments).containsKey(crate::java_into_object(expression.clone())) {
            return GDInstructionOperands::stringValue({ let java_argument = crate::java_into_object(jcall!(self.arguments).get(crate::java_into_object(expression.clone()))); java_argument });
        }
        let mut name: String = GDInstructionOperands::path(expression.clone());
        let mut separator: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
        if ({ let java_value = ({ let java_value = separator > 0 && !expression.starts_with(&String::from("this.")); java_value }) && !expression.starts_with(&String::from("globals.")); java_value }) && !expression.starts_with(&String::from("gameGlobals.")) {
            { let java_arguments = (expression[(0) as usize..(separator) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            if !jcall!(self.other).isEmpty() {
                let mut data: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut property: String = expression[(separator + 1) as usize..].to_string();
                let mut arrayStart: i32 = property.find('[').map(|index| index as i32).unwrap_or(-1);
                if ({ let java_value = arrayStart > 0 && property.ends_with(&String::from("]")); java_value }) && { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(data.clone()), property[(0) as usize..(arrayStart) as usize].to_string(),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result } {
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(data.clone()), property.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(data.clone()), property.clone()) {
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(data.clone()), property.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
            }
        }
        let mut bracket: i32 = name.find('[').map(|index| index as i32).unwrap_or(-1);
        if ({ let java_value = bracket > 0 && name.ends_with(&String::from("]")); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (name.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::owner(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, { let java_argument = name[(0) as usize..(bracket) as usize].to_string(); java_argument },); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value }) {
            return { let java_arguments = (crate::java_into_object({ let java_arguments = (name.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::owner(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }), name.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        }
        let mut close: i32 = { let java_from = (bracket + 1).max(0) as usize; name.get(java_from..).and_then(|java_rest| java_rest.find(&String::from("]."))).map(|index| (index + java_from) as i32).unwrap_or(-1) };
        if bracket > 0 && close > bracket {
            let mut index: i32 = (({ let java_arguments = (name[(bracket + 1) as usize..(close) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
            let mut field: String = format!("{}{}", format!("{}{}", name[(0) as usize..(bracket + 1) as usize].to_string(), index), name[(close.clone()) as usize..].to_string());
            if jcall!(({ let java_field = jcall!(self.state).structureStrings.clone(); java_field })).containsKey(crate::java_into_object(field.clone())) {
                return jcall!(({ let java_field = jcall!(self.state).structureStrings.clone(); java_field })).get(crate::java_into_object(field.clone()));
            }
            let mut childPath: String = { let java_arguments = (field.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            let mut childOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            if jcall!(self.variables).has(childOwner.clone(), childPath.clone()) {
                return { let java_arguments = (childOwner.clone(), childPath.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
        }
        let mut scope: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        if jcall!(self.variables).has(scope.clone(), name.clone()) {
            return { let java_arguments = (scope.clone(), name.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::variableText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        }
        let mut field: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
        if field > 0 && Character::Character::isJavaIdentifierStart(expression.chars().nth((0) as usize).unwrap()) {
            return { let java_arguments = ({ let java_argument = expression[(0) as usize..(field) as usize].to_string(); java_argument }, expression[(field + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::objectText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        }
        return expression.clone();
    }
    

    // throws Exception
    pub fn numericVariable(&mut self, mut scope: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> f64 {
        if crate::java::lang::JavaSelf::java_erased_reference_equals(&(scope), &(self.scene)) && jcall!(({ let java_field = jcall!(self.state).sliderNumbers.clone(); java_field })).containsKey(crate::java_into_object(path.clone())) {
            return jcall!(({ let java_field = jcall!(self.state).sliderNumbers.clone(); java_field })).get(crate::java_into_object(path.clone()));
        }
        if !jcall!(self.variables).has(scope.clone(), path.clone()) {
            return 0.0;
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(scope.clone(), path.clone());
        if crate::java::lang::Number::java_is_number(&(value)) {
            return crate::java::lang::Number::java_number_double(&(((value).clone() /* as Number */)));
        }
        if (value).is_some() /* instanceof Boolean */ {
            return (((if jcall!(true).equals(value.clone()) { 1 } else { 0 })) as f64);
        }
        let mut literal: String = { let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }.trim().to_string();
        if literal.is_empty() {
            return 0.0;
        }
        return literal.clone().parse::<f64>().unwrap();
    }
    

    // throws Exception
    pub fn behaviorValue(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut function: String, mut argument: String) -> f64 {
        let mut method: String = function.replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string());
        if method.contains(&String::from(".PlayingCard::")) {
            return GDInstructionOperands::cardNumber({ let java_argument = { let java_arguments = (layer.clone(), String::from("PlayingCard"),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cardId(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }; java_argument }, { let java_argument = method[(method.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string(); java_argument });
        }
        if method.ends_with(&String::from("::AimingAngle")) {
            return jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (method[(method.find('.').map(|index| index as i32).unwrap_or(-1) + 1) as usize..(method.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1)) as usize].to_string(),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).angle();
        }
        if method.ends_with(&String::from(".PathPainter::IntersectionX")) || method.ends_with(&String::from(".PathPainter::IntersectionY")) {
            if jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).containsKey(layer.clone()) {
                let mut path: Option<Rc<RefCell<GDFieldPath>>> = jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).get(layer.clone());
                return (if method.ends_with(&String::from("IntersectionX")) { ({ let java_field = jcall!(path).hitX.clone(); java_field }).clone() } else { ({ let java_field = jcall!(path).hitY.clone(); java_field }).clone() });
            }
            let mut field: String = format!("{}{}", String::from("__behavior.PathPainter.MarchingSquare"), method[(method.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string());
            if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone()) {
                return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
        }
        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unknown behavior expression "), function))));
    }
    

    // throws Exception
    pub fn groupCenter(&mut self, mut group: String, mut horizontal: bool) -> f64 {
        let mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (group.trim().to_string(), layers.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        let mut min: f64 = f64::INFINITY.clone();
        let mut max: f64 = f64::NEG_INFINITY.clone();
        {
            let java_list = (layers).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            min = { let java_value = (((min) as f64).min((GDInstructionOperands::property(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), (if horizontal { String::from("BoundingBoxLeft") } else { String::from("BoundingBoxTop") }))) as f64)).clone(); java_value };
            max = { let java_value = (((max) as f64).max((GDInstructionOperands::property(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), (if horizontal { String::from("BoundingBoxRight") } else { String::from("BoundingBoxBottom") }))) as f64)).clone(); java_value };
            }
        }
        return (if min <= max { (min + max) * 0.5 } else { ((0) as f64) });
    }
    

    // throws Exception
    pub fn betweenPositions(&mut self, mut coordinates: String, mut distance: bool) -> f64 {
        let mut third: i32 = GDInstructionOperands::operator(coordinates.clone(), String::from(","));
        let mut second: i32 = GDInstructionOperands::operator(coordinates[(0) as usize..(third) as usize].to_string(), String::from(","));
        let mut first: i32 = GDInstructionOperands::operator(coordinates[(0) as usize..(second) as usize].to_string(), String::from(","));
        let mut x1: f64 = { let java_arguments = (coordinates[(0) as usize..(first) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        let mut y1: f64 = { let java_arguments = (coordinates[(first + 1) as usize..(second) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        let mut x2: f64 = { let java_arguments = (coordinates[(second + 1) as usize..(third) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        let mut y2: f64 = { let java_arguments = (coordinates[(third + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        if distance {
            return ((x2 - x1) as f64).hypot((y2 - y1) as f64);
        }
        return ((((y2 - y1) as f64).atan2((x2 - x1) as f64)) as f64).to_degrees();
    }
    

    // throws Exception
    pub fn number(&mut self, mut value: String) -> f64 {
        let mut expression: String = GDInstructionOperands::term(value.clone());
        if expression.is_empty() {
            return 0.0;
        }
        if (expression == String::from("gameTickTimeDelayHelper.startTime")) || (expression == String::from("this.gameTickTimeDelayHelper.startTime")) {
            return ((({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).startTime.clone(); java_field })) as f64).clone();
        }
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(expression.clone().parse::<f64>().unwrap());
        })) {
            Ok(java_return) => java_return,
            Err(notLiteral) => {
            let notLiteral: String = crate::java::lang::Exception::java_panic_message(&notLiteral);

            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        let mut split: i32 = GDInstructionOperands::operator(expression.clone(), String::from("+-"));
        if split < 0 {
            split = { let java_value = (GDInstructionOperands::operator(expression.clone(), String::from("*/"))).clone(); java_value };
        }
        if split > 0 {
            let mut left: f64 = { let java_arguments = (expression[(0) as usize..(split) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            let mut right: f64 = { let java_arguments = (expression[(split + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            match expression.chars().nth((split.clone()) as usize).unwrap() {
                switch_value if switch_value == '+' => {
                    return left + right;
                }
                switch_value if switch_value == '-' => {
                    return left - right;
                }
                switch_value if switch_value == '*' => {
                    return left * right;
                }
                _ => {
                    return left / right;
                }
            }
        }
        if expression.starts_with(&String::from("-")) {
            return -{ let java_arguments = (expression[(1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
        let mut open: i32 = expression.find('(').map(|index| index as i32).unwrap_or(-1);
        if open >= 0 && expression.ends_with(&String::from(")")) {
            let mut function: String = expression[(0) as usize..(open) as usize].to_string();
            let mut arg: String = expression[(open + 1) as usize..((expression.chars().count() as i32) - 1) as usize].to_string();
            if function.contains(&String::from(".Swipe::")) {
                return jcall!(({ let java_field = jcall!(self.state).objectSwipe.clone(); java_field })).measure(function.clone());
            }
            if function.starts_with(&String::from("SwipeGesture::")) {
                return { let java_receiver = ({ let java_field = jcall!(self.state).swipe.clone(); java_field }).clone(); let java_arguments = (function.clone(), jcall!(self.state).sceneTime(),); let java_result = jcall!(java_receiver).value(java_arguments.0, java_arguments.1); java_result };
            }
            match function {
                switch_value if switch_value == String::from("Gamepads::GamepadCount") || switch_value == String::from("Gamepads::this.gdUtil.GamepadCount") => {
                    return ((jcall!(self.state).gamepadCount()) as f64);
                }
                switch_value if switch_value == String::from("SpriteMultitouchJoystick::StickAngle") || switch_value == String::from("SpriteMultitouchJoystick::this.gdUtil.StickAngle") || switch_value == String::from("SpriteMultitouchJoystick::StickForce") || switch_value == String::from("SpriteMultitouchJoystick::this.gdUtil.StickForce") => {
                    {
                        let mut separator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        if separator < 0 {
                            return 0.0;
                        }
                        return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(separator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_argument = { let java_arguments = (arg[(separator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = function.ends_with(&String::from("StickAngle")); java_argument },); let java_result = jcall!(java_receiver).touchStick(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                    }
                }
                switch_value if switch_value == String::from("Gamepads::StickAngle") || switch_value == String::from("Gamepads::this.gdUtil.StickAngle") || switch_value == String::from("Gamepads::StickForce") || switch_value == String::from("Gamepads::this.gdUtil.StickForce") => {
                    {
                        let mut stickComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(stickComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_argument = { let java_arguments = (arg[(stickComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = function.ends_with(&String::from("StickAngle")); java_argument },); let java_result = jcall!(java_receiver).stick3(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                    }
                }
                switch_value if switch_value == String::from("Gamepads::LastButtonID") || switch_value == String::from("Gamepads::this.gdUtil.LastButtonID") => {
                    return (({ let java_receiver = self.state.clone(); let java_arguments = ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).lastButtonId(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("Gamepads::AxisValue") || switch_value == String::from("Gamepads::this.gdUtil.AxisValue") => {
                    {
                        let mut lastComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        let mut firstComma: i32 = GDInstructionOperands::operator(arg[(0) as usize..(lastComma) as usize].to_string(), String::from(","));
                        return (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(firstComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_argument = { let java_arguments = (arg[(firstComma + 1) as usize..(lastComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(lastComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).axisValue(java_arguments.0, java_arguments.1, java_arguments.2); java_result }) as f64);
                    }
                }
                switch_value if switch_value == String::from("SettingsDialog::NumberValue") || switch_value == String::from("SettingsDialog::this.gdUtil.NumberValue") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).dialogs.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).number(java_arguments.0); java_result };
                }
                switch_value if switch_value == String::from("StrFind") => {
                    {
                        let mut separator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        if separator < 0 {
                            return ((-1) as f64);
                        }
                        let mut searched: String = { let java_arguments = (arg[(0) as usize..(separator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        return searched.find(&{ let java_arguments = (arg[(separator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).map(|index| index as i32).unwrap_or(-1);
                    }
                }
                switch_value if switch_value == String::from("StrLength") => {
                    return ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }.chars().count() as i32)) as f64);
                }
                switch_value if switch_value == String::from("DistanceBetweenPositions") => {
                    return { let java_arguments = (arg.clone(), true,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::betweenPositions(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("DeviceSensors::OrientationAlpha") || switch_value == String::from("DeviceSensors::this.gdUtil.OrientationAlpha") => {
                    return jcall!(self.state).orientationAlpha();
                }
                switch_value if switch_value == String::from("DeviceSensors::OrientationBeta") || switch_value == String::from("DeviceSensors::this.gdUtil.OrientationBeta") => {
                    return jcall!(self.state).orientationBeta();
                }
                switch_value if switch_value == String::from("DeviceSensors::OrientationGamma") || switch_value == String::from("DeviceSensors::this.gdUtil.OrientationGamma") => {
                    return jcall!(self.state).orientationGamma();
                }
                switch_value if switch_value == String::from("SaveState::TimeSinceLastSave") || switch_value == String::from("SaveState::this.gdUtil.TimeSinceLastSave") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = (true, jcall!(self.state).sceneTime(),); let java_result = jcall!(java_receiver).elapsed(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("SaveState::TimeSinceLastLoad") || switch_value == String::from("SaveState::this.gdUtil.TimeSinceLastLoad") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = (false, jcall!(self.state).sceneTime(),); let java_result = jcall!(java_receiver).elapsed(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("ToRad") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).to_radians();
                }
                switch_value if switch_value == String::from("ToDeg") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("cos") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).cos();
                }
                switch_value if switch_value == String::from("sign") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).signum();
                }
                switch_value if switch_value == String::from("sin") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).sin();
                }
                switch_value if switch_value == String::from("atan2") => {
                    let mut axes: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return (({ let java_arguments = (arg[(0) as usize..(axes) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).atan2(({ let java_arguments = (arg[(axes + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64);
                }
                switch_value if switch_value == String::from("AngleBetweenPositions") => {
                    return { let java_arguments = (arg.clone(), false,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::betweenPositions(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("FindCenterOfObjects::CenterOfObjectsX") || switch_value == String::from("FindCenterOfObjects::this.gdUtil.CenterOfObjectsX") || switch_value == String::from("FindCenterOfObjects::CenterOfObjectsY") || switch_value == String::from("FindCenterOfObjects::this.gdUtil.CenterOfObjectsY") => {
                    {
                        { let java_arguments = (GDInstructionOperands::path(arg.clone()), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        let mut horizontal: bool = function.ends_with(&String::from("X"));
                        let mut min: i32 = i32::MAX.clone();
                        let mut max: i32 = i32::MIN.clone();
                        {
                            let java_list = (self.other).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(item)) } {
                                min = { let java_value = (((min) as i32).min(((if horizontal { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(item)) } } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(item)) } })) as i32)).clone(); java_value };
                                max = { let java_value = (((max) as i32).max(((if horizontal { { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(item)) } } else { { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(item)) } })) as i32)).clone(); java_value };
                            }
                            }
                        }
                        if max < min {
                            return ((((if horizontal { ({ let java_value = jcall!(self.state).cameraLeft(String::from("")); java_value }) + jcall!(self.util).SceneWindowWidth() / 2 } else { ({ let java_value = jcall!(self.state).cameraTop(String::from("")); java_value }) + jcall!(self.util).SceneWindowHeight() / 2 }))) as f64);
                        }
                        return (((max) as f64) + ((min) as f64)) / 2.0;
                    }
                }
                switch_value if switch_value == String::from("DungeonGenerator::RoomID") || switch_value == String::from("DungeonGenerator::this.gdUtil.RoomID") || switch_value == String::from("DungeonGenerator::NeighborCount") || switch_value == String::from("DungeonGenerator::this.gdUtil.NeighborCount") => {
                    { let java_arguments = (GDInstructionOperands::path(arg.clone()), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    return (if jcall!(self.other).isEmpty() { ((0) as f64) } else { { let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); java_argument }, (if function.ends_with(&String::from("RoomID")) { String::from("__DungeonGenerator.RoomID") } else { String::from("__DungeonGenerator.Neighbors") }),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } });
                }
                switch_value if switch_value == String::from("MinesweeperFunctions::NeighborCount") || switch_value == String::from("MinesweeperFunctions::this.gdUtil.NeighborCount") => {
                    { let java_arguments = (GDInstructionOperands::path(arg.clone()), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    return (if jcall!(self.other).isEmpty() { ((0) as f64) } else { { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), GDInstructionOperands_GRID_NEIGHBORS.with(Clone::clone).clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } });
                }
                switch_value if switch_value == String::from("Count") => {
                    return (({ let java_arguments = (GDInstructionOperands::path(arg.clone()), true,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::countInstances(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }) as f64);
                }
                switch_value if switch_value == String::from("") || switch_value == String::from("Variable") || switch_value == String::from("VariableNumber") => {
                    if ({ let java_value = ({ let java_value = arg.contains(&String::from("][")) || arg.contains(&String::from("].")); java_value }) || arg.contains(&String::from(".VariableString(")); java_value }) || arg.contains(&String::from("[\"")) {
                        return { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    }
                    return { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                switch_value if switch_value == String::from("GlobalVariable") => {
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), GDInstructionOperands::path(arg.clone()),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("GetArgumentAsNumber") => {
                    {
                        let mut argument: String = jcall!({ let java_receiver = self.arguments.clone(); let java_arguments = (GDInstructionOperands::unquote(arg.clone()), 0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }).toString().trim().to_string();
                        return (if argument.is_empty() { 0.0 } else { argument.clone().parse::<f64>().unwrap() });
                    }
                }
                switch_value if switch_value == String::from("SceneWindowWidth") || switch_value == String::from("CameraWidth") => {
                    return ((jcall!(self.util).SceneWindowWidth()) as f64);
                }
                switch_value if switch_value == String::from("ScreenHeight") || switch_value == String::from("SceneWindowHeight") || switch_value == String::from("CameraHeight") => {
                    return ((jcall!(self.util).SceneWindowHeight()) as f64);
                }
                switch_value if switch_value == String::from("MouseX") || switch_value == String::from("CursorX") => {
                    let mut centerX: f64 = ((jcall!(self.util).SceneWindowWidth()) as f64) / 2.0;
                    let mut mouseLayerX: String = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    return ({ let java_value = ((jcall!(self.state).projectedOrigin(mouseLayerX.clone(), true)) as f64) + centerX; java_value }) + ({ let java_value = (((jcall!(self.util).MouseX()) as f64) - centerX); java_value }) / jcall!(self.state).cameraZoom(mouseLayerX.clone());
                }
                switch_value if switch_value == String::from("MouseY") || switch_value == String::from("CursorY") => {
                    let mut centerY: f64 = ((jcall!(self.util).SceneWindowHeight()) as f64) / 2.0;
                    let mut mouseLayerY: String = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    return ({ let java_value = ((jcall!(self.state).projectedOrigin(mouseLayerY.clone(), false)) as f64) + centerY; java_value }) + ({ let java_value = (((jcall!(self.util).MouseY()) as f64) - centerY); java_value }) / jcall!(self.state).cameraZoom(mouseLayerY.clone());
                }
                switch_value if switch_value == String::from("min") || switch_value == String::from("max") => {
                    let mut divider: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut lhs: f64 = { let java_arguments = (arg[(0) as usize..(divider) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    let mut rhs: f64 = { let java_arguments = (arg[(divider + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    return (if (String::from("min") == function.clone()) { ((lhs) as f64).min((rhs) as f64) } else { ((lhs) as f64).max((rhs) as f64) });
                }
                switch_value if switch_value == String::from("lerp") => {
                    let mut weight: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut boundary: i32 = GDInstructionOperands::operator(arg[(0) as usize..(weight) as usize].to_string(), String::from(","));
                    let mut from: f64 = { let java_arguments = (arg[(0) as usize..(boundary) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    return from + ({ let java_value = (({ let java_arguments = (arg[(boundary + 1) as usize..(weight) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) - from); java_value }) * { let java_arguments = (arg[(weight + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                }
                switch_value if switch_value == String::from("clamp") => {
                    let mut last: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut first: i32 = GDInstructionOperands::operator(arg[(0) as usize..(last) as usize].to_string(), String::from(","));
                    return (({ let java_arguments = (arg[(first + 1) as usize..(last) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).max(((({ let java_arguments = (arg[(last + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).min(({ let java_arguments = (arg[(0) as usize..(first) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64)) as f64);
                }
                switch_value if switch_value == String::from("PinchGesture::CurrentCenterX") || switch_value == String::from("PinchGesture::this.gdUtil.CurrentCenterX") => {
                    return { let java_receiver = self.state.clone(); let java_arguments = (true, { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).pinchCenter(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("PinchGesture::CurrentCenterY") || switch_value == String::from("PinchGesture::this.gdUtil.CurrentCenterY") => {
                    return { let java_receiver = self.state.clone(); let java_arguments = (false, { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).pinchCenter(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("StartedTouchOrMouseCount") || switch_value == String::from("StartedTouchCount") => {
                    return ((jcall!(self.state).startedTouches()) as f64);
                }
                switch_value if switch_value == String::from("StartedTouchOrMouseId") || switch_value == String::from("StartedTouchId") => {
                    return (({ let java_receiver = self.state.clone(); let java_arguments = ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).startedId(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("TouchX") || switch_value == String::from("TouchY") => {
                    let mut idExpression: String = arg.clone();
                    let mut touchSeparator: i32 = GDInstructionOperands::operator(idExpression.clone(), String::from(","));
                    while touchSeparator >= 0 {
                        idExpression = { let java_value = (idExpression[(0) as usize..(touchSeparator) as usize].to_string()).clone(); java_value };
                        touchSeparator = { let java_value = (GDInstructionOperands::operator(idExpression.clone(), String::from(","))).clone(); java_value };
                    }
                    let mut touchId: i32 = (({ let java_arguments = (idExpression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                    return (({ let java_receiver = self.state.clone(); let java_arguments = (touchId.clone(), (String::from("TouchX") == function.clone()),); let java_result = jcall!(java_receiver).touchCoordinate(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                switch_value if switch_value == String::from("ToNumber") => {
                    let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                        return Some({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }.parse::<f64>().unwrap());
                    })) {
                        Ok(java_return) => java_return,
                        Err(invalid) => {
            let invalid: String = crate::java::lang::Exception::java_panic_message(&invalid);

                        return 0.0;
                        None
                        }
                    };
            if let Some(java_return) = java_try_result { return java_return; }
                }
                switch_value if switch_value == String::from("sqrt") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).sqrt();
                }
                switch_value if switch_value == String::from("mod") => {
                    let mut moduloComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut divisor: f64 = { let java_arguments = (arg[(moduloComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    return (if divisor == 0.0 { ((0) as f64) } else { ({ let java_arguments = (arg[(0) as usize..(moduloComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) % divisor });
                }
                switch_value if switch_value == String::from("pow") => {
                    let mut powerComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return (({ let java_arguments = (arg[(0) as usize..(powerComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).powf(({ let java_arguments = (arg[(powerComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64);
                }
                switch_value if switch_value == String::from("floor") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).floor();
                }
                switch_value if switch_value == String::from("ReadPixels::this.gdUtil.ReadPixelRed") || switch_value == String::from("ReadPixels::this.gdUtil.ReadPixelGreen") || switch_value == String::from("ReadPixels::this.gdUtil.ReadPixelBlue") || switch_value == String::from("ReadPixels::this.gdUtil.ReadPixelAlpha") || switch_value == String::from("ReadPixels::ReadPixelRed") || switch_value == String::from("ReadPixels::ReadPixelGreen") || switch_value == String::from("ReadPixels::ReadPixelBlue") || switch_value == String::from("ReadPixels::ReadPixelAlpha") => {
                    let mut pixelComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut px: i32 = (({ let java_arguments = (arg[(0) as usize..(pixelComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                    let mut py: i32 = (({ let java_arguments = (arg[(pixelComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                    return ((jcall!(self.state).channel(function.clone(), px.clone(), py.clone())) as f64);
                }
                switch_value if switch_value == String::from("roundTo") => {
                    let mut roundSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut precision: f64 = ((10) as f64).powf(({ let java_arguments = (arg[(roundSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64);
                    return ({ let java_value = ((({ let java_arguments = (arg[(0) as usize..(roundSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) * precision + 0.5) as f64).floor(); java_value }) / precision;
                }
                switch_value if switch_value == String::from("round") => {
                    return ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) + 0.5) as f64).floor();
                }
                switch_value if switch_value == String::from("ceil") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).ceil();
                }
                switch_value if switch_value == String::from("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX") || switch_value == String::from("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY") || switch_value == String::from("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX") || switch_value == String::from("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY") => {
                    return { let java_arguments = (arg.clone(), function.ends_with(&String::from("X")),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::groupCenter(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("PlayingCard::Value") || switch_value == String::from("PlayingCard::this.gdUtil.Value") || switch_value == String::from("PlayingCard::SuiteId") || switch_value == String::from("PlayingCard::this.gdUtil.SuiteId") => {
                    return GDInstructionOperands::cardNumber({ let java_argument = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = function[(function.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string()); java_argument });
                }
                switch_value if switch_value == String::from("PlayingCard::Count") || switch_value == String::from("PlayingCard::this.gdUtil.Count") => {
                    return ((GDInstructionOperands_RANKS_PER_SUIT.with(Clone::clone) * GDInstructionOperands_SUITS.with(Clone::clone)) as f64);
                }
                switch_value if switch_value == String::from("RectangleMovement::DistanceToClosestEdge") || switch_value == String::from("RectangleMovement::this.gdUtil.DistanceToClosestEdge") => {
                    {
                        let mut edgeSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        if edgeSeparator < 0 {
                            return 0.0;
                        }
                        { let java_arguments = ({ let java_argument = arg[(0) as usize..(edgeSeparator) as usize].to_string().trim().to_string(); java_argument },); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::rectangleObjects(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        if jcall!(self.other).isEmpty() {
                            return 0.0;
                        }
                        let mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        { let java_arguments = ({ let java_argument = arg[(edgeSeparator + 1) as usize..].to_string().trim().to_string(); java_argument },); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::rectangleObjects(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        if jcall!(self.other).isEmpty() {
                            return 0.0;
                        }
                        return GDInstructionOperands::distanceToClosestEdge(center.clone(), { let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
                    }
                }
                switch_value if switch_value == String::from("PlayingCard::MaxValue") || switch_value == String::from("PlayingCard::this.gdUtil.MaxValue") => {
                    return ((GDInstructionOperands_RANKS_PER_SUIT.with(Clone::clone) - 1) as f64);
                }
                switch_value if switch_value == String::from("CurvedMovement::PathEndX") || switch_value == String::from("CurvedMovement::PathEndY") || switch_value == String::from("CurvedMovement::this.gdUtil.PathEndX") || switch_value == String::from("CurvedMovement::this.gdUtil.PathEndY") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = function.ends_with(&String::from("X")); java_argument },); let java_result = jcall!(java_receiver).endpoint(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("XFromAngleAndDistance") || switch_value == String::from("YFromAngleAndDistance") => {
                    {
                        let mut splitAt: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        if splitAt < 0 {
                            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Expected angle and distance"))));
                        }
                        let mut radians: f64 = (({ let java_arguments = (arg[(0) as usize..(splitAt) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).to_radians();
                        let mut distance: f64 = { let java_arguments = (arg[(splitAt + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        return distance * ((if function.starts_with(&String::from("X")) { ((radians.clone()) as f64).cos() } else { ((radians.clone()) as f64).sin() }));
                    }
                }
                switch_value if switch_value == String::from("Choose::RandomNumber") || switch_value == String::from("Choose::this.gdUtil.RandomNumber") => {
                    return GDInstructionOperands::parseChoice({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::choose(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) });
                }
                switch_value if switch_value == String::from("RandomWithStep") => {
                    let mut stepSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    let mut limitSeparator: i32 = GDInstructionOperands::operator(arg[(0) as usize..(stepSeparator) as usize].to_string(), String::from(","));
                    return { let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(limitSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_argument = (({ let java_arguments = (arg[(limitSeparator + 1) as usize..(stepSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, (({ let java_arguments = (arg[(stepSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).RandomWithStep_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                }
                switch_value if switch_value == String::from("Noise::Seed") || switch_value == String::from("Noise::this.gdUtil.Seed") => {
                    return ((jcall!(({ let java_field = jcall!(self.state).noise.clone(); java_field })).seed()) as f64);
                }
                switch_value if switch_value == String::from("Noise::Simplex2") || switch_value == String::from("Noise::this.gdUtil.Simplex2") => {
                    {
                        let mut noiseSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        return { let java_receiver = self.state.clone(); let java_arguments = (String::from(""), { let java_argument = { let java_arguments = (arg[(0) as usize..(noiseSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(noiseSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).noise2d(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                    }
                }
                switch_value if switch_value == String::from("Noise::Noise2d") || switch_value == String::from("Noise::this.gdUtil.Noise2d") => {
                    {
                        let mut noiseSecondComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                        let mut noiseFirstComma: i32 = GDInstructionOperands::operator(arg[(0) as usize..(noiseSecondComma) as usize].to_string(), String::from(","));
                        let mut generator: String = { let java_arguments = (arg[(0) as usize..(noiseFirstComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        return { let java_receiver = self.state.clone(); let java_arguments = (generator.clone(), { let java_argument = { let java_arguments = (arg[(noiseFirstComma + 1) as usize..(noiseSecondComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(noiseSecondComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).noise2d(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                    }
                }
                switch_value if switch_value == String::from("ExtendedMath::Map") || switch_value == String::from("ExtendedMath::this.gdUtil.Map") => {
                    {
                        let mut numbers: Vec<f64> = vec![0.0; (5) as usize];
                        let mut end: i32 = (arg.chars().count() as i32);
                        for index in (0..=4).rev() {
                            let mut start: i32 = GDInstructionOperands::operator(arg[(0) as usize..(end) as usize].to_string(), String::from(","));
                            numbers[(index) as usize] = { let java_arguments = (arg[(start + 1) as usize..(end) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                            end = start.clone();
                        }
                        if numbers[(2) as usize] == numbers[(1) as usize] {
                            return numbers[(3) as usize].clone();
                        }
                        return numbers[(3) as usize] + (numbers[(0) as usize] - numbers[(1) as usize]) * (numbers[(4) as usize] - numbers[(3) as usize]) / (numbers[(2) as usize] - numbers[(1) as usize]);
                    }
                }
                switch_value if switch_value == String::from("RandomFloat") => {
                    return (({ let java_receiver = self.util.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).RandomFloat(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("RandomFloatInRange") => {
                    let mut floatComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return (({ let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (arg[(0) as usize..(floatComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(floatComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).RandomFloatInRange(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                switch_value if switch_value == String::from("RandomInRange") => {
                    let mut comma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return (({ let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg[(0) as usize..(comma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, (({ let java_arguments = (arg[(comma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).RandomInRange(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                switch_value if switch_value == String::from("Random") => {
                    return { let java_receiver = self.util.clone(); let java_arguments = ((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32),); let java_result = jcall!(java_receiver).Random(java_arguments.0); java_result };
                }
                switch_value if switch_value == String::from("DialogueTree::OptionsCount") || switch_value == String::from("DialogueTree::this.gdUtil.OptionsCount") => {
                    return ((jcall!(({ let java_field = jcall!(self.state).dialogue.clone(); java_field })).optionCount()) as f64);
                }
                switch_value if switch_value == String::from("AngleDifference") => {
                    let mut angleSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    return { let x = (({ let java_value = { let java_arguments = (arg[(0) as usize..(angleSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_value }) - { let java_arguments = (arg[(angleSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64; let d = ((360.0) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                }
                switch_value if switch_value == String::from("exp") => {
                    return (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as f64).exp();
                }
                switch_value if switch_value == String::from("abs") => {
                    return ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).abs();
                }
                switch_value if switch_value == String::from("MousePointerLock::MovementX") || switch_value == String::from("MousePointerLock::this.gdUtil.MovementX") || switch_value == String::from("MousePointerLock::MovementY") || switch_value == String::from("MousePointerLock::this.gdUtil.MovementY") => {
                    { let java_receiver = ({ let java_field = jcall!(self.state).relativePointer.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); jcall!(java_receiver).hover(java_arguments.0, java_arguments.1); };
                    return (if function.ends_with(&String::from("MovementX")) { ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dx.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dy.clone(); java_field }).clone() });
                }
                switch_value if switch_value == String::from("MousePointerLock::TouchSpeedFactor") || switch_value == String::from("MousePointerLock::this.gdUtil.TouchSpeedFactor") => {
                    return ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).touchSpeed.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("MousePointerLock::TouchX") || switch_value == String::from("MousePointerLock::this.gdUtil.TouchX") || switch_value == String::from("MousePointerLock::TouchY") || switch_value == String::from("MousePointerLock::this.gdUtil.TouchY") => {
                    return (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32); java_argument }, { let java_argument = function.ends_with(&String::from("TouchX")); java_argument },); let java_result = jcall!(java_receiver).touchCoordinate(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                switch_value if switch_value == String::from("WithThreeJS::this.gdUtil.CameraAngle") => {
                    let mut axis: String = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    if (String::from("X") == axis.clone()) {
                        return -{ let x = (({ let java_field = jcall!(self.state).cameraPitch.clone(); java_field })) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                    }
                    if (String::from("Y") == axis.clone()) {
                        return { let x = (({ let java_field = jcall!(self.state).cameraYaw.clone(); java_field })) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                    }
                    panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (format!("{}{}", String::from("Camera axis "), axis))));
                }
                switch_value if switch_value == String::from("TimerElapsedTime") => {
                    return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).timerSeconds(java_arguments.0); java_result };
                }
                switch_value if switch_value == String::from("Raycaster3D::IntersectionX") || switch_value == String::from("Raycaster3D::this.gdUtil.IntersectionX") => {
                    return ({ let java_field = jcall!(self.state).intersectionX.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("Raycaster3D::IntersectionY") || switch_value == String::from("Raycaster3D::this.gdUtil.IntersectionY") => {
                    return ({ let java_field = jcall!(self.state).intersectionY.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("ColorConversion::Hue") || switch_value == String::from("ColorConversion::this.gdUtil.Hue") => {
                    return ({ let java_field = jcall!(Hsl::new({ let java_argument = GDInstruction::GDInstruction::tintColor({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument })).hue.clone(); java_field }) * 360.0;
                }
                switch_value if switch_value == String::from("ColorConversion::Saturation") || switch_value == String::from("ColorConversion::this.gdUtil.Saturation") => {
                    return ({ let java_field = jcall!(Hsl::new({ let java_argument = GDInstruction::GDInstruction::tintColor({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument })).saturation.clone(); java_field }) * 100.0;
                }
                switch_value if switch_value == String::from("ColorConversion::Lightness") || switch_value == String::from("ColorConversion::this.gdUtil.Lightness") => {
                    return ({ let java_field = jcall!(Hsl::new({ let java_argument = GDInstruction::GDInstruction::tintColor({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument })).lightness.clone(); java_field }) * 100.0;
                }
                switch_value if switch_value == String::from("LinkTools::CostSum") || switch_value == String::from("LinkTools::this.gdUtil.CostSum") => {
                    { let java_arguments = (arg.trim().to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    if jcall!(self.other).isEmpty() {
                        return 0.0;
                    }
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), crate::org::allbinary::game::canvas::GDLinkedGrid::GDLinkedGrid_DISTANCE.with(Clone::clone).clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("FPS::FPS") || switch_value == String::from("FPS::PreciseFPS") => {
                    return jcall!(self.state).frameRate();
                }
                switch_value if switch_value == String::from("TimeDelta") => {
                    return jcall!(self.util).TimeDelta();
                }
                switch_value if switch_value == String::from("SoundChannelVolume") || switch_value == String::from("MusicChannelVolume") => {
                    {
                        let mut volumeChannel: Option<Rc<RefCell<Channel>>> = jcall!(((if (String::from("SoundChannelVolume") == function.clone()) { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone() } else { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone() }))).get((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32));
                        return (if crate::java::lang::JavaSelf::java_is_null(&(volumeChannel)) { ((0) as f64) } else { ((({ let java_field = jcall!(volumeChannel).volume.clone(); java_field })) as f64) + ({ let java_field = jcall!(volumeChannel).volumeFraction.clone(); java_field }) });
                    }
                }
                switch_value if switch_value == String::from("MusicChannelPlayingOffset") => {
                    let mut music: Option<Rc<RefCell<Channel>>> = { let java_object = ({ let java_receiver = ({ let java_field = jcall!(self.game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
                    return (if crate::java::lang::JavaSelf::java_is_null(&(music)) { ((0) as f64) } else { ((jcall!(({ let java_field = jcall!(music).player.clone(); java_field })).getMediaTime()) as f64) / 1000000.0 });
                }
                switch_value if switch_value == String::from("TimeFromStart") => {
                    return ((jcall!(self.state).sceneTime()) as f64) * 0.001;
                }
                switch_value if switch_value == String::from("TimeScale") => {
                    return ({ let java_field = jcall!(self.state).timeScale.clone(); java_field }).clone();
                }
                switch_value if switch_value == String::from("LayerTimeScale") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).layerTimeScale.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }, 1.0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("Time") => {
                    return (({ let java_receiver = self.util.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).Time(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("CameraZoom") => {
                    return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraZoom(java_arguments.0); java_result };
                }
                switch_value if switch_value == String::from("CameraX") || switch_value == String::from("CameraCenterX") => {
                    return ({ let java_value = (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }) as f64); java_value }) + ((jcall!(self.util).SceneWindowWidth()) as f64) / 2.0;
                }
                switch_value if switch_value == String::from("CameraY") || switch_value == String::from("CameraCenterY") => {
                    return ({ let java_value = (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }) as f64); java_value }) + ((jcall!(self.util).SceneWindowHeight()) as f64) / 2.0;
                }
                switch_value if switch_value == String::from("CameraRotation") || switch_value == String::from("VueRotation") || switch_value == String::from("CameraAngle") => {
                    return { let java_receiver = ({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }, 0.0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result };
                }
                switch_value if switch_value == String::from("CameraBorderLeft") => {
                    return (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("CameraBorderTop") => {
                    return (({ let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }) as f64);
                }
                switch_value if switch_value == String::from("CameraBorderRight") => {
                    return ((({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }; java_value }) + ({ let java_value = jcall!(self.util).SceneWindowWidth(); java_value })) as f64);
                }
                switch_value if switch_value == String::from("CameraBorderBottom") => {
                    return ((({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::cameraLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }; java_value }) + ({ let java_value = jcall!(self.util).SceneWindowHeight(); java_value })) as f64);
                }
                switch_value if switch_value == String::from("ArrayTools::IndexOf") || switch_value == String::from("ArrayTools::this.gdUtil.IndexOf") => {
                    let mut splitAt: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    if splitAt < 0 {
                        return ((-1) as f64);
                    }
                    let mut sourceName: String = GDInstructionOperands::path({ let java_argument = arg[(0) as usize..(splitAt) as usize].to_string().trim().to_string(); java_argument });
                    let mut items: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object({ let java_arguments = (sourceName.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }), sourceName.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                    if !crate::java::lang::Object::java_object_is_array(&(items)) {
                        return ((-1) as f64);
                    }
                    let mut sought: f64 = { let java_arguments = (arg[(splitAt + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    for at in (0..Array::getLength(items.clone())) {
                        let mut item: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(items.clone(), at.clone()));
                        if crate::java::lang::Number::java_is_number(&(item)) && crate::java::lang::Number::java_number_double(&(((item).clone() /* as Number */))) == sought {
                            return ((at) as f64).clone();
                        }
                    }
                    return ((-1) as f64);
                }
                switch_value if switch_value == String::from("Inventory::Count") || switch_value == String::from("Inventories::ItemCount") || switch_value == String::from("Inventories::this.gdUtil.ItemCount") || switch_value == String::from("Inventories::ItemCapacity") || switch_value == String::from("Inventories::this.gdUtil.ItemCapacity") => {
                    let mut separator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                    if separator < 0 {
                        return 0.0;
                    }
                    let mut inventoryName: String = { let java_arguments = (arg[(0) as usize..(separator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    let mut itemName: String = { let java_arguments = (arg[(separator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                    if itemName.is_empty() {
                        return 0.0;
                    }
                    return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", String::from("Inventories."), inventoryName), String::from(".")), itemName), ((if function.ends_with(&String::from("ItemCapacity")) { String::from(".Capacity") } else { String::from(".Count") }))),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                }
                switch_value if switch_value == String::from("SceneInstancesCount") => {
                    return (({ let java_arguments = (GDInstructionOperands::path(arg.clone()), false,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::countInstances(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }) as f64);
                }
                switch_value if switch_value == String::from("PickedInstancesCount") => {
                    return (({ let java_arguments = (GDInstructionOperands::path(arg.clone()), true,); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::countInstances(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }) as f64);
                }
                switch_value if switch_value == String::from("VariableChildCount") => {
                    return (({ let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, (if arg.contains(&String::from("][")) { { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) } } else { GDInstructionOperands::path(arg.clone()) }),); let java_result = jcall!(java_receiver).count(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                switch_value if switch_value == String::from("GlobalVariableChildCount") => {
                    return (({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), GDInstructionOperands::path(arg.clone()),); let java_result = jcall!(java_receiver).count(java_arguments.0, java_arguments.1); java_result }) as f64);
                }
                _ => {
                    let mut dot: i32 = function.find('.').map(|index| index as i32).unwrap_or(-1);
                    if dot > 0 {
                        let mut name: String = function[(0) as usize..(dot) as usize].to_string();
                        let mut method: String = function[(dot + 1) as usize..].to_string();
                        let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = None;
                        if ({ let java_value = self.selected < jcall!(self.selection).size(); java_value }) && (name == ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()) {
                            layer = { let java_value = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))).clone(); java_value };
                        } else {
                            { let java_arguments = (name.clone(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                            if jcall!(self.other).isEmpty() {
                                return 0.0;
                            }
                            layer = { let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                        }
                        let mut behaviorSeparator: i32 = method.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1);
                        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().dialogueBox.clone(); java_field }), &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                            if (method == String::from("LineCount")) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().dialogueBox.clone(); java_field })).lineCount()) as f64);
                            }
                            if (method == String::from("CurrentLineIndex")) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().dialogueBox.clone(); java_field })).lineIndex()) as f64);
                            }
                        }
                        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().weaponHud.clone(); java_field }), &crate::org::allbinary::game::canvas::GDWeaponHud::GDWeaponHud_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (method == String::from("ActiveSlot")) {
                            return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().weaponHud.clone(); java_field })).selected()) as f64);
                        }
                        if method.starts_with(&String::from("FireBullet::")) {
                            let mut stat: String = GDInstructionOperands::term(method[((String::from("FireBullet::").chars().count() as i32)) as usize..].to_string());
                            if (stat == String::from("ReloadTimeLeft")) {
                                return ((0) as f64).max((({ let java_value = { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__behavior.FireBullet.ReloadDuration"),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) }; java_value }) - ({ let java_value = jcall!(self.state).readObjectTimer(layer.clone(), String::from("__FireBullet.ReloadingTimer")); java_value })) as f64);
                            }
                            if ({ let java_value = ({ let java_value = (stat == String::from("ShotsPerReload")) || (stat == String::from("ShotsBeforeNextReload")); java_value }) || (stat == String::from("AmmoQuantity")); java_value }) || (stat == String::from("ReloadDuration")) {
                                return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", String::from("__behavior.FireBullet."), stat),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                            }
                        }
                        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().upgradePicker.clone(); java_field }), &crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                            if (method == String::from("RerollCount")) || (method == String::from("this.gdUtil.RerollCount")) {
                                return ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().upgradePicker.clone(); java_field })).rerolls.clone(); java_field })) as f64).clone();
                            }
                            if (method == String::from("CardCount")) || (method == String::from("this.gdUtil.CardCount")) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().upgradePicker.clone(); java_field })).count()) as f64);
                            }
                        }
                        if method.starts_with(&String::from("PlayingCard::")) {
                            return { let java_arguments = (layer.clone(), function.clone(), arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::behaviorValue(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2) };
                        }
                        if ({ let java_value = behaviorSeparator > 0 && method.ends_with(&String::from("Id")); java_value }) && arg.is_empty() {
                            let mut behavior: String = method[(0) as usize..(behaviorSeparator + 2) as usize].to_string();
                            let mut property: String = GDInstructionOperands::term(method[(behaviorSeparator + 2) as usize..].to_string());
                            return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", behavior, property),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        }
                        if (method == String::from("TweenBehavior::Progress")) || (method == String::from("TweenBehavior::this.gdUtil.Progress")) {
                            return { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument },); let java_result = jcall!(java_receiver).progress(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                        }
                        if ({ let java_value = (String::from("JoystickAngle") == method.clone()) || (String::from("JoystickForce") == method.clone()); java_value }) || (String::from("StickAngle") == method.clone()) {
                            return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), !(String::from("JoystickForce") == method.clone()),); let java_result = jcall!(java_receiver).joystick(java_arguments.0, java_arguments.1); java_result };
                        }
                        if (String::from("StickForce") == method.clone()) && crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }))).is_some() {
                            return jcall!(self.state).joystick(layer.clone(), false);
                        }
                        if (method == String::from("PlatformerObject::MaxSpeed")) || (method == String::from("PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).maximumSpeed(layer.clone());
                        }
                        if method.starts_with(&String::from("PlatformerObject::")) {
                            let mut setting: String = method[(behaviorSeparator + 2) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string());
                            match setting {
                                switch_value if switch_value == String::from("Gravity") => {
                                    return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).gravity(layer.clone());
                                }
                                switch_value if switch_value == String::from("MaxFallingSpeed") => {
                                    return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).maxFall(layer.clone());
                                }
                                switch_value if switch_value == String::from("JumpSustainTime") => {
                                    return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).sustain(layer.clone());
                                }
                                switch_value if switch_value == String::from("JumpSpeed") => {
                                    return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).jumpSpeed(layer.clone());
                                }
                                _ => {}
                            }
                        }
                        if method.starts_with(&String::from("PlatformerEvaluator::")) {
                            let mut measurement: String = method[(behaviorSeparator + 2) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string());
                            let mut jumpSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                            if (measurement == String::from("JumpPeakY")) || (measurement == String::from("JumpPeakTime")) {
                                return { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), measurement.clone(), 0.0, { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).evaluateJump(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
                            }
                            if jumpSeparator >= 0 && (({ let java_value = (measurement == String::from("JumpY")) || (measurement == String::from("JumpUpTime")); java_value }) || (measurement == String::from("JumpDownTime"))) {
                                return { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), measurement.clone(), { let java_argument = { let java_arguments = (arg[(0) as usize..(jumpSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(jumpSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).evaluateJump(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
                            }
                        }
                        if method.ends_with(&String::from("::CurrentSpeed")) || method.ends_with(&String::from("::this.gdUtil.CurrentSpeed")) {
                            return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).horizontalSpeed(layer.clone());
                        }
                        if method.starts_with(&String::from("Physics2::")) || method.starts_with(&String::from("Physics2Behavior::")) {
                            let mut property: String = method[(method.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string());
                            if (property == String::from("TimeScale")) {
                                return jcall!(jcall!(self.state).physics()).timeScale();
                            }
                            if property.contains(&String::from("Joint")) && !(property == String::from("JointReactionForce")) {
                                return jcall!(jcall!(self.state).physics()).jointValue(property.clone(), (({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32));
                            }
                            if (property == String::from("Mass")) {
                                return jcall!(jcall!(self.state).physics()).mass(layer.clone());
                            }
                            if (property == String::from("MassCenterX")) {
                                return jcall!(jcall!(self.state).physics()).massCenter(layer.clone(), true);
                            }
                            if (property == String::from("MassCenterY")) {
                                return jcall!(jcall!(self.state).physics()).massCenter(layer.clone(), false);
                            }
                            if (property == String::from("LinearVelocityAngle")) {
                                if !jcall!(jcall!(self.state).physics()).ready() {
                                    return 0.0;
                                }
                                return ((((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), false)) as f64).atan2((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), true)) as f64)) as f64).to_degrees();
                            }
                            if (property == String::from("LinearVelocity")) || (property == String::from("LinearVelocityLength")) {
                                if !jcall!(jcall!(self.state).physics()).ready() {
                                    return 0.0;
                                }
                                return ((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), true)) as f64).hypot((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), false)) as f64);
                            }
                            if (property == String::from("LinearVelocityX")) || (property == String::from("LinearVelocityY")) {
                                if jcall!(jcall!(self.state).physics()).ready() {
                                    return jcall!(jcall!(self.state).physics()).velocity(layer.clone(), property.ends_with(&String::from("X")));
                                }
                            }
                        }
                        if method.ends_with(&String::from("::JointReactionForce")) || method.ends_with(&String::from("::this.gdUtil.JointReactionForce")) {
                            return jcall!(jcall!(self.state).physics()).reactionForce((({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32));
                        }
                        if method.starts_with(&String::from("RectangleMovement::")) {
                            return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().rectanglePath.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = method[(method.rfind(':').map(|index| index as i32).unwrap_or(-1) + 1) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string()); java_argument },); let java_result = jcall!(java_receiver).value(java_arguments.0); java_result };
                        }
                        if method.starts_with(&String::from("SpeedPathMovement::")) && method.ends_with(&String::from("MovementAngle")) {
                            return jcall!(({ let java_field = jcall!(self.state).curves.clone(); java_field })).angle(layer.clone());
                        }
                        if method.starts_with(&String::from("SpeedPathMovement::")) && method.ends_with(&String::from("Speed")) {
                            return jcall!(({ let java_field = jcall!(self.state).curves.clone(); java_field })).speed(layer.clone());
                        }
                        if (String::from("TopDownMovement::Angle") == method.clone()) || (String::from("TopDownMovement::this.gdUtil.Angle") == method.clone()) {
                            return jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).angle(layer.clone());
                        }
                        if (method == String::from("Territory::Completion")) || (method == String::from("Territory::this.gdUtil.Completion")) {
                            return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).completion()) as f64);
                        }
                        if method.starts_with(&String::from("MarchingSquaresBehavior::")) {
                            let mut fieldMethod: String = GDInstructionOperands::term(method[(method.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string());
                            if (String::from("CellWidth") == fieldMethod.clone()) {
                                return jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).cellWidth();
                            }
                            if (String::from("CellHeight") == fieldMethod.clone()) {
                                return jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).cellHeight();
                            }
                            if (String::from("ContourThreshold") == fieldMethod.clone()) {
                                return jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).threshold();
                            }
                            if (String::from("DimensionX") == fieldMethod.clone()) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).columns()) as f64);
                            }
                            if (String::from("DimensionY") == fieldMethod.clone()) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).rows()) as f64);
                            }
                            if (String::from("AreaLeft") == fieldMethod.clone()) || (String::from("AreaTop") == fieldMethod.clone()) {
                                return 0.0;
                            }
                            if (String::from("AreaRight") == fieldMethod.clone()) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).width()) as f64);
                            }
                            if (String::from("AreaBottom") == fieldMethod.clone()) {
                                return ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).height()) as f64);
                            }
                            if ({ let java_value = (String::from("NormalX") == fieldMethod.clone()) || (String::from("NormalY") == fieldMethod.clone()); java_value }) || (String::from("NormalZ") == fieldMethod.clone()) {
                                let mut normalSeparator: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                                return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (arg[(0) as usize..(normalSeparator) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = { let java_arguments = (arg[(normalSeparator + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_argument = fieldMethod.chars().nth((6) as usize).unwrap() - (('X') as i32); java_argument },); let java_result = jcall!(java_receiver).normal(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                            }
                            if (String::from("FieldValue") == fieldMethod.clone()) {
                                let mut pointComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                                return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (arg[(0) as usize..(pointComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument }, { let java_arguments = (arg[(pointComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).valueAt(java_arguments.0, java_arguments.1); java_result };
                            }
                        }
                        if ({ let java_value = method.contains(&String::from("::")) && !method.starts_with(&String::from("DraggableSliderControl::")); java_value }) && !method.starts_with(&String::from("Physics2::this.gdUtil.LinearVelocity")) {
                            return { let java_arguments = (layer.clone(), function.clone(), arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::behaviorValue(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2) };
                        }
                        if (method == String::from("Charges")) || (method == String::from("this.gdUtil.Charges")) {
                            return (({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).charges(java_arguments.0); java_result }) as f64);
                        }
                        if (method == String::from("ForceLength")) {
                            return jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).speed(layer.clone());
                        }
                        if (method == String::from("ForceX")) || (method == String::from("ForceY")) {
                            return { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = (method == String::from("ForceX")); java_argument }, jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).component(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                        }
                        if (method == String::from("ForceAngle")) {
                            return jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).angle(layer.clone());
                        }
                        if (method == String::from("ObjectTimerElapsedTime")) {
                            return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).readObjectTimer(java_arguments.0, java_arguments.1); java_result };
                        }
                        if (method == String::from("AngleToObject")) {
                            { let java_arguments = (arg.trim().to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                            if jcall!(self.other).isEmpty() {
                                return 0.0;
                            }
                            let mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                            return ((((({ let java_value = jcall!(center).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64).atan2((({ let java_value = jcall!(center).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64)) as f64).to_degrees();
                        }
                        if (method == String::from("AngleToPosition")) {
                            let mut angleSeparatorForPoint: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                            return (({ let java_argument = ((({ let java_value = { let java_arguments = (arg[(angleSeparatorForPoint + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64); java_value })) as f64).atan2((({ let java_value = { let java_arguments = (arg[(0) as usize..(angleSeparatorForPoint) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_value })) as f64); java_argument }) as f64).to_degrees();
                        }
                        if (method == String::from("VariableChildCount")) {
                            return (({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), GDInstructionOperands::path(arg.clone()),); let java_result = jcall!(java_receiver).count(java_arguments.0, java_arguments.1); java_result }) as f64);
                        }
                        if (method == String::from("Sprite")) {
                            return (({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!({ let receiver = jcall!(layer).getIndexedAnimationInterface(); receiver })) }) as f64);
                        }
                        if (method == String::from("XOffset")) {
                            return ({ let java_field = jcall!(layer).as_GDGameLayer_mut().textureOffsetX.clone(); java_field }).clone();
                        }
                        if (method == String::from("YOffset")) {
                            return ({ let java_field = jcall!(layer).as_GDGameLayer_mut().textureOffsetY.clone(); java_field }).clone();
                        }
                        if (method == String::from("ClaimedReward")) {
                            return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("ClaimedAmount"),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        }
                        if (method == String::from("ActiveSlot")) {
                            return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("ActiveSlotNum"),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        }
                        if (method == String::from("Variable")) {
                            return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                        }
                        if (String::from("Physics2::this.gdUtil.LinearVelocityX") == method.clone()) {
                            return ((jcall!(layer).isMovingX()) as f64);
                        }
                        if (String::from("Physics2::this.gdUtil.LinearVelocityY") == method.clone()) {
                            return ((jcall!(layer).isMovingY()) as f64);
                        }
                        if (String::from("DistanceToPosition") == method.clone()) {
                            let mut distanceComma: i32 = GDInstructionOperands::operator(arg.clone(), String::from(","));
                            return ((({ let java_value = { let java_arguments = (arg[(0) as usize..(distanceComma) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_value })) as f64).hypot((({ let java_value = { let java_arguments = (arg[(distanceComma + 1) as usize..].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64); java_value })) as f64);
                        }
                        if (String::from("Distance") == method.clone()) {
                            { let java_arguments = (arg.clone(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                            if jcall!(self.other).isEmpty() {
                                return 0.0;
                            }
                            let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.other).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                            return ((({ let java_value = jcall!(target).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64).hypot((({ let java_value = jcall!(target).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
                        }
                        if (String::from("ChosenLevel") == method.clone()) {
                            return ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).chosen.clone(); java_field })) as f64).clone();
                        }
                        if (String::from("ItemLevel") == method.clone()) {
                            return (({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().shop.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).level(java_arguments.0); java_result }) as f64);
                        }
                        if (String::from("Money") == method.clone()) {
                            return (({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().shop.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (arg.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::text(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); let java_result = jcall!(java_receiver).money(java_arguments.0); java_result }) as f64);
                        }
                        if (String::from("Scale::Value") == method.clone()) || (String::from("Scale::this.gdUtil.Value") == method.clone()) {
                            return ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone();
                        }
                        if (String::from("Value") == method.clone()) || (String::from("this.gdUtil.Value") == method.clone()) {
                            return jcall!(({ let java_field = jcall!(self.state).panelControls.clone(); java_field })).get(layer.clone());
                        }
                        if (String::from("DraggableSliderControl::this.gdUtil.Value") == method.clone()) || (String::from("DraggableSliderControl::Value") == method.clone()) {
                            return jcall!(({ let java_field = jcall!(self.state).sliderValues.clone(); java_field })).getOrDefault(layer.clone(), 0.0);
                        }
                        if ({ let java_value = ({ let java_value = ((String::from("PointX") == method.clone()) || (String::from("PointY") == method.clone())); java_value }) && jcall!(self.state).hasPhysics(); java_value }) && jcall!(jcall!(self.state).physics()).hasAnchor(layer.clone(), GDInstructionOperands::path(GDInstructionOperands::unquote(arg.clone()))) {
                            return jcall!(jcall!(self.state).physics()).anchorValue(layer.clone(), { let java_argument = GDInstructionOperands::path(GDInstructionOperands::unquote(arg.clone())); java_argument }, (String::from("PointX") == method.clone()));
                        }
                        if (String::from("PointX") == method.clone()) || (String::from("PointY") == method.clone()) {
                            let mut horizontal: bool = (String::from("PointX") == method.clone());
                            let mut point: String = GDInstructionOperands::path(GDInstructionOperands::unquote(arg.clone()));
                            if ({ let java_value = jcall!(self.state).hasOffsetOrigin(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), point.clone()); java_value }) && !jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).usesLayerBounds(layer.clone()) {
                                return ((jcall!(self.state).spriteWorldPoint(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), point.clone(), horizontal.clone())) as f64);
                            }
                            let mut coordinate: i32 = jcall!(self.state).pointOffset(layer.clone(), point.clone(), (if horizontal { 0 } else { 1 }), (if horizontal { self.pointOffsetX.clone() } else { self.pointOffsetY.clone() }));
                            let mut scale: f32 = (if horizontal { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone() });
                            let mut offset: i32 = (((scale.clone()).abs() * ((coordinate) as f32)) as f32).round() as i32;
                            let mut dimension: i32 = (if horizontal { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() });
                            return ((((if horizontal { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } })) + ((if scale < 0.0_f32 { dimension - offset } else { offset.clone() }))) as f64);
                        }
                        return { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), method.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::expressionProperty(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
                    }
                }
            }
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unsupported numeric expression "), expression))));
        }
        if jcall!(self.arguments).containsKey(crate::java_into_object(expression.clone())) {
            return { let java_argument = crate::java::lang::Object::java_object_string(&({ let receiver = jcall!(self.arguments).get(crate::java_into_object(expression.clone())); receiver })); java_argument }.parse::<f64>().unwrap();
        }
        if jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).containsKey(crate::java_into_object(expression.clone())) {
            return jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).get(crate::java_into_object(expression.clone()));
        }
        let mut arrayStart: i32 = expression.find('[').map(|index| index as i32).unwrap_or(-1);
        let mut arrayEnd: i32 = { let java_from = (arrayStart + 1).max(0) as usize; expression.get(java_from..).and_then(|java_rest| java_rest.find(&String::from("]."))).map(|index| (index + java_from) as i32).unwrap_or(-1) };
        if arrayStart > 0 && arrayEnd > arrayStart && !jcall!(({ let java_field = jcall!(self.state).structureStrings.clone(); java_field })).isEmpty() {
            let mut arrayName: String = GDInstructionOperands::path(expression[(0) as usize..(arrayStart) as usize].to_string());
            let mut item: i32 = (({ let java_arguments = (expression[(arrayStart + 1) as usize..(arrayEnd) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
            let mut key: String = format!("{}{}", format!("{}{}", format!("{}{}", arrayName, '['), item), expression[(arrayEnd.clone()) as usize..].to_string());
            if jcall!(({ let java_field = jcall!(self.state).structureStrings.clone(); java_field })).containsKey(crate::java_into_object(key.clone())) {
                let mut valueText: String = jcall!(({ let java_field = jcall!(self.state).structureStrings.clone(); java_field })).get(crate::java_into_object(key.clone()));
                return (if valueText.is_empty() { 0 } else { valueText.clone().parse::<f64>().unwrap() });
            }
        }
        let mut dot: i32 = expression.find('.').map(|index| index as i32).unwrap_or(-1);
        if dot > 0 && !expression.starts_with(&String::from("this.")) {
            { let java_arguments = (expression[(0) as usize..(dot) as usize].to_string(), self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::collect(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            if !jcall!(self.other).isEmpty() {
                let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.other.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::sourceLayer(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut path: String = expression[(dot + 1) as usize..].to_string();
                let mut bracket: i32 = path.find('[').map(|index| index as i32).unwrap_or(-1);
                if bracket > 0 && path.ends_with(&String::from("]")) {
                    let mut fieldName: String = path[(0) as usize..(bracket) as usize].to_string();
                    if !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), fieldName.clone()) {
                        return 0.0;
                    }
                    let mut array: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), fieldName.clone());
                    let mut index: i32 = (({ let java_arguments = (path[(bracket + 1) as usize..((path.chars().count() as i32) - 1) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                    if ({ let java_value = !crate::java::lang::Object::java_object_is_array(&(array)) || index < 0; java_value }) || index >= Array::getLength(array.clone()) {
                        return 0.0;
                    }
                    return { let java_argument = jcall!(Array::get(array.clone(), index.clone())).toString(); java_argument }.parse::<f64>().unwrap();
                }
                return { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(owner.clone()), path.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
        }
        let mut bracketStart: i32 = expression.find('[').map(|index| index as i32).unwrap_or(-1);
        if bracketStart > 0 && expression.ends_with(&String::from("]")) {
            let mut container: String = expression[(0) as usize..(bracketStart) as usize].to_string();
            let mut parent: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_arguments = (container.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            let mut field: String = GDInstructionOperands::path(container.clone());
            if !jcall!(self.variables).has(parent.clone(), field.clone()) {
                return 0.0;
            }
            let mut values: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(parent.clone(), field.clone());
            if ({ let java_value = !crate::java::lang::Object::java_object_is_array(&(values)); java_value }) && expression[(bracketStart.clone()) as usize..].to_string().contains(&String::from(".")) {
                return { let java_arguments = (parent.clone(), { let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::structurePath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) },); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
            let mut nested: i32 = { let java_from = (bracketStart + 1).max(0) as usize; expression.get(java_from..).and_then(|java_rest| java_rest.find(&String::from("]["))).map(|index| (index + java_from) as i32).unwrap_or(-1) };
            if nested > 0 && (values).is_some() /* instanceof  */ {
                let mut row: i32 = (({ let java_arguments = (expression[(bracketStart + 1) as usize..(nested) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                let mut col: i32 = (({ let java_arguments = (expression[(nested + 2) as usize..((expression.chars().count() as i32) - 1) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
                let mut rows: Vec<Vec<String>> = { let java_object = (values).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Vec<String>>>().cloned().expect("ClassCastException")).unwrap_or_default() };
                if row < 0 || row >= (rows.len() as i32) || col < 0 || col >= (rows[(row) as usize].len() as i32) {
                    return 0.0;
                }
                return rows[(row) as usize][(col) as usize].clone().parse::<f64>().unwrap();
            }
            let mut index: i32 = (({ let java_arguments = (expression[(bracketStart + 1) as usize..((expression.chars().count() as i32) - 1) as usize].to_string(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::number(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }) as i32);
            if ({ let java_value = !crate::java::lang::Object::java_object_is_array(&(values)) || index < 0; java_value }) || index >= Array::getLength(values.clone()) {
                return 0.0;
            }
            let mut entry: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(values.clone(), index.clone()));
            if crate::java::lang::JavaSelf::java_is_null(&(entry)) {
                return 0.0;
            }
            if crate::java::lang::Number::java_is_number(&(entry)) {
                return crate::java::lang::Number::java_number_double(&(((entry).clone() /* as Number */)));
            }
            return { let java_object = (entry).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }.parse::<f64>().unwrap();
        }
        return { let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (expression.clone(),); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::scope(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }); java_argument }, { let java_argument = GDInstructionOperands::path(expression.clone()); java_argument },); crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn::numericVariable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            scene: None,
            game: None,
            state: None,
            variables: None,
            util: None,
            arguments: None,
            selection: None,
            other: None,
            context: Vec::new(),
            selected: 0,
            nearestNode: 0,
            instanceFilters: Vec::new(),
            pointerSource: false,
            pointerSelection: String::new(),
            countLayers: None,
            positionFilters: None,
            pointOffsetX: 0,
            pointOffsetY: 0,
        }
    }
}
pub trait GDInstructionOperandsDyn: std::any::Any {
    fn as_GDInstructionOperands(&self) -> &GDInstructionOperands;
    fn as_GDInstructionOperands_mut(&mut self) -> &mut GDInstructionOperands;
    fn cardId(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> f64 { GDInstructionOperands::cardId(self.as_GDInstructionOperands_mut(), layer, behavior) }
    fn setCardId(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut id: f64) { GDInstructionOperands::setCardId(self.as_GDInstructionOperands_mut(), layer, behavior, id) }
    fn checkCard(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut r#type: String, mut behavior: String, mut expression: String) -> bool { GDInstructionOperands::checkCard(self.as_GDInstructionOperands_mut(), layer, r#type, behavior, expression) }
    fn sourceLayer(&mut self, mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> { GDInstructionOperands::sourceLayer(self.as_GDInstructionOperands_mut(), candidates) }
    fn addPositionFilter(&mut self, mut target: String, mut horizontal: bool, mut op: String, mut threshold: String, mut inverted: bool) { GDInstructionOperands::addPositionFilter(self.as_GDInstructionOperands_mut(), target, horizontal, op, threshold, inverted) }
    fn pickedCount(&mut self, mut target: String, mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> i32 { GDInstructionOperands::pickedCount(self.as_GDInstructionOperands_mut(), target, candidates) }
    fn countInstances(&mut self, mut target: String, mut picked: bool) -> i32 { GDInstructionOperands::countInstances(self.as_GDInstructionOperands_mut(), target, picked) }
    fn collect(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) { GDInstructionOperands::collect(self.as_GDInstructionOperands_mut(), name, list) }
    fn copyGridFields(&mut self, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut fields: Vec<Vec<String>>) -> bool { GDInstructionOperands::copyGridFields(self.as_GDInstructionOperands_mut(), source, target, fields) }
    fn collectScene(&mut self, mut name: String, mut list: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) { GDInstructionOperands::collectScene(self.as_GDInstructionOperands_mut(), name, list) }
    fn owner(&mut self, mut path: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> { GDInstructionOperands::owner(self.as_GDInstructionOperands_mut(), path) }
    fn expressionProperty(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut name: String) -> f64 { GDInstructionOperands::expressionProperty(self.as_GDInstructionOperands_mut(), anyType, name) }
    fn rectangleObjects(&mut self, mut name: String) { GDInstructionOperands::rectangleObjects(self.as_GDInstructionOperands_mut(), name) }
    fn scope(&mut self, mut expression: String) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> { GDInstructionOperands::scope(self.as_GDInstructionOperands_mut(), expression) }
    fn variableText(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> String { GDInstructionOperands::variableText(self.as_GDInstructionOperands_mut(), owner, path) }
    fn rgbMean(&mut self, mut arguments: String) -> String { GDInstructionOperands::rgbMean(self.as_GDInstructionOperands_mut(), arguments) }
    fn hslToRgb(&mut self, mut arguments: String) -> String { GDInstructionOperands::hslToRgb(self.as_GDInstructionOperands_mut(), arguments) }
    fn cameraLayer(&mut self, mut arguments: String) -> String { GDInstructionOperands::cameraLayer(self.as_GDInstructionOperands_mut(), arguments) }
    fn structurePath(&mut self, mut raw: String) -> String { GDInstructionOperands::structurePath(self.as_GDInstructionOperands_mut(), raw) }
    fn objectText(&mut self, mut name: String, mut field: String) -> String { GDInstructionOperands::objectText(self.as_GDInstructionOperands_mut(), name, field) }
    fn choose(&mut self, mut argument: String) -> String { GDInstructionOperands::choose(self.as_GDInstructionOperands_mut(), argument) }
    fn digits(&mut self, mut value: i64, mut size: i32) -> String { GDInstructionOperands::digits(self.as_GDInstructionOperands_mut(), value, size) }
    fn text(&mut self, mut value: String) -> String { GDInstructionOperands::text(self.as_GDInstructionOperands_mut(), value) }
    fn numericVariable(&mut self, mut scope: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) -> f64 { GDInstructionOperands::numericVariable(self.as_GDInstructionOperands_mut(), scope, path) }
    fn behaviorValue(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut function: String, mut argument: String) -> f64 { GDInstructionOperands::behaviorValue(self.as_GDInstructionOperands_mut(), layer, function, argument) }
    fn groupCenter(&mut self, mut group: String, mut horizontal: bool) -> f64 { GDInstructionOperands::groupCenter(self.as_GDInstructionOperands_mut(), group, horizontal) }
    fn betweenPositions(&mut self, mut coordinates: String, mut distance: bool) -> f64 { GDInstructionOperands::betweenPositions(self.as_GDInstructionOperands_mut(), coordinates, distance) }
    fn number(&mut self, mut value: String) -> f64 { GDInstructionOperands::number(self.as_GDInstructionOperands_mut(), value) }
}
impl GDInstructionOperandsDyn for GDInstructionOperands {
    fn as_GDInstructionOperands(&self) -> &GDInstructionOperands { self }
    fn as_GDInstructionOperands_mut(&mut self) -> &mut GDInstructionOperands { self }
}


pub struct PositionFilter {
    pub target: String,
    pub horizontal: bool,
    pub op: String,
    pub threshold: String,
    pub inverted: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of PositionFilter
impl crate::java::lang::JavaCycles::JavaTrace for PositionFilter {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl PositionFilter {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut target: String, mut horizontal: bool, mut op: String, mut threshold: String, mut inverted: bool) -> Self {
            let mut this = Self {
            target: String::new(),
            horizontal: false,
            op: String::new(),
            threshold: String::new(),
            inverted: false,
            };
            this.target = target.clone();
            this.horizontal = horizontal.clone();
            this.op = op.clone();
            this.threshold = threshold.clone();
            this.inverted = inverted.clone();
            this
        }

        pub fn new(mut target: String, mut horizontal: bool, mut op: String, mut threshold: String, mut inverted: bool) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(target, horizontal, op, threshold, inverted))))
        }
}

