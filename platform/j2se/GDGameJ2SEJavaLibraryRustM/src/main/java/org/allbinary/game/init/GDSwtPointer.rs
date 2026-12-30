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
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn watchButtons(&mut self) {
        let mut display: Option<Rc<RefCell<Display>>> = Display::getDefault();
        if jcall!(display).isDisposed() {
            return;
        }
        jcall!(display).asyncExec(GDSwtPointerAnonymous4::new(self as *const Self as *mut Self, None, display.clone()));
    }
    

    pub fn updateCursor(&mut self, mut show: bool) {
        let mut display: Option<Rc<RefCell<Display>>> = Display::getDefault();
        if jcall!(display).isDisposed() {
            return;
        }
        jcall!(display).asyncExec(GDSwtPointerAnonymous2::new(self as *const Self as *mut Self, None, show.clone(), display.clone()));
    }
}
impl std::ops::Deref for GDSwtPointer {
    type Target = GDPointer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtPointer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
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
                if jcall!(shell).isDisposed() || jcall!(shell).getParent().is_some() {
                    continue;
                }
                let mut key: String = jcall!(std::any::type_name::<GDSwtPointer>()).getName();
                if self.show {
                    if (jcall!(shell).getData(key.clone())).is_some() /* instanceof Cursor */ {
                        jcall!(shell).setCursor((jcall!(shell).getData(format!("{}{}", key, String::from(".original")))).clone() /* as Cursor */);
                    }
                } else {
                    if !((jcall!(shell).getData(key.clone())).is_some() /* instanceof Cursor */) {
                        let mut image: Option<Rc<RefCell<ImageData>>> = ImageData::new(16, 16, 24, PaletteData::new(0xff0000, 0xff00, 0xff));
                        jcall!(image).alphaData = vec![0; (256) as usize];
                        let mut hidden: Option<Rc<RefCell<Cursor>>> = Cursor::new(self.display.clone(), image.clone(), 0, 0);
                        jcall!(shell).setData(key.clone(), hidden.clone());
                        jcall!(shell).addListener(unsafe { crate::org::eclipse::swt::SWT::SWT_Dispose.clone() }.clone(), GDSwtPointerAnonymous1::new(self as *const Self as *mut Self, None, hidden.clone()));
                    }
                    if !match (&jcall!(shell).getCursor(), &jcall!(shell).getData(key.clone())) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        jcall!(shell).setData(format!("{}{}", key, String::from(".original")), jcall!(shell).getCursor());
                        jcall!(shell).setCursor((jcall!(shell).getData(key.clone())).clone() /* as Cursor */);
                    }
                }
                }
            }
        }
}

pub struct GDSwtPointerAnonymous1 {
    pub base: Listener,
    pub hidden: Option<Rc<RefCell<Cursor>>>,
    pub jouter: *mut GDSwtPointerAnonymous2,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous2>>>,
}


impl GDSwtPointerAnonymous1 {
            

            pub fn new_struct(jouter: *mut GDSwtPointerAnonymous2, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous2>>>, mut hidden: Option<Rc<RefCell<Cursor>>>) -> Self {
                let mut this = Self {
            base: Listener::new_struct(),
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
            

            pub fn handleEvent(&mut self, mut event: Option<Rc<RefCell<Event>>>) {
                jcall!(self.hidden).dispose();
            }
}
impl std::ops::Deref for GDSwtPointerAnonymous1 {
    type Target = Listener;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtPointerAnonymous1 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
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
            jcall!(self.display).addFilter(unsafe { crate::org::eclipse::swt::SWT::SWT_MouseDown.clone() }.clone(), GDSwtPointerAnonymous3::new(self as *const Self as *mut Self, None));
        }
}

pub struct GDSwtPointerAnonymous3 {
    pub base: Listener,
    pub jouter: *mut GDSwtPointerAnonymous4,
    pub jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>,
}


impl GDSwtPointerAnonymous3 {

    pub fn new_struct(jouter: *mut GDSwtPointerAnonymous4, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>) -> Self {
        let mut this = Self {
            base: Listener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GDSwtPointerAnonymous4, jouter_rc: Option<Rc<RefCell<GDSwtPointerAnonymous4>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
            

            pub fn handleEvent(&mut self, mut event: Option<Rc<RefCell<Event>>>) {
                (unsafe { &mut *self.jouter }).recordButton(({ let java_field = jcall!(event).button.clone(); java_field }).clone());
            }
}
impl std::ops::Deref for GDSwtPointerAnonymous3 {
    type Target = Listener;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtPointerAnonymous3 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



