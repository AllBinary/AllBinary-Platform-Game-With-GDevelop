// Generated Code Do Not Modify
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
// use crate::java::nio::file::Files::Files;
// use crate::java::nio::file::Path::Path;
// use crate::java::nio::file::Paths::Paths;
use crate::org::allbinary::game::layout::GDScreenshot::GDScreenshot;
use crate::org::eclipse::swt::SWT::SWT;
use crate::org::eclipse::swt::graphics::ImageData::ImageData;
use crate::org::eclipse::swt::graphics::ImageLoader::ImageLoader;
use crate::org::eclipse::swt::widgets::Display::Display;
use crate::org::microemu::device::DeviceFactory::DeviceFactory;
use crate::org::microemu::device::swt::SwtDeviceDisplay::SwtDeviceDisplay;
use crate::org::microemu::device::swt::SwtMutableImage::SwtMutableImage;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSwtScreenshot {
    pub base: GDScreenshot,
}


impl GDSwtScreenshot {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDScreenshot::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws Exception
    pub fn save(&mut self, mut filename: String) {
        let mut target: Option<Rc<RefCell<Path>>> = jcall!(jcall!(Paths::get(filename.clone())).toAbsolutePath()).normalize();
        let mut display: Option<Rc<RefCell<Display>>> = Display::getDefault();
        let mut loader: Option<Rc<RefCell<ImageLoader>>> = ImageLoader::new();
        { let display = (display).clone(); let task = GDSwtScreenshotAnonymous1::new(self as *const Self as *mut Self, None, loader.clone()).map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>); crate::org::microemu::app::ui::swt::SwtDeviceComponent::SwtDeviceComponent::sync_display(display, task); };
        Files::createDirectories({ let java_argument = jcall!(target).getParent(); java_argument });
        { let java_receiver = loader.clone(); let java_arguments = (jcall!(target).toString(), crate::org::eclipse::swt::SWT::SWT_IMAGE_PNG.with(Clone::clone).clone(),); jcall!(java_receiver).save_String_int(java_arguments.0, java_arguments.1); };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtScreenshot GDScreenshot ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDScreenshot::GDScreenshotDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDScreenshot::GDScreenshotDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtScreenshot GDScreenshot ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDScreenshot::GDScreenshotDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDScreenshot::GDScreenshotDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSwtScreenshot {
    type Target = GDScreenshot;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtScreenshot {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layout::GDScreenshot::GDScreenshotDyn for GDSwtScreenshot {
    fn as_GDScreenshot(&self) -> &crate::org::allbinary::game::layout::GDScreenshot::GDScreenshot { &self.base }
    fn as_GDScreenshot_mut(&mut self) -> &mut crate::org::allbinary::game::layout::GDScreenshot::GDScreenshot { &mut self.base }
    fn save(&mut self, mut filename: String) { Self::save(self, filename) }
}


pub struct GDSwtScreenshotAnonymous1 {
    pub loader: Option<Rc<RefCell<ImageLoader>>>,
    pub jouter: *mut GDSwtScreenshot,
    pub jouter_rc: Option<Rc<RefCell<GDSwtScreenshot>>>,
}

impl Runnable for GDSwtScreenshotAnonymous1 {
    fn run(&mut self) { Self::run(self) }
}

impl GDSwtScreenshotAnonymous1 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(jouter: *mut GDSwtScreenshot, jouter_rc: Option<Rc<RefCell<GDSwtScreenshot>>>, mut loader: Option<Rc<RefCell<ImageLoader>>>) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            loader: None,
            };
            this.loader = loader.clone();
            this
        }

        pub fn new(jouter: *mut GDSwtScreenshot, jouter_rc: Option<Rc<RefCell<GDSwtScreenshot>>>, mut loader: Option<Rc<RefCell<ImageLoader>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), loader))))
        }
        

        pub fn run(&mut self) {
            let mut device: Option<Rc<RefCell<SwtDeviceDisplay>>> = (jcall!(DeviceFactory::getDevice()).as_Device_mut().getDeviceDisplay()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<SwtDeviceDisplay>() }, "ClassCastException: not a SwtDeviceDisplay"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<SwtDeviceDisplay>) } });
            let mut frame: Option<Rc<RefCell<SwtMutableImage>>> = jcall!(device).getDisplayImage();
            if crate::java::lang::JavaSelf::java_is_null(&(frame)) || jcall!(({ let java_field = jcall!(frame).image.clone(); java_field })).isDisposed() {
                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (String::from("No game frame available"))));
            }
            jcall!(self.loader).data = vec![jcall!(({ let java_field = jcall!(frame).image.clone(); java_field })).getImageData()];
        }
}

