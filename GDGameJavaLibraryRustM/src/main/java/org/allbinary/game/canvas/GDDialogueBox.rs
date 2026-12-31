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

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
pub struct GDDialogueBox {
    pub lines: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub ids: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub labels: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub starts: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub ends: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub initialSpeed: f64,
    pub openOnAdd: bool,
    pub anywhere: bool,
    pub initialPause: bool,
    pub escape: bool,
    pub initialPortrait: bool,
    pub closeAtEnd: bool,
    pub controls: bool,
    pub widthMode: String,
    pub spacing: i32,
    pub style: Vec<i32>,
    pub bounds: Vec<i32>,
    pub current: i32,
    pub focused: i32,
    pub speed: f64,
    pub revealed: f64,
    pub priorScale: f64,
    pub open: bool,
    pub pause: bool,
    pub portrait: bool,
    pub pendingClose: bool,
    pub layoutDirty: bool,
    pub picked: String,
    pub inputFrame: i64,
    pub openedFrame: i64,
    pub pickedFrame: i64,
    pub advancedFrame: i64,
    pub typedFrame: i64,
    pub finishedFrame: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDDialogueBox
impl crate::java::lang::JavaCycles::JavaTrace for GDDialogueBox {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lines, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.ids, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.labels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.starts, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.ends, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lines);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.ids);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.labels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.starts);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.ends);
    }
}

pub static GDDialogueBox_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDDialogueBox>>>> = crate::JavaStatic::new(|| GDDialogueBox::new(0.0, false, false, false, false, false, false, false, String::from(""), 0, vec![0; (0) as usize]));
pub static GDDialogueBox_WIDTH: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0);
pub static GDDialogueBox_HEIGHT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 1);
pub static GDDialogueBox_BODY_LEFT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 2);
pub static GDDialogueBox_BODY_TOP: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 3);
pub static GDDialogueBox_BODY_WIDTH: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 4);
pub static GDDialogueBox_FULL_LEFT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 5);
pub static GDDialogueBox_BUTTON_WIDTH: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 6);
pub static GDDialogueBox_BUTTON_HEIGHT: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 7);
pub static GDDialogueBox_SIDE_MARGIN: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 8);
pub static GDDialogueBox_MINIMUM_WIDTH: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 9);
pub static GDDialogueBox_GAP: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 10);

impl GDDialogueBox {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut speed: f64, mut openOnAdd: bool, mut anywhere: bool, mut pause: bool, mut escape: bool, mut portrait: bool, mut closeAtEnd: bool, mut controls: bool, mut widthMode: String, mut spacing: i32, mut style: Vec<i32>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut speed: f64, mut openOnAdd: bool, mut anywhere: bool, mut pause: bool, mut escape: bool, mut portrait: bool, mut closeAtEnd: bool, mut controls: bool, mut widthMode: String, mut spacing: i32, mut style: Vec<i32>) {
        let this: &mut Self = self;
        this.lines = ArrayList::new();
        this.ids = ArrayList::new();
        this.labels = ArrayList::new();
        this.starts = ArrayList::new();
        this.ends = ArrayList::new();
        this.bounds = vec![0; (0) as usize];
        this.priorScale = 1.0;
        this.picked = String::from("");
        this.inputFrame = ((-1) as i64);
        this.openedFrame = ((-1) as i64);
        this.pickedFrame = ((-1) as i64);
        this.advancedFrame = ((-1) as i64);
        this.typedFrame = ((-1) as i64);
        this.finishedFrame = ((-1) as i64);
        this.initialSpeed = speed.clone();
        this.openOnAdd = openOnAdd.clone();
        this.anywhere = anywhere.clone();
        this.initialPause = pause.clone();
        this.escape = escape.clone();
        this.initialPortrait = portrait.clone();
        this.closeAtEnd = closeAtEnd.clone();
        this.controls = controls.clone();
        this.widthMode = widthMode.clone();
        this.spacing = spacing.clone();
        this.style = style.clone();
        this.reset();
    }

    pub fn new(mut speed: f64, mut openOnAdd: bool, mut anywhere: bool, mut pause: bool, mut escape: bool, mut portrait: bool, mut closeAtEnd: bool, mut controls: bool, mut widthMode: String, mut spacing: i32, mut style: Vec<i32>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style);
        this
    }
    

    pub fn reset(&mut self) {
        self.clear();
        self.open = false;
        self.pause = self.initialPause.clone();
        self.portrait = self.initialPortrait.clone();
        self.speed = self.initialSpeed.clone();
        self.inputFrame = ((-1) as i64);
        self.openedFrame = ((-1) as i64);
        self.pickedFrame = ((-1) as i64);
        self.finishedFrame = ((-1) as i64);
        self.advancedFrame = ((-1) as i64);
        self.typedFrame = ((-1) as i64);
        self.picked = String::from("");
    }
    

    pub fn clear(&mut self) {
        jcall!(self.lines).clear();
        jcall!(self.ids).clear();
        jcall!(self.labels).clear();
        self.current = 0;
        self.focused = 0;
        self.revealed = 0.0;
        self.layoutDirty = true;
        self.bounds = vec![0; (0) as usize];
    }
    

    pub fn setPause(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut pause: bool) {
        if self.open && self.pause != pause {
            if pause {
                self.priorScale = { let java_value = (({ let java_field = jcall!(state).timeScale.clone(); java_field })).clone(); java_value }.clone();
                jcall!(state).timeScale = 0.0;
            } else {
                jcall!(state).timeScale = self.priorScale.clone();
            }
        }
        self.pause = pause.clone();
    }
    

    pub fn setPortrait(&mut self, mut portrait: bool) {
        self.portrait = portrait.clone();
        self.layoutDirty = true;
    }
    

    pub fn setSpeed(&mut self, mut speed: f64) {
        self.speed = speed.clone();
        if speed <= 0.0 {
            self.skip();
        }
    }
    

    pub fn open(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if !self.open && self.pause {
            self.priorScale = { let java_value = (({ let java_field = jcall!(state).timeScale.clone(); java_field })).clone(); java_value }.clone();
            jcall!(state).timeScale = 0.0;
        }
        self.open = true;
        self.openedFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        self.inputFrame = self.openedFrame.clone();
        self.pendingClose = false;
        self.current = 0;
        self.loadLine();
    }
    

    pub fn close(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if self.open && self.pause {
            jcall!(state).timeScale = self.priorScale.clone();
        }
        self.open = false;
        self.pendingClose = false;
    }
    

    pub fn addLine(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut speaker: String, mut body: String, mut portrait: String, mut replace: bool) {
        if replace {
            self.clear();
        }
        jcall!(self.lines).add(crate::java::lang::JavaSelf::java_box_reference(Line::new(speaker.clone(), body.clone(), portrait.clone())));
        self.pendingClose = false;
        if !self.open && (self.openOnAdd || replace) {
            self.open(state.clone());
        } else if jcall!(self.lines).size() == 1 {
            self.loadLine();
        }
    }
    

    pub fn addChoice(&mut self, mut id: String, mut label: String) {
        jcall!(self.ids).add(crate::java_into_object(id.clone()));
        jcall!(self.labels).add(crate::java_into_object(label.clone()));
        self.layoutDirty = true;
    }
    

    pub fn loadLine(&mut self) {
        self.focused = 0;
        self.revealed = 0.0;
        self.layoutDirty = true;
        if self.speed <= 0.0 {
            self.skip();
        }
    }
    

    pub fn skip(&mut self) {
        if self.current < jcall!(self.lines).size() {
            self.revealed = { let java_value = ((((({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Line>>>>(jcall!(self.lines).get(self.current.clone()))).body.clone(); java_field }).chars().count() as i32)) as f64)).clone(); java_value };
        }
    }
    

    pub fn typing(&mut self) -> bool {
        return ({ let java_value = self.open && self.current < jcall!(self.lines).size(); java_value }) && self.revealed < (((({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Line>>>>(jcall!(self.lines).get(self.current.clone()))).body.clone(); java_field }).chars().count() as i32)) as f64);
    }
    

    pub fn waiting(&mut self) -> bool {
        return ({ let java_value = ({ let java_value = self.open && !self.typing(); java_value }) && self.current + 1 == jcall!(self.lines).size(); java_value }) && !jcall!(self.ids).isEmpty();
    }
    

    pub fn isOpen(&mut self) -> bool {
        return self.open.clone();
    }
    

    pub fn finished(&mut self, mut frame: i64) -> bool {
        return self.finishedFrame == frame;
    }
    

    pub fn advanced(&mut self, mut frame: i64) -> bool {
        return self.advancedFrame == frame;
    }
    

    pub fn typed(&mut self, mut frame: i64) -> bool {
        return self.typedFrame == frame;
    }
    

    pub fn chose(&mut self, mut frame: i64) -> bool {
        return self.pickedFrame == frame;
    }
    

    pub fn picked(&mut self, mut frame: i64) -> String {
        return (if self.chose(frame.clone()) { self.picked.clone() } else { String::from("") });
    }
    

    pub fn focusedChoice(&mut self) -> String {
        return (if self.waiting() { crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.ids).get(self.focused.clone())) } else { String::from("") });
    }
    

    pub fn speaker(&mut self) -> String {
        return (if jcall!(self.lines).isEmpty() { String::from("") } else { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Line>>>>(jcall!(self.lines).get(self.current.clone()))).speaker.clone(); java_field }).clone() });
    }
    

    pub fn portrait(&mut self) -> String {
        return (if jcall!(self.lines).isEmpty() { String::from("") } else { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Line>>>>(jcall!(self.lines).get(self.current.clone()))).portrait.clone(); java_field }).clone() });
    }
    

    pub fn lineIndex(&mut self) -> i32 {
        return self.current.clone();
    }
    

    pub fn lineCount(&mut self) -> i32 {
        return jcall!(self.lines).size();
    }
    

    pub fn advance(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        if !self.open || jcall!(self.lines).isEmpty() {
            return;
        }
        if self.typing() {
            self.skip();
        } else if self.waiting() {
            self.picked = { let java_value = (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.ids).get(self.focused.clone()))).clone(); java_value };
            self.pickedFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
            self.clear();
            self.pendingClose = self.closeAtEnd.clone();
        } else if self.current + 1 < jcall!(self.lines).size() {
            self.current += 1;
            self.advancedFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
            self.loadLine();
        } else {
            self.finishedFrame = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
            self.clear();
            if self.closeAtEnd {
                self.close(state.clone());
            }
        }
    }
    

    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut frame: i64 = jcall!(state).frameIndex();
        if !self.open || self.inputFrame == frame {
            return;
        }
        self.inputFrame = frame.clone();
        if self.pendingClose {
            self.close(state.clone());
            return;
        }
        if self.typing() {
            let mut before: i32 = ((self.revealed) as i32);
            self.revealed = { let java_value = ((((({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Line>>>>(jcall!(self.lines).get(self.current.clone()))).body.clone(); java_field }).chars().count() as i32)) as f64).min((self.revealed + self.speed * ({ let java_field = jcall!(state).dialogueDelta.clone(); java_field })) as f64)).clone(); java_value };
            if ((self.revealed) as i32) > before {
                self.typedFrame = frame.clone();
            }
        }
        if ({ let java_value = !self.controls || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }; java_value }) || !jcall!(state).layerVisible(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) || frame - self.openedFrame < 2_i64 {
            return;
        }
        if self.escape && jcall!(state).justPressed(String::from("Escape")) {
            self.close(state.clone());
            return;
        }
        if self.waiting() {
            if (self.bounds.len() as i32) != 2 + 4 * jcall!(self.ids).size() {
                { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, vec![0; (0) as usize],); self.choiceBounds(java_arguments.0, java_arguments.1) };
            }
            let mut hit: i32 = jcall!(state).titleHit(layer.clone(), self.bounds.clone());
            if hit >= 0 {
                self.focused = hit.clone();
                self.advance(state.clone());
                return;
            }
            if ({ let java_value = jcall!(state).justPressed(String::from("Up")); java_value }) || jcall!(state).justPressed(String::from("w")) {
                self.focused = { let java_value = (({ let java_value = (self.focused + jcall!(self.ids).size() - 1); java_value }) % jcall!(self.ids).size()).clone(); java_value };
            } else if ({ let java_value = jcall!(state).justPressed(String::from("Down")); java_value }) || jcall!(state).justPressed(String::from("s")) {
                self.focused = { let java_value = ((self.focused + 1) % jcall!(self.ids).size()).clone(); java_value };
            }
        } else if (if self.anywhere { jcall!(state).hasDialogueClick() } else { jcall!(state).clicked(layer.clone()) }) {
            self.advance(state.clone());
            return;
        }
        if ({ let java_value = jcall!(state).justPressed(String::from("Space")); java_value }) || jcall!(state).justPressed(String::from("Return")) {
            self.advance(state.clone());
        }
    }
    

    pub fn choiceBounds(&mut self, mut originY: i32, mut measured: Vec<i32>) {
        let mut width: i32 = self.style[(GDDialogueBox_WIDTH.with(Clone::clone)) as usize].clone();
        let mut height: i32 = self.style[(GDDialogueBox_HEIGHT.with(Clone::clone)) as usize].clone();
        let mut margin: i32 = self.style[(GDDialogueBox_SIDE_MARGIN.with(Clone::clone)) as usize].clone();
        let mut h: i32 = self.style[(GDDialogueBox_BUTTON_HEIGHT.with(Clone::clone)) as usize].clone();
        let mut stack: i32 = jcall!(self.ids).size() * (h + self.spacing) - self.spacing;
        let mut gap: i32 = self.style[(GDDialogueBox_GAP.with(Clone::clone)) as usize].clone();
        let mut top: i32 = (if originY >= stack + gap + 8 { -stack - gap } else { height + gap });
        let mut shape: Vec<i32> = vec![0; (2 + 4 * jcall!(self.ids).size()) as usize];
        shape[(0) as usize] = width.clone();
        shape[(1) as usize] = height.clone();
        let mut widest: i32 = 0;
        for mut label in (measured).clone() {
            widest = { let java_value = ((widest).max(label)).clone(); java_value };
        }
        for i in (0..{ let java_bound = jcall!(self.ids).size(); java_bound }) {
            let mut w: i32 = self.style[(GDDialogueBox_BUTTON_WIDTH.with(Clone::clone)) as usize].clone();
            if i < (measured.len() as i32) && self.widthMode.starts_with(&String::from("Fit to")) {
                let mut text: i32 = (if (self.widthMode == String::from("Fit to each label")) { measured[(i) as usize].clone() } else { widest.clone() });
                w = { let java_value = ((width - 2 * margin).min((self.style[(GDDialogueBox_MINIMUM_WIDTH.with(Clone::clone)) as usize]).max(text + h))).clone(); java_value };
            }
            let mut start: i32 = 2 + i * 4;
            shape[(start) as usize] = width - margin - w;
            shape[(start + 1) as usize] = top + i * (h + self.spacing);
            shape[(start + 2) as usize] = w.clone();
            shape[(start + 3) as usize] = h.clone();
        }
        self.bounds = shape.clone();
    }
    

    pub fn layoutBodyText(&mut self, mut text: String, mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>>, mut width: i32) {
        jcall!(self.starts).clear();
        jcall!(self.ends).clear();
        let mut first: i32 = 0;
        while first < (text.chars().count() as i32) {
            let mut end: i32 = first.clone();
            let mut space: i32 = -1;
            while ({ let java_value = end < (text.chars().count() as i32); java_value }) && text.chars().nth((end.clone()) as usize).unwrap() != '\n' {
                if end > first && crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((font).clone(), text[(first) as usize..(end + 1) as usize].to_string()) > width {
                    break;
                }
                if text.chars().nth((end.clone()) as usize).unwrap() == ' ' {
                    space = end.clone();
                }
                end += 1;
            }
            if ({ let java_value = end < (text.chars().count() as i32); java_value }) && text.chars().nth((end.clone()) as usize).unwrap() != '\n' && space > first {
                end = space.clone();
            }
            jcall!(self.starts).add(crate::java_into_object(first.clone()));
            jcall!(self.ends).add(crate::java_into_object(end.clone()));
            first = end.clone();
            while ({ let java_value = first < (text.chars().count() as i32); java_value }) && text.chars().nth((first.clone()) as usize).unwrap() == ' ' {
                first += 1;
            }
            if ({ let java_value = first < (text.chars().count() as i32); java_value }) && text.chars().nth((first.clone()) as usize).unwrap() == '\n' {
                first += 1;
            }
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) {
        if !self.open || jcall!(self.lines).isEmpty() || width <= 0 || height <= 0 {
            return;
        }
        let mut line: Option<Rc<RefCell<Line>>> = { let java_object = (jcall!(self.lines).get(self.current.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Line>>>>().cloned().expect("ClassCastException")) };
        let mut previous: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut color: i32 = jcall!(graphics).getColor();
        let mut sx: f64 = ((width) as f64) / ((self.style[(GDDialogueBox_WIDTH.with(Clone::clone)) as usize]) as f64);
        let mut sy: f64 = ((height) as f64) / ((self.style[(GDDialogueBox_HEIGHT.with(Clone::clone)) as usize]) as f64);
        let mut hasPortrait: bool = self.portrait && !({ let java_field = jcall!(line).portrait.clone(); java_field }).is_empty() && self.style[(GDDialogueBox_FULL_LEFT.with(Clone::clone)) as usize] < self.style[(GDDialogueBox_BODY_LEFT.with(Clone::clone)) as usize];
        let mut left: i32 = (if hasPortrait { self.style[(GDDialogueBox_BODY_LEFT.with(Clone::clone)) as usize].clone() } else { self.style[(GDDialogueBox_FULL_LEFT.with(Clone::clone)) as usize].clone() });
        let mut textWidth: i32 = (1).max(((((((self.style[(GDDialogueBox_BODY_WIDTH.with(Clone::clone)) as usize] + self.style[(GDDialogueBox_BODY_LEFT.with(Clone::clone)) as usize] - left)) as f64) * sx)) as i32));
        let mut top: i32 = y + (((((self.style[(GDDialogueBox_BODY_TOP.with(Clone::clone)) as usize]) as f64) * sy)) as i32);
        let mut accent: i32 = (if self.style[(GDDialogueBox_WIDTH.with(Clone::clone)) as usize] > 800 { 0x296451 } else { 0x246181 });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut normal: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), (10).max(height / 11));
            let mut bold: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), (10).max(height / 11));
            if self.layoutDirty {
                { let java_arguments = (({ let java_field = jcall!(line).body.clone(); java_field }).clone(), normal.clone(), textWidth.clone(),); self.layoutBodyText(java_arguments.0, java_arguments.1, java_arguments.2) };
                let mut widths: Vec<i32> = vec![0; (jcall!(self.labels).size()) as usize];
                for i in (0..(widths.len() as i32)) {
                    widths[(i) as usize] = ((((((crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((bold).clone(), crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.labels).get(i.clone())))) as f64) / sx) as f64).ceil()) as i32);
                }
                self.choiceBounds((((((y) as f64) / sy)) as i32), widths.clone());
                self.layoutDirty = false;
            }
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x.clone(), y + height / 8, width.clone(), height * 7 / 8, accent.clone());
            GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338);
            jcall!(graphics).setFont(bold.clone());
            if !({ let java_field = jcall!(line).speaker.clone(); java_field }).is_empty() {
                let mut plate: i32 = (width * 4 / 5).min((width / 4).max(crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((bold).clone(), ({ let java_field = jcall!(line).speaker.clone(); java_field }).clone()) + 40));
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), x + width / 16, y.clone(), plate.clone(), height / 4, accent.clone());
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(line).speaker.clone(); java_field }).clone(), x + width / 16 + plate / 2, y + height / 8);
            }
            if hasPortrait {
                let mut inset: i32 = x + (((((self.style[(GDDialogueBox_FULL_LEFT.with(Clone::clone)) as usize]) as f64) * sx)) as i32);
                let mut size: i32 = ((((((left - self.style[(GDDialogueBox_FULL_LEFT.with(Clone::clone)) as usize])) as f64) * sx)) as i32) - 14;
                GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), inset.clone(), top.clone(), size.clone(), size.clone(), accent.clone());
                GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), ({ let java_field = jcall!(line).portrait.clone(); java_field }).clone(), inset + size / 2, top + size / 2);
            }
            jcall!(graphics).setFont(normal.clone());
            for i in (0..{ let java_bound = jcall!(self.starts).size(); java_bound }) {
                let mut start: i32 = crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.starts).get(i.clone()));
                let mut end: i32 = (crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.ends).get(i.clone()))).min(((self.revealed) as i32));
                if end <= start {
                    continue;
                }
                GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), { let java_argument = ({ let java_field = jcall!(line).body.clone(); java_field })[(start) as usize..(end) as usize].to_string(); java_argument }, x + (((((left) as f64) * sx)) as i32), ({ let java_value = top + i * crate::javax::microedition::lcdui::Font::Font::getHeightOnReference((normal).clone()); java_value }) + crate::javax::microedition::lcdui::Font::Font::getHeightOnReference((normal).clone()) / 2, 0xffffff);
            }
            if self.waiting() {
                jcall!(graphics).setFont(bold.clone());
                for i in (0..{ let java_bound = jcall!(self.ids).size(); java_bound }) {
                    let mut start: i32 = 2 + 4 * i;
                    let mut bx: i32 = x + (((((self.bounds[(start) as usize]) as f64) * sx)) as i32);
                    let mut by: i32 = y + (((((self.bounds[(start + 1) as usize]) as f64) * sy)) as i32);
                    let mut w: i32 = (((((self.bounds[(start + 2) as usize]) as f64) * sx)) as i32);
                    let mut h: i32 = (((((self.bounds[(start + 3) as usize]) as f64) * sy)) as i32);
                    GDSettingsDialog::GDSettingsDialog::r#box(graphics.clone(), bx.clone(), by.clone(), w.clone(), h.clone(), (if i == self.focused { 0x8c5b26 } else { accent.clone() }));
                    GDSettingsDialog::GDSettingsDialog::center(graphics.clone(), crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.labels).get(i.clone())), bx + w / 2, by + h / 2);
                }
            } else if !self.typing() {
                GDSettingsDialog::GDSettingsDialog::text(graphics.clone(), String::from(">"), x + width - 46, y + height - 34, 0xffdc84);
            }
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(graphics).setFont(previous.clone());
            jcall!(graphics).setColor(color.clone());
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDDialogueBox ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            lines: None,
            ids: None,
            labels: None,
            starts: None,
            ends: None,
            initialSpeed: 0.0,
            openOnAdd: false,
            anywhere: false,
            initialPause: false,
            escape: false,
            initialPortrait: false,
            closeAtEnd: false,
            controls: false,
            widthMode: String::new(),
            spacing: 0,
            style: Vec::new(),
            bounds: Vec::new(),
            current: 0,
            focused: 0,
            speed: 0.0,
            revealed: 0.0,
            priorScale: 0.0,
            open: false,
            pause: false,
            portrait: false,
            pendingClose: false,
            layoutDirty: false,
            picked: String::new(),
            inputFrame: 0_i64,
            openedFrame: 0_i64,
            pickedFrame: 0_i64,
            advancedFrame: 0_i64,
            typedFrame: 0_i64,
            finishedFrame: 0_i64,
        }
    }
}

pub struct Line {
    pub speaker: String,
    pub body: String,
    pub portrait: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Line
impl crate::java::lang::JavaCycles::JavaTrace for Line {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Line {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut speaker: String, mut body: String, mut portrait: String) -> Self {
            let mut this = Self {
            speaker: String::new(),
            body: String::new(),
            portrait: String::new(),
            };
            this.speaker = speaker.clone();
            this.body = body.clone();
            this.portrait = portrait.clone();
            this
        }

        pub fn new(mut speaker: String, mut body: String, mut portrait: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(speaker, body, portrait))))
        }
}

