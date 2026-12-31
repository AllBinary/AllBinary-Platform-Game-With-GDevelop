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

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Passive GamepadTester row. Only the local input adapter updates controller state. 
pub struct GDGamepadTester {
    pub state: Option<Rc<RefCell<GDInstructionState>>>,
    pub controls: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub sceneWidth: i32,
    pub sceneHeight: i32,
    pub width: i32,
    pub height: i32,
    pub player: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGamepadTester
impl crate::java::lang::JavaCycles::JavaTrace for GDGamepadTester {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.state, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controls, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.state);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controls);
    }
}

pub static GDGamepadTester_NONE: crate::JavaStatic<Vec<Option<Rc<RefCell<GDGamepadTester>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDGamepadTester_CELL: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 100);
pub static GDGamepadTester_MARKER: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 16);
pub static GDGamepadTester_TRAVEL: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 34);
pub static GDGamepadTester_WHITE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 0xffffff);

impl GDGamepadTester {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut player: i32, mut specs: Vec<Vec<String>>, mut width: i32, mut height: i32, mut sceneWidth: i32, mut sceneHeight: i32) -> Self {
        let mut this = Self {
            state: None,
            controls: None,
            sceneWidth: 0,
            sceneHeight: 0,
            width: 0,
            height: 0,
            player: 0,
        };
        this.controls = ArrayList::new();
        this.state = state.clone();
        this.player = player.clone();
        this.width = width.clone();
        this.height = height.clone();
        this.sceneWidth = sceneWidth.clone();
        this.sceneHeight = sceneHeight.clone();
        for mut spec in (specs).clone() {
            if (spec.len() as i32) == 5 && !spec[(2) as usize].is_empty() {
                jcall!(this.controls).add(crate::java::lang::JavaSelf::java_box_reference(Control::new(state.clone(), spec.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGamepadTester::ControlDyn>>)));
            }
        }
        this
    }

    pub fn new(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut player: i32, mut specs: Vec<Vec<String>>, mut width: i32, mut height: i32, mut sceneWidth: i32, mut sceneHeight: i32) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(state, player, specs, width, height, sceneWidth, sceneHeight))))
    }
    

    pub fn connected(&mut self) -> bool {
        return !jcall!(self.state).gamepadType(self.player.clone()).is_empty();
    }
    

    pub fn direction(&mut self) -> String {
        if jcall!(self.state).buttonHeld(self.player.clone(), String::from("Right")) {
            return String::from("Right");
        }
        if jcall!(self.state).buttonHeld(self.player.clone(), String::from("Left")) {
            return String::from("Left");
        }
        if jcall!(self.state).buttonHeld(self.player.clone(), String::from("Down")) {
            return String::from("Down");
        }
        if jcall!(self.state).buttonHeld(self.player.clone(), String::from("Up")) {
            return String::from("Up");
        }
        return String::from("Default");
    }
    

    pub fn offset(&mut self, mut right: bool, mut vertical: bool) -> i32 {
        return ((((GDGamepadTester_TRAVEL.with(Clone::clone)) as f32) * jcall!(self.state).axisValue(self.player.clone(), (if right { String::from("Right") } else { String::from("Left") }), (if vertical { String::from("Vertical") } else { String::from("Horizontal") }))) as f32).round() as i32;
    }
    

    pub fn draw(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGamepadTester::ControlDyn>>>, mut left: i32, mut top: i32, mut scale: f64, mut alpha: i32, mut direction: String) {
        if (String::from("Dpad") == ({ let java_field = jcall!(control).as_Control_mut().name.clone(); java_field }).clone()) && !(direction == ({ let java_field = jcall!(control).as_Control_mut().frame.clone(); java_field }).clone()) {
            return;
        }
        let mut down: bool = jcall!(self.state).buttonHeld(self.player.clone(), ({ let java_field = jcall!(control).as_Control_mut().button.clone(); java_field }).clone());
        let mut x: i32 = ({ let java_field = jcall!(control).as_Control_mut().x.clone(); java_field }).clone();
        let mut y: i32 = ({ let java_field = jcall!(control).as_Control_mut().y.clone(); java_field }).clone();
        let mut w: i32 = GDGamepadTester_CELL.with(Clone::clone).clone();
        let mut h: i32 = GDGamepadTester_CELL.with(Clone::clone).clone();
        if (String::from("Cursor") == ({ let java_field = jcall!(control).as_Control_mut().frame.clone(); java_field }).clone()) {
            let mut right: bool = (String::from("RightStick") == ({ let java_field = jcall!(control).as_Control_mut().name.clone(); java_field }).clone());
            w = { let java_value = (GDGamepadTester_MARKER.with(Clone::clone)).clone(); java_value }.clone();
            h = { let java_value = (GDGamepadTester_MARKER.with(Clone::clone)).clone(); java_value }.clone();
            x += (GDGamepadTester_CELL.with(Clone::clone) - w) / 2 + self.offset(right.clone(), false);
            y += (GDGamepadTester_CELL.with(Clone::clone) - h) / 2 + self.offset(right.clone(), true);
        } else if (String::from("Bar") == ({ let java_field = jcall!(control).as_Control_mut().frame.clone(); java_field }).clone()) {
            if !down {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        let mut screenX: i32 = left + ((((((x) as f64) * scale) as f64).round() as i64) as i32);
        let mut screenY: i32 = top + ((((((y) as f64) * scale) as f64).round() as i64) as i32);
        let mut screenW: i32 = ((((((w) as f64) * scale) as f64).round() as i64) as i32);
        let mut screenH: i32 = ((((((h) as f64) * scale) as f64).round() as i64) as i32);
        if down && !(String::from("Bar") == ({ let java_field = jcall!(control).as_Control_mut().frame.clone(); java_field }).clone()) {
            jcall!(graphics).setColor(0xfff7bd53_u32 as i32);
            jcall!(graphics).fillRect(screenX.clone(), screenY.clone(), screenW.clone(), screenH.clone());
        }
        if ({ let java_value = alpha == 255 && screenW == { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!({ let receiver = jcall!(({ let java_field = jcall!(control).as_Control_mut().image.clone(); java_field })).getSource(); receiver })) }; java_value }) && screenH == { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!({ let receiver = jcall!(({ let java_field = jcall!(control).as_Control_mut().image.clone(); java_field })).getSource(); receiver })) } {
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(control).as_Control_mut().image.clone(); java_field })).getSource(); java_argument }, screenX.clone(), screenY.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone),); jcall!(java_receiver).drawImage(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        } else {
            jcall!(({ let java_field = jcall!(control).as_Control_mut().image.clone(); java_field })).draw7(graphics.clone(), screenX.clone(), screenY.clone(), 0, screenW.clone(), screenH.clone(), alpha << 24 | GDGamepadTester_WHITE.with(Clone::clone));
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) {
        let mut alpha: i32 = ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as i32);
        if alpha <= 0 {
            return;
        }
        let mut availableWidth: i32 = jcall!(graphics).getClipWidth();
        let mut availableHeight: i32 = jcall!(graphics).getClipHeight();
        let mut scale: f64 = (if self.sceneWidth > 0 && self.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 { ((1.0) as f64).min((((((availableWidth) as f64) / ((self.sceneWidth) as f64)) as f64).min((((availableHeight) as f64) / ((self.sceneHeight) as f64)) as f64)) as f64) } else { ((1) as f64) });
        let mut left: i32 = ((((((x) as f64) * scale) as f64).round() as i64) as i32);
        let mut top: i32 = ((((((y) as f64) * scale) as f64).round() as i64) as i32);
        let mut oldColor: i32 = jcall!(graphics).getColor();
        let mut oldFont: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut online: bool = self.connected();
            jcall!(graphics).setColor((if online { 0xff404040_u32 as i32 } else { 0xff292929_u32 as i32 }));
            { let java_receiver = graphics.clone(); let java_arguments = (left.clone(), top.clone(), { let java_argument = ((((((self.width) as f64) * scale) as f64).round() as i64) as i32); java_argument }, ((((((self.height) as f64) * scale) as f64).round() as i64) as i32),); jcall!(java_receiver).fillRect(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            let mut direction: String = self.direction();
            {
                let java_list = (self.controls).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGamepadTester::ControlDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                self.draw(graphics.clone(), control.clone(), left.clone(), top.clone(), scale.clone(), alpha.clone(), direction.clone());
                }
            }
            let mut center: i32 = left + ((((65.0 * scale) as f64).round() as i64) as i32);
            jcall!(graphics).setColor((if online { 0xffe4e4e4_u32 as i32 } else { 0xff989898_u32 as i32 }));
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), ((12) as i32).max(((((46.0 * scale)) as i32)) as i32)); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            jcall!(graphics).drawString(format!("{}{}", String::from("P"), self.player), center.clone(), top + (((53.0 * scale)) as i32), crate::javax::microedition::lcdui::Graphics::Graphics_HCENTER.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_PLAIN.with(Clone::clone).clone(), ((9) as i32).max(((((16.0 * scale)) as i32)) as i32)); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            jcall!(graphics).drawString((if online { String::from("Connected") } else { String::from("Disconnected") }), center.clone(), top + (((123.0 * scale)) as i32), crate::javax::microedition::lcdui::Graphics::Graphics_HCENTER.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(graphics).setFont(oldFont.clone());
            jcall!(graphics).setColor(oldColor.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            state: None,
            controls: None,
            sceneWidth: 0,
            sceneHeight: 0,
            width: 0,
            height: 0,
            player: 0,
        }
    }
}

pub struct Control {
    pub name: String,
    pub frame: String,
    pub button: String,
    pub x: i32,
    pub y: i32,
    pub image: Option<Rc<RefCell<GDWorldImage>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Control
impl crate::java::lang::JavaCycles::JavaTrace for Control {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.image, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.image);
    }
}


impl Control {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut spec: Vec<String>) -> Self {
            let mut this = Self {
            name: String::new(),
            frame: String::new(),
            button: String::new(),
            x: 0,
            y: 0,
            image: None,
            };
            this.name = { let java_value = (spec[(0) as usize]).clone(); java_value }.clone();
            this.frame = { let java_value = (spec[(1) as usize]).clone(); java_value }.clone();
            this.image = { let java_value = (jcall!(state).worldImage(spec[(2) as usize].clone())[(0) as usize]).clone(); java_value }.clone();
            this.x = { let java_value = (((spec[(3) as usize].clone().parse::<f64>().unwrap()) as i32)).clone(); java_value };
            this.y = { let java_value = (((spec[(4) as usize].clone().parse::<f64>().unwrap()) as i32)).clone(); java_value };
            if this.name.ends_with(&String::from("_Button")) {
                this.button = { let java_value = (this.name[(0) as usize..((this.name.chars().count() as i32) - 7) as usize].to_string()).clone(); java_value };
            } else if (String::from("LeftTrigger") == this.name.clone()) {
                this.button = String::from("LT");
            } else if (String::from("RightTrigger") == this.name.clone()) {
                this.button = String::from("RT");
            } else {
                this.button = this.name.clone();
            }
            this
        }

        pub fn new(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut spec: Vec<String>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(state, spec))))
        }
}
pub trait ControlDyn: std::any::Any {
    fn as_Control(&self) -> &Control;
    fn as_Control_mut(&mut self) -> &mut Control;
}
impl ControlDyn for Control {
    fn as_Control(&self) -> &Control { self }
    fn as_Control_mut(&mut self) -> &mut Control { self }
}


