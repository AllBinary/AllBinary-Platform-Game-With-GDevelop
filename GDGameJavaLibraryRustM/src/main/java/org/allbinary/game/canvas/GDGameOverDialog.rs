// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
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

// Score and retry controls for the GameOverDialog extension. 
pub struct GDGameOverDialog {
    pub header: String,
    pub highScore: String,
    pub retry: String,
    pub maximum: i32,
    pub bounds: Vec<i32>,
    pub ready: bool,
    pub scoreLabel: String,
    pub challenge: String,
}

pub static GDGameOverDialog_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDGameOverDialog>>>> = crate::JavaStatic::new(|| GDGameOverDialog::new(String::from(""), String::from(""), String::from(""), 0, vec![0; (0) as usize]));

impl GDGameOverDialog {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut header: String, mut highScore: String, mut retry: String, mut maximum: i32, mut bounds: Vec<i32>) -> Self {
        let mut this = Self {
            header: String::new(),
            highScore: String::new(),
            retry: String::new(),
            maximum: 0,
            bounds: Vec::new(),
            ready: false,
            scoreLabel: String::new(),
            challenge: String::new(),
        };
        this.scoreLabel = String::from("");
        this.challenge = String::from("");
        this.header = header.clone();
        this.highScore = highScore.clone();
        this.retry = retry.clone();
        this.maximum = maximum.clone();
        this.bounds = bounds.clone();
        this
    }

    pub fn new(mut header: String, mut highScore: String, mut retry: String, mut maximum: i32, mut bounds: Vec<i32>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(header, highScore, retry, maximum, bounds))))
    }
    

    pub fn reset(&mut self) {
        self.ready = false;
    }
    

    pub fn setScore(&mut self, mut score: i32) {
        self.scoreLabel = format!("{}{}", format!("{}{}", String::from("You got "), score), String::from(" points!"));
        self.challenge = (if score < self.maximum { format!("{}{}", format!("{}{}", String::from("Can you get "), self.maximum), String::from(" points?")) } else { self.highScore.clone() });
        self.ready = true;
    }
    

    pub fn retryClicked(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = self.ready && { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }; java_value }) && jcall!(state).titleHit(layer.clone(), self.bounds.clone()) == 0;
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) {
        if !self.ready || width <= 0 || height <= 0 || self.bounds[(0) as usize] <= 0 || self.bounds[(1) as usize] <= 0 {
            return;
        }
        let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut color: i32 = jcall!(graphics).getColor();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut center: i32 = x + width / 2;
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y.clone(), width.clone(), height.clone(), 0x20213b);
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), (12).max(height / 11)); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.header.clone(), center.clone(), y + height / 4);
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), (10).max(height / 16)); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.scoreLabel.clone(), center.clone(), y + height * 2 / 5);
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.challenge.clone(), center.clone(), y + height * 3 / 5);
            let mut left: i32 = x + self.bounds[(2) as usize] * width / self.bounds[(0) as usize];
            let mut top: i32 = y + self.bounds[(3) as usize] * height / self.bounds[(1) as usize];
            let mut w: i32 = self.bounds[(4) as usize] * width / self.bounds[(0) as usize];
            let mut h: i32 = self.bounds[(5) as usize] * height / self.bounds[(1) as usize];
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), left.clone(), top.clone(), w.clone(), h.clone(), 0x783ac2);
            GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), self.retry.clone(), left + w / 2, top + h / 2);
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(graphics).setFont(font.clone());
            jcall!(graphics).setColor(color.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            header: String::new(),
            highScore: String::new(),
            retry: String::new(),
            maximum: 0,
            bounds: Vec::new(),
            ready: false,
            scoreLabel: String::new(),
            challenge: String::new(),
        }
    }
}

