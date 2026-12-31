// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::LinkedHashMap::LinkedHashMap;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Shared state of the objective, inventory and pause panels in a scene. 
pub struct GDQuestUI {
    pub items: Option<Rc<RefCell<LinkedHashMap<String, Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>>>>>>,
    pub enabled: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDQuestUI
impl crate::java::lang::JavaCycles::JavaTrace for GDQuestUI {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.items, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.items);
    }
}


impl GDQuestUI {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            items: None,
            enabled: false,
        };
        this.items = LinkedHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn panel(&mut self, mut r#type: String, mut title: String, mut inventory: String, mut w: i32, mut h: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn>>> {
        self.enabled = true;
        return Panel::new(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDQuestUI::GDQuestUI>(crate::java::lang::JavaSelf::java_self_address(&*self)), r#type.clone(), title.clone(), inventory.clone(), w.clone(), h.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn>>);
    }
    

    pub fn reset(&mut self) {
        jcall!(self.items).clear();
        self.enabled = false;
    }
    

    // throws Exception
    pub fn quantity(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut inventory: String, mut id: String, mut count: i32) {
        if !jcall!(self.items).containsKey(id.clone()) {
            jcall!(self.items).put(id.clone(), Item::new(id.clone(), false).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>));
        }
        let mut total: i32 = ((0) as i32).max((count) as i32);
        jcall!(jcall!(self.items).get(id.clone())).count = total.clone();
        jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(data).scene.clone(); java_field }).clone()), format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", String::from("Inventories."), inventory), String::from(".")), id), String::from(".Count")), crate::java_into_object(total.clone()));
    }
    

    // throws Exception
    pub fn process(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut instruction: String) -> bool {
        if (String::from("InventoryUI::DefineItem") == instruction.clone()) {
            { let java_receiver = self.items.clone(); let java_arguments = ({ let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, Item::new({ let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, { let java_argument = (String::from("Consumable") == { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(5),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            return true;
        }
        if (String::from("Inventories::SetItemCount") == instruction.clone()) {
            { let java_arguments = (data.clone(), { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(3),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(4),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, ((jcall!(data).n(2)) as i32),); self.quantity(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
            return true;
        }
        if (String::from("InventoryUI::AddItems") == instruction.clone()) || (String::from("Inventories::RemoveItem") == instruction.clone()) {
            let mut id: String = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result };
            let mut current: i32 = (if jcall!(self.items).containsKey(id.clone()) { ({ let java_field = jcall!(jcall!(self.items).get(id.clone())).count.clone(); java_field }).clone() } else { 0 });
            { let java_arguments = (data.clone(), { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, id.clone(), current + ((if instruction.ends_with(&String::from("RemoveItem")) { -1 } else { ((jcall!(data).n(3)) as i32) })),); self.quantity(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
            return true;
        }
        if (String::from("Inventories::SetIsItemEquipped") == instruction.clone()) {
            let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>> = { let java_receiver = self.items.clone(); let java_arguments = ({ let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result };
            if crate::java::lang::JavaSelf::java_is_null(&(item)) {
                return false;
            }
            jcall!(item).as_Item_mut().equipped = String::from("yes").eq_ignore_ascii_case(&jcall!(data).p(3));
            return true;
        }
        { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(0), ({ let java_field = jcall!(data).selection.clone(); java_field }).clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
        let mut accepted: bool = false;
        let mut operation: String = instruction[(instruction.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        {
            let java_iterable = (({ let java_field = jcall!(data).selection.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().questPanel.clone(); java_field }), &Panel_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                accepted |= { let java_arguments = (data.clone(), layer.clone(), operation.clone(),); crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn::process(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().questPanel.clone(); java_field })), java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            }
        }
        return accepted.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDQuestUI ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            items: None,
            enabled: false,
        }
    }
}

pub struct Task {
    pub title: String,
    pub target: i32,
    pub reward: i32,
    pub progress: i32,
    pub claimed: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Task
impl crate::java::lang::JavaCycles::JavaTrace for Task {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Task {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut title: String, mut target: i32, mut reward: i32) -> Self {
            let mut this = Self {
            title: String::new(),
            target: 0,
            reward: 0,
            progress: 0,
            claimed: false,
            };
            this.title = title.clone();
            this.target = { let java_value = (((1) as i32).max((target) as i32)).clone(); java_value };
            this.reward = reward.clone();
            this
        }

        pub fn new(mut title: String, mut target: i32, mut reward: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(title, target, reward))))
        }
}
pub trait TaskDyn: std::any::Any {
    fn as_Task(&self) -> &Task;
    fn as_Task_mut(&mut self) -> &mut Task;
}
impl TaskDyn for Task {
    fn as_Task(&self) -> &Task { self }
    fn as_Task_mut(&mut self) -> &mut Task { self }
}


pub struct Item {
    pub name: String,
    pub consumable: bool,
    pub count: i32,
    pub equipped: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Item
impl crate::java::lang::JavaCycles::JavaTrace for Item {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Item {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut name: String, mut consumable: bool) -> Self {
            let mut this = Self {
            name: String::new(),
            consumable: false,
            count: 0,
            equipped: false,
            };
            this.name = name.clone();
            this.consumable = consumable.clone();
            this
        }

        pub fn new(mut name: String, mut consumable: bool) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(name, consumable))))
        }
}
pub trait ItemDyn: std::any::Any {
    fn as_Item(&self) -> &Item;
    fn as_Item_mut(&mut self) -> &mut Item;
}
impl ItemDyn for Item {
    fn as_Item(&self) -> &Item { self }
    fn as_Item_mut(&mut self) -> &mut Item { self }
}


pub struct Panel {
    pub ui: Option<Rc<RefCell<GDQuestUI>>>,
    pub r#type: String,
    pub title: String,
    pub inventory: String,
    pub width: i32,
    pub height: i32,
    pub tasks: Option<Rc<RefCell<LinkedHashMap<String, Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::TaskDyn>>>>>>>,
    pub opened: bool,
    pub interactive: bool,
    pub closed: i64,
    pub used: i64,
    pub claimed: i64,
    pub sampled: i64,
    pub banner: String,
    pub until: i64,
    pub previousScale: f64,
    pub markerX: i32,
    pub markerY: i32,
    pub pointing: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Panel
impl crate::java::lang::JavaCycles::JavaTrace for Panel {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.ui, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.tasks, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.ui);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.tasks);
    }
}

    pub static Panel_EMPTY: crate::JavaStatic<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn>>>> = crate::JavaStatic::new(|| Panel::new(GDQuestUI::new(), String::from(""), String::from(""), String::from(""), 0, 0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn>>));

impl Panel {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut ui: Option<Rc<RefCell<GDQuestUI>>>, mut r#type: String, mut title: String, mut inventory: String, mut width: i32, mut height: i32) -> Self {
            let mut this = Self {
            ui: None,
            r#type: String::new(),
            title: String::new(),
            inventory: String::new(),
            width: 0,
            height: 0,
            tasks: None,
            opened: false,
            interactive: false,
            closed: 0_i64,
            used: 0_i64,
            claimed: 0_i64,
            sampled: 0_i64,
            banner: String::new(),
            until: 0_i64,
            previousScale: 0.0,
            markerX: 0,
            markerY: 0,
            pointing: false,
            };
        this.tasks = LinkedHashMap::new();
        this.interactive = true;
        this.closed = ((-1) as i64);
        this.used = ((-1) as i64);
        this.claimed = ((-1) as i64);
        this.sampled = ((-1) as i64);
        this.banner = String::from("");
        this.previousScale = 1.0;
            this.ui = ui.clone();
            this.r#type = r#type.clone();
            this.title = title.clone();
            this.inventory = inventory.clone();
            this.width = width.clone();
            this.height = height.clone();
            this
        }

        pub fn new(mut ui: Option<Rc<RefCell<GDQuestUI>>>, mut r#type: String, mut title: String, mut inventory: String, mut width: i32, mut height: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(ui, r#type, title, inventory, width, height))))
        }
        

        pub fn show(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut open: bool) {
            if self.opened == open {
                return;
            }
            if (String::from("PauseDialog") == self.r#type.clone()) {
                if open {
                    self.previousScale = { let java_value = (({ let java_field = jcall!(state).timeScale.clone(); java_field })).clone(); java_value }.clone();
                }
                jcall!(state).timeScale = (if open { ((0) as f64) } else { self.previousScale.clone() });
            }
            self.opened = open.clone();
            if !open {
                self.closed = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
            }
        }
        

        // throws Exception
        pub fn input(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
            let mut state: Option<Rc<RefCell<GDInstructionState>>> = ({ let java_field = jcall!(data).state.clone(); java_field }).clone();
            let mut frame: i64 = jcall!(state).frameIndex();
            if frame == self.sampled {
                return;
            }
            self.sampled = frame.clone();
            if ({ let java_value = self.opened && jcall!(state).justPressed(String::from("Escape")); java_value }) && !(String::from("PauseDialog") == self.r#type.clone()) {
                self.show(state.clone(), false);
            }
            if !self.opened && !(String::from("InventoryBar") == self.r#type.clone()) {
                return;
            }
            if (String::from("MissionsDialog") == self.r#type.clone()) {
                let mut row: i32 = 0;
                {
                    let java_iterable = (jcall!(self.tasks).values()).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut task: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::TaskDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    if !({ let java_field = jcall!(task).as_Task_mut().claimed.clone(); java_field }) && ({ let java_field = jcall!(task).as_Task_mut().progress.clone(); java_field }) >= ({ let java_field = jcall!(task).as_Task_mut().target.clone(); java_field }) && jcall!(state).titleHit(layer.clone(), vec![self.width.clone(), self.height.clone(), 12, 54 + row * 44, self.width - 24, 40]) == 0 {
                        self.claimed = frame.clone();
                        jcall!(task).as_Task_mut().claimed = true;
                        jcall!(({ let java_field = jcall!(data).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("ClaimedAmount"), crate::java_into_object(({ let java_field = jcall!(task).as_Task_mut().reward.clone(); java_field }).clone()));
                    }
                    row += 1;
                    }
                }
            } else if (String::from("PauseDialog") == self.r#type.clone()) {
                if jcall!(state).titleHit(layer.clone(), vec![self.width.clone(), self.height.clone(), 0, 50, self.width.clone(), self.height - 50]) == 0 {
                    self.show(state.clone(), false);
                }
            } else if self.interactive {
                let mut slot: i32 = 0;
                {
                    let java_iterable = (jcall!(({ let java_field = jcall!(self.ui).items.clone(); java_field })).keySet()).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut key: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>> = jcall!(({ let java_field = jcall!(self.ui).items.clone(); java_field })).get(key.clone());
                    if ({ let java_field = jcall!(item).as_Item_mut().count.clone(); java_field }) < 1 {
                        continue;
                    }
                    let mut bar: bool = (String::from("InventoryBar") == self.r#type.clone());
                    let mut x: i32 = (if bar { slot * 84 } else { 12 });
                    let mut y: i32 = (if bar { 8 } else { 54 + slot * 44 });
                    let mut w: i32 = (if bar { 80 } else { self.width - 24 });
                    if ({ let java_field = jcall!(item).as_Item_mut().consumable.clone(); java_field }) && (({ let java_value = jcall!(state).justPressed(format!("{}{}", String::from("Num"), (slot + 1))); java_value }) || jcall!(state).titleHit(layer.clone(), vec![self.width.clone(), self.height.clone(), x.clone(), y.clone(), w.clone(), (if bar { 88 } else { 40 })]) == 0) {
                        jcall!(self.ui).quantity(data.clone(), self.inventory.clone(), key.clone(), ({ let java_field = jcall!(item).as_Item_mut().count.clone(); java_field }) - 1);
                        self.used = frame.clone();
                        break;
                    }
                    slot += 1;
                    }
                }
            }
        }
        

        // throws Exception
        pub fn process(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut op: String) -> bool {
            let mut state: Option<Rc<RefCell<GDInstructionState>>> = ({ let java_field = jcall!(data).state.clone(); java_field }).clone();
            self.input(data.clone(), layer.clone());
            match op {
                switch_value if switch_value == String::from("IsOpen") => {
                    return self.opened.clone();
                }
                switch_value if switch_value == String::from("WasClosed") => {
                    return self.closed == jcall!(state).frameIndex();
                }
                switch_value if switch_value == String::from("WasItemUsed") => {
                    return self.used == jcall!(state).frameIndex();
                }
                switch_value if switch_value == String::from("WasRewardClaimed") => {
                    return self.claimed == jcall!(state).frameIndex();
                }
                switch_value if switch_value == String::from("Toggle") => {
                    { let java_arguments = (state.clone(), !self.opened,); self.show(java_arguments.0, java_arguments.1) };
                    
                }
                switch_value if switch_value == String::from("Open") => {
                    self.show(state.clone(), true);
                    
                }
                switch_value if switch_value == String::from("Close") => {
                    self.show(state.clone(), false);
                    
                }
                switch_value if switch_value == String::from("SetInteractive") => {
                    self.interactive = { let java_value = (String::from("yes").eq_ignore_ascii_case(&jcall!(data).p(1))).clone(); java_value };
                    
                }
                switch_value if switch_value == String::from("StartMission") => {
                    self.banner = { let java_value = (format!("{}{}", format!("{}{}", { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }, String::from("  -  ")), { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result })).clone(); java_value };
                    self.until = { let java_value = ((std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64) + 4000).clone(); java_value };
                    
                }
                switch_value if switch_value == String::from("CompleteMission") => {
                    self.banner = String::from("Mission complete!");
                    self.until = { let java_value = ((std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64) + 4000).clone(); java_value };
                    
                }
                switch_value if switch_value == String::from("AddMission") || switch_value == String::from("AddObjective") => {
                    let mut mission: bool = (op == String::from("AddMission"));
                    { let java_receiver = self.tasks.clone(); let java_arguments = ({ let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, Task::new({ let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, { let java_argument = ((jcall!(data).n((if mission { 4 } else { 3 }))) as i32); java_argument }, { let java_argument = (if mission { ((jcall!(data).n(5)) as i32) } else { 0 }); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::TaskDyn>>),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("AddObjectiveProgress") || switch_value == String::from("CompleteObjective") || switch_value == String::from("SetMissionProgress") || switch_value == String::from("AddMissionProgress") => {
                    let mut task: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::TaskDyn>>> = { let java_receiver = self.tasks.clone(); let java_arguments = ({ let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result };
                    if crate::java::lang::JavaSelf::java_is_null(&(task)) {
                        return false;
                    }
                    if (op == String::from("CompleteObjective")) {
                        jcall!(task).as_Task_mut().progress = { let assigned = ({ let java_field = jcall!(task).as_Task_mut().target.clone(); java_field }).clone(); assigned };
                    } else if (op == String::from("SetMissionProgress")) {
                        jcall!(task).as_Task_mut().progress = ((jcall!(data).n(2)) as i32);
                    } else {
                        jcall!(task).as_Task_mut().progress += ((jcall!(data).n(2)) as i32);
                    }
                    
                }
                switch_value if switch_value == String::from("PointToObject") => {
                    let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2), targets.clone(),); jcall!(java_receiver).collect(java_arguments.0, java_arguments.1); };
                    self.pointing = { let java_value = (!jcall!(targets).isEmpty()).clone(); java_value };
                    if self.pointing {
                        self.markerX = { let java_value = (jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(targets).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()).clone(); java_value };
                        self.markerY = { let java_value = (jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(targets).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() - 16).clone(); java_value };
                    }
                    
                }
                switch_value if switch_value == String::from("ClearTarget") => {
                    self.pointing = false;
                    
                }
                _ => {
                    return false;
                }
            }
            return true;
        }
        

        pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
            if self.r#type.ends_with(&String::from("Dialog")) && !self.opened {
                return;
            }
            let mut oldFont: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
            let mut oldColor: i32 = jcall!(graphics).getColor();
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 16); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                if (self.r#type == String::from("ObjectiveMarker")) {
                    if self.pointing {
                        GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), String::from("V"), self.markerX.clone(), self.markerY.clone());
                    }
                    return;
                }
                if (self.r#type == String::from("MissionBanner")) {
                    if (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64) < self.until {
                        GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y.clone(), self.width.clone(), 46, 0x263e5b);
                        GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.banner.clone(), x + self.width / 2, y + 23);
                    }
                    return;
                }
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y.clone(), self.width.clone(), self.height.clone(), 0x162840);
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.title.clone(), x + self.width / 2, y + 18);
                if (self.r#type == String::from("PauseDialog")) {
                    GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), String::from("Resume"), x + self.width / 2, y + self.height / 2);
                } else if self.r#type.starts_with(&String::from("Inventory")) {
                    let mut slot: i32 = 0;
                    {
                        let java_iterable = (jcall!(({ let java_field = jcall!(self.ui).items.clone(); java_field })).values()).clone();
                        let java_iterator = jcall!(java_iterable).iterator();
                        while jcall!(java_iterator).hasNext() {
                            let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                        if ({ let java_field = jcall!(item).as_Item_mut().count.clone(); java_field }) < 1 {
                            continue;
                        }
                        let mut bar: bool = (self.r#type == String::from("InventoryBar"));
                        let mut left: i32 = (if bar { x + slot * 84 + 2 } else { x + 12 });
                        let mut top: i32 = (if bar { y + 10 } else { y + 54 + slot * 44 });
                        let mut w: i32 = (if bar { 80 } else { self.width - 24 });
                        GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), left.clone(), top.clone(), w.clone(), (if bar { 86 } else { 40 }), (if ({ let java_field = jcall!(item).as_Item_mut().equipped.clone(); java_field }) { 0x236e72 } else { 0x34516c }));
                        GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(item).as_Item_mut().name.clone(); java_field }).clone(), left + w / 2, top + ((if bar { 26 } else { 20 })));
                        if bar {
                            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), format!("{}{}", String::from("x"), ({ let java_field = jcall!(item).as_Item_mut().count.clone(); java_field })), left + w / 2, top + 60);
                        }
                        slot += 1;
                        }
                    }
                } else {
                    let mut row: i32 = 0;
                    {
                        let java_iterable = (jcall!(self.tasks).values()).clone();
                        let java_iterator = jcall!(java_iterable).iterator();
                        while jcall!(java_iterator).hasNext() {
                            let mut task: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::TaskDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                        let mut progress: String = format!("{}{}", format!("{}{}", ((({ let java_field = jcall!(task).as_Task_mut().progress.clone(); java_field })) as i32).min((({ let java_field = jcall!(task).as_Task_mut().target.clone(); java_field })) as i32), String::from(" / ")), ({ let java_field = jcall!(task).as_Task_mut().target.clone(); java_field }));
                        let mut done: bool = ({ let java_field = jcall!(task).as_Task_mut().progress.clone(); java_field }) >= ({ let java_field = jcall!(task).as_Task_mut().target.clone(); java_field });
                        let mut claim: bool = !({ let java_field = jcall!(task).as_Task_mut().claimed.clone(); java_field }) && done && ({ let java_field = jcall!(task).as_Task_mut().reward.clone(); java_field }) > 0;
                        GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), format!("{}{}", format!("{}{}", ({ let java_field = jcall!(task).as_Task_mut().title.clone(); java_field }), String::from("   ")), ((if claim { format!("{}{}", String::from("Claim "), ({ let java_field = jcall!(task).as_Task_mut().reward.clone(); java_field })) } else { progress.clone() }))), x + 15, y + ((if self.opened { 74 + 44 * row } else { 45 + 25 * row })), (if done { 0x8ce6aa } else { 0xe4edf4 }));
                        row += 1;
                        }
                    }
                }
            })) {
                Ok(_) => {}
                Err(error) => std::panic::resume_unwind(error),
            }
            { // finally
                jcall!(graphics).setFont(oldFont.clone());
                jcall!(graphics).setColor(oldColor.clone());
            }
        }
}
pub trait PanelDyn: std::any::Any {
    fn as_Panel(&self) -> &Panel;
    fn as_Panel_mut(&mut self) -> &mut Panel;
    fn show(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut open: bool) { Panel::show(self.as_Panel_mut(), state, open) }
    fn input(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) { Panel::input(self.as_Panel_mut(), data, layer) }
    fn process(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut op: String) -> bool { Panel::process(self.as_Panel_mut(), data, layer, op) }
    fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) { Panel::paint(self.as_Panel_mut(), graphics, x, y) }
}
impl PanelDyn for Panel {
    fn as_Panel(&self) -> &Panel { self }
    fn as_Panel_mut(&mut self) -> &mut Panel { self }
}


