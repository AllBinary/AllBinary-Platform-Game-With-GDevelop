#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]
include!(concat!(env!("OUT_DIR"), "/modules.rs"));

mod desktop {
    use std::cell::RefCell;
    use std::rc::Rc;
    use crate::java::lang::reflect::Constructor::java_register_class_constructor;
    use crate::javax::microedition::midlet::MIDlet::MIDletDyn;
    use crate::org::microemu::app::NativeBareMain::NativeBareMain;
    use crate::org::microemu::app::MidletJOGLInterface::MidletJOGLInterface;
    use crate::org::microemu::device::r#impl::DeviceImpl::DeviceImplDyn;
    use crate::org::microemu::device::swt::SwtDevice::SwtDevice;
    use crate::GDGameDesktopMIDlet::GDGameDesktopMIDlet;

    fn new_game(_: Vec<crate::JavaObject>) -> crate::JavaObject {
        let game = GDGameDesktopMIDlet::new();
        let view = game.clone().map(|object| object as Rc<RefCell<dyn MidletJOGLInterface>>);
        crate::java::lang::JavaSelf::java_interface_register(&view);
        crate::java_into_object(game.map(|object| object as Rc<RefCell<dyn MIDletDyn>>))
    }

    fn new_device(_: Vec<crate::JavaObject>) -> crate::JavaObject {
        crate::java_into_object(SwtDevice::new().map(|device| device as Rc<RefCell<dyn DeviceImplDyn>>))
    }

    pub fn launch() {
        java_register_class_constructor("GDGameDesktopMIDlet", 0, new_game);
        java_register_class_constructor("org.microemu.device.swt.SwtDevice", 0, new_device);
        java_register_class_constructor(std::any::type_name::<SwtDevice>(), 0, new_device);
        NativeBareMain::main(Vec::new());
    }
}

fn main() {
    desktop::launch();
}
