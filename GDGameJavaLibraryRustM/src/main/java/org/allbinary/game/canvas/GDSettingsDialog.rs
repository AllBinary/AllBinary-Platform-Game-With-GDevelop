// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::json::me::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Original dialog bounds and labels, shared settings by storage name. 
pub struct GDSettingsDialog {
    pub pause: bool,
    pub freeze: bool,
    pub save: bool,
    pub closeOnEscape: bool,
    pub title: String,
    pub storage: String,
    pub resetLabel: String,
    pub bounds: Vec<i32>,
    pub buttons: Vec<String>,
    pub rows: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub categories: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub page: i32,
    pub selection: i32,
    pub first: i32,
    pub previousScale: f64,
    pub lastInput: i64,
    pub changed: i64,
    pub moved: i64,
    pub closed: i64,
    pub clicked: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDSettingsDialog
impl crate::java::lang::JavaCycles::JavaTrace for GDSettingsDialog {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rows, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.categories, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rows);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.categories);
    }
}

pub static GDSettingsDialog_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDSettingsDialog>>>> = crate::JavaStatic::new(|| GDSettingsDialog::new(false, false, false, false, String::from(""), String::from(""), String::from(""), vec![0; (0) as usize], vec![String::new(); (0) as usize]));
pub static GDSettingsDialog_SLIDER: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0);
pub static GDSettingsDialog_TOGGLE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 1);
pub static GDSettingsDialog_CHOICE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 2);

impl GDSettingsDialog {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut pause: bool, mut freeze: bool, mut save: bool, mut closeOnEscape: bool, mut title: String, mut storage: String, mut resetLabel: String, mut bounds: Vec<i32>, mut buttons: Vec<String>) -> Self {
        let mut this = Self {
            pause: false,
            freeze: false,
            save: false,
            closeOnEscape: false,
            title: String::new(),
            storage: String::new(),
            resetLabel: String::new(),
            bounds: Vec::new(),
            buttons: Vec::new(),
            rows: None,
            categories: None,
            page: 0,
            selection: 0,
            first: 0,
            previousScale: 0.0,
            lastInput: 0_i64,
            changed: 0_i64,
            moved: 0_i64,
            closed: 0_i64,
            clicked: String::new(),
        };
        this.rows = ArrayList::new();
        this.categories = ArrayList::new();
        this.previousScale = 1.0;
        this.lastInput = ((-1) as i64);
        this.changed = ((-1) as i64);
        this.moved = ((-1) as i64);
        this.closed = ((-1) as i64);
        this.clicked = String::from("");
        this.pause = pause.clone();
        this.freeze = freeze.clone();
        this.save = save.clone();
        this.closeOnEscape = closeOnEscape.clone();
        this.title = title.clone();
        this.storage = storage.clone();
        this.resetLabel = resetLabel.clone();
        this.bounds = bounds.clone();
        this.buttons = buttons.clone();
        this
    }

    pub fn new(mut pause: bool, mut freeze: bool, mut save: bool, mut closeOnEscape: bool, mut title: String, mut storage: String, mut resetLabel: String, mut bounds: Vec<i32>, mut buttons: Vec<String>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)))))
    }
    

    // throws Exception
    pub fn add(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>, mut caption: String, mut category: String) {
        {
            let java_list = (self.rows).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut row: Option<Rc<RefCell<Row>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(({ let java_field = jcall!(row).item.clone(); java_field })).as_Item_mut().id.clone(); java_field }) == ({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone()) {
                return;
            }
            }
        }
        let mut shared: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>> = jcall!(({ let java_field = jcall!(state).dialogs.clone(); java_field })).register(state.clone(), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog>(crate::java::lang::JavaSelf::java_self_address(&*self)), item.clone());
        jcall!(self.rows).add(crate::java::lang::JavaSelf::java_box_reference(Row::new(shared.clone(), caption.clone(), category.clone())));
        if !jcall!(self.categories).contains(crate::java_into_object(category.clone())) {
            jcall!(self.categories).add(crate::java_into_object(category.clone()));
        }
    }
    

    // throws Exception
    pub fn slider(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut id: String, mut label: String, mut low: f64, mut high: f64, mut initial: f64, mut step: f64, mut suffix: String, mut group: String) {
        { let java_arguments = (state.clone(), Item::new(GDSettingsDialog_SLIDER.with(Clone::clone).clone(), id.clone(), low.clone(), high.clone(), step.clone(), initial.clone(), vec![String::new(); (0) as usize], suffix.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>), label.clone(), group.clone(),); self.add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    // throws Exception
    pub fn toggle(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut id: String, mut label: String, mut on: bool, mut group: String) {
        { let java_arguments = (state.clone(), Item::new(GDSettingsDialog_TOGGLE.with(Clone::clone).clone(), id.clone(), 0.0, 1.0, 1.0, (((if on { 1 } else { 0 })) as f64), vec![String::new(); (0) as usize], String::from("")).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>), label.clone(), group.clone(),); self.add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    // throws Exception
    pub fn choice(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut id: String, mut label: String, mut values: String, mut initial: i32, mut group: String) {
        let mut options: Vec<String> = values.split(&String::from(",")).map(String::from).collect::<Vec<String>>();
        { let java_arguments = (state.clone(), Item::new(GDSettingsDialog_CHOICE.with(Clone::clone).clone(), id.clone(), 0.0, (((options.len() as i32) - 1) as f64), 1.0, ((initial) as f64).clone(), options.clone(), String::from("")).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>), label.clone(), group.clone(),); self.add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    pub fn describe(&mut self, mut id: String, mut text: String) {
        {
            let java_list = (self.rows).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut row: Option<Rc<RefCell<Row>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(({ let java_field = jcall!(row).item.clone(); java_field })).as_Item_mut().id.clone(); java_field }) == id.clone()) {
                jcall!(row).description = text.clone();
            }
            }
        }
    }
    

    pub fn reset(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.rows).clear();
        jcall!(self.categories).clear();
        self.lastInput = ((-1) as i64);
        self.closed = ((-1) as i64);
        self.moved = ((-1) as i64);
        self.changed = ((-1) as i64);
        self.clicked = String::from("");
        { let java_arguments = (false,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
    }
    

    pub fn open(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } && self.freeze {
            self.previousScale = { let java_value = (({ let java_field = jcall!(state).timeScale.clone(); java_field })).clone(); java_value }.clone();
            jcall!(state).timeScale = 0.0;
        }
        if !self.pause {
            jcall!(({ let java_field = jcall!(state).dialogs.clone(); java_field })).active = self.storage.clone();
        }
        self.page = 0;
        self.selection = 0;
        self.first = 0;
        self.lastInput = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        self.closed = ((-1) as i64);
        self.clicked = String::from("");
        { let java_arguments = (true,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
    }
    

    pub fn close(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if self.freeze {
            jcall!(state).timeScale = self.previousScale.clone();
        }
        self.closed = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        { let java_arguments = (false,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
    }
    

    pub fn page(&mut self) -> i32 {
        return self.page.clone();
    }
    

    pub fn rowCount(&mut self) -> i32 {
        return jcall!(self.rows).size();
    }
    

    pub fn wasClosed(&mut self, mut frame: i64) -> bool {
        return self.closed == frame;
    }
    

    pub fn moved(&mut self, mut frame: i64) -> bool {
        return self.moved == frame;
    }
    

    pub fn changed(&mut self, mut frame: i64) -> bool {
        return self.changed == frame;
    }
    

    pub fn clicked(&mut self, mut name: String) -> bool {
        return ({ let java_value = !name.is_empty(); java_value }) && self.clicked.eq_ignore_ascii_case(&name.clone());
    }
    

    pub fn count(&mut self) -> i32 {
        if self.pause {
            return (self.buttons.len() as i32).clone();
        }
        if jcall!(self.categories).isEmpty() {
            return 0;
        }
        let mut count: i32 = 0;
        let mut category: String = jcall!(self.categories).get(self.page.clone());
        {
            let java_list = (self.rows).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut row: Option<Rc<RefCell<Row>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(row).category.clone(); java_field }) == category.clone()) {
                count += 1;
            }
            }
        }
        return count.clone();
    }
    

    pub fn row(&mut self, mut index: i32) -> Option<Rc<RefCell<Row>>> {
        let mut category: String = jcall!(self.categories).get(self.page.clone());
        let mut current: i32 = 0;
        {
            let java_list = (self.rows).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut row: Option<Rc<RefCell<Row>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(row).category.clone(); java_field }) == category.clone()) && ({ let value = current; current += 1; value }) == index {
                return row.clone();
            }
            }
        }
        panic!("{:?}", format!("{}: {:?}", "IndexOutOfBoundsException", (format!("{}{}", String::from("Settings row "), index))));
    }
    

    pub fn capacity(&mut self) -> i32 {
        if self.pause {
            return (self.buttons.len() as i32).clone();
        }
        return ((1) as i32).max(((self.bounds[(22) as usize] + self.bounds[(2) as usize]) / (self.bounds[(6) as usize] + self.bounds[(2) as usize])) as i32);
    }
    

    pub fn top(&mut self, mut index: i32) -> i32 {
        return self.bounds[(4) as usize] + (index - self.first) * (self.bounds[(6) as usize] + self.bounds[(2) as usize]);
    }
    

    pub fn contains(mut bounds: Vec<i32>, mut offset: i32, mut x: i32, mut y: i32) -> bool {
        return x >= bounds[(offset) as usize] && y >= bounds[(offset + 1) as usize] && x < bounds[(offset) as usize] + bounds[(offset + 2) as usize] && y < bounds[(offset + 1) as usize] + bounds[(offset + 3) as usize];
    }
    

    // throws Exception
    pub fn adjust(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>, mut desired: f64) {
        let mut previous: f64 = ({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }).clone();
        jcall!(item).assign(desired.clone());
        if previous != ({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }) {
            self.changed = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
            jcall!(({ let java_field = jcall!(state).dialogs.clone(); java_field })).write(state.clone(), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog>(crate::java::lang::JavaSelf::java_self_address(&*self)), item.clone());
        }
    }
    

    pub fn select(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut index: i32) {
        if self.selection != index {
            self.moved = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        }
        self.selection = index.clone();
        self.first = { let java_value = (((0) as i32).max((((self.first) as i32).min((index) as i32)) as i32)).clone(); java_value };
        if index >= self.first + self.capacity() {
            self.first = index - self.capacity() + 1;
        }
    }
    

    // throws Exception
    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut frame: i64 = jcall!(state).frameIndex();
        if self.lastInput == frame {
            return;
        }
        self.lastInput = frame.clone();
        self.clicked = String::from("");
        if !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        let mut px: i32 = jcall!(state).dialogCoordinate(layer.clone(), true);
        let mut py: i32 = jcall!(state).dialogCoordinate(layer.clone(), false);
        if ({ let java_value = (self.closeOnEscape && jcall!(state).justPressed(String::from("Escape"))); java_value }) || (!self.pause && GDSettingsDialog::contains(self.bounds.clone(), 11, px.clone(), py.clone())) {
            self.close(state.clone(), layer.clone());
            return;
        }
        if !self.pause {
            if GDSettingsDialog::contains(self.bounds.clone(), 15, px.clone(), py.clone()) {
                {
                    let java_list = (self.rows).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut row: Option<Rc<RefCell<Row>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    { let java_arguments = (state.clone(), ({ let java_field = jcall!(row).item.clone(); java_field }).clone(), ({ let java_field = jcall!(({ let java_field = jcall!(row).item.clone(); java_field })).as_Item_mut().initial.clone(); java_field }).clone(),); self.adjust(java_arguments.0, java_arguments.1, java_arguments.2) };
                    }
                }
                return;
            }
            if jcall!(self.categories).size() > 1 && py >= self.bounds[(8) as usize] && py < self.bounds[(8) as usize] + self.bounds[(10) as usize] && px >= self.bounds[(7) as usize] {
                let mut requested: i32 = (px - self.bounds[(7) as usize]) / (self.bounds[(9) as usize] + self.bounds[(2) as usize]);
                if requested < jcall!(self.categories).size() && requested != self.page {
                    self.page = requested.clone();
                    self.first = 0;
                    self.selection = 0;
                    self.moved = frame.clone();
                }
                return;
            }
        }
        let mut count: i32 = self.count();
        if count == 0 {
            return;
        }
        if ({ let java_value = jcall!(state).justPressed(String::from("Up")); java_value }) || jcall!(state).justPressed(String::from("w")) {
            { let java_arguments = (state.clone(), (self.selection + count - 1) % count,); self.select(java_arguments.0, java_arguments.1) };
        }
        if ({ let java_value = jcall!(state).justPressed(String::from("Down")); java_value }) || jcall!(state).justPressed(String::from("s")) {
            { let java_arguments = (state.clone(), (self.selection + 1) % count,); self.select(java_arguments.0, java_arguments.1) };
        }
        let mut left: i32 = self.bounds[(3) as usize].clone();
        let mut width: i32 = self.bounds[(5) as usize].clone();
        let mut hit: bool = false;
        if px >= left && px < left + width {
            for i in (self.first..((count) as i32).min((self.first + self.capacity()) as i32)) {
                if ({ let java_value = py >= self.top(i.clone()); java_value }) && py < self.top(i.clone()) + self.bounds[(6) as usize] {
                    self.select(state.clone(), i.clone());
                    hit = true;
                    break;
                }
            }
        }
        let mut confirm: bool = ({ let java_value = jcall!(state).justPressed(String::from("Return")); java_value }) || jcall!(state).justPressed(String::from("Space"));
        if self.pause {
            if hit || confirm {
                self.clicked = { let java_value = (self.buttons[(self.selection) as usize]).clone(); java_value }.clone();
                self.close(state.clone(), layer.clone());
            }
            return;
        }
        let mut previous: bool = ({ let java_value = jcall!(state).justPressed(String::from("Left")); java_value }) || jcall!(state).justPressed(String::from("a"));
        let mut next: bool = ({ let java_value = jcall!(state).justPressed(String::from("Right")); java_value }) || jcall!(state).justPressed(String::from("d"));
        if !hit && !previous && !next && !confirm {
            return;
        }
        let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.selection.clone(),); self.row(java_arguments.0) }).item.clone(); java_field }).clone();
        if ({ let java_field = jcall!(item).as_Item_mut().kind.clone(); java_field }) == GDSettingsDialog_TOGGLE.with(Clone::clone) {
            { let java_arguments = (state.clone(), item.clone(), (((if ({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }) >= 0.5 { 0 } else { 1 })) as f64),); self.adjust(java_arguments.0, java_arguments.1, java_arguments.2) };
        } else if ({ let java_field = jcall!(item).as_Item_mut().kind.clone(); java_field }) == GDSettingsDialog_CHOICE.with(Clone::clone) {
            let mut step: i32 = (if previous || hit && px < left + width * 3 / 5 { -1 } else { 1 });
            let mut size: i32 = (({ let java_field = jcall!(item).as_Item_mut().choices.clone(); java_field }).len() as i32).clone();
            if size > 0 {
                { let java_arguments = (state.clone(), item.clone(), (((((({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field })) as i32) + size + step) % size) as f64),); self.adjust(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
        } else if hit {
            let mut sliderLeft: i32 = left + width / 2;
            let mut fraction: f64 = (((px - sliderLeft)) as f64) / ((((1) as i32).max((width / 2 - 100) as i32)) as f64);
            { let java_arguments = (state.clone(), item.clone(), ({ let java_field = jcall!(item).as_Item_mut().low.clone(); java_field }) + (({ let java_field = jcall!(item).as_Item_mut().high.clone(); java_field }) - ({ let java_field = jcall!(item).as_Item_mut().low.clone(); java_field })) * ((0) as f64).max((((1) as f64).min((fraction) as f64)) as f64),); self.adjust(java_arguments.0, java_arguments.1, java_arguments.2) };
        } else if !confirm {
            { let java_arguments = (state.clone(), item.clone(), ({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }) + ((if previous { -({ let java_field = jcall!(item).as_Item_mut().step.clone(); java_field }) } else { ({ let java_field = jcall!(item).as_Item_mut().step.clone(); java_field }).clone() })),); self.adjust(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
    }
    

    pub fn r#box(mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut left: i32, mut top: i32, mut w: i32, mut h: i32, mut color: i32) {
        if w <= 0 || h <= 0 {
            return;
        }
        jcall!(g).setColor(0xff000000_u32 as i32 | color);
        if w < 12 || h < 12 {
            jcall!(g).fillRect(left.clone(), top.clone(), w.clone(), h.clone());
            return;
        }
        jcall!(g).fillRect(left.clone(), top + 4, w.clone(), h - 8);
        jcall!(g).fillRect(left + 1, top + 2, w - 2, 2);
        jcall!(g).fillRect(left + 1, top + h - 4, w - 2, 2);
        jcall!(g).fillRect(left + 2, top + 1, w - 4, 1);
        jcall!(g).fillRect(left + 2, top + h - 2, w - 4, 1);
        jcall!(g).fillRect(left + 4, top.clone(), w - 8, 1);
        jcall!(g).fillRect(left + 4, top + h - 1, w - 8, 1);
    }
    

    pub fn text(mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut label: String, mut left: i32, mut middle: i32, mut color: i32) {
        jcall!(g).setColor(0xff000000_u32 as i32 | color);
        { let java_receiver = g.clone(); let java_arguments = (label.clone(), left.clone(), middle - crate::javax::microedition::lcdui::Font::Font::getHeightOnReference(({ let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) }).clone()) / 2, crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone),); jcall!(java_receiver).drawString(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
    }
    

    pub fn center(mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut label: String, mut x: i32, mut middle: i32) {
        GDSettingsDialog::text(g.clone(), label.clone(), x - crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference(({ let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) }).clone(), label.clone()) / 2, middle.clone(), 0xffffff);
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut original: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut color: i32 = jcall!(graphics).getColor();
        let mut width: i32 = self.bounds[(0) as usize].clone();
        let mut height: i32 = self.bounds[(1) as usize].clone();
        let mut accent: i32 = (if self.pause { 0x9959ba } else { 0x316eaf });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            GDSettingsDialog::r#box(graphics.clone(), x + 16, y + 16, width - 32, height - 32, 0x172640);
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 30); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::center(graphics.clone(), self.title.clone(), x + width / 2, y + 58);
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 22); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            if !self.pause {
                GDSettingsDialog::r#box(graphics.clone(), x + self.bounds[(11) as usize], y + self.bounds[(12) as usize], self.bounds[(13) as usize].clone(), self.bounds[(14) as usize].clone(), 0x953a64);
                GDSettingsDialog::center(graphics.clone(), String::from("X"), x + self.bounds[(11) as usize] + self.bounds[(13) as usize] / 2, y + self.bounds[(12) as usize] + self.bounds[(14) as usize] / 2);
                if jcall!(self.categories).size() > 1 {
                    for i in (0..{ let java_bound = jcall!(self.categories).size(); java_bound }) {
                        let mut left: i32 = x + self.bounds[(7) as usize] + i * (self.bounds[(9) as usize] + self.bounds[(2) as usize]);
                        GDSettingsDialog::r#box(graphics.clone(), left.clone(), y + self.bounds[(8) as usize], self.bounds[(9) as usize].clone(), self.bounds[(10) as usize].clone(), (if i == self.page { accent.clone() } else { 0x324763 }));
                        GDSettingsDialog::center(graphics.clone(), crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.categories).get(i.clone())), left + self.bounds[(9) as usize] / 2, y + self.bounds[(8) as usize] + self.bounds[(10) as usize] / 2);
                    }
                }
                GDSettingsDialog::r#box(graphics.clone(), x + self.bounds[(15) as usize], y + self.bounds[(16) as usize], self.bounds[(17) as usize].clone(), self.bounds[(18) as usize].clone(), 0x804666);
                GDSettingsDialog::center(graphics.clone(), self.resetLabel.clone(), x + self.bounds[(15) as usize] + self.bounds[(17) as usize] / 2, y + self.bounds[(16) as usize] + self.bounds[(18) as usize] / 2);
                if ({ let java_value = self.count() > 0; java_value }) && !({ let java_field = jcall!({ let java_arguments = (self.selection.clone(),); self.row(java_arguments.0) }).description.clone(); java_field }).is_empty() && width > 700 {
                    { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), 18); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                    GDSettingsDialog::text(graphics.clone(), ({ let java_field = jcall!({ let java_arguments = (self.selection.clone(),); self.row(java_arguments.0) }).description.clone(); java_field }).clone(), x + self.bounds[(15) as usize] + self.bounds[(17) as usize] + 14, y + self.bounds[(16) as usize] + self.bounds[(18) as usize] / 2, 0xbbcde4);
                    { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 22); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                }
            }
            let mut left: i32 = x + self.bounds[(3) as usize];
            let mut w: i32 = self.bounds[(5) as usize].clone();
            let mut h: i32 = self.bounds[(6) as usize].clone();
            for i in (self.first..((self.count()) as i32).min((self.first + self.capacity()) as i32)) {
                let mut top: i32 = y + self.top(i.clone());
                let mut middle: i32 = top + h / 2;
                GDSettingsDialog::r#box(graphics.clone(), left.clone(), top.clone(), w.clone(), h.clone(), (if i == self.selection { accent.clone() } else { 0x2a415e }));
                if self.pause {
                    GDSettingsDialog::center(graphics.clone(), self.buttons[(i) as usize].clone(), left + w / 2, middle.clone());
                } else {
                    let mut row: Option<Rc<RefCell<Row>>> = self.row(i.clone());
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>> = ({ let java_field = jcall!(row).item.clone(); java_field }).clone();
                    GDSettingsDialog::text(graphics.clone(), ({ let java_field = jcall!(row).caption.clone(); java_field }).clone(), left + 16, middle.clone(), 0xffffff);
                    if ({ let java_field = jcall!(item).as_Item_mut().kind.clone(); java_field }) == GDSettingsDialog_SLIDER.with(Clone::clone) {
                        let mut track: i32 = left + w / 2;
                        let mut range: i32 = w / 2 - 100;
                        let mut fill: i32 = ((((((range) as f64) * (({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }) - ({ let java_field = jcall!(item).as_Item_mut().low.clone(); java_field })) / ((0.000001) as f64).max((({ let java_field = jcall!(item).as_Item_mut().high.clone(); java_field }) - ({ let java_field = jcall!(item).as_Item_mut().low.clone(); java_field })) as f64)) as f64).round() as i64) as i32);
                        GDSettingsDialog::r#box(graphics.clone(), track.clone(), middle - 4, range.clone(), 8, 0x101c2b);
                        if fill > 0 {
                            GDSettingsDialog::r#box(graphics.clone(), track.clone(), middle - 4, fill.clone(), 8, 0x88d9ed);
                        }
                        jcall!(graphics).setColor(0xffffffff_u32 as i32);
                        jcall!(graphics).fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog::center(graphics.clone(), jcall!(item).label(), left + w - 51, middle.clone());
                    } else if ({ let java_field = jcall!(item).as_Item_mut().kind.clone(); java_field }) == GDSettingsDialog_TOGGLE.with(Clone::clone) {
                        GDSettingsDialog::r#box(graphics.clone(), left + w - 108, top + 14, 90, h - 28, (if ({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }) >= 0.5 { 0x267958 } else { 0x536079 }));
                        GDSettingsDialog::center(graphics.clone(), jcall!(item).label(), left + w - 63, middle.clone());
                    } else {
                        GDSettingsDialog::center(graphics.clone(), format!("{}{}", format!("{}{}", String::from("<  "), jcall!(item).label()), String::from("  >")), left + 3 * w / 4, middle.clone());
                    }
                }
            }
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(graphics).setFont(original.clone());
            jcall!(graphics).setColor(color.clone());
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSettingsDialog ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            pause: false,
            freeze: false,
            save: false,
            closeOnEscape: false,
            title: String::new(),
            storage: String::new(),
            resetLabel: String::new(),
            bounds: Vec::new(),
            buttons: Vec::new(),
            rows: None,
            categories: None,
            page: 0,
            selection: 0,
            first: 0,
            previousScale: 0.0,
            lastInput: 0_i64,
            changed: 0_i64,
            moved: 0_i64,
            closed: 0_i64,
            clicked: String::new(),
        }
    }
}

pub struct Values {
    pub settings: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub active: String,
    pub client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Values
impl crate::java::lang::JavaCycles::JavaTrace for Values {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.settings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.client, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.settings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.client);
    }
}


impl Values {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            settings: None,
            active: String::new(),
            client: None,
        };
        this.settings = HashMap::new();
        this.active = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn bind(&mut self, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) {
            self.client = client.clone();
        }
        

        pub fn clear(&mut self) {
            jcall!(self.settings).clear();
            self.active = String::from("");
        }
        

        // throws Exception
        pub fn register(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut dialog: Option<Rc<RefCell<GDSettingsDialog>>>, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>> {
            self.active = { let java_value = (({ let java_field = jcall!(dialog).storage.clone(); java_field })).clone(); java_value }.clone();
            let mut key: String = format!("{}{}", format!("{}{}", self.active, String::from("/")), ({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }));
            if jcall!(self.settings).containsKey(crate::java_into_object(key.clone())) {
                return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>>(jcall!(self.settings).get(crate::java_into_object(key.clone())));
            }
            if ({ let java_field = jcall!(dialog).save.clone(); java_field }) && !self.active.is_empty() {
                let mut record: Option<Rc<RefCell<JSONObject>>> = jcall!(state).load(self.active.clone(), self.client.clone(), true);
                if jcall!(record).has(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone()) {
                    let mut entry: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(record).get(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone());
                    let mut number: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if (entry).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some)) { jcall!(({ let java_object = (entry).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<JSONObject>>>>().expect("ClassCastException").clone() }) })).get(String::from("value")) } else { entry.clone() }));
                    { let java_receiver = item.clone(); let java_arguments = ({ let java_object = (number).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }.parse::<f64>().unwrap(),); jcall!(java_receiver).assign(java_arguments.0); };
                }
            }
            jcall!(self.settings).put(crate::java_into_object(key.clone()), crate::java::lang::JavaSelf::java_box_reference(item.clone()));
            return item.clone();
        }
        

        // throws Exception
        pub fn write(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut dialog: Option<Rc<RefCell<GDSettingsDialog>>>, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>) {
            self.active = { let java_value = (({ let java_field = jcall!(dialog).storage.clone(); java_field })).clone(); java_value }.clone();
            if ({ let java_field = jcall!(dialog).save.clone(); java_field }) && !self.active.is_empty() {
                { let java_receiver = state.clone(); let java_arguments = (self.active.clone(), jcall!(state).load(self.active.clone(), self.client.clone(), false), ({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone(), crate::java_into_object(({ let java_field = jcall!(item).as_Item_mut().value.clone(); java_field }).clone()), self.client.clone(),); jcall!(java_receiver).storeValue(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
            }
        }
        

        pub fn number(&mut self, mut id: String) -> f64 {
            let mut key: String = format!("{}{}", format!("{}{}", self.active, String::from("/")), id);
            return (if jcall!(self.settings).containsKey(crate::java_into_object(key.clone())) { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>>(jcall!(self.settings).get(crate::java_into_object(key.clone())))).as_Item_mut().value.clone(); java_field }).clone() } else { ((0) as f64) });
        }
        

        pub fn label(&mut self, mut id: String) -> String {
            let mut key: String = format!("{}{}", format!("{}{}", self.active, String::from("/")), id);
            return (if jcall!(self.settings).containsKey(crate::java_into_object(key.clone())) { jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>>(jcall!(self.settings).get(crate::java_into_object(key.clone())))).label() } else { String::from("") });
        }
}

pub struct Item {
    pub kind: i32,
    pub id: String,
    pub low: f64,
    pub high: f64,
    pub step: f64,
    pub initial: f64,
    pub choices: Vec<String>,
    pub suffix: String,
    pub value: f64,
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
        

        pub fn new_struct(mut kind: i32, mut id: String, mut low: f64, mut high: f64, mut step: f64, mut initial: f64, mut choices: Vec<String>, mut suffix: String) -> Self {
            let mut java_value = Self::default_struct();
            java_value.init_struct(kind, id, low, high, step, initial, choices, suffix);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&mut self, mut kind: i32, mut id: String, mut low: f64, mut high: f64, mut step: f64, mut initial: f64, mut choices: Vec<String>, mut suffix: String) {
            let this: &mut Self = self;
            this.kind = kind.clone();
            this.id = id.clone();
            this.low = low.clone();
            this.high = { let java_value = (((low) as f64).max((high) as f64)).clone(); java_value };
            this.step = (if step > 0.0 { step.clone() } else { ((1) as f64) });
            this.initial = initial.clone();
            this.choices = choices.clone();
            this.suffix = suffix.clone();
            { let java_arguments = (initial.clone(),); this.assign(java_arguments.0) };
        }

        pub fn new(mut kind: i32, mut id: String, mut low: f64, mut high: f64, mut step: f64, mut initial: f64, mut choices: Vec<String>, mut suffix: String) -> Option<Rc<RefCell<Self>>> {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(kind, id, low, high, step, initial, choices, suffix);
            this
        }
        

        pub fn assign(&mut self, mut requested: f64) {
            let mut snapped: f64 = self.low + (((((requested - self.low) / self.step) as f64).round() as i64) as f64) * self.step;
            self.value = { let java_value = (((self.low) as f64).max((((self.high) as f64).min((((((snapped * 1000000.0) as f64).round() as i64) as f64) / 1000000.0) as f64)) as f64)).clone(); java_value };
        }
        

        pub fn label(&mut self) -> String {
            if self.kind == GDSettingsDialog_TOGGLE.with(Clone::clone) {
                return (if self.value >= 0.5 { String::from("On") } else { String::from("Off") });
            }
            if self.kind == GDSettingsDialog_CHOICE.with(Clone::clone) && (self.choices.len() as i32) > 0 {
                return self.choices[(((self.value) as i32)) as usize].trim().to_string();
            }
            return format!("{}{}", ((if self.value == ((((self.value) as i64)) as f64) { (((self.value) as i64)).to_string() } else { (self.value.clone()).to_string() })), self.suffix);
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Item ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            kind: 0,
            id: String::new(),
            low: 0.0,
            high: 0.0,
            step: 0.0,
            initial: 0.0,
            choices: Vec::new(),
            suffix: String::new(),
            value: 0.0,
        }
    }
}
pub trait ItemDyn: std::any::Any {
    fn as_Item(&self) -> &Item;
    fn as_Item_mut(&mut self) -> &mut Item;
    fn assign(&mut self, mut requested: f64) { Item::assign(self.as_Item_mut(), requested) }
    fn label(&mut self) -> String { Item::label(self.as_Item_mut()) }
}
impl ItemDyn for Item {
    fn as_Item(&self) -> &Item { self }
    fn as_Item_mut(&mut self) -> &mut Item { self }
}


pub struct Row {
    pub item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>,
    pub caption: String,
    pub category: String,
    pub description: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Row
impl crate::java::lang::JavaCycles::JavaTrace for Row {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.item, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.item);
    }
}


impl Row {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>, mut caption: String, mut category: String) -> Self {
            let mut this = Self {
            item: None,
            caption: String::new(),
            category: String::new(),
            description: String::new(),
            };
        this.description = String::from("");
            this.item = item.clone();
            this.caption = caption.clone();
            this.category = category.clone();
            this
        }

        pub fn new(mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSettingsDialog::ItemDyn>>>, mut caption: String, mut category: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(item, caption, category))))
        }
}

