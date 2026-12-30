// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Selection and hit areas for a sprite-backed GDevelop title menu. 
pub struct GDTitleMenu {
    pub horizontal: bool,
    pub keyboard: bool,
    pub names: Vec<String>,
    pub disabled: Vec<bool>,
    pub bounds: Vec<i32>,
    pub selected: i32,
    pub clicked: String,
    pub lastFrame: i64,
    pub focused: bool,
    pub initialized: bool,
    pub initialVisibility: bool,
}

pub static GDTitleMenu_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDTitleMenu>>>> = crate::JavaStatic::new(|| GDTitleMenu::new(false, false, vec![String::new(); (0) as usize], vec![0; (0) as usize]));

impl GDTitleMenu {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut horizontal: bool, mut keyboard: bool, mut names: Vec<String>, mut bounds: Vec<i32>) -> Self {
        let mut this = Self {
            horizontal: false,
            keyboard: false,
            names: Vec::new(),
            disabled: Vec::new(),
            bounds: Vec::new(),
            selected: 0,
            clicked: String::new(),
            lastFrame: 0_i64,
            focused: false,
            initialized: false,
            initialVisibility: false,
        };
        this.clicked = String::from("");
        this.lastFrame = ((-1) as i64);
        this.horizontal = horizontal.clone();
        this.keyboard = keyboard.clone();
        this.names = names.clone();
        this.disabled = { let java_value = (vec![false; ((names.len() as i32)) as usize]).clone(); java_value };
        this.bounds = bounds.clone();
        this
    }

    pub fn new(mut horizontal: bool, mut keyboard: bool, mut names: Vec<String>, mut bounds: Vec<i32>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(horizontal, keyboard, names, bounds))))
    }
    

    pub fn clicked(&mut self) -> String {
        return self.clicked.clone();
    }
    

    pub fn r#move(&mut self, mut step: i32) {
        for i in (0..(self.names.len() as i32)) {
            self.selected = { let java_value = ((self.selected + step + (self.names.len() as i32)) % (self.names.len() as i32)).clone(); java_value };
            if !self.disabled[(self.selected) as usize] {
                break;
            }
        }
    }
    

    pub fn enable(&mut self, mut name: String, mut enabled: bool) {
        for i in (0..(self.names.len() as i32)) {
            if (self.names[(i) as usize] == name.clone()) {
                { let java_index = (i) as usize; self.disabled[java_index] = !enabled; };
                if !enabled && self.selected == i {
                    self.r#move(1);
                }
            }
        }
    }
    

    pub fn show(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut visible: bool) {
        if !self.initialized {
            self.initialVisibility = visible.clone();
            self.initialized = true;
        }
        { let java_arguments = (visible.clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
        self.clicked = String::from("");
        self.focused = false;
        self.selected = 0;
        if (self.disabled.len() as i32) > 0 && self.disabled[(0) as usize] {
            self.r#move(1);
        }
    }
    

    pub fn reset(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        self.lastFrame = ((-1) as i64);
        for i in (0..(self.disabled.len() as i32)) {
            { let java_index = (i) as usize; self.disabled[java_index] = false; };
        }
        { let java_arguments = (layer.clone(), self.initialVisibility.clone(),); self.show(java_arguments.0, java_arguments.1) };
    }
    

    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        if !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } || (self.names.len() as i32) == 0 {
            return false;
        }
        if self.lastFrame == jcall!(state).frameIndex() {
            return !self.clicked.is_empty();
        }
        self.lastFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        self.clicked = String::from("");
        let mut hit: i32 = jcall!(state).titleHit(layer.clone(), self.bounds.clone());
        if hit >= 0 && !self.disabled[(hit) as usize] {
            self.selected = hit.clone();
            self.focused = true;
            self.clicked = { let java_value = (self.names[(hit) as usize]).clone(); java_value }.clone();
        } else if self.keyboard {
            let mut next: bool = ({ let java_value = jcall!(state).justPressed((if self.horizontal { String::from("Right") } else { String::from("Down") })); java_value }) || jcall!(state).justPressed((if self.horizontal { String::from("d") } else { String::from("s") }));
            let mut previous: bool = ({ let java_value = jcall!(state).justPressed((if self.horizontal { String::from("Left") } else { String::from("Up") })); java_value }) || jcall!(state).justPressed((if self.horizontal { String::from("a") } else { String::from("w") }));
            if next || previous {
                self.r#move((if next { 1 } else { -1 }));
                self.focused = true;
            }
            if !self.disabled[(self.selected) as usize] && (({ let java_value = jcall!(state).justPressed(String::from("Return")); java_value }) || jcall!(state).justPressed(String::from("Space"))) {
                self.clicked = { let java_value = (self.names[(self.selected) as usize]).clone(); java_value }.clone();
            }
        }
        return !self.clicked.is_empty();
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        for i in (0..(self.names.len() as i32)) {
            let mut index: i32 = 2 + 4 * i;
            let mut left: i32 = x + self.bounds[(index) as usize];
            let mut top: i32 = y + self.bounds[(index + 1) as usize];
            let mut width: i32 = self.bounds[(index + 2) as usize].clone();
            let mut height: i32 = self.bounds[(index + 3) as usize].clone();
            if self.disabled[(i) as usize] {
                jcall!(graphics).setColor(0x393939);
                for row in (0..height).step_by((3) as usize) {
                    jcall!(graphics).fillRect(left.clone(), top + row, width.clone(), 1);
                }
            } else if self.focused && i == self.selected {
                jcall!(graphics).setColor(0xffffff);
                jcall!(graphics).drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            horizontal: false,
            keyboard: false,
            names: Vec::new(),
            disabled: Vec::new(),
            bounds: Vec::new(),
            selected: 0,
            clicked: String::new(),
            lastFrame: 0_i64,
            focused: false,
            initialized: false,
            initialVisibility: false,
        }
    }
}

