// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
pub struct GDCharacterSelector {
    pub cards: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub labels: Vec<String>,
    pub bounds: Vec<i32>,
    pub animations: Vec<Vec<String>>,
    pub focused: i32,
    pub selected: String,
    pub lockedChoice: String,
    pub selectedFrame: i64,
    pub lockedFrame: i64,
    pub inputFrame: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDCharacterSelector
impl crate::java::lang::JavaCycles::JavaTrace for GDCharacterSelector {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cards, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cards);
    }
}

pub static GDCharacterSelector_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDCharacterSelector>>>> = crate::JavaStatic::new(|| GDCharacterSelector::new(vec![String::new(); (0) as usize], vec![0; (0) as usize], vec![Vec::new(); (0) as usize]));

impl GDCharacterSelector {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut labels: Vec<String>, mut bounds: Vec<i32>, mut animations: Vec<Vec<String>>) -> Self {
        let mut this = Self {
            cards: None,
            labels: Vec::new(),
            bounds: Vec::new(),
            animations: Vec::new(),
            focused: 0,
            selected: String::new(),
            lockedChoice: String::new(),
            selectedFrame: 0_i64,
            lockedFrame: 0_i64,
            inputFrame: 0_i64,
        };
        this.cards = ArrayList::new();
        this.selected = String::from("");
        this.lockedChoice = String::from("");
        this.selectedFrame = ((-1) as i64);
        this.lockedFrame = ((-1) as i64);
        this.inputFrame = ((-1) as i64);
        this.labels = labels.clone();
        this.bounds = bounds.clone();
        this.animations = animations.clone();
        this
    }

    pub fn new(mut labels: Vec<String>, mut bounds: Vec<i32>, mut animations: Vec<Vec<String>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(labels, bounds, animations))))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.cards).clear();
        self.focused = 0;
        self.selected = String::from("");
        self.lockedChoice = String::from("");
        self.selectedFrame = ((-1) as i64);
        self.lockedFrame = ((-1) as i64);
        self.inputFrame = ((-1) as i64);
    }
    

    pub fn find(&mut self, mut id: String) -> i32 {
        for index in (0..{ let java_bound = jcall!(self.cards).size(); java_bound }) {
            if (id == ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Card>>>>(jcall!(self.cards).get(index.clone()))).id.clone(); java_field }).clone()) {
                return index.clone();
            }
        }
        return -1;
    }
    

    // throws Exception
    pub fn add(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut card: Option<Rc<RefCell<Card>>>) {
        for mut frames in (self.animations).clone() {
            if (frames.len() as i32) > 1 && (frames[(0) as usize] == ({ let java_field = jcall!(card).animation.clone(); java_field }).clone()) {
                jcall!(card).images = vec![None; ((frames.len() as i32) - 1) as usize];
                for i in (1..(frames.len() as i32)) {
                    jcall!(card).images[(i - 1) as usize] = { let java_value = (jcall!(state).worldImage(frames[(i) as usize].clone())[(0) as usize]).clone(); java_value }.clone();
                }
                break;
            }
        }
        let mut index: i32 = { let java_arguments = (({ let java_field = jcall!(card).id.clone(); java_field }).clone(),); self.find(java_arguments.0) };
        if index < 0 {
            jcall!(self.cards).add(crate::java::lang::JavaSelf::java_box_reference(card.clone()));
        } else {
            jcall!(self.cards).set(index.clone(), card.clone());
        }
    }
    

    pub fn confirm(&mut self, mut card: Option<Rc<RefCell<Card>>>, mut frame: i64) {
        if ({ let java_field = jcall!(card).locked.clone(); java_field }) {
            self.lockedChoice = { let java_value = (({ let java_field = jcall!(card).id.clone(); java_field })).clone(); java_value }.clone();
            self.lockedFrame = frame.clone();
        } else {
            self.selected = { let java_value = (({ let java_field = jcall!(card).id.clone(); java_field })).clone(); java_value }.clone();
            self.selectedFrame = frame.clone();
        }
    }
    

    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut frame: i64 = jcall!(state).frameIndex();
        if ({ let java_value = self.inputFrame == frame || jcall!(self.cards).isEmpty(); java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        self.inputFrame = frame.clone();
        let mut hit: i32 = jcall!(state).titleHit(layer.clone(), self.bounds.clone());
        if ({ let java_value = hit == 0 || jcall!(state).justPressed(String::from("Left")); java_value }) || jcall!(state).justPressed(String::from("a")) {
            self.focused = { let java_value = (({ let java_value = (self.focused + jcall!(self.cards).size() - 1); java_value }) % jcall!(self.cards).size()).clone(); java_value };
        } else if ({ let java_value = hit == 1 || jcall!(state).justPressed(String::from("Right")); java_value }) || jcall!(state).justPressed(String::from("d")) {
            self.focused = { let java_value = ((self.focused + 1) % jcall!(self.cards).size()).clone(); java_value };
        }
        if ({ let java_value = ({ let java_value = hit == 2 || jcall!(state).justPressed(String::from("Return")); java_value }) || jcall!(state).justPressed(String::from("Space")); java_value }) || jcall!(state).justPressed(String::from("NumpadReturn")) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Card>>>>(jcall!(self.cards).get(self.focused.clone())), frame.clone(),); self.confirm(java_arguments.0, java_arguments.1) };
        }
    }
    

    // throws Exception
    pub fn process(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut operation: String) -> bool {
        let mut frame: i64 = jcall!(({ let java_field = jcall!(data).state.clone(); java_field })).frameIndex();
        if (String::from("WasItemSelected") == operation.clone()) || (String::from("WasLockedItemChosen") == operation.clone()) {
            { let java_arguments = (({ let java_field = jcall!(data).state.clone(); java_field }).clone(), layer.clone(),); self.input(java_arguments.0, java_arguments.1) };
            return (if (String::from("WasItemSelected") == operation.clone()) { self.selectedFrame == frame } else { self.lockedFrame == frame });
        }
        let mut id: String = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(1),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result };
        if (String::from("AddItem") == operation.clone()) {
            { let java_arguments = (({ let java_field = jcall!(data).state.clone(); java_field }).clone(), Card::new(id.clone(), { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(2),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(3),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }, { let java_argument = { let java_receiver = data.clone(); let java_arguments = (jcall!(data).p(4),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }; java_argument }),); self.add(java_arguments.0, java_arguments.1) };
            return true;
        }
        let mut index: i32 = self.find(id.clone());
        if index < 0 {
            return false;
        }
        let mut card: Option<Rc<RefCell<Card>>> = { let java_object = (jcall!(self.cards).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Card>>>>().cloned().expect("ClassCastException")) };
        match operation {
            switch_value if switch_value == String::from("SetItemStats") => {
                for i in (0..{ let java_bound = (({ let java_field = jcall!(card).stats.clone(); java_field }).len() as i32); java_bound }) {
                    jcall!(card).stats[(i) as usize] = (0).max((100).min(((((jcall!(data).n(i + 2)) as f64).round() as i64) as i32)));
                }
                
            }
            switch_value if switch_value == String::from("LockItem") => {
                jcall!(card).locked = String::from("yes").eq_ignore_ascii_case(&jcall!(data).p(2)) || String::from("true").eq_ignore_ascii_case(&jcall!(data).p(2));
                jcall!(card).price = ((jcall!(data).n(3)) as i32);
                
            }
            switch_value if switch_value == String::from("SelectItem") => {
                self.selected = id.clone();
                self.focused = index.clone();
                
            }
            switch_value if switch_value == String::from("FocusItem") => {
                self.focused = index.clone();
                
            }
            switch_value if switch_value == String::from("ChooseItem") => {
                self.confirm(card.clone(), frame.clone());
                
            }
            switch_value if switch_value == String::from("IsItemLocked") => {
                return ({ let java_field = jcall!(card).locked.clone(); java_field }).clone();
            }
            _ => {
                return false;
            }
        }
        return true;
    }
    

    pub fn selected(&mut self) -> String {
        return self.selected.clone();
    }
    

    pub fn lockedChoice(&mut self) -> String {
        return self.lockedChoice.clone();
    }
    

    pub fn focused(&mut self) -> String {
        return (if jcall!(self.cards).isEmpty() { String::from("") } else { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Card>>>>(jcall!(self.cards).get(self.focused.clone()))).id.clone(); java_field }).clone() });
    }
    

    pub fn button(mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut bounds: Vec<i32>, mut index: i32, mut x: i32, mut y: i32, mut label: String) {
        let mut start: i32 = 2 + index * 4;
        let mut left: i32 = x + bounds[(start) as usize];
        let mut top: i32 = y + bounds[(start + 1) as usize];
        let mut width: i32 = bounds[(start + 2) as usize].clone();
        let mut height: i32 = bounds[(start + 3) as usize].clone();
        GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), left.clone(), top.clone(), width.clone(), height.clone(), 0x3967a0);
        GDSettingsDialog::GDSettingsDialog::center(g.clone(), label.clone(), left + width / 2, top + height / 2);
    }
    

    pub fn paint(&mut self, mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        if jcall!(self.cards).isEmpty() {
            return;
        }
        let mut original: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) };
        let mut color: i32 = jcall!(g).getColor();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut center: i32 = x + self.bounds[(0) as usize] / 2;
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), x.clone(), y.clone(), self.bounds[(0) as usize].clone(), self.bounds[(1) as usize].clone(), 0x14263e);
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 32); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), self.labels[(0) as usize].clone(), center.clone(), y + 66);
            for delta in (-1..=1) {
                if ({ let java_value = (delta.clone()).abs(); java_value }) >= jcall!(self.cards).size() {
                    continue;
                }
                let mut card: Option<Rc<RefCell<Card>>> = { let java_object = ({ let java_receiver = self.cards.clone(); let java_arguments = ({ let x = (self.focused + delta) as i32; let y = (jcall!(self.cards).size()) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Card>>>>().cloned().expect("ClassCastException")) };
                let mut mid: i32 = center + delta * 258;
                let mut top: i32 = y + 128 + 28 * (delta.clone()).abs();
                let mut width: i32 = (if delta == 0 { 268 } else { 190 });
                let mut height: i32 = (if delta == 0 { 362 } else { 304 });
                GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), mid - width / 2 - 3, top - 3, width + 6, height + 6, (if delta == 0 { 0xe9c064 } else { 0x344869 }));
                GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), mid - width / 2, top.clone(), width.clone(), height.clone(), 0x223957);
                if (({ let java_field = jcall!(card).images.clone(); java_field }).len() as i32) > 0 {
                    let mut image: Option<Rc<RefCell<GDWorldImage>>> = jcall!(card).images[((((((std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64) / 120) % (({ let java_field = jcall!(card).images.clone(); java_field }).len() as i32))) as i32)) as usize].clone();
                    let mut size: i32 = (if delta == 0 { 128 } else { 92 });
                    let mut imageWidth: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!({ let receiver = jcall!(image).getSource(); receiver })) };
                    let mut imageHeight: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!({ let receiver = jcall!(image).getSource(); receiver })) };
                    let mut largest: i32 = (1).max((imageWidth).max(imageHeight));
                    let mut w: i32 = imageWidth * size / largest;
                    let mut h: i32 = imageHeight * size / largest;
                    jcall!(image).draw(g.clone(), mid - w / 2, top + 20 + (size - h) / 2, 0, w.clone(), h.clone());
                }
                { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 21); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                GDSettingsDialog::GDSettingsDialog::center(g.clone(), ({ let java_field = jcall!(card).name.clone(); java_field }).clone(), mid.clone(), top + height - 176);
                { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), 15); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                GDSettingsDialog::GDSettingsDialog::center(g.clone(), ({ let java_field = jcall!(card).description.clone(); java_field }).clone(), mid.clone(), top + height - 148);
                for i in (0..{ let java_bound = (({ let java_field = jcall!(card).stats.clone(); java_field }).len() as i32); java_bound }) {
                    let mut row: i32 = top + height - 112 + 27 * i;
                    let mut start: i32 = mid - width / 2 + 82;
                    GDSettingsDialog::GDSettingsDialog::center(g.clone(), self.labels[(i + 1) as usize].clone(), mid - width / 2 + 44, row.clone());
                    GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), start.clone(), row - 5, width - 100, 10, 0x14263e);
                    GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), start.clone(), row - 5, (width - 100) * jcall!(card).stats[(i) as usize] / 100, 10, 0x50d6bc);
                }
                if ({ let java_field = jcall!(card).locked.clone(); java_field }) || (self.selected == ({ let java_field = jcall!(card).id.clone(); java_field }).clone()) {
                    GDSettingsDialog::GDSettingsDialog::center(g.clone(), (if ({ let java_field = jcall!(card).locked.clone(); java_field }) { format!("{}{}", format!("{}{}", self.labels[(6) as usize], String::from(" ")), ({ let java_field = jcall!(card).price.clone(); java_field })) } else { self.labels[(5) as usize].clone() }), mid.clone(), top + height - 24);
                }
            }
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 23); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDCharacterSelector::button(g.clone(), self.bounds.clone(), 0, x.clone(), y.clone(), String::from("<"));
            GDCharacterSelector::button(g.clone(), self.bounds.clone(), 1, x.clone(), y.clone(), String::from(">"));
            GDCharacterSelector::button(g.clone(), self.bounds.clone(), 2, x.clone(), y.clone(), (if ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Card>>>>(jcall!(self.cards).get(self.focused.clone()))).locked.clone(); java_field }) { self.labels[(6) as usize].clone() } else { self.labels[(4) as usize].clone() }));
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(g).setFont(original.clone());
            jcall!(g).setColor(color.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            cards: None,
            labels: Vec::new(),
            bounds: Vec::new(),
            animations: Vec::new(),
            focused: 0,
            selected: String::new(),
            lockedChoice: String::new(),
            selectedFrame: 0_i64,
            lockedFrame: 0_i64,
            inputFrame: 0_i64,
        }
    }
}

pub struct Card {
    pub id: String,
    pub name: String,
    pub description: String,
    pub animation: String,
    pub stats: Vec<i32>,
    pub images: Vec<Option<Rc<RefCell<GDWorldImage>>>>,
    pub locked: bool,
    pub price: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Card
impl crate::java::lang::JavaCycles::JavaTrace for Card {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.images, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.images);
    }
}


impl Card {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut id: String, mut name: String, mut description: String, mut animation: String) -> Self {
            let mut this = Self {
            id: String::new(),
            name: String::new(),
            description: String::new(),
            animation: String::new(),
            stats: Vec::new(),
            images: Vec::new(),
            locked: false,
            price: 0,
            };
        this.stats = vec![0; (3) as usize];
        this.images = vec![None; (0) as usize];
            this.id = id.clone();
            this.name = name.clone();
            this.description = description.clone();
            this.animation = animation.clone();
            this
        }

        pub fn new(mut id: String, mut name: String, mut description: String, mut animation: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(id, name, description, animation))))
        }
}

