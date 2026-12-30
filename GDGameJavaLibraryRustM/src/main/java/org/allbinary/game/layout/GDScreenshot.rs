// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::io::File::File;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Capture the game's published frame through the current rendering backend. 
pub struct GDScreenshot {
}

pub static mut GDScreenshot_backend: std::cell::LazyCell<Option<Rc<RefCell<dyn GDScreenshotDyn>>>> = std::cell::LazyCell::new(|| GDScreenshot::new().map(|reference| reference as Rc<RefCell<dyn GDScreenshotDyn>>));

impl GDScreenshot {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn install(mut service: Option<Rc<RefCell<dyn GDScreenshotDyn>>>) {
        unsafe { *GDScreenshot_backend = service.clone() };
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDScreenshotDyn>>> {
        return unsafe { GDScreenshot_backend.clone() }.clone();
    }
    

    pub fn desktopPath(&mut self) -> String {
        return jcall!(File::new2({ let java_argument = match String::from("user.home").as_str() { "os.name" => match std::env::consts::OS { "windows" => "Windows", "linux" => "Linux", "macos" => "Mac OS X", other => other }.to_string(), "os.arch" => std::env::consts::ARCH.to_string(), "user.home" => std::env::var("USERPROFILE").or_else(|_| std::env::var("HOME")).unwrap_or_default(), java_other => crate::java::lang::SystemProperties::java_system_get_property(java_other).unwrap_or_default() }; java_argument }, String::from("Desktop"))).getPath();
    }
    

    // throws Exception
    pub fn save(&mut self, mut filename: String) {
        panic!("{:?}", format!("{}: {:?}", "UnsupportedOperationException", (String::from("No screenshot backend installed"))));
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDScreenshotDyn: std::any::Any {
    fn as_GDScreenshot(&self) -> &GDScreenshot;
    fn as_GDScreenshot_mut(&mut self) -> &mut GDScreenshot;
    fn desktopPath(&mut self) -> String { GDScreenshot::desktopPath(self.as_GDScreenshot_mut()) }
    fn save(&mut self, mut filename: String) { GDScreenshot::save(self.as_GDScreenshot_mut(), filename) }
}
impl GDScreenshotDyn for GDScreenshot {
    fn as_GDScreenshot(&self) -> &GDScreenshot { self }
    fn as_GDScreenshot_mut(&mut self) -> &mut GDScreenshot { self }
}


