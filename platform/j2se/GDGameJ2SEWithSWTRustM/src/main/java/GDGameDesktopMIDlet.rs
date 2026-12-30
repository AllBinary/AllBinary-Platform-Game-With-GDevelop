// Generated Code Do Not Modify
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::data::resource::ResourceUtil::ResourceUtil;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::configuration::GameConfigurationCentral::GameConfigurationCentral;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GameFeatureFactory::GameFeatureFactory;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::configuration::feature::InputFeatureFactory::InputFeatureFactory;
use crate::org::allbinary::game::configuration::feature::SensorFeatureFactory::SensorFeatureFactory;
use crate::org::allbinary::input::motion::AllMotionRecognizer::AllMotionRecognizer;
use crate::org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler::BasicMotionGesturesHandler;
use crate::org::allbinary::input::motion::gesture::observer::GDGameMotionGestureListener::GDGameMotionGestureListener;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory::MotionGestureReceiveInterfaceFactory;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::media::audio::EarlySoundsFactory::EarlySoundsFactory;
use crate::org::allbinary::media::audio::Sounds::Sounds;
use crate::org::allbinary::game::init::DefaultGameInitializationListener::DefaultGameInitializationListener;
use crate::org::allbinary::input::motion::gesture::observer::GameMotionGestureListener::GameMotionGestureListener;
use crate::org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory::GDGameClientInformationInterfaceFactory;
use crate::org::allbinary::media::audio::GDGameSoundsFactory::GDGameSoundsFactory;
use crate::org::microemu::app::MidletJOGLInterface::MidletJOGLInterface;
use crate::java::lang::Exception::*;
use crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameDesktopMIDlet {
    pub base: GDGameMIDlet,
    pub DEVICE_ID: i32,
    pub motionRecognizer: Option<Rc<RefCell<AllMotionRecognizer>>>,
    pub dragged: bool,
}

impl MidletJOGLInterface for GDGameDesktopMIDlet {
    fn initView(&mut self) { crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet::initView(crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn::as_SpecialDemoGameMidlet_mut(self)) }
}

impl GDGameDesktopMIDlet {
    

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
    this.base.init_struct({ let java_argument = GDGameClientInformationInterfaceFactory::getFactoryInstance(); java_argument });
        this.DEVICE_ID = 0;
        this.motionRecognizer = AllMotionRecognizer::new();
        this.dragged = false;
        // super(...) is in the struct literal above
        GDGameSoftwareInfo::setTempClientInformation({ let java_argument = { let java_arguments = (); crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn::getInstance(jcall!(GDGameClientInformationInterfaceFactory::getFactoryInstance())) }; java_argument });
        let mut motionGesturesHandler: Option<Rc<RefCell<BasicMotionGesturesHandler>>> = jcall!({ let receiver = jcall!(this.motionRecognizer).getMotionGestureRecognizer(); receiver }).getMotionGesturesHandler();
        { let java_arguments = (GameMotionGestureListener::new({ let java_argument = MotionGestureReceiveInterfaceFactory::getInstance(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(motionGesturesHandler), java_arguments.0) };
        { let java_arguments = (GDGameMotionGestureListener::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::addListenerInterface(jcall!(motionGesturesHandler), java_arguments.0) };
        DefaultGameInitializationListener::new();
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn init(&mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut logUtil: Option<Rc<RefCell<LogUtil>>> = LogUtil::getInstance();
            jcall!(logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
            jcall!(ResourceUtil::getInstance()).setClassLoader({ let java_argument = crate::java::lang::ClassLoader::ClassLoader::getSystemClassLoader(); java_argument });
            let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
            let mut gameFeatureFactory: Option<Rc<RefCell<GameFeatureFactory>>> = GameFeatureFactory::getInstance();
            let mut inputFeatureFactory: Option<Rc<RefCell<InputFeatureFactory>>> = InputFeatureFactory::getInstance();
            let mut graphicsFeatureFactory: Option<Rc<RefCell<GraphicsFeatureFactory>>> = GraphicsFeatureFactory::getInstance();
            let mut sensorFeatureFactory: Option<Rc<RefCell<SensorFeatureFactory>>> = SensorFeatureFactory::getInstance();
            jcall!(features).removeDefault(({ let java_field = jcall!(sensorFeatureFactory).ORIENTATION_SENSORS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(sensorFeatureFactory).NO_ORIENTATION.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(graphicsFeatureFactory).IMAGE_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(graphicsFeatureFactory).SPRITE_FULL_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(gameFeatureFactory).HEALTH_BARS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(gameFeatureFactory).DAMAGE_FLOATERS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(gameFeatureFactory).DROPPED_ITEMS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(gameFeatureFactory).SOUND.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(inputFeatureFactory).MULTI_KEY_PRESS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            jcall!(features).addDefault(({ let java_field = jcall!(inputFeatureFactory).REMOVE_DUPLICATE_KEY_PRESSES.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>));
            let mut gameConfigurationCentral: Option<Rc<RefCell<GameConfigurationCentral>>> = GameConfigurationCentral::getInstance();
            let mut smallIntegerSingletonFactory: Option<Rc<RefCell<SmallIntegerSingletonFactory>>> = SmallIntegerSingletonFactory::getInstance();
            { let java_receiver = ({ let java_field = jcall!(gameConfigurationCentral).VIBRATION.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(smallIntegerSingletonFactory).getAt(0); java_argument },); jcall!(java_receiver).setDefaultValue(java_arguments.0); };
            jcall!(({ let java_field = jcall!(gameConfigurationCentral).VIBRATION.clone(); java_field })).setDefault();
            { let java_receiver = ({ let java_field = jcall!(gameConfigurationCentral).SPEED_CHALLENGE_LEVEL.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(smallIntegerSingletonFactory).getAt(4); java_argument },); jcall!(java_receiver).setDefaultValue(java_arguments.0); };
            jcall!(({ let java_field = jcall!(gameConfigurationCentral).SPEED_CHALLENGE_LEVEL.clone(); java_field })).setDefault();
            { let java_receiver = ({ let java_field = jcall!(gameConfigurationCentral).SPEED.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(smallIntegerSingletonFactory).getAt(9); java_argument },); jcall!(java_receiver).setDefaultValue(java_arguments.0); };
            jcall!(({ let java_field = jcall!(gameConfigurationCentral).SPEED.clone(); java_field })).setDefault();
            { let java_receiver = ({ let java_field = jcall!(gameConfigurationCentral).PLAYER_INPUT_WAIT.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(smallIntegerSingletonFactory).getAt(0); java_argument },); jcall!(java_receiver).setDefaultValue(java_arguments.0); };
            jcall!(({ let java_field = jcall!(gameConfigurationCentral).PLAYER_INPUT_WAIT.clone(); java_field })).setDefault();
            { let java_receiver = ({ let java_field = jcall!(gameConfigurationCentral).SCALE.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(smallIntegerSingletonFactory).getAt(3); java_argument },); jcall!(java_receiver).setDefaultValue(java_arguments.0); };
            jcall!(({ let java_field = jcall!(gameConfigurationCentral).SCALE.clone(); java_field })).setDefault();
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn stopAll(&mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(Sounds::new({ let java_argument = EarlySoundsFactory::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::audio::SoundsFactoryInterface::SoundsFactoryInterface>>); java_argument })).stopAll();
            jcall!(Sounds::new({ let java_argument = GDGameSoundsFactory::getInstance(); java_argument })).stopAll();
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("stopAll"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn mouseClicked(&mut self, mut x: i32, mut y: i32, mut button: i32) {
    }
    

    pub fn mousePressed(&mut self, mut x: i32, mut y: i32, mut button: i32) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.motionRecognizer).processStartMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mousePressed"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn mouseReleased(&mut self, mut x: i32, mut y: i32, mut button: i32) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.dragged = false;
            jcall!(self.motionRecognizer).processEndMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mouseReleased"), crate::java_into_object(e.clone()));
            }
        }
    }
    
    
    

    pub fn mouseMoved(&mut self, mut x: i32, mut y: i32, mut button: i32) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            if self.dragged {
                jcall!(self.motionRecognizer).processDraggedMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
            } else {
                jcall!(self.motionRecognizer).processMovedMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
            }
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mouseMoved"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn mouseDragged(&mut self, mut x: i32, mut y: i32, mut button: i32) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.dragged = true;
            jcall!(self.motionRecognizer).processDraggedMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mouseDragged"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn mouseWheelMoved(&mut self, mut x: i32, mut y: i32, mut button: i32) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.motionRecognizer).processScrolledMotionEvent(x.clone(), y.clone(), self.DEVICE_ID.clone(), button.clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mouseWheelMoved"), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn MidletJOGLInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn MidletJOGLInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameDesktopMIDlet GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDGameMIDlet::default_struct(),
            DEVICE_ID: 0,
            motionRecognizer: None,
            dragged: false,
        }
    }
}
impl std::ops::Deref for GDGameDesktopMIDlet {
    type Target = GDGameMIDlet;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameDesktopMIDlet {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn for GDGameDesktopMIDlet {
    fn as_GDGameMIDlet(&self) -> &crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet { &self.base }
    fn as_GDGameMIDlet_mut(&mut self) -> &mut crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet { &mut self.base }
}
impl crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn for GDGameDesktopMIDlet {
    fn as_AllBinaryMidlet(&self) -> &crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidlet { &self.base.base.base.base.base.base }
    fn as_AllBinaryMidlet_mut(&mut self) -> &mut crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidlet { &mut self.base.base.base.base.base.base }
    fn setDisplay(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>>) { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::setDisplay(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self), p1) }
    fn destroyAppInRunnable(&mut self, p1: bool, p2: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::destroyAppInRunnable(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1, p2) }
    fn getCurrentStateHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::getCurrentStateHashtable(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
}
impl crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn for GDGameDesktopMIDlet {
    fn as_ProgressMidlet(&self) -> &crate::org::allbinary::midlet::ProgressMidlet::ProgressMidlet { &self.base.base.base.base.base }
    fn as_ProgressMidlet_mut(&mut self) -> &mut crate::org::allbinary::midlet::ProgressMidlet::ProgressMidlet { &mut self.base.base.base.base.base }
    fn preInit(&mut self) { crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet::preInit(crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn::as_SpecialDemoGameMidlet_mut(self)) }
}
impl crate::javax::microedition::midlet::MIDlet::MIDletDyn for GDGameDesktopMIDlet {
    fn as_MIDlet(&self) -> &crate::javax::microedition::midlet::MIDlet::MIDlet { &self.base.base.base.base.base.base.base }
    fn as_MIDlet_mut(&mut self) -> &mut crate::javax::microedition::midlet::MIDlet::MIDlet { &mut self.base.base.base.base.base.base.base }
    fn startApp(&mut self) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::startApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn pauseApp(&mut self) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::pauseApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn destroyApp(&mut self, p1: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::destroyApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1) }
    fn mouseClicked(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mouseClicked(self, x, y, button) }
    fn mousePressed(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mousePressed(self, x, y, button) }
    fn mouseReleased(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mouseReleased(self, x, y, button) }
    fn mouseDragged(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mouseDragged(self, x, y, button) }
    fn mouseMoved(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mouseMoved(self, x, y, button) }
    fn mouseWheelMoved(&mut self, mut x: i32, mut y: i32, mut button: i32) { Self::mouseWheelMoved(self, x, y, button) }
    fn isResized(&mut self) -> bool { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::isResized(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn setResized(&mut self, p1: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::setResized(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1) }
}
impl crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn for GDGameDesktopMIDlet {
    fn as_SpecialDemoGameMidlet(&self) -> &crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet { &self.base.base }
    fn as_SpecialDemoGameMidlet_mut(&mut self) -> &mut crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet { &mut self.base.base }
}
impl crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn for GDGameDesktopMIDlet {
    fn as_DemoGameMidlet(&self) -> &crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet { &self.base.base.base }
    fn as_DemoGameMidlet_mut(&mut self) -> &mut crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet { &mut self.base.base.base }
    fn getHighestLevel(&mut self) -> i32 { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::getHighestLevel(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn createDemoGameCanvasRunnableInterfaceOnReferenceFn(&self) -> fn(address: usize) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>> { |address| crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createDemoGameCanvasRunnableInterfaceOnReference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>(address)) }
    fn createDemoGameCanvasRunnableInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>> { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createDemoGameCanvasRunnableInterface(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn createGameCanvasRunnableOnReferenceFn(&self) -> fn(address: usize, p1: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>> { |address, p1| crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createGameCanvasRunnableOnReference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn>(address), p1) }
    fn createGameCanvasRunnable(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>> { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createGameCanvasRunnable(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self), p1) }
}
impl crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn for GDGameDesktopMIDlet {
    fn as_GameMidlet(&self) -> &crate::org::allbinary::game::midlet::GameMidlet::GameMidlet { &self.base.base.base.base }
    fn as_GameMidlet_mut(&mut self) -> &mut crate::org::allbinary::game::midlet::GameMidlet::GameMidlet { &mut self.base.base.base.base }
    fn init(&mut self) { Self::init(self) }
    fn setDemo(&mut self) { crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet::setDemo(crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn::as_DemoGameMidlet_mut(self)) }
    fn createGame(&mut self) { crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet::createGame(crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn::as_DemoGameMidlet_mut(self)) }
    fn mediaShutdown(&mut self) { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::mediaShutdown(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn stopAll(&mut self) { Self::stopAll(self) }
    fn getHelpPaintable(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::paint::help::HelpPaintable::HelpPaintableDyn>>> { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::getHelpPaintable(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn createHighScoresCanvas(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::game::score::displayable::HighScoresCanvas::HighScoresCanvas>>> { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createHighScoresCanvas(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn startGameCanvasRunnableInterface(&mut self) { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::startGameCanvasRunnableInterface(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
    fn createGameLayerManager(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>> { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createGameLayerManager(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self)) }
}
impl crate::javax::microedition::lcdui::CommandListener::CommandListener for GDGameDesktopMIDlet {
    fn commandAction(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>, p2: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>>) { crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::commandAction(crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::as_GDGameMIDlet_mut(self), p1, p2) }
}


