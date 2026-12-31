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
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
pub struct GDUpgradePicker {
    pub cards: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub originalTitle: String,
    pub originalSubtitle: String,
    pub originalRerollText: String,
    pub originalCount: i32,
    pub spacing: i32,
    pub pause: bool,
    pub darken: bool,
    pub escape: bool,
    pub lastFrame: i64,
    pub pickedFrame: i64,
    pub rerollFrame: i64,
    pub picked: String,
    pub focused: i32,
    pub bounds: Vec<i32>,
    pub opened: bool,
    pub previousScale: f64,
    pub title: String,
    pub subtitle: String,
    pub rerollText: String,
    pub rerolls: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDUpgradePicker
impl crate::java::lang::JavaCycles::JavaTrace for GDUpgradePicker {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cards, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cards);
    }
}

pub static GDUpgradePicker_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDUpgradePicker>>>> = crate::JavaStatic::new(|| GDUpgradePicker::new(String::from(""), String::from(""), String::from(""), 0, 0, false, false, false));

impl GDUpgradePicker {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) {
        let this: &mut Self = self;
        this.cards = ArrayList::new();
        this.lastFrame = ((-1) as i64);
        this.pickedFrame = ((-1) as i64);
        this.rerollFrame = ((-1) as i64);
        this.picked = String::from("");
        this.bounds = vec![0; (0) as usize];
        this.previousScale = 1.0;
        this.originalTitle = title.clone();
        this.originalSubtitle = subtitle.clone();
        this.originalRerollText = rerollText.clone();
        this.originalCount = { let java_value = ((0).max(rerolls)).clone(); java_value };
        this.spacing = { let java_value = ((0).max(spacing)).clone(); java_value };
        this.pause = pause.clone();
        this.darken = darken.clone();
        this.escape = escape.clone();
        this.reset();
    }

    pub fn new(mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
        this
    }
    

    pub fn reset(&mut self) {
        self.clear();
        self.title = self.originalTitle.clone();
        self.subtitle = self.originalSubtitle.clone();
        self.rerollText = self.originalRerollText.clone();
        self.rerolls = self.originalCount.clone();
        self.opened = false;
        self.lastFrame = ((-1) as i64);
        self.pickedFrame = ((-1) as i64);
        self.rerollFrame = ((-1) as i64);
        self.picked = String::from("");
    }
    

    pub fn clear(&mut self) {
        jcall!(self.cards).clear();
        self.focused = 0;
        self.bounds = vec![0; (0) as usize];
    }
    

    pub fn add(&mut self, mut id: String, mut title: String, mut description: String, mut icon: String, mut rarity: String, mut badge: String, mut stat: String) {
        jcall!(self.cards).add(crate::java::lang::JavaSelf::java_box_reference(Card::new(id.clone(), title.clone(), description.clone(), icon.clone(), rarity.clone(), badge.clone(), stat.clone())));
    }
    

    pub fn count(&mut self) -> i32 {
        return jcall!(self.cards).size();
    }
    

    pub fn isOpen(&mut self) -> bool {
        return self.opened.clone();
    }
    

    pub fn rerolled(&mut self, mut frame: i64) -> bool {
        return self.rerollFrame == frame;
    }
    

    pub fn wasPicked(&mut self, mut frame: i64) -> bool {
        return self.pickedFrame == frame;
    }
    

    pub fn picked(&mut self, mut frame: i64, mut id: String) -> bool {
        return ({ let java_value = self.wasPicked(frame.clone()); java_value }) && ({ let java_value = (self.picked == id.clone()); java_value });
    }
    

    pub fn open(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if !self.opened && self.pause {
            self.previousScale = { let java_value = (({ let java_field = jcall!(state).timeScale.clone(); java_field })).clone(); java_value }.clone();
            jcall!(state).timeScale = 0.0;
        }
        self.opened = true;
        self.lastFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        self.focused = 0;
    }
    

    pub fn close(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if self.opened && self.pause {
            jcall!(state).timeScale = self.previousScale.clone();
        }
        self.opened = false;
    }
    

    pub fn layout(&mut self, mut width: i32, mut height: i32) {
        let mut count: i32 = jcall!(self.cards).size();
        let mut length: i32 = 2 + 4 * (count + 1);
        if (self.bounds.len() as i32) == length && self.bounds[(0) as usize] == width && self.bounds[(1) as usize] == height {
            return;
        }
        self.bounds = vec![0; (length) as usize];
        self.bounds[(0) as usize] = width.clone();
        self.bounds[(1) as usize] = height.clone();
        let mut gap: i32 = (self.spacing).min(width / (3 * (count + 1)));
        let mut cardWidth: i32 = (width - (count + 1) * gap) / (1).max(count);
        for i in (0..count) {
            let mut start: i32 = 2 + 4 * i;
            { let java_index = (start) as usize; self.bounds[java_index] = gap + i * (cardWidth + gap); };
            { let java_index = (start + 1) as usize; self.bounds[java_index] = height / 5; };
            { let java_index = (start + 2) as usize; self.bounds[java_index] = cardWidth.clone(); };
            { let java_index = (start + 3) as usize; self.bounds[java_index] = height * 3 / 5; };
        }
        { let java_index = (length - 4) as usize; self.bounds[java_index] = width / 3; };
        { let java_index = (length - 3) as usize; self.bounds[java_index] = height * 5 / 6; };
        { let java_index = (length - 2) as usize; self.bounds[java_index] = width / 3; };
        { let java_index = (length - 1) as usize; self.bounds[java_index] = height / 8; };
    }
    

    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut frame: i64 = jcall!(state).frameIndex();
        if ({ let java_value = !self.opened || self.lastFrame == frame || jcall!(self.cards).isEmpty(); java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        self.lastFrame = frame.clone();
        { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone(),); self.layout(java_arguments.0, java_arguments.1) };
        let mut hit: i32 = jcall!(state).titleHit(layer.clone(), self.bounds.clone());
        let mut count: i32 = jcall!(self.cards).size();
        if self.escape && jcall!(state).justPressed(String::from("Escape")) {
            self.close(state.clone());
            return;
        }
        let mut selection: i32 = hit.clone();
        if selection < 0 {
            for i in (0..(4).min(count)) {
                if jcall!(state).justPressed(format!("{}{}", String::from("Num"), (i + 1))) {
                    selection = i.clone();
                    break;
                }
            }
        }
        if self.rerolls > 0 && (hit == count || (selection < 0 && jcall!(state).justPressed(String::from("r")))) {
            self.rerolls -= 1;
            self.rerollFrame = frame.clone();
            return;
        }
        if selection < 0 {
            if ({ let java_value = jcall!(state).justPressed(String::from("Right")); java_value }) || jcall!(state).justPressed(String::from("d")) {
                self.focused = (self.focused + 1) % count;
            } else if ({ let java_value = jcall!(state).justPressed(String::from("Left")); java_value }) || jcall!(state).justPressed(String::from("a")) {
                self.focused = (self.focused + count - 1) % count;
            }
            if ({ let java_value = jcall!(state).justPressed(String::from("Space")); java_value }) || jcall!(state).justPressed(String::from("Return")) {
                selection = self.focused.clone();
            }
        }
        if selection >= 0 && selection < count {
            self.picked = { let java_value = (({ let java_field = jcall!(jcall!(self.cards).get(selection.clone())).id.clone(); java_field })).clone(); java_value }.clone();
            self.pickedFrame = frame.clone();
            self.close(state.clone());
        }
    }
    

    pub fn description(mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut text: String, mut center: i32, mut y: i32, mut width: i32) {
        let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut start: i32 = 0;
        {
            let mut row: i32 = 0;
            while row < 3 && start < (text.chars().count() as i32) {
            let mut end: i32 = (text.chars().count() as i32);
            while end > start + 1 && crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((font).clone(), text[(start) as usize..(end) as usize].to_string()) > width {
                end -= 1;
            }
            if end < (text.chars().count() as i32) {
                let mut space: i32 = jcall!(text).lastIndexOf(' ', end.clone());
                if space > start {
                    end = space.clone();
                }
            }
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), { let java_argument = text[(start) as usize..(end) as usize].to_string(); java_argument }, center.clone(), y + row * crate::javax::microedition::lcdui::Font::Font::getHeightOnReference((font).clone()));
            start = end.clone();
            while ({ let java_value = start < (text.chars().count() as i32); java_value }) && text.chars().nth((start.clone()) as usize).unwrap() == ' ' {
                start += 1;
            }
            row += 1;
            }
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) {
        if !self.opened || width <= 0 || height <= 0 {
            return;
        }
        self.layout(width.clone(), height.clone());
        let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut color: i32 = jcall!(graphics).getColor();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            if self.darken {
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y.clone(), width.clone(), height.clone(), 0x141a30);
            }
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), (12).max(height / 16)); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.title.clone(), x + width / 2, y + height / 15);
            let mut regular: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), (10).max(height / 30));
            jcall!(graphics).setFont(regular.clone());
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.subtitle.clone(), x + width / 2, y + height / 7);
            for i in (0..{ let java_bound = jcall!(self.cards).size(); java_bound }) {
                let mut card: Option<Rc<RefCell<Card>>> = { let java_object = (jcall!(self.cards).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Card>>>>().cloned().expect("ClassCastException")) };
                let mut offset: i32 = 2 + 4 * i;
                let mut left: i32 = x + self.bounds[(offset) as usize];
                let mut top: i32 = y + self.bounds[(offset + 1) as usize];
                let mut w: i32 = self.bounds[(offset + 2) as usize].clone();
                let mut h: i32 = self.bounds[(offset + 3) as usize].clone();
                let mut center: i32 = left + w / 2;
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), left.clone(), top.clone(), w.clone(), h.clone(), (if i == self.focused { 0xffffff } else { jcall!(card).color() }));
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), left + 4, top + 4, w - 8, h - 8, (if i == self.focused { 0x394575 } else { 0x283253 }));
                GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), format!("{}{}", format!("{}{}", (i + 1), String::from("  ")), ({ let java_field = jcall!(card).rarity.clone(); java_field })), left + 14, top + h / 10, jcall!(card).color());
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(card).badge.clone(); java_field }).clone(), center.clone(), top + h / 4);
                { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), (11).max((w / 10).min(h / 13))); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(card).title.clone(); java_field }).clone(), center.clone(), top + h * 2 / 5);
                jcall!(graphics).setFont(regular.clone());
                GDUpgradePicker::description(graphics.clone(), ({ let java_field = jcall!(card).description.clone(); java_field }).clone(), center.clone(), top + h * 11 / 20, w - 26);
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(card).stat.clone(); java_field }).clone(), center.clone(), top + h * 7 / 8);
            }
            let mut button: i32 = (self.bounds.len() as i32) - 4;
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x + self.bounds[(button) as usize], y + self.bounds[(button + 1) as usize], self.bounds[(button + 2) as usize].clone(), self.bounds[(button + 3) as usize].clone(), (if self.rerolls > 0 { 0x395d90 } else { 0x3e4353 }));
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), format!("{}{}", format!("{}{}", format!("{}{}", self.rerollText, String::from(" (")), self.rerolls), String::from(")")), x + width / 2, y + self.bounds[(button + 1) as usize] + self.bounds[(button + 3) as usize] / 2);
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(graphics).setFont(font.clone());
            jcall!(graphics).setColor(color.clone());
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDUpgradePicker ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            cards: None,
            originalTitle: String::new(),
            originalSubtitle: String::new(),
            originalRerollText: String::new(),
            originalCount: 0,
            spacing: 0,
            pause: false,
            darken: false,
            escape: false,
            lastFrame: 0_i64,
            pickedFrame: 0_i64,
            rerollFrame: 0_i64,
            picked: String::new(),
            focused: 0,
            bounds: Vec::new(),
            opened: false,
            previousScale: 0.0,
            title: String::new(),
            subtitle: String::new(),
            rerollText: String::new(),
            rerolls: 0,
        }
    }
}

pub struct Card {
    pub id: String,
    pub title: String,
    pub description: String,
    pub icon: String,
    pub rarity: String,
    pub badge: String,
    pub stat: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Card
impl crate::java::lang::JavaCycles::JavaTrace for Card {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Card {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut id: String, mut title: String, mut description: String, mut icon: String, mut rarity: String, mut badge: String, mut stat: String) -> Self {
            let mut this = Self {
            id: String::new(),
            title: String::new(),
            description: String::new(),
            icon: String::new(),
            rarity: String::new(),
            badge: String::new(),
            stat: String::new(),
            };
            this.id = id.clone();
            this.title = title.clone();
            this.description = description.clone();
            this.icon = icon.clone();
            this.rarity = rarity.clone();
            this.badge = badge.clone();
            this.stat = stat.clone();
            this
        }

        pub fn new(mut id: String, mut title: String, mut description: String, mut icon: String, mut rarity: String, mut badge: String, mut stat: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(id, title, description, icon, rarity, badge, stat))))
        }
        

        pub fn color(&mut self) -> i32 {
            if String::from("Legendary").eq_ignore_ascii_case(&self.rarity.clone()) {
                return 0xffbd42;
            }
            if String::from("Epic").eq_ignore_ascii_case(&self.rarity.clone()) {
                return 0xc48aff;
            }
            if String::from("Rare").eq_ignore_ascii_case(&self.rarity.clone()) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }
}

