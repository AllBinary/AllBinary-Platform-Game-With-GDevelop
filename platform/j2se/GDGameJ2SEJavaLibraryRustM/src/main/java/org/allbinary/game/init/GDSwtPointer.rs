// Generated Code Do Not Modify
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::org::allbinary::game::layout::GDPointer::GDPointer;
use crate::org::eclipse::swt::SWT::SWT;
use crate::org::eclipse::swt::graphics::Cursor::Cursor;
use crate::org::eclipse::swt::graphics::ImageData::ImageData;
use crate::org::eclipse::swt::graphics::PaletteData::PaletteData;
use crate::org::eclipse::swt::widgets::Display::Display;
use crate::org::eclipse::swt::widgets::Shell::Shell;
use crate::org::eclipse::swt::widgets::Listener::Listener;
use crate::org::eclipse::swt::widgets::Event::Event;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSwtPointer {
    pub base: GDPointer,
    pub tracking: bool,
}


impl GDSwtPointer {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDPointer::new_struct(),
            tracking: false,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn watchButtons(&mut self) {
        let mut display: Option<Rc<RefCell<Display>>> = Display::getDefault();
        if jcall!(display).isDisposed() {
            return;
        }
        jcall!(display).asyncExec(GDSwtPointerAnonymous4::new(self as *const Self as *mut Self, None, display.clone()).map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>));
    }
    

    pub fn updateCursor(&mut self, mut show: bool) {
        let mut display: Option<Rc<RefCell<Display>>> = Display::getDefault();
        if jcall!(display).isDisposed() {
            return;
        }
        jcall!(display).asyncExec(GDSwtPointerAnonymous2::new(self as *const Self as *mut Self, None, show.clone(), display.clone()).map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtPointer GDPointer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDPointer::GDPointerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDPointer::GDPointerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtPointer GDPointer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDPointer::GDPointerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDPointer::GDPointerDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSwtPointer {
    type Target = GDPointer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtPointer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layout::GDPointer::GDPointerDyn for GDSwtPointer {
    fn as_GDPointer(&self) -> &crate::org::allbinary::game::layout::GDPointer::GDPointer { &self.base }
    fn as_GDPointer_mut(&mut self) -> &mut crate::org::allbinary::game::layout::GDPointer::GDPointer { &mut self.base }
    fn watchButtons(&mut self) { Self::watchButtons(self) }
    fn updateCursor(&mut self, mut show: bool) { Self::updateCursor(self, show) }
}


pub struct GDSwtPointerAnonymous2 {
    pub show: bool,
    pub display: Option<Rc<RefCell<Display>>>,
    pub jouter: *mut GDSwtPointer,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>,
}

impl Runnable for GDSwtPointerAnonymous2 {
    fn run(&mut self) { Self::run(self) }
}

impl GDSwtPointerAnonymous2 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(jouter: *mut GDSwtPointer, jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>, mut show: bool, mut display: Option<Rc<RefCell<Display>>>) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            show: false,
            display: None,
            };
            this.show = show.clone();
            this.display = display.clone();
            this
        }

        pub fn new(jouter: *mut GDSwtPointer, jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>, mut show: bool, mut display: Option<Rc<RefCell<Display>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), show, display))))
        }
        

        pub fn run(&mut self) {
            {
                let java_iterable = (jcall!(self.display).getShells()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut shell: Option<Rc<RefCell<Shell>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if ({ let java_value = jcall!(shell).isDisposed(); java_value }) || !crate::java::lang::JavaSelf::java_is_null(&(jcall!(shell).getParent())) {
                    continue;
                }
                let mut key: String = jcall!(std::any::type_name::<GDSwtPointer>()).getName();
                if self.show {
                    if (jcall!(shell).getData1(key.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::eclipse::swt::graphics::Cursor::Cursor>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::eclipse::swt::graphics::Cursor::Cursor>>>>().is_some_and(Option::is_some)) {
                        { let java_receiver = shell.clone(); let java_arguments = ({ let java_object = (jcall!(shell).getData1(format!("{}{}", key, String::from(".original")))).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Resource::ResourceDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<Cursor, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<Cursor>>>>().expect("ClassCastException").clone() }) },); jcall!(java_receiver).setCursor1(java_arguments.0); };
                    }
                } else {
                    if !((jcall!(shell).getData1(key.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::eclipse::swt::graphics::Cursor::Cursor>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::eclipse::swt::graphics::Cursor::Cursor>>>>().is_some_and(Option::is_some))) {
                        let mut image: Option<Rc<RefCell<ImageData>>> = ImageData::new4(16, 16, 24, PaletteData::new3(0xff0000, 0xff00, 0xff));
                        jcall!(image).alphaData = vec![0; (256) as usize];
                        let mut hidden: Option<Rc<RefCell<Cursor>>> = Cursor::new4(self.display.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Device::DeviceDyn>>), image.clone(), 0, 0);
                        jcall!(shell).setData2(key.clone(), hidden.clone());
                        jcall!(shell).addListener(crate::org::eclipse::swt::SWT::SWT_Dispose.with(Clone::clone).clone(), GDSwtPointerAnonymous1::new(self as *const Self as *mut Self, None, hidden.clone()).map(|reference| reference as Rc<RefCell<dyn Listener>>));
                    }
                    if !crate::java::lang::JavaSelf::java_erased_reference_equals(&(jcall!(shell).getData1(key.clone())), &(jcall!(shell).getCursor())) {
                        { let java_receiver = shell.clone(); let java_arguments = (format!("{}{}", key, String::from(".original")), { let java_argument = jcall!(shell).getCursor(); java_argument },); jcall!(java_receiver).setData2(java_arguments.0, java_arguments.1); };
                        { let java_receiver = shell.clone(); let java_arguments = ({ let java_object = (jcall!(shell).getData1(key.clone())).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Resource::ResourceDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<Cursor, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<Cursor>>>>().expect("ClassCastException").clone() }) },); jcall!(java_receiver).setCursor1(java_arguments.0); };
                    }
                }
                }
            }
        }
}

pub struct GDSwtPointerAnonymous1 {
    pub hidden: Option<Rc<RefCell<Cursor>>>,
    pub jouter: *mut GDSwtPointerAnonymous2,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous2>>>,
}

impl Listener for GDSwtPointerAnonymous1 {
    fn handleEvent(&mut self, mut event: Option<Rc<RefCell<dyn crate::org::eclipse::swt::widgets::Event::EventDyn>>>) { Self::handleEvent(self, event) }
}

impl GDSwtPointerAnonymous1 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
            

            pub fn new_struct(jouter: *mut GDSwtPointerAnonymous2, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous2>>>, mut hidden: Option<Rc<RefCell<Cursor>>>) -> Self {
                let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            hidden: None,
                };
                this.hidden = hidden.clone();
                this
            }

            pub fn new(jouter: *mut GDSwtPointerAnonymous2, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous2>>>, mut hidden: Option<Rc<RefCell<Cursor>>>) -> Option<Rc<RefCell<Self>>> {
                Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), hidden))))
            }
            

            pub fn handleEvent(&mut self, mut event: Option<Rc<RefCell<dyn crate::org::eclipse::swt::widgets::Event::EventDyn>>>) {
                jcall!(self.hidden).dispose();
            }
}

pub struct GDSwtPointerAnonymous4 {
    pub display: Option<Rc<RefCell<Display>>>,
    pub jouter: *mut GDSwtPointer,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>,
}

impl Runnable for GDSwtPointerAnonymous4 {
    fn run(&mut self) { Self::run(self) }
}

impl GDSwtPointerAnonymous4 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(jouter: *mut GDSwtPointer, jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>, mut display: Option<Rc<RefCell<Display>>>) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            display: None,
            };
            this.display = display.clone();
            this
        }

        pub fn new(jouter: *mut GDSwtPointer, jouter_rc: Option<Rc<RefCell<GDSwtPointer>>>, mut display: Option<Rc<RefCell<Display>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), display))))
        }
        

        pub fn run(&mut self) {
            if (unsafe { &mut *self.jouter }).tracking || jcall!(self.display).isDisposed() {
                return;
            }
            (unsafe { &mut *self.jouter }).tracking = true;
            jcall!(self.display).addFilter(crate::org::eclipse::swt::SWT::SWT_MouseDown.with(Clone::clone).clone(), GDSwtPointerAnonymous3::new(self as *const Self as *mut Self, None).map(|reference| reference as Rc<RefCell<dyn Listener>>));
        }
}

pub struct GDSwtPointerAnonymous3 {
    pub jouter: *mut GDSwtPointerAnonymous4,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>,
}

impl Listener for GDSwtPointerAnonymous3 {
    fn handleEvent(&mut self, mut event: Option<Rc<RefCell<dyn crate::org::eclipse::swt::widgets::Event::EventDyn>>>) { Self::handleEvent(self, event) }
}

impl GDSwtPointerAnonymous3 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct(jouter: *mut GDSwtPointerAnonymous4, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>) -> Self {
        let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GDSwtPointerAnonymous4, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            pub fn handleEvent(&mut self, mut event: Option<Rc<RefCell<dyn crate::org::eclipse::swt::widgets::Event::EventDyn>>>) {
                (unsafe { &mut *self.jouter }).recordButton(({ let java_field = jcall!(event).as_Event_mut().button.clone(); java_field }).clone());
            }
}

