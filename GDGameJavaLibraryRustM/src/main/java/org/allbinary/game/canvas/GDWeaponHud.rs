// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
pub struct GDWeaponHud {
    pub slots: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub hotkeys: bool,
    pub width: i32,
    pub height: i32,
    pub bounds: Vec<i32>,
    pub selected: i32,
    pub changedFrame: i64,
    pub lastInput: i64,
    pub flashUntil: i64,
    pub flashColor: i32,
    pub remaining: f64,
    pub duration: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDWeaponHud
impl crate::java::lang::JavaCycles::JavaTrace for GDWeaponHud {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.slots, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.slots);
    }
}

pub static GDWeaponHud_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDWeaponHud>>>> = crate::JavaStatic::new(|| GDWeaponHud::new(0, 0, false));
pub static GDWeaponHud_PANEL: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0x142231);
pub static GDWeaponHud_TEXT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0xf3f6ff);
pub static GDWeaponHud_ACTIVE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0x52dcff);
pub static GDWeaponHud_LOW: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0xff9455);
pub static GDWeaponHud_DISABLED: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0x405063);
pub static GDWeaponHud_FLASH_MILLIS: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 120);

impl GDWeaponHud {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut width: i32, mut height: i32, mut hotkeys: bool) -> Self {
        let mut this = Self {
            slots: None,
            hotkeys: false,
            width: 0,
            height: 0,
            bounds: Vec::new(),
            selected: 0,
            changedFrame: 0_i64,
            lastInput: 0_i64,
            flashUntil: 0_i64,
            flashColor: 0,
            remaining: 0.0,
            duration: 0.0,
        };
        this.slots = ArrayList::new();
        this.bounds = vec![0; (2) as usize];
        this.changedFrame = ((-1) as i64);
        this.lastInput = ((-1) as i64);
        this.width = width.clone();
        this.height = height.clone();
        this.hotkeys = hotkeys.clone();
        this
    }

    pub fn new(mut width: i32, mut height: i32, mut hotkeys: bool) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(width, height, hotkeys))))
    }
    

    pub fn setSlot(&mut self, mut index: i32, mut name: String, mut magazine: i32, mut capacity: i32, mut reserve: i32, mut locked: bool) {
        if index < 1 || index > 64 {
            return;
        }
        while jcall!(self.slots).size() < index {
            jcall!(self.slots).add(crate::java::lang::JavaSelf::java_box_reference(Slot::new()));
        }
        let mut slot: Option<Rc<RefCell<Slot>>> = { let java_object = (jcall!(self.slots).get(index - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Slot>>>>().cloned().expect("ClassCastException")) };
        jcall!(slot).name = name.clone();
        jcall!(slot).locked = locked.clone();
        GDWeaponHud::ammo4(slot.clone(), magazine.clone(), capacity.clone(), reserve.clone());
        if self.selected == 0 && !locked {
            self.selected = index.clone();
        }
        self.bounds = { let java_value = (vec![0; (2 + jcall!(self.slots).size() * 4) as usize]).clone(); java_value };
        let mut step: i32 = self.width / jcall!(self.slots).size();
        for i in (0..{ let java_bound = jcall!(self.slots).size(); java_bound }) {
            let mut at: i32 = 2 + 4 * i;
            { let java_index = (at) as usize; self.bounds[java_index] = step * i; };
            { let java_index = (at + 1) as usize; self.bounds[java_index] = self.height * 2 / 3; };
            { let java_index = (at + 2) as usize; self.bounds[java_index] = step - 2; };
            { let java_index = (at + 3) as usize; self.bounds[java_index] = self.height / 3; };
        }
    }
    

    pub fn ammo4(mut slot: Option<Rc<RefCell<Slot>>>, mut magazine: i32, mut capacity: i32, mut reserve: i32) {
        jcall!(slot).capacity = (1).max(capacity);
        jcall!(slot).magazine = { let assigned = (({ let java_field = jcall!(slot).capacity.clone(); java_field })).min(magazine); assigned };
        jcall!(slot).reserve = reserve.clone();
    }
    

    pub fn select(&mut self, mut index: i32, mut frame: i64) {
        if ({ let java_value = index < 1 || index > jcall!(self.slots).size() || self.selected == index; java_value }) || ({ let java_field = jcall!(jcall!(self.slots).get(index - 1)).locked.clone(); java_field }) {
            return;
        }
        self.selected = index.clone();
        self.changedFrame = frame.clone();
    }
    

    pub fn selected(&mut self) -> i32 {
        return self.selected.clone();
    }
    

    pub fn changed(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut frame: i64 = jcall!(state).frameIndex();
        if self.lastInput != frame && jcall!(state).layerVisible(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) {
            self.lastInput = frame.clone();
            let mut hit: i32 = jcall!(state).titleHit(layer.clone(), self.bounds.clone());
            if hit >= 0 {
                self.select(hit + 1, frame.clone());
            } else if self.hotkeys {
                if ({ let java_value = jcall!(state).justPressed(String::from("q")); java_value }) && !jcall!(self.slots).isEmpty() {
                    { let java_arguments = (self.selected % jcall!(self.slots).size() + 1, frame.clone(),); self.select(java_arguments.0, java_arguments.1) };
                }
                for i in (1..={ let java_bound = jcall!(self.slots).size(); java_bound }) {
                    if jcall!(state).justPressed(format!("{}{}", String::from("Num"), i)) {
                        self.select(i.clone(), frame.clone());
                    }
                }
            }
        }
        return self.changedFrame == frame;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ammo(&mut self, mut magazine: i32, mut capacity: i32, mut reserve: i32) {
        if self.selected > 0 {
            GDWeaponHud::ammo4({ let java_argument = jcall!(self.slots).get(self.selected - 1); java_argument }, magazine.clone(), capacity.clone(), reserve.clone());
        }
    }
    

    pub fn reload(&mut self, mut remaining: f64, mut duration: f64) {
        self.remaining = { let java_value = (((0) as f64).max((remaining) as f64)).clone(); java_value };
        self.duration = { let java_value = (((0) as f64).max((duration) as f64)).clone(); java_value };
    }
    

    pub fn flash(&mut self, mut now: i64, mut empty: bool) {
        self.flashUntil = { let java_value = (now + ((GDWeaponHud_FLASH_MILLIS.with(Clone::clone)) as i64)).clone(); java_value };
        self.flashColor = { let java_value = ((if empty { GDWeaponHud_LOW.with(Clone::clone).clone() } else { GDWeaponHud_TEXT.with(Clone::clone).clone() })).clone(); java_value };
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut now: i64) {
        if self.selected == 0 {
            return;
        }
        let mut slot: Option<Rc<RefCell<Slot>>> = { let java_object = (jcall!(self.slots).get(self.selected - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Slot>>>>().cloned().expect("ClassCastException")) };
        let mut color: i32 = jcall!(graphics).getColor();
        let mut accent: i32 = (if now < self.flashUntil { self.flashColor.clone() } else { (if ({ let java_field = jcall!(slot).magazine.clone(); java_field }) >= 0 && ({ let java_field = jcall!(slot).magazine.clone(); java_field }) * 4 <= ({ let java_field = jcall!(slot).capacity.clone(); java_field }) { GDWeaponHud_LOW.with(Clone::clone).clone() } else { GDWeaponHud_ACTIVE.with(Clone::clone).clone() }) });
        GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y.clone(), self.width.clone(), self.height.clone(), GDWeaponHud_PANEL.with(Clone::clone).clone());
        let mut label: String = (if ({ let java_field = jcall!(slot).magazine.clone(); java_field }) < 0 { String::from("Unlimited") } else { format!("{}{}", format!("{}{}", ({ let java_field = jcall!(slot).magazine.clone(); java_field }), String::from(" / ")), ((if ({ let java_field = jcall!(slot).reserve.clone(); java_field }) < 0 { String::from("Unlimited") } else { ({ let java_field = jcall!(slot).reserve.clone(); java_field }).clone() }))) });
        GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), ({ let java_field = jcall!(slot).name.clone(); java_field }).clone(), x + 8, y + self.height / 6, GDWeaponHud_TEXT.with(Clone::clone).clone());
        GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), label.clone(), x + 8, y + self.height * 2 / 5, accent.clone());
        let mut fill: f64 = (if self.remaining > 0.0 && self.duration > 0.0 { ((0) as f64).max((1.0 - self.remaining / self.duration) as f64) } else { (if ({ let java_field = jcall!(slot).magazine.clone(); java_field }) < 0 { ((1) as f64) } else { ((({ let java_field = jcall!(slot).magazine.clone(); java_field })) as f64) / ((({ let java_field = jcall!(slot).capacity.clone(); java_field })) as f64) }) });
        jcall!(graphics).setColor(0xff000000_u32 as i32 | accent);
        jcall!(graphics).fillRect(x + 8, y + self.height * 11 / 20, ((((((self.width - 16)) as f64) * fill)) as i32), 4);
        for i in (0..{ let java_bound = jcall!(self.slots).size(); java_bound }) {
            let mut at: i32 = 2 + 4 * i;
            let mut left: i32 = x + self.bounds[(at) as usize];
            let mut top: i32 = y + self.bounds[(at + 1) as usize];
            let mut w: i32 = self.bounds[(at + 2) as usize].clone();
            let mut h: i32 = self.bounds[(at + 3) as usize].clone();
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), left.clone(), top.clone(), w.clone(), h.clone(), (if self.selected == i + 1 { accent.clone() } else { GDWeaponHud_DISABLED.with(Clone::clone).clone() }));
            GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), (if ({ let java_field = jcall!(jcall!(self.slots).get(i.clone())).locked.clone(); java_field }) { String::from("-") } else { (i + 1).to_string() }), left + w / 2 - 4, top + h / 2, (if self.selected == i + 1 { GDWeaponHud_PANEL.with(Clone::clone).clone() } else { GDWeaponHud_TEXT.with(Clone::clone).clone() }));
        }
        jcall!(graphics).setColor(color.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            slots: None,
            hotkeys: false,
            width: 0,
            height: 0,
            bounds: Vec::new(),
            selected: 0,
            changedFrame: 0_i64,
            lastInput: 0_i64,
            flashUntil: 0_i64,
            flashColor: 0,
            remaining: 0.0,
            duration: 0.0,
        }
    }
}

pub struct Slot {
    pub name: String,
    pub magazine: i32,
    pub capacity: i32,
    pub reserve: i32,
    pub locked: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Slot
impl crate::java::lang::JavaCycles::JavaTrace for Slot {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Slot {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            name: String::new(),
            magazine: 0,
            capacity: 0,
            reserve: 0,
            locked: false,
        };
        this.name = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

