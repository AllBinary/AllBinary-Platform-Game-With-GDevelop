// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::java::lang::reflect::Array::Array;
use crate::java::lang::reflect::Field::Field;
// use crate::java::lang::reflect::Modifier::Modifier;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::java::util::HashMap::HashMap;
use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::java::util::Map::Map;
use crate::java::util::ArrayList::ArrayList;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField;
use crate::org::allbinary::game::layer::GDRectanglePath::GDRectanglePath;
use crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::game::layer::GDRenderView::GDRenderView;
use crate::org::allbinary::game::layer::GDChatBubble::GDChatBubble;
use crate::org::allbinary::game::layer::GDRichText::GDRichText;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDScreenshot::GDScreenshot;
use crate::org::allbinary::game::layout::GDPointer::GDPointer;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::input::motion::button::TouchScreenFactory::TouchScreenFactory;
use crate::org::allbinary::input::motion::button::TouchScreenTypesFactory::TouchScreenTypesFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDInstructionOperands::GDInstructionOperands;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGlobals::GDGlobals;
use super::GDExtensionObjectList::GDExtensionObjectList;
use crate::org::allbinary::game::canvas::GDInstructionState::Orbit;
use super::GDRecolorizer::GDRecolorizer;
use crate::org::allbinary::game::canvas::GDRecolorizer::Rule;
use crate::org::allbinary::game::canvas::GDSceneSave::Definition;
use crate::org::allbinary::game::canvas::GDPhysicsWorld::Entry;
use crate::org::allbinary::game::canvas::GDGlobals::Channel;
use super::GDFlashTransition::GDFlashTransition;
use super::GDDialogueBox::GDDialogueBox;
use super::GDWeaponHud::GDWeaponHud;
use super::GDUpgradePicker::GDUpgradePicker;
use super::GDShopDialog::GDShopDialog;
use crate::org::allbinary::game::canvas::GDQuestUI::Item;
use super::GDSettingsDialog::GDSettingsDialog;
use super::GDGameOverDialog::GDGameOverDialog;
use super::GDTitleMenu::GDTitleMenu;
use crate::org::allbinary::game::canvas::GDInstructionState::Swipe;
use super::GDInstanceSelection::GDInstanceSelection;
use super::GDExtensionExpression::GDExtensionExpression;
use super::GDFieldPath::GDFieldPath;
use super::GDFlash::GDFlash;
use super::GDGamepadTester::GDGamepadTester;
use super::GDObjectSpawner::GDObjectSpawner;
use super::GDPhysicsWorld::GDPhysicsWorld;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
pub struct GDInstruction {
    pub base: GDInstructionOperands,
    pub r#type: String,
    pub parameters: Vec<String>,
    pub inverted: bool,
    pub channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>,
    pub creationBindings: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub orbitDefaults: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>>,
    pub namedObjects: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub dungeonImages: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub sliceImages: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub recolorImages: Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>>,
    pub recolorNames: Vec<Vec<String>>,
    pub targetCollision: i32,
    pub maskAnchorX: f64,
    pub maskAnchorY: f64,
    pub collisionContext: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>,
    pub createSource: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>,
    pub collisionActionOffset: i32,
    pub choiceBounds: Vec<i32>,
    pub choiceName: String,
    pub selectionBoxes: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>>,
    pub boxColor: i32,
    pub drawingStyle: bool,
    pub roomView: bool,
    pub initialMotionSetting: f64,
    pub floodTiles: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>>,
    pub bubble: Option<Rc<RefCell<GDChatBubble>>>,
    pub bubbleText: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>>,
    pub bubbleInitial: Vec<String>,
    pub resultNode: i32,
    pub saveBindings: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDSceneSave::Definition>>>,
    pub sceneConditionArguments: i32,
    pub noticeDistance: f64,
    pub noticeSeconds: f64,
    pub directoryResult: String,
    pub testerControls: Vec<Vec<String>>,
    pub testerWidth: i32,
    pub testerHeight: i32,
    pub testerSceneWidth: i32,
    pub testerSceneHeight: i32,
    pub absorptionSource: i32,
    pub absorptionTarget: i32,
    pub numberFilters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub stringFilters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub captionFilters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub behaviorExpressions: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub behaviorAction: bool,
    pub behaviorDefaults: Vec<String>,
    pub accumulatedForce: bool,
    pub healthDefaults: Vec<Vec<String>>,
    pub swipeSeconds: f64,
    pub swipeDistance: f64,
    pub pointerFilter: bool,
    pub buttonFilter: String,
    pub buttonInverted: bool,
    pub originX: f64,
    pub originY: f64,
    pub objectSlot: i32,
    pub createdOrbitTarget: bool,
    pub fieldCellWidth: i32,
    pub fieldCellHeight: i32,
    pub newestStackMember: bool,
    pub platformCollisionSelection: bool,
    pub collisionSlot: i32,
    pub iteratedCollisionTarget: bool,
    pub pairSelection: bool,
    pub movingPair: bool,
    pub pairFrame: i64,
    pub previousPairX: i32,
    pub previousPairY: i32,
    pub unlinkOnDelete: bool,
    pub cameraPointer: i32,
    pub previousPointerX: i32,
    pub previousPointerY: i32,
    pub distanceTargets: bool,
    pub spawnTarget: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>>,
    pub rayMasks: Vec<Option<Rc<RefCell<RayMask>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstruction
impl crate::java::lang::JavaCycles::JavaTrace for GDInstruction {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.channels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.creationBindings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.orbitDefaults, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.namedObjects, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dungeonImages, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sliceImages, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.recolorImages, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.collisionContext, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.createSource, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.selectionBoxes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.floodTiles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bubble, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bubbleText, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.saveBindings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.numberFilters, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stringFilters, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.captionFilters, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.behaviorExpressions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.spawnTarget, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rayMasks, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.channels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.creationBindings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.orbitDefaults);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.namedObjects);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dungeonImages);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sliceImages);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.recolorImages);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.collisionContext);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.createSource);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.selectionBoxes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.floodTiles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bubble);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bubbleText);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.saveBindings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.numberFilters);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stringFilters);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.captionFilters);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.behaviorExpressions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.spawnTarget);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rayMasks);
    }
}

pub static GDInstruction_NO_PICK: crate::JavaStatic<Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDInstruction_NO_ORBIT: crate::JavaStatic<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>>> = crate::JavaStatic::new(|| Orbit::new());
pub static GDInstruction_NO_RECOLOR_IMAGES: crate::JavaStatic<Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>>> = crate::JavaStatic::new(|| vec![vec![None; (0) as usize]; (0) as usize]);
pub static GDInstruction_NO_RECOLOR_NAMES: crate::JavaStatic<Vec<Vec<String>>> = crate::JavaStatic::new(|| vec![vec![String::new(); (0) as usize]; (0) as usize]);
pub static GDInstruction_NO_SAVE_BINDINGS: crate::JavaStatic<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDSceneSave::Definition>>>> = crate::JavaStatic::new(|| Definition::new());
pub static GDInstruction_NO_TESTER_CONTROLS: crate::JavaStatic<Vec<Vec<String>>> = crate::JavaStatic::new(|| vec![vec![String::new(); (0) as usize]; (0) as usize]);
pub static GDInstruction_NO_DEFAULTS: crate::JavaStatic<Vec<String>> = crate::JavaStatic::new(|| vec![String::new(); (0) as usize]);
pub static GDInstruction_NO_HEALTH_DEFAULTS: crate::JavaStatic<Vec<Vec<String>>> = crate::JavaStatic::new(|| vec![vec![String::new(); (0) as usize]; (0) as usize]);
pub static GDInstruction_NO_CONTACT: crate::JavaStatic<Vec<f64>> = crate::JavaStatic::new(|| vec![0.0; (0) as usize]);
pub static GDInstruction_BOMB_CELL: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 48);
pub static GDInstruction_BOMB_CLEARANCE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 59);
pub static GDInstruction_BOMB_DEPTH: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 10);
pub static GDInstruction_NO_MASKS: crate::JavaStatic<Vec<Option<Rc<RefCell<RayMask>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);

impl GDInstruction {
    

    pub fn new_struct(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>, mut r#type: String, mut inverted: bool, mut parameters: Vec<String>) -> Self {
        let mut this = Self {
            base: GDInstructionOperands::new_struct(scene.clone(), game.clone()),
            r#type: String::new(),
            parameters: Vec::new(),
            inverted: false,
            channels: Vec::new(),
            creationBindings: None,
            orbitDefaults: None,
            namedObjects: None,
            dungeonImages: None,
            sliceImages: None,
            recolorImages: Vec::new(),
            recolorNames: Vec::new(),
            targetCollision: 0,
            maskAnchorX: 0.0,
            maskAnchorY: 0.0,
            collisionContext: Vec::new(),
            createSource: Vec::new(),
            collisionActionOffset: 0,
            choiceBounds: Vec::new(),
            choiceName: String::new(),
            selectionBoxes: Vec::new(),
            boxColor: 0,
            drawingStyle: false,
            roomView: false,
            initialMotionSetting: 0.0,
            floodTiles: Vec::new(),
            bubble: None,
            bubbleText: Vec::new(),
            bubbleInitial: Vec::new(),
            resultNode: 0,
            saveBindings: None,
            sceneConditionArguments: 0,
            noticeDistance: 0.0,
            noticeSeconds: 0.0,
            directoryResult: String::new(),
            testerControls: Vec::new(),
            testerWidth: 0,
            testerHeight: 0,
            testerSceneWidth: 0,
            testerSceneHeight: 0,
            absorptionSource: 0,
            absorptionTarget: 0,
            numberFilters: None,
            stringFilters: None,
            captionFilters: None,
            behaviorExpressions: None,
            behaviorAction: false,
            behaviorDefaults: Vec::new(),
            accumulatedForce: false,
            healthDefaults: Vec::new(),
            swipeSeconds: 0.0,
            swipeDistance: 0.0,
            pointerFilter: false,
            buttonFilter: String::new(),
            buttonInverted: false,
            originX: 0.0,
            originY: 0.0,
            objectSlot: 0,
            createdOrbitTarget: false,
            fieldCellWidth: 0,
            fieldCellHeight: 0,
            newestStackMember: false,
            platformCollisionSelection: false,
            collisionSlot: 0,
            iteratedCollisionTarget: false,
            pairSelection: false,
            movingPair: false,
            pairFrame: 0_i64,
            previousPairX: 0,
            previousPairY: 0,
            unlinkOnDelete: false,
            cameraPointer: 0,
            previousPointerX: 0,
            previousPointerY: 0,
            distanceTargets: false,
            spawnTarget: Vec::new(),
            rayMasks: Vec::new(),
        };
        this.creationBindings = ArrayList::new();
        this.orbitDefaults = GDInstruction_NO_ORBIT.with(Clone::clone).clone();
        this.namedObjects = HashMap::new();
        this.dungeonImages = HashMap::new();
        this.sliceImages = HashMap::new();
        this.recolorImages = GDInstruction_NO_RECOLOR_IMAGES.with(Clone::clone).clone();
        this.recolorNames = GDInstruction_NO_RECOLOR_NAMES.with(Clone::clone).clone();
        this.targetCollision = -1;
        this.collisionContext = GDInstruction_NO_PICK.with(Clone::clone).clone();
        this.createSource = GDInstruction_NO_PICK.with(Clone::clone).clone();
        this.collisionActionOffset = -1;
        this.choiceBounds = vec![0; (0) as usize];
        this.choiceName = String::from("");
        this.selectionBoxes = vec![None; (0) as usize];
        this.floodTiles = vec![None; (0) as usize];
        this.bubble = crate::org::allbinary::game::layer::GDChatBubble::GDChatBubble_NONE.with(Clone::clone).clone();
        this.bubbleText = vec![None; (0) as usize];
        this.bubbleInitial = vec![String::new(); (0) as usize];
        this.resultNode = -1;
        this.saveBindings = GDInstruction_NO_SAVE_BINDINGS.with(Clone::clone).clone();
        this.sceneConditionArguments = -1;
        this.directoryResult = String::from("");
        this.testerControls = GDInstruction_NO_TESTER_CONTROLS.with(Clone::clone).clone();
        this.absorptionSource = -1;
        this.absorptionTarget = -1;
        this.numberFilters = ArrayList::new();
        this.stringFilters = ArrayList::new();
        this.captionFilters = ArrayList::new();
        this.behaviorExpressions = HashMap::new();
        this.behaviorDefaults = GDInstruction_NO_DEFAULTS.with(Clone::clone).clone();
        this.healthDefaults = GDInstruction_NO_HEALTH_DEFAULTS.with(Clone::clone).clone();
        this.buttonFilter = String::from("");
        this.objectSlot = -1;
        this.collisionSlot = -1;
        this.pairFrame = ((-1) as i64);
        this.cameraPointer = -1;
        this.spawnTarget = vec![None; (1) as usize];
        this.rayMasks = GDInstruction_NO_MASKS.with(Clone::clone).clone();
        // super(...) is in the struct literal above
        this.r#type = r#type.clone();
        if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = (String::from("DialogueTree::KeyPressed") == r#type.clone()) || (String::from("DialogueTree::KeyReleased") == r#type.clone()); java_value }) || (String::from("KeyFromTextPressed") == r#type.clone()); java_value }) || (String::from("KeyFromTextReleased") == r#type.clone()); java_value }) || (String::from("AnyKeyPressed") == r#type.clone()); java_value }) || (String::from("AnyKeyReleased") == r#type.clone()) {
            GDGameInputProcessor::GDGameInputProcessor::registerLetterInput(scene.clone());
        }
        this.inverted = inverted.clone();
        this.channels = channels.clone();
        this.parameters = parameters.clone();
        this
    }

    pub fn new(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>, mut r#type: String, mut inverted: bool, mut parameters: Vec<String>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(scene, game, channels, r#type, inverted, parameters)))))
    }
    

    pub fn withDungeonObject(&mut self, mut name: String, mut image: String, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>) -> Option<Rc<RefCell<GDInstruction>>> {
        jcall!(self.dungeonImages).put(crate::java_into_object(name.clone()), crate::java_into_object(image.clone()));
        return { self.withNamedObject(name.clone(), binding.clone()); None /* Java this: a &mut self method has no Rc of itself */ };
    }
    

    pub fn withRecolorFrames(&mut self, mut names: Vec<Vec<String>>) -> &mut Self {
        self.recolorNames = names.clone();
        return self;
    }
    

    // throws Exception
    pub fn recolor(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if (self.recolorImages.len() as i32) == 0 {
            if (self.recolorNames.len() as i32) == 0 {
                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("Missing Recolorizer frames "), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field })))));
            }
            let mut images: Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>> = vec![Vec::new(); ((self.recolorNames.len() as i32)) as usize];
            for i in (0..(self.recolorNames.len() as i32)) {
                let mut names: Vec<String> = self.recolorNames[(i) as usize].clone();
                if (names.len() as i32) == 0 {
                    panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("Empty Recolorizer animation "), i))));
                }
                images[(i) as usize] = vec![None; ((names.len() as i32)) as usize];
                for j in (0..(names.len() as i32)) {
                    images[(i) as usize][(j) as usize] = { let java_value = (jcall!(self.state).worldImage(names[(j) as usize].clone())[(0) as usize]).clone(); java_value }.clone();
                }
            }
            self.recolorImages = images.clone();
        }
        let mut from: i32 = GDInstruction::tintColor(self.s(2));
        let mut to: i32 = (if self.p(3).contains(&String::from("RandomColor::")) { jcall!(self.util).Random(0xffffff) } else { GDInstruction::tintColor(self.s(3)) });
        jcall!(layer).as_GDGameLayer_mut().recolorizer = { let assigned = GDRecolorizer::new3(({ let java_field = jcall!(layer).as_GDGameLayer_mut().recolorizer.clone(); java_field }).clone(), self.recolorImages.clone(), { let java_argument = Rule::new(from.clone(), to.clone(), { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }); java_argument }); assigned };
    }
    

    pub fn withSliceSource(&mut self, mut name: String, mut resource: String) -> &mut Self {
        jcall!(self.sliceImages).put(crate::java_into_object(name.clone()), crate::java_into_object(resource.clone()));
        return self;
    }
    

    // throws Exception
    pub fn sliceObjects(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut factory: Option<Rc<RefCell<GDExtensionObjectList>>> = { let java_object = ({ let java_receiver = self.namedObjects.clone(); let java_arguments = (crate::java_into_object(self.p(2)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<GDExtensionObjectList>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(factory)) {
            return false;
        }
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if jcall!(self.selection).isEmpty() {
            return false;
        }
        let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) };
        if crate::java::lang::JavaSelf::java_is_null(&(source)) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(source)) } {
            return false;
        }
        let mut path: String = crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.sliceImages).get(crate::java_into_object(({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone())));
        if crate::java::lang::JavaSelf::java_is_null(&(path)) || path.is_empty() {
            return false;
        }
        let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::load(path.clone());
        let mut width: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone();
        let mut height: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone();
        let mut columns: i32 = ((1) as i32).max((((self.n(3)) as i32)) as i32);
        let mut rows: i32 = ((1) as i32).max(((({ let java_arguments = ((if self.p(6).is_empty() { 4 } else { 6 }),); self.n(java_arguments.0) }) as i32)) as i32);
        let mut dx: i32 = ((1) as i32).max((((((width) as f32) / ((columns) as f32)) as f32).round() as i32) as i32);
        let mut dy: i32 = ((1) as i32).max((((((height) as f32) / ((rows) as f32)) as f32).round() as i32) as i32);
        let mut pixels: Vec<i32> = vec![0; (({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_value }) * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }) as usize];
        { let java_receiver = image.clone(); let java_arguments = (pixels.clone(), 0, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_argument }, 0, 0, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        let mut surface: Vec<Option<Rc<RefCell<GDWorldImage>>>> = vec![GDWorldImage::new1_Image({ let java_argument = Image::createRGBImage(vec![0xffffffff_u32 as i32], 1, 1, true); java_argument })];
        let mut created: bool = false;
        for y in (0..height).step_by((dy) as usize) {
            let mut h: i32 = ((height - y) as i32).min((dy) as i32);
            let mut scan: i32 = ({ let java_value = (y + h / 2) * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) } / height; java_value }) * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) };
            for x in (0..width).step_by((dx) as usize) {
                let mut w: i32 = ((width - x) as i32).min((dx) as i32);
                let mut pixel: i32 = pixels[(scan + (x + w / 2) * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) } / width) as usize].clone();
                if (((((pixel) as u32) >> (24)) as i32)) == 0 {
                    continue;
                }
                let mut part: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_receiver = factory.clone(); let java_arguments = (self.state.clone(), { let java_argument = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() + x; java_argument }, jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() + y, ({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
                jcall!(({ let java_field = jcall!(part).as_GDGameLayer_mut().gdObject.clone(); java_field })).updateSize(w.clone(), h.clone());
                jcall!(part).updateSize();
                jcall!(part).as_GDGameLayer_mut().worldImage = surface.clone();
                jcall!(({ let java_field = jcall!(part).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = jcall!(self.util).createTint(pixel.clone());
                { let java_receiver = part.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(part).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(source.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(part).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(part.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                self.pick(picked.clone(), part.clone());
                created = true;
            }
        }
        return created.clone();
    }
    

    pub fn withNamedObject(&mut self, mut name: String, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>) -> &mut Self {
        jcall!(self.namedObjects).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(binding.clone()));
        return self;
    }
    

    pub fn withMaskAnchor(&mut self, mut x: f64, mut y: f64) -> &mut Self {
        self.maskAnchorX = x.clone();
        self.maskAnchorY = y.clone();
        return self;
    }
    

    pub fn withCreateSource(&mut self, mut context: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> &mut Self {
        self.createSource = context.clone();
        return self;
    }
    

    pub fn withCollisionActionContext(&mut self, mut context: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut secondOffset: i32) -> &mut Self {
        self.collisionContext = context.clone();
        self.collisionActionOffset = secondOffset.clone();
        return self;
    }
    

    pub fn withCollisionTargets(&mut self, mut node: i32, mut context: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> &mut Self {
        self.targetCollision = node.clone();
        self.collisionContext = context.clone();
        return self;
    }
    

    pub fn withChoices(&mut self, mut name: String, mut bounds: Vec<i32>) -> &mut Self {
        self.choiceName = name.clone();
        self.choiceBounds = bounds.clone();
        return self;
    }
    

    pub fn withDrawingStyle(&mut self) -> &mut Self {
        self.drawingStyle = true;
        return self;
    }
    

    pub fn withSelectionBox(&mut self, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>, mut color: i32) -> &mut Self {
        self.selectionBoxes = vec![binding.clone()];
        self.boxColor = color.clone();
        return self;
    }
    

    // throws Exception
    pub fn gridCell(&mut self) -> bool {
        let mut snap: bool = (self.r#type == String::from("TileMapTools::SnapOnTile"));
        let mut remove: bool = (self.r#type == String::from("TileMapTools::RemoveTileAtObject"));
        let mut cursorIndex: i32 = (if snap || remove { 1 } else { 3 });
        { let java_arguments = (self.p(cursorIndex.clone()), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut maps: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(cursorIndex + 1), maps.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if jcall!(maps).isEmpty() || jcall!(self.selection).isEmpty() {
            return false;
        }
        let mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(maps).get(0)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
        let mut cursor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) };
        let mut cell: i32 = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field })).at(map.clone(), cursor.clone());
        if snap {
            jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field })).snap(map.clone(), cursor.clone(), cell.clone());
        } else if remove {
            jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field })).set(map.clone(), cell.clone(), -1);
        } else if (self.r#type == String::from("TileMapTools::TileIdAtObject")) {
            return self.inverted != (cell >= 0 && { let java_arguments = (((jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field })).id(cell.clone())) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) });
        } else {
            { let java_receiver = ({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field }).clone(); let java_arguments = (map.clone(), cell.clone(), (({ let java_arguments = (((jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().grid.clone(); java_field })).id(cell.clone())) as f64), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
        return true;
    }
    

    pub fn withMotionSetting(&mut self, mut initial: f64) -> &mut Self {
        self.initialMotionSetting = initial.clone();
        return self;
    }
    

    pub fn withRoomView(&mut self) -> &mut Self {
        self.roomView = true;
        return self;
    }
    

    pub fn withFloodTiles(&mut self, mut tiles: Option<Rc<RefCell<GDExtensionObjectList>>>) -> &mut Self {
        self.floodTiles = vec![tiles.clone()];
        return self;
    }
    

    pub fn withBubbleText(&mut self, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>, mut initial: String) -> &mut Self {
        let mut count: i32 = (self.bubbleText.len() as i32).clone();
        let mut labels: Vec<Option<Rc<RefCell<GDExtensionObjectList>>>> = vec![None; (count + 1) as usize];
        let mut initialValues: Vec<String> = vec![String::new(); (count + 1) as usize];
        
                { let java_copy_source = self.bubbleText[(0) as usize..(0 + count) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); labels[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        
                { let java_copy_source = self.bubbleInitial[(0) as usize..(0 + count) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); initialValues[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        labels[(count) as usize] = binding.clone();
        initialValues[(count) as usize] = initial.clone();
        self.bubbleText = labels.clone();
        self.bubbleInitial = initialValues.clone();
        return self;
    }
    

    pub fn withBubbleColor(&mut self, mut background: String, mut tag: String) -> &mut Self {
        self.bubble = GDChatBubble::new(background.clone(), tag.clone());
        return self;
    }
    

    // throws Exception
    pub fn bubbleString(&mut self, mut index: i32) -> String {
        if index >= (self.bubbleText.len() as i32) {
            return String::from("");
        }
        let mut label: Option<Rc<RefCell<GDExtensionObjectList>>> = self.bubbleText[(index) as usize].clone();
        if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(label).instances.clone(); java_field }))) }) == 0 {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_receiver = label.clone(); let java_arguments = (self.state.clone(), 0, 0, self.s(5),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
            jcall!(layer).as_GDGameLayer_mut().setText_String(self.bubbleInitial[(index) as usize].clone());
        }
        let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(label).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        if index == 0 {
            jcall!(layer).as_GDGameLayer_mut().chatBubble = self.bubble.clone();
        } else {
            jcall!(self.bubble).nameLayer(layer.clone());
            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (-({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) - 32,); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
            jcall!(layer).updatePosition();
        }
        return jcall!(layer).Text();
    }
    

    pub fn withSatellite(&mut self, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>) -> &mut Self {
        jcall!(self.creationBindings).add(crate::java::lang::JavaSelf::java_box_reference(binding.clone()));
        return self;
    }
    

    pub fn withOrbit(&mut self, mut quantity: f64, mut speed: f64, mut radiusX: f64, mut radiusY: f64, mut spin: f64, mut offset: f64, mut depth: f64, mut fillGap: bool) -> &mut Self {
        let mut defaults: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>> = Orbit::new();
        jcall!(defaults).quantity = quantity.clone();
        jcall!(defaults).speed = speed.clone();
        jcall!(defaults).radiusX = radiusX.clone();
        jcall!(defaults).radiusY = radiusY.clone();
        jcall!(defaults).spin = spin.clone();
        jcall!(defaults).angle = offset.clone();
        jcall!(defaults).depth = ((depth) as i32);
        jcall!(defaults).fillGap = fillGap.clone();
        self.orbitDefaults = defaults.clone();
        return self;
    }
    

    // throws Exception
    pub fn orbit(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !jcall!(({ let java_field = jcall!(self.state).orbits.clone(); java_field })).containsKey(layer.clone()) {
            jcall!(({ let java_field = jcall!(self.state).orbits.clone(); java_field })).put(layer.clone(), HashMap::new());
        }
        let mut behaviors: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = jcall!(({ let java_field = jcall!(self.state).orbits.clone(); java_field })).get(layer.clone());
        let mut name: String = self.p(1);
        if !jcall!(behaviors).containsKey(crate::java_into_object(name.clone())) {
            let mut defaults: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>> = self.orbitDefaults.clone();
            let mut initial: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>> = Orbit::new();
            jcall!(initial).quantity = ({ let java_field = jcall!(defaults).quantity.clone(); java_field }).clone();
            jcall!(initial).speed = ({ let java_field = jcall!(defaults).speed.clone(); java_field }).clone();
            jcall!(initial).radiusX = ({ let java_field = jcall!(defaults).radiusX.clone(); java_field }).clone();
            jcall!(initial).radiusY = ({ let java_field = jcall!(defaults).radiusY.clone(); java_field }).clone();
            jcall!(initial).spin = ({ let java_field = jcall!(defaults).spin.clone(); java_field }).clone();
            jcall!(initial).angle = ({ let java_field = jcall!(defaults).angle.clone(); java_field }).clone();
            jcall!(initial).depth = ({ let java_field = jcall!(defaults).depth.clone(); java_field }).clone();
            jcall!(initial).fillGap = ({ let java_field = jcall!(defaults).fillGap.clone(); java_field }).clone();
            jcall!(behaviors).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(initial.clone()));
        }
        let mut orbit: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>> = { let java_object = (jcall!(behaviors).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Orbit>>>>().cloned().expect("ClassCastException")) };
        match self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string() {
            switch_value if switch_value == String::from("SetRadiusX") => {
                jcall!(orbit).radiusX = { let assigned = { let java_arguments = (({ let java_field = jcall!(orbit).radiusX.clone(); java_field }).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("SetRadiusY") => {
                jcall!(orbit).radiusY = { let assigned = { let java_arguments = (({ let java_field = jcall!(orbit).radiusY.clone(); java_field }).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("SetQuantity") => {
                jcall!(orbit).quantity = { let assigned = { let java_arguments = (({ let java_field = jcall!(orbit).quantity.clone(); java_field }).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("SetOrbitAngularSpeed") => {
                jcall!(orbit).speed = { let assigned = { let java_arguments = (({ let java_field = jcall!(orbit).speed.clone(); java_field }).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("SetSpiningSpeed") => {
                jcall!(orbit).spin = { let assigned = { let java_arguments = (({ let java_field = jcall!(orbit).spin.clone(); java_field }).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("AnimateOrbitingObjects") => {
                if !jcall!(self.creationBindings).isEmpty() {
                    { let java_receiver = orbit.clone(); let java_arguments = (self.state.clone(), layer.clone(), { let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDExtensionObjectList>>>>(jcall!(self.creationBindings).get(0)); java_argument }, jcall!(self.util).TimeDelta(),); jcall!(java_receiver).animate(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                }
                
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (self.r#type.clone())));
            }
        }
    }
    

    pub fn withJoystick(&mut self, mut binding: Option<Rc<RefCell<GDExtensionObjectList>>>) -> &mut Self {
        jcall!(self.creationBindings).add(crate::java::lang::JavaSelf::java_box_reference(binding.clone()));
        return self;
    }
    

    pub fn withPoint(&mut self, mut x: i32, mut y: i32) -> &mut Self {
        self.pointOffsetX = x.clone();
        self.pointOffsetY = y.clone();
        return self;
    }
    

    pub fn withInstanceFilters(&mut self, mut outputNode: i32, mut inputs: Vec<i32>) -> &mut Self {
        if outputNode >= 0 {
            self.resultNode = outputNode.clone();
        }
        if (self.instanceFilters.len() as i32) == 0 {
            self.instanceFilters = inputs.clone();
        } else if (inputs.len() as i32) > 0 {
            let mut combined: Vec<i32> = vec![0; ((self.instanceFilters.len() as i32) + (inputs.len() as i32)) as usize];
            
                { let java_copy_source = self.instanceFilters[(0) as usize..(0 + (self.instanceFilters.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); combined[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            
                { let java_copy_source = inputs[(0) as usize..(0 + (inputs.len() as i32)) as usize].to_vec(); let java_copy_start = ((self.instanceFilters.len() as i32)) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); combined[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            self.instanceFilters = combined.clone();
        }
        return self;
    }
    

    pub fn withPositionFilter(&mut self, mut target: String, mut horizontal: bool, mut op: String, mut threshold: String, mut inverted: bool) -> &mut Self {
        self.addPositionFilter(target.clone(), horizontal.clone(), op.clone(), threshold.clone(), inverted.clone());
        return self;
    }
    

    pub fn parameterCount(&mut self) -> i32 {
        return (self.parameters.len() as i32).clone();
    }
    

    pub fn p(&mut self, mut index: i32) -> String {
        let mut value: String = (if index < (self.parameters.len() as i32) { self.parameters[(index) as usize].clone() } else { String::from("") });
        if value.is_empty() && index < (self.behaviorDefaults.len() as i32) {
            return self.behaviorDefaults[(index) as usize].clone();
        }
        return value.clone();
    }
    

    // throws Exception
    pub fn n(&mut self, mut index: i32) -> f64 {
        return { let java_arguments = (self.p(index.clone()),); self.number(java_arguments.0) };
    }
    

    // throws Exception
    pub fn s(&mut self, mut index: i32) -> String {
        let mut expression: String = self.p(index.clone());
        if ({ let java_value = (expression.starts_with(&String::from("ObjectVarToJSON(")) || expression.starts_with(&String::from("this.gdUtil.ObjectVarToJSON("))); java_value }) && expression.ends_with(&String::from(")")) {
            let mut comma: i32 = expression.find(',').map(|index| index as i32).unwrap_or(-1);
            if comma > 0 {
                let mut source: String = { let java_arguments = (expression[(expression.find('(').map(|index| index as i32).unwrap_or(-1) + 1) as usize..(comma) as usize].to_string(),); self.structurePath(java_arguments.0) };
                let mut path: String = { let java_arguments = (expression[(comma + 1) as usize..((expression.chars().count() as i32) - 1) as usize].to_string(),); self.structurePath(java_arguments.0) };
                let mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                self.collect(source.clone(), layers.clone());
                if jcall!(layers).isEmpty() {
                    return String::from("");
                }
                let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(self.sourceLayer(layers.clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                if !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), path.clone()) {
                    return String::from("");
                }
                let mut wrapper: Option<Rc<RefCell<JSONArray>>> = JSONArray::new();
                { let java_receiver = wrapper.clone(); let java_arguments = (crate::java_into_object({ let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), path.clone())); java_argument },); self.storageJson(java_arguments.0) }),); jcall!(java_receiver).put_Any(java_arguments.0); };
                let mut encoded: String = jcall!(wrapper).toString();
                return encoded[(1) as usize..((encoded.chars().count() as i32) - 1) as usize].to_string();
            }
        }
        return self.text(expression.clone());
    }
    

    // throws Exception
    pub fn executeAwaited(&mut self, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>) -> bool {
        { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(0); java_argument }, { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = self.p(4); java_argument }, self.p(5), continuation.clone(),); jcall!(java_receiver).request(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        return true;
    }
    

    // throws Exception
    pub fn execute(&mut self) -> bool {
        return { let java_arguments = (-1, GDInstruction_NO_PICK.with(Clone::clone).clone(),); self.execute2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn executeIndex(&mut self, mut index: i32) -> bool {
        return { let java_arguments = (index.clone(), GDInstruction_NO_PICK.with(Clone::clone).clone(),); self.execute2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn executePicked(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        return self.execute2(-1, picked.clone());
    }
    

    // throws Exception
    pub fn executeLinkSource(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut slot: i32) -> bool {
        if slot < 0 || slot >= (picked.len() as i32) || crate::java::lang::JavaSelf::java_is_null(&(picked[(slot) as usize])) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(picked[(slot) as usize])) } {
            return false;
        }
        return self.execute2(-1, vec![picked[(slot) as usize].clone()]);
    }
    

    // throws Exception
    pub fn linkCreated(&mut self, mut created: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        if ({ let java_value = crate::java::lang::JavaSelf::java_is_null(&(created)) || crate::java::lang::JavaSelf::java_is_null(&(source)) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(created)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
            return false;
        }
        GDInstruction::link(created.clone(), source.clone());
        return true;
    }
    

    // throws Exception
    pub fn scaleCreatedText(&mut self, mut created: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        self.context = { let java_value = (GDInstruction_NO_PICK.with(Clone::clone)).clone(); java_value }.clone();
        jcall!(self.selection).clear();
        for mut layer in (created).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(layer)) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
            }
        }
        {
            self.selected = 0;
            while self.selected < jcall!(self.selection).size() {
            { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone())),); self.change(java_arguments.0) };
            self.selected += 1;
            }
        }
        return !jcall!(self.selection).isEmpty();
    }
    

    // throws Exception
    pub fn executeExtension(&mut self, mut names: Vec<String>, mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut ints: Vec<i32>, mut longs: Vec<i64>, mut floats: Vec<f32>) -> bool {
        jcall!(self.arguments).clear();
        let mut first: i32 = (if (names.len() as i32) > 0 && names[(0) as usize].is_empty() { 1 } else { 0 });
        if (self.r#type == String::from("BuiltinAsync::ResolveAsyncEventsFunction")) {
            if first == 1 && !objects.is_empty() && (objects.len() as i32) > 0 && (objects[(0) as usize]).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::Runnable>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::Runnable>>>>().is_some_and(Option::is_some)) {
                jcall!(({ let java_object = (objects[(0) as usize]).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Runnable>>>>().expect("ClassCastException").clone() }) })).run();
            }
            return true;
        }
        for i in (first..(names.len() as i32)) {
            if !objects.is_empty() && i < (objects.len() as i32) && !crate::java::lang::JavaSelf::java_is_null(&(objects[(i) as usize])) {
                let mut argument: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = objects[(i) as usize].clone();
                if (self.r#type == String::from("CopyArgumentToVariable2")) && crate::java::lang::Object::java_object_is_array(&(argument)) {
                    let mut length: i32 = Array::getLength(argument.clone());
                    let mut copy: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::newInstance({ let java_argument = jcall!(std::any::type_name_of_val(&argument)).getComponentType(); java_argument }, length.clone()));
                    
                { let java_copy_source = { let java_object = (argument).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + length) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); copy[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
                    jcall!(self.arguments).put(crate::java_into_object(names[(i) as usize].clone()), copy.clone());
                } else {
                    jcall!(self.arguments).put(crate::java_into_object(names[(i) as usize].clone()), argument.clone());
                }
            } else if !ints.is_empty() && i < (ints.len() as i32) {
                jcall!(self.arguments).put(crate::java_into_object(names[(i) as usize].clone()), crate::java_into_object(ints[(i) as usize].clone()));
            } else if !floats.is_empty() && i < (floats.len() as i32) {
                jcall!(self.arguments).put(crate::java_into_object(names[(i) as usize].clone()), crate::java_into_object(floats[(i) as usize].clone()));
            } else if !longs.is_empty() && i < (longs.len() as i32) {
                jcall!(self.arguments).put(crate::java_into_object(names[(i) as usize].clone()), crate::java_into_object(longs[(i) as usize].clone()));
            }
        }
        return self.execute();
    }
    

    // throws Exception
    pub fn storagePicked(&mut self, mut client: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut layers: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        self.context = layers.clone();
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(self.storage({ let java_object = (client).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn AbeClientInformationInterface>>>>().expect("ClassCastException").clone() }) }));
        })) {
            Ok(java_return) => java_return,
            Err(error) => std::panic::resume_unwind(error),
        };
        { // finally
            self.context = { let java_value = (GDInstruction_NO_PICK.with(Clone::clone)).clone(); java_value }.clone();
        }if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
    }
    

    // throws Exception
    pub fn storageExists(&mut self, mut client: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> bool {
        return { let java_arguments = (client.clone(), GDInstruction_NO_PICK.with(Clone::clone).clone(),); self.storagePicked(java_arguments.0, java_arguments.1) };
    }
    

    pub fn withSavedVariable(&mut self, mut name: String, mut global: bool) -> &mut Self {
        if match (&self.saveBindings, &GDInstruction_NO_SAVE_BINDINGS.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.saveBindings = Definition::new();
        }
        jcall!(self.saveBindings).variable(name.clone(), global.clone());
        return self;
    }
    

    pub fn withSavedSprite(&mut self, mut name: String, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut standard: bool, mut profiles: String) -> &mut Self {
        if match (&self.saveBindings, &GDInstruction_NO_SAVE_BINDINGS.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.saveBindings = Definition::new();
        }
        jcall!(self.saveBindings).anyType(name.clone(), factory.clone(), standard.clone(), profiles.clone());
        return self;
    }
    

    // throws Exception
    pub fn storage(&mut self, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) -> bool {
        if (String::from("SaveState::CreateGameSaveStateInStorage") == self.r#type.clone()) || (String::from("SaveState::RestoreGameSaveStateFromStorage") == self.r#type.clone()) {
            { let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = (self.state.clone(), self.scene.clone(), self.game.clone(), self.saveBindings.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = (String::from("SaveState::CreateGameSaveStateInStorage") == self.r#type.clone()); java_argument }, client.clone(),); jcall!(java_receiver).run(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
            return true;
        }
        if (String::from("DeleteFichier") == self.r#type.clone()) {
            { let java_receiver = self.state.clone(); let java_arguments = (self.s(0), client.clone(),); jcall!(java_receiver).deleteStorage(java_arguments.0, java_arguments.1); };
            return true;
        }
        let mut cache: bool = (self.r#type == String::from("LoadFile"));
        let mut record: Option<Rc<RefCell<JSONObject>>> = { let java_receiver = self.state.clone(); let java_arguments = (self.s(0), client.clone(), cache.clone(),); let java_result = jcall!(java_receiver).load(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
        if (String::from("GroupExists") == self.r#type.clone()) {
            let mut current: Option<Rc<RefCell<JSONObject>>> = record.clone();
            let mut key: String = self.s(1);
            while !jcall!(current).has(key.clone()) {
                let mut split: i32 = key.find('/').map(|index| index as i32).unwrap_or(-1);
                if split < 0 {
                    return false;
                }
                let mut group: String = key[(0) as usize..(split) as usize].to_string();
                if ({ let java_value = !jcall!(current).has(group.clone()); java_value }) || !((jcall!(current).get(group.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some))) {
                    return false;
                }
                current = { let java_value = (jcall!(current).getJSONObject(group.clone())).clone(); java_value };
                key = { let java_value = (key[(split + 1) as usize..].to_string()).clone(); java_value };
            }
            return true;
        }
        if (String::from("EcrireFichierExp") == self.r#type.clone()) {
            { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(0); java_argument }, record.clone(), { let java_argument = self.s(1); java_argument }, crate::java_into_object(self.n(2)), client.clone(),); jcall!(java_receiver).storeValue(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
            return true;
        }
        if (String::from("EcrireFichierTxt") == self.r#type.clone()) {
            let mut text: String = self.p(2);
            let mut serialized: String = String::new();
            if ({ let java_value = (text.starts_with(&String::from("ToJSON(")) || text.starts_with(&String::from("this.gdUtil.ToJSON("))); java_value }) && text.ends_with(&String::from(")")) {
                let mut path: String = { let java_arguments = (text[(text.find('(').map(|index| index as i32).unwrap_or(-1) + 1) as usize..((text.chars().count() as i32) - 1) as usize].to_string(),); self.structurePath(java_arguments.0) };
                serialized = { let java_value = ({ let java_object = ({ let java_arguments = ({ let java_argument = crate::java_into_object({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(path.clone())), path.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }); java_argument },); self.storageJson(java_arguments.0) }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }).clone(); java_value };
            } else {
                serialized = self.s(2);
            }
            { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(0); java_argument }, record.clone(), self.s(1), crate::java_into_object(serialized.clone()), client.clone(),); jcall!(java_receiver).storeValue(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
            return true;
        }
        return cache || { let java_arguments = (record.clone(), self.s(1),); self.readNumber(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn storageJson(&mut self, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if crate::java::lang::JavaSelf::java_is_null(&(value)) {
            return crate::java_into_object(0);
        }
        if (value).is_some() /* instanceof Map */ {
            let mut fields: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
            {
                let java_iterable = (jcall!(({ let java_object = (value).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).entrySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut entry: Option<Rc<RefCell<crate::java::util::Map::Entry>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                { let java_receiver = fields.clone(); let java_arguments = ({ let java_argument = jcall!({ let receiver = jcall!(entry).getKey(); receiver }).toString(); java_argument }, crate::java_into_object({ let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(entry).getValue()); java_argument },); self.storageJson(java_arguments.0) }),); jcall!(java_receiver).put_String_Any(java_arguments.0, java_arguments.1); };
                }
            }
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(fields.clone());
        }
        if crate::java::lang::Object::java_object_is_array(&(value)) {
            let mut items: Option<Rc<RefCell<JSONArray>>> = JSONArray::new();
            for index in (0..Array::getLength(value.clone())) {
                { let java_receiver = items.clone(); let java_arguments = (crate::java_into_object({ let java_arguments = ({ let java_argument = crate::java_into_object(Array::get(value.clone(), index.clone())); java_argument },); self.storageJson(java_arguments.0) }),); jcall!(java_receiver).put_Any(java_arguments.0); };
            }
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(items.clone());
        }
        if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure>>>>().is_some_and(Option::is_some)) {
            let mut fields: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
            {
                let java_iterable = (jcall!(std::any::type_name_of_val(&value)).getDeclaredFields()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut field: Option<Rc<RefCell<Field>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                let mut key: String = jcall!(field).getName();
                if ({ let java_value = ({ let java_value = ({ let java_value = !(({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 1 != 0); java_value }) || (({ let java_argument = jcall!(field).getModifiers(); java_argument }) & 8 != 0); java_value }) || jcall!(field).isSynthetic(); java_value }) || (key.ends_with(&String::from("Index")) && { let java_receiver = self.variables.clone(); let java_arguments = (value.clone(), key[(0) as usize..((key.chars().count() as i32) - 5) as usize].to_string(),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }) {
                    continue;
                }
                if ({ let java_value = !key.ends_with(&String::from("JSONObject")); java_value }) && !key.ends_with(&String::from("JSONArray")) {
                    { let java_receiver = fields.clone(); let java_arguments = (key.clone(), crate::java_into_object({ let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(field).get(value.clone())); java_argument },); self.storageJson(java_arguments.0) }),); jcall!(java_receiver).put_String_Any(java_arguments.0, java_arguments.1); };
                }
                }
            }
            {
                let java_iterable = (jcall!(self.variables).structureKeys(value.clone(), vec![String::new(); (0) as usize])).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut member: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !jcall!(fields).has(member.clone()) {
                    { let java_receiver = fields.clone(); let java_arguments = (member.clone(), crate::java_into_object({ let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(self.variables).get(value.clone(), member.clone())); java_argument },); self.storageJson(java_arguments.0) }),); jcall!(java_receiver).put_String_Any(java_arguments.0, java_arguments.1); };
                }
                }
            }
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(fields.clone());
        }
        return value.clone();
    }
    

    // throws Exception
    pub fn readNumber(&mut self, mut record: Option<Rc<RefCell<JSONObject>>>, mut path: String) -> bool {
        let mut current: Option<Rc<RefCell<JSONObject>>> = record.clone();
        let mut key: String = path.clone();
        while !jcall!(current).has(key.clone()) {
            let mut slash: i32 = key.find('/').map(|index| index as i32).unwrap_or(-1);
            if slash < 0 {
                return false;
            }
            let mut segment: String = key[(0) as usize..(slash) as usize].to_string();
            if ({ let java_value = !jcall!(current).has(segment.clone()); java_value }) || !((jcall!(current).get(segment.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some))) {
                return false;
            }
            current = { let java_value = (jcall!(current).getJSONObject(segment.clone())).clone(); java_value };
            key = { let java_value = (key[(slash + 1) as usize..].to_string()).clone(); java_value };
        }
        if (jcall!(current).get(key.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some)) {
            current = { let java_value = (jcall!(current).getJSONObject(key.clone())).clone(); java_value };
            key = String::from("value");
            if !jcall!(current).has(key.clone()) {
                return false;
            }
        }
        let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(current).get(key.clone());
        if (String::from("ReadStringFromStorage") == self.r#type.clone()) || (String::from("LireFichierTxt") == self.r#type.clone()) {
            { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_arguments = (self.p(3),); self.owner(java_arguments.0) }); java_argument }, { let java_argument = self.p(3); java_argument }, { let java_argument = crate::java_into_object({ let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            return true;
        }
        if !(crate::java::lang::Number::java_is_number(&(value))) && !((value).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>())) {
            return false;
        }
        let mut number: f64 = 0.0;
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            number = { let java_value = ({ let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }.parse::<f64>().unwrap()).clone(); java_value };
        })) {
            Ok(_) => {}
            Err(invalid) => {
            let invalid: String = crate::java::lang::Exception::java_panic_message(&invalid);

            return false;
            }
        }
        if (number.clone()).is_nan() || (number.clone()).is_infinite() {
            return false;
        }
        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(3), crate::java_into_object(number.clone()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        return true;
    }
    

    pub fn copyValue(mut source: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if (source).is_some() /* instanceof Map */ {
            let mut result: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = HashMap::new();
            let mut values: Option<Rc<RefCell<dyn Map<Option<Rc<RefCell<Box<dyn std::any::Any>>>>, Option<Rc<RefCell<Box<dyn std::any::Any>>>>>>>> = { let java_object = (source).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
            {
                let java_iterable = (jcall!(values).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                { let java_receiver = result.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }); java_argument }, GDInstruction::copyValue({ let java_argument = crate::java_into_object(jcall!(values).get(key.clone())); java_argument }),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                }
            }
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(result.clone());
        }
        if (source).is_some() /* instanceof ArrayList */ {
            let mut copy: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            {
                let java_iterable = ({ let java_object = (source).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) }).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut child: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                { let java_receiver = copy.clone(); let java_arguments = (GDInstruction::copyValue(child.clone()),); jcall!(java_receiver).add(java_arguments.0); };
                }
            }
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(copy.clone());
        }
        if crate::java::lang::Object::java_object_is_array(&(source)) {
            let mut length: i32 = Array::getLength(source.clone());
            let mut component: &'static str = jcall!(std::any::type_name_of_val(&source)).getComponentType();
            let mut copy: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::newInstance(component.clone(), length.clone()));
            if jcall!(component).isPrimitive() {
                
                { let java_copy_source = { let java_object = (source).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + length) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); copy[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            } else {
                for i in (0..length) {
                    let mut child: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(Array::get(source.clone(), i.clone()));
                    if !crate::java::lang::JavaSelf::java_is_null(&(child)) {
                        Array::set(copy.clone(), i.clone(), GDInstruction::copyValue(child.clone()));
                    }
                }
            }
            return copy.clone();
        }
        return source.clone();
    }
    

    // throws Exception
    pub fn copyToArgument(&mut self, mut argument: String, mut source: String) -> bool {
        let mut target: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.arguments.clone(); let java_arguments = (crate::java_into_object(GDInstructionOperands::unquote(argument.clone())),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result };
        if crate::java::lang::JavaSelf::java_is_null(&(target)) {
            return false;
        }
        let mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if (self.r#type == String::from("CopyVariableToArgument")) { crate::java_into_object(self.scene.clone()) } else { self.owner(source.clone()) }));
        if !jcall!(self.variables).has(owner.clone(), source.clone()) {
            return false;
        }
        let mut copy: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = GDInstruction::copyValue({ let java_argument = crate::java_into_object(jcall!(self.variables).get(owner.clone(), source.clone())); java_argument });
        if (target).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
            let mut path: String = { let java_object = (target).clone(); java_object.map(|object| object.borrow().downcast_ref::<String>().cloned().expect("ClassCastException: not a String")).unwrap_or_default() };
            { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(path.clone())), path.clone(), copy.clone(),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            return true;
        }
        if (target).is_some() /* instanceof Map */ && (copy).is_some() /* instanceof Map */ {
            let mut destination: Option<Rc<RefCell<dyn Map<Option<Rc<RefCell<Box<dyn std::any::Any>>>>, Option<Rc<RefCell<Box<dyn std::any::Any>>>>>>>> = { let java_object = (target).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
            jcall!(destination).clear();
            jcall!(destination).putAll({ let java_object = (copy).clone(); java_object.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } object.borrow().downcast_ref::<Option<Rc<RefCell<dyn Map<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) });
            return true;
        }
        if (target).is_some() /* instanceof ArrayList */ && (copy).is_some() /* instanceof ArrayList */ {
            let mut destination: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = { let java_object = (target).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) };
            jcall!(destination).clear();
            jcall!(destination).addAll({ let java_object = (copy).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>().expect("ClassCastException").clone() }) });
            return true;
        }
        if ({ let java_value = ({ let java_value = (std::any::type_name_of_val(&target) == std::any::type_name_of_val(&copy)); java_value }) && crate::java::lang::Object::java_object_is_array(&(target)); java_value }) && match (&Array::getLength(target.clone()), &Array::getLength(copy.clone())) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            
                { let java_copy_source = { let java_object = (copy).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<_>>().cloned().expect("ClassCastException")).unwrap_or_default() }[(0) as usize..(0 + Array::getLength(copy.clone())) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); target[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            return true;
        }
        return false;
    }
    

    // throws Exception
    pub fn adjusted(&mut self, mut original: f64) -> f64 {
        return self.adjusted2(original.clone(), 2);
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn adjusted2(&mut self, mut original: f64, mut operator: i32) -> f64 {
        let mut delta: f64 = self.n(operator + 1);
        match self.p(operator.clone()) {
            switch_value if switch_value == String::from("+") => {
                return original + delta;
            }
            switch_value if switch_value == String::from("-") => {
                return original - delta;
            }
            switch_value if switch_value == String::from("*") => {
                return original * delta;
            }
            switch_value if switch_value == String::from("/") => {
                return (if delta == 0.0 { original.clone() } else { original / delta });
            }
            switch_value if switch_value == String::from("=") => {
                return delta.clone();
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", ({ let java_argument = format!("{}{}", String::from("Audio operator "), self.p(operator.clone())); java_argument })));
            }
        }
    }
    

    // throws Exception
    pub fn adjustAudioChannel(&mut self) -> bool {
        let mut index: i32 = ((self.n(1)) as i32);
        let mut channel: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = jcall!(((if ({ let java_value = (String::from("ModPlayingOffsetSoundChannel") == self.r#type.clone()) || (String::from("SetSoundChannelPitch") == self.r#type.clone()); java_value }) || (String::from("SetSoundChannelVolume") == self.r#type.clone()) { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone() } else { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone() }))).get(index.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(channel)) {
            return false;
        }
        if (String::from("ModPitchMusicChannel") == self.r#type.clone()) || (String::from("SetSoundChannelPitch") == self.r#type.clone()) {
            GDGlobals::applyPitch(({ let java_field = jcall!(channel).player.clone(); java_field }).clone(), { let java_arguments = (GDGlobals::pitch(channel.clone()),); self.adjusted(java_arguments.0) });
        } else if self.r#type.starts_with(&String::from("ModPlayingOffset")) {
            let mut position: f64 = { let java_arguments = (((jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).getMediaTime()) as f64) / 1000000.0,); self.adjusted(java_arguments.0) };
            { let java_receiver = ({ let java_field = jcall!(channel).player.clone(); java_field }).clone(); let java_arguments = ((((((0) as f64).max((position) as f64) * 1000000.0)) as i64),); jcall!(java_receiver).setMediaTime(java_arguments.0); };
        } else {
            let mut music: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = channel.clone();
            let mut volume: f64 = ((0) as f64).max((((100) as f64).min(({ let java_arguments = (((({ let java_field = jcall!(music).volume.clone(); java_field })) as f64) + ({ let java_field = jcall!(music).volumeFraction.clone(); java_field }),); self.adjusted(java_arguments.0) }) as f64)) as f64);
            let mut rounded: i32 = ((((volume.clone()) as f64).round() as i64) as i32);
            if rounded != ({ let java_field = jcall!(music).volume.clone(); java_field }) {
                jcall!(music).setVolume(rounded.clone());
            }
            jcall!(music).volume = rounded.clone();
            jcall!(music).volumeFraction = volume - ((rounded) as f64);
        }
        return true;
    }
    

    // throws Exception
    pub fn toggle(&mut self, mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut path: String) {
        { let java_receiver = self.variables.clone(); let java_arguments = (owner.clone(), path.clone(), crate::java_into_object(!{ let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(owner.clone(), path.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
    }
    

    // throws Exception
    pub fn matches(&mut self, mut left: f64, mut op: i32) -> bool {
        return GDInstructionOperands::compare(left.clone(), { let java_argument = self.p(op.clone()); java_argument }, self.n(op + 1));
    }
    

    // throws Exception
    pub fn readStructure(&mut self, mut destination: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut source: Option<Rc<RefCell<JSONObject>>>) {
        {
            let java_iterable = (jcall!(source).keysAsArray()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            let mut child: String = { let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } };
            let mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(source).get(child.clone());
            if (value).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some)) && jcall!(self.variables).has(destination.clone(), child.clone()) {
                let mut nested: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(destination.clone(), child.clone());
                if !((nested).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>())) && !(crate::java::lang::Number::java_is_number(&(nested))) && !((nested).is_some() /* instanceof Boolean */) {
                    self.readStructure(nested.clone(), { let java_object = (value).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<JSONObject>>>>().expect("ClassCastException").clone() }) });
                    continue;
                }
            }
            { let java_receiver = self.variables.clone(); let java_arguments = (destination.clone(), child.clone(), crate::java_into_object(self.jsonValue(value.clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            }
        }
    }
    

    // throws Exception
    pub fn jsonValue(&mut self, mut item: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        if match (&item, &crate::org::json::me::JSONObject::JSONObject_NULL.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return crate::java_into_object(String::from(""));
        }
        if (item).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some)) {
            let mut structure: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = HashMap::new();
            self.readStructure(crate::java::lang::JavaSelf::java_box_reference(structure.clone()), { let java_object = (item).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<JSONObject>>>>().expect("ClassCastException").clone() }) });
            return (|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(structure.clone());
        }
        if (item).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONArray::JSONArray>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONArray::JSONArray>>>>().is_some_and(Option::is_some)) {
            let mut array: Option<Rc<RefCell<JSONArray>>> = { let java_object = (item).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<JSONArray>>>>().expect("ClassCastException").clone() }) };
            let mut values: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![None; (jcall!(array).length()) as usize];
            for i in (0..{ let java_bound = jcall!(array).length(); java_bound }) {
                values[(i) as usize] = { let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(array).get(i.clone())); java_argument },); self.jsonValue(java_arguments.0) };
            }
            return crate::java_into_object(values.clone());
        }
        return item.clone();
    }
    

    // throws Exception
    pub fn followGroup(&mut self) -> bool {
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if jcall!(self.selection).isEmpty() {
            return false;
        }
        let mut layerName: String = ({ let java_field = jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
        let mut left: f64 = f64::INFINITY.clone();
        let mut top: f64 = f64::INFINITY.clone();
        let mut right: f64 = f64::NEG_INFINITY.clone();
        let mut bottom: f64 = f64::NEG_INFINITY.clone();
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            left = { let java_value = (((left) as f64).min((GDInstructionOperands::property(anyType.clone(), String::from("BoundingBoxLeft"))) as f64)).clone(); java_value };
            top = { let java_value = (((top) as f64).min((GDInstructionOperands::property(anyType.clone(), String::from("BoundingBoxTop"))) as f64)).clone(); java_value };
            right = { let java_value = (((right) as f64).max((GDInstructionOperands::property(anyType.clone(), String::from("BoundingBoxRight"))) as f64)).clone(); java_value };
            bottom = { let java_value = (((bottom) as f64).max((GDInstructionOperands::property(anyType.clone(), String::from("BoundingBoxBottom"))) as f64)).clone(); java_value };
            }
        }
        if !(left.clone()).is_finite() {
            return false;
        }
        let mut width: f64 = right - left + 2.0 * self.n(2);
        let mut height: f64 = bottom - top + 2.0 * self.n(3);
        let mut wrapper: bool = (self.r#type == String::from("FollowObjectsWithCamera::FollowObjectsWithCamera"));
        let mut maximum: f64 = self.n((if wrapper { 5 } else { 4 }));
        let mut speed: f64 = self.n((if wrapper { 8 } else { 5 }));
        let mut ratio: f64 = (if speed > 0.0 { speed.clone() } else { 0.05 });
        let mut screenWidth: i32 = jcall!(self.util).SceneWindowWidth();
        let mut screenHeight: i32 = jcall!(self.util).SceneWindowHeight();
        let mut targetZoom: f64 = ((if maximum == 0.0 { ((1) as f64) } else { maximum.clone() })).min(((((screenWidth) as f64) / ((1) as f64).max((width) as f64)) as f64).min((((screenHeight) as f64) / ((1) as f64).max((height) as f64)) as f64));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), String::from("__FollowObjects.CameraWidth"), crate::java_into_object(width.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), String::from("__FollowObjects.CameraHeight"), crate::java_into_object(height.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), String::from("__FollowObjects.CameraZoom"), crate::java_into_object(targetZoom.clone()));
        jcall!(self.state).easeView(layerName.clone(), (left + right - ((screenWidth) as f64)) / 2.0, (top + bottom - ((screenHeight) as f64)) / 2.0, targetZoom.clone(), ratio.clone());
        return true;
    }
    

    // throws Exception
    pub fn copyView(&mut self) -> bool {
        let mut source: String = self.s(1);
        let mut destination: String = self.s(3);
        let mut left: i32 = (if self.copySetting(5) { jcall!(self.state).cameraLeft(source.clone()) } else { jcall!(self.state).cameraLeft(destination.clone()) });
        let mut top: i32 = (if self.copySetting(6) { jcall!(self.state).cameraTop(source.clone()) } else { jcall!(self.state).cameraTop(destination.clone()) });
        jcall!(self.state).centerWorldView(destination.clone(), left.clone(), top.clone());
        if self.copySetting(7) {
            { let java_receiver = self.state.clone(); let java_arguments = (destination.clone(), jcall!(self.state).cameraZoom(source.clone()),); jcall!(java_receiver).setCameraZoom(java_arguments.0, java_arguments.1); };
        }
        if self.copySetting(8) {
            { let java_receiver = ({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(destination.clone()), { let java_argument = crate::java_into_object(jcall!(({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field })).getOrDefault(source.clone(), 0.0)); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        return true;
    }
    

    pub fn copySetting(&mut self, mut index: i32) -> bool {
        let mut flag: String = self.p(index.clone());
        return ({ let java_value = ({ let java_value = flag.is_empty() || String::from("yes").eq_ignore_ascii_case(&flag.clone()); java_value }) || String::from("true").eq_ignore_ascii_case(&flag.clone()); java_value }) || String::from("oui").eq_ignore_ascii_case(&flag.clone());
    }
    

    // throws Exception
    pub fn travel(&mut self, mut index: i32, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if jcall!(self.selection).isEmpty() {
            return false;
        }
        {
            self.selected = 0;
            while self.selected < jcall!(self.selection).size() {
                'java_next_N84661: {
            let mut actor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(self.selected.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if index >= 0 && index != self.selected {
                break 'java_next_N84661;
            }
            if (picked.len() as i32) > 0 && !match (&actor, &self.sourceLayerForTravel(picked.clone())) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                break 'java_next_N84661;
            }
            if ({ let java_value = jcall!(({ let java_field = jcall!(self.state).paths.clone(); java_field })).speed(actor.clone()) > 0.0; java_value }) || jcall!(({ let java_field = jcall!(self.state).paths.clone(); java_field })).found(actor.clone()) {
                break 'java_next_N84661;
            }
            let mut minimum: i32 = (((self.n(3)).abs()) as i32);
            let mut maximum: i32 = (((self.n(4)).abs()) as i32);
            let mut distance: i32 = jcall!(self.util).RandomInRange((if minimum == 0 { 100 } else { minimum.clone() }), (if maximum == 0 { 200 } else { maximum.clone() }));
            let mut spread: i32 = (((180.0 * (1.0 - self.n(6)))) as i32);
            let mut direction: f64 = ((({ let java_value = self.n(5); java_value }) + ({ let java_value = ((jcall!(self.util).RandomInRange(-spread, spread.clone())) as f64); java_value })) as f64).to_radians();
            { let java_receiver = ({ let java_field = jcall!(self.state).paths.clone(); java_field }).clone(); let java_arguments = (actor.clone(), { let java_argument = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(actor)) }; java_value }) + ((((((distance) as f64) * ((direction.clone()) as f64).cos()) as f64).round() as i64) as i32); java_argument }, ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(actor)) }; java_value }) + ((((((distance) as f64) * ((direction.clone()) as f64).sin()) as f64).round() as i64) as i32),); jcall!(java_receiver).destination(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            self.selected += 1;
            }
        }
        return true;
    }
    

    pub fn sourceLayerForTravel(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        for mut layer in (picked).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(layer)) && jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
                return layer.clone();
            }
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()));
    }
    

    pub fn withSceneCondition(&mut self, mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut count: i32) -> &mut Self {
        jcall!(self.behaviorExpressions).put(crate::java_into_object(self.r#type.clone()), crate::java::lang::JavaSelf::java_box_reference(node.clone()));
        self.sceneConditionArguments = count.clone();
        return self;
    }
    

    // throws Exception
    pub fn evaluateSceneCondition(&mut self, mut index: i32, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = { let java_object = (jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>().cloned().expect("ClassCastException")) };
        if self.sceneConditionArguments == 0 {
            jcall!(node).processExtensionParams(vec![None; (1) as usize], vec![0; (1) as usize], vec![0_i64; (1) as usize], vec![0.0_f32; (1) as usize]);
            return self.inverted != { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(node).getReturnValue(); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result };
        }
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        for i in (0..{ let java_bound = jcall!(self.selection).size(); java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if index >= 0 && index != i {
                continue;
            }
            if (picked.len() as i32) > 0 && !match (&{ let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) }, &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            jcall!(node).processExtensionParams(vec![crate::java_into_object(String::from("")), crate::java_into_object(layer.clone())], vec![0; (2) as usize], vec![0_i64; (2) as usize], vec![0.0_f32; (2) as usize]);
            if { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(node).getReturnValue(); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result } {
                return !self.inverted;
            }
        }
        return self.inverted.clone();
    }
    

    pub fn withSettingsClient(&mut self, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) -> &mut Self {
        jcall!(({ let java_field = jcall!(self.state).dialogs.clone(); java_field })).bind(client.clone());
        return self;
    }
    

    pub fn withFloatingLabel(&mut self, mut distance: f64, mut seconds: f64) -> &mut Self {
        self.noticeDistance = distance.clone();
        self.noticeSeconds = seconds.clone();
        return self;
    }
    

    pub fn afterDirectoryCreation(&mut self, mut result: String) -> &mut Self {
        self.directoryResult = result.clone();
        return self;
    }
    

    // throws Exception
    pub fn transition(&mut self, mut start: bool) -> bool {
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut matched: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            if !start {
                matched |= (({ let java_field = jcall!(layer).as_GDGameLayer_mut().transition.clone(); java_field }).len() as i32) != 0 && jcall!(jcall!(layer).as_GDGameLayer_mut().transition[(0) as usize]).ended();
            } else if (({ let java_field = jcall!(layer).as_GDGameLayer_mut().transition.clone(); java_field }).len() as i32) == 0 || jcall!(jcall!(layer).as_GDGameLayer_mut().transition[(0) as usize]).ended() {
                let mut color: String = self.s(2);
                jcall!(layer).as_GDGameLayer_mut().transition = vec![GDFlashTransition::new(self.state.clone(), { let java_argument = (if color.is_empty() { 0 } else { GDRichText::rgb(color.clone()) }); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = (if self.p(6).is_empty() { 255 } else { ((self.n(6)) as i32) }); java_argument })];
                matched = true;
            }
            }
        }
        return self.inverted != matched;
    }
    

    // throws Exception
    pub fn dialogueBox(&mut self) -> bool {
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        let mut frame: i64 = jcall!(self.state).frameIndex();
        let mut matches: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut r#box: Option<Rc<RefCell<GDDialogueBox>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().dialogueBox.clone(); java_field }).clone();
            if match (&r#box, &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            jcall!(r#box).input(self.state.clone(), layer.clone());
            match operation {
                switch_value if switch_value == String::from("IsOpen") => {
                    matches |= jcall!(r#box).isOpen();
                    continue;
                }
                switch_value if switch_value == String::from("IsTyping") => {
                    matches |= jcall!(r#box).typing();
                    continue;
                }
                switch_value if switch_value == String::from("IsWaitingForChoice") => {
                    matches |= jcall!(r#box).waiting();
                    continue;
                }
                switch_value if switch_value == String::from("WasFinished") => {
                    matches |= jcall!(r#box).finished(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("HasJustAdvanced") => {
                    matches |= jcall!(r#box).advanced(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("WasTypedCharacter") => {
                    matches |= jcall!(r#box).typed(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("WasChoicePicked") => {
                    matches |= jcall!(r#box).chose(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("IsChoicePicked") => {
                    matches |= ({ let java_value = jcall!(r#box).chose(frame.clone()); java_value }) && ({ let java_value = (jcall!(r#box).picked(frame.clone()) == self.s(1)); java_value });
                    continue;
                }
                switch_value if switch_value == String::from("Open") => {
                    jcall!(r#box).open(self.state.clone());
                    
                }
                switch_value if switch_value == String::from("Close") => {
                    jcall!(r#box).close(self.state.clone());
                    
                }
                switch_value if switch_value == String::from("Clear") => {
                    jcall!(r#box).clear();
                    
                }
                switch_value if switch_value == String::from("SkipTyping") => {
                    jcall!(r#box).skip();
                    
                }
                switch_value if switch_value == String::from("Advance") => {
                    jcall!(r#box).advance(self.state.clone());
                    
                }
                switch_value if switch_value == String::from("AddLine") || switch_value == String::from("ShowLine") => {
                    { let java_receiver = r#box.clone(); let java_arguments = (self.state.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = (operation == String::from("ShowLine")); java_argument },); jcall!(java_receiver).addLine(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                    
                }
                switch_value if switch_value == String::from("AddChoice") => {
                    { let java_receiver = r#box.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, self.s(2),); jcall!(java_receiver).addChoice(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("SetTypingSpeed") => {
                    { let java_receiver = r#box.clone(); let java_arguments = (self.n(1),); jcall!(java_receiver).setSpeed(java_arguments.0); };
                    
                }
                switch_value if switch_value == String::from("SetShouldPauseGame") => {
                    { let java_receiver = r#box.clone(); let java_arguments = (self.state.clone(), ({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(1)); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).setPause(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("SetShouldShowPortrait") => {
                    { let java_receiver = r#box.clone(); let java_arguments = (({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(1)); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).setPortrait(java_arguments.0); };
                    
                }
                _ => {
                    return false;
                }
            }
            matches = true;
            }
        }
        return self.inverted != matches;
    }
    

    pub fn withGamepadTester(&mut self, mut controls: Vec<Vec<String>>, mut width: i32, mut height: i32, mut sceneWidth: i32, mut sceneHeight: i32) -> &mut Self {
        self.testerControls = controls.clone();
        self.testerWidth = width.clone();
        self.testerHeight = height.clone();
        self.testerSceneWidth = sceneWidth.clone();
        self.testerSceneHeight = sceneHeight.clone();
        return self;
    }
    

    // throws Exception
    pub fn weaponHud(&mut self) -> bool {
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        let mut matched: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut hud: Option<Rc<RefCell<GDWeaponHud>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().weaponHud.clone(); java_field }).clone();
            if match (&hud, &crate::org::allbinary::game::canvas::GDWeaponHud::GDWeaponHud_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            match operation {
                switch_value if switch_value == String::from("WasWeaponChanged") => {
                    matched |= jcall!(hud).changed(self.state.clone(), layer.clone());
                    continue;
                }
                switch_value if switch_value == String::from("SetSlot") => {
                    { let java_receiver = hud.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = ((self.n(5)) as i32); java_argument }, { let java_argument = ((self.n(6)) as i32); java_argument }, { let java_argument = ((self.n(7)) as i32); java_argument }, ({ let java_value = (String::from("yes") == self.p(8)); java_value }) || ({ let java_value = self.p(8).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).setSlot(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    
                }
                switch_value if switch_value == String::from("SelectSlot") => {
                    { let java_receiver = hud.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, { let java_argument = jcall!(self.state).frameIndex(); java_argument },); jcall!(java_receiver).select(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("SetAmmo") => {
                    { let java_receiver = hud.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, { let java_argument = ((self.n(2)) as i32); java_argument }, ((self.n(3)) as i32),); jcall!(java_receiver).ammo(java_arguments.0, java_arguments.1, java_arguments.2); };
                    
                }
                switch_value if switch_value == String::from("SetReloadTimeLeft") => {
                    { let java_receiver = hud.clone(); let java_arguments = ({ let java_argument = self.n(1); java_argument }, self.n(2),); jcall!(java_receiver).reload(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("TriggerFireFlash") || switch_value == String::from("TriggerEmptyFlash") => {
                    { let java_receiver = hud.clone(); let java_arguments = ({ let java_argument = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64); java_argument }, (operation == String::from("TriggerEmptyFlash")),); jcall!(java_receiver).flash(java_arguments.0, java_arguments.1); };
                    
                }
                _ => {
                    return false;
                }
            }
            matched = true;
            }
        }
        return self.inverted != matched;
    }
    

    // throws Exception
    pub fn upgradePicker(&mut self) -> bool {
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        let mut frame: i64 = jcall!(self.state).frameIndex();
        let mut matches: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut picker: Option<Rc<RefCell<GDUpgradePicker>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().upgradePicker.clone(); java_field }).clone();
            if match (&picker, &crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            jcall!(picker).input(self.state.clone(), layer.clone());
            match operation {
                switch_value if switch_value == String::from("IsOpen") => {
                    matches |= jcall!(picker).isOpen();
                    continue;
                }
                switch_value if switch_value == String::from("WasCardPicked") => {
                    matches |= jcall!(picker).wasPicked(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("IsCardPicked") => {
                    matches |= { let java_receiver = picker.clone(); let java_arguments = (frame.clone(), self.s(1),); let java_result = jcall!(java_receiver).picked(java_arguments.0, java_arguments.1); java_result };
                    continue;
                }
                switch_value if switch_value == String::from("WasRerolled") => {
                    matches |= jcall!(picker).rerolled(frame.clone());
                    continue;
                }
                switch_value if switch_value == String::from("Clear") => {
                    jcall!(picker).clear();
                    
                }
                switch_value if switch_value == String::from("AddCard") => {
                    { let java_receiver = picker.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = self.s(6); java_argument }, self.s(7),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                    
                }
                switch_value if switch_value == String::from("SetTitle") => {
                    jcall!(picker).title = self.s(1);
                    
                }
                switch_value if switch_value == String::from("SetSubtitle") => {
                    jcall!(picker).subtitle = self.s(1);
                    
                }
                switch_value if switch_value == String::from("SetRerollText") => {
                    jcall!(picker).rerollText = self.s(1);
                    
                }
                switch_value if switch_value == String::from("SetRerollCount") => {
                    jcall!(picker).rerolls = ((0) as i32).max((((self.n(1)) as i32)) as i32);
                    
                }
                switch_value if switch_value == String::from("Open") => {
                    jcall!(picker).open(self.state.clone());
                    
                }
                switch_value if switch_value == String::from("Close") => {
                    jcall!(picker).close(self.state.clone());
                    
                }
                _ => {
                    return false;
                }
            }
            matches = true;
            }
        }
        return self.inverted != matches;
    }
    

    // throws Exception
    pub fn inventory(&mut self) -> bool {
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut op: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        let mut matched: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut shop: Option<Rc<RefCell<GDShopDialog>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().shop.clone(); java_field }).clone();
            if match (&shop, &crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            jcall!(shop).input(self.state.clone(), layer.clone());
            match op {
                switch_value if switch_value == String::from("IsOpen") => {
                    matched |= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) };
                    continue;
                }
                switch_value if switch_value == String::from("IsItemBought") => {
                    matched |= !jcall!(shop).bought().is_empty();
                    continue;
                }
                switch_value if switch_value == String::from("WasItemBought") => {
                    matched |= (jcall!(shop).bought() == self.s(1));
                    continue;
                }
                switch_value if switch_value == String::from("IsPurchaseFailed") => {
                    matched |= !jcall!(shop).failure().is_empty();
                    continue;
                }
                switch_value if switch_value == String::from("WasClosed") => {
                    matched |= { let java_receiver = shop.clone(); let java_arguments = (jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).closed(java_arguments.0); java_result };
                    continue;
                }
                switch_value if switch_value == String::from("IsItemLocked") => {
                    matched |= ({ let java_value = { let java_receiver = shop.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).known(java_arguments.0); java_result }; java_value }) && ({ let java_field = jcall!({ let java_receiver = shop.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).item(java_arguments.0); java_result }).as_Item_mut().locked.clone(); java_field });
                    continue;
                }
                switch_value if switch_value == String::from("Open") => {
                    { let java_receiver = shop.clone(); let java_arguments = (layer.clone(), jcall!(self.state).frameIndex(),); jcall!(java_receiver).open(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("Amount") => {
                    matched |= { let java_arguments = (((jcall!(shop).amount()) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
                    continue;
                }
                switch_value if switch_value == String::from("SetAmount") => {
                    { let java_receiver = shop.clone(); let java_arguments = ((({ let java_arguments = (((jcall!(shop).amount()) as f64), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32),); jcall!(java_receiver).amount1(java_arguments.0); };
                    
                }
                switch_value if switch_value == String::from("SetAmountInstantly") => {
                    { let java_receiver = shop.clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).amount1(java_arguments.0); };
                    
                }
                switch_value if switch_value == String::from("SetMoney") => {
                    { let java_receiver = shop.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, ((self.n(2)) as i32),); jcall!(java_receiver).money2(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("AddItem") => {
                    { let java_receiver = shop.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = ((self.n(4)) as i32); java_argument }, { let java_argument = self.s(5); java_argument }, self.s(6),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    
                }
                switch_value if switch_value == String::from("AddItemsFromVariable") => {
                    let mut source: String = self.p(1);
                    let mut values: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(source.clone())), source.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                    {
                        let mut i: i32 = 0;
                        while { let java_receiver = self.variables.clone(); let java_arguments = (values.clone(), (i.clone()).to_string(),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result } {
                        let mut row: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (values.clone(), (i.clone()).to_string(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                        { let java_receiver = shop.clone(); let java_arguments = ({ let java_argument = { let java_object = ({ let receiver = jcall!(self.variables).get(row.clone(), String::from("Id")); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }, { let java_argument = { let java_object = ({ let receiver = jcall!(self.variables).get(row.clone(), String::from("Title")); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }, { let java_argument = { let java_object = ({ let receiver = jcall!(self.variables).get(row.clone(), String::from("Description")); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }, { let java_argument = ((self.numericVariable(row.clone(), String::from("Price"))) as i32); java_argument }, { let java_argument = { let java_object = ({ let receiver = jcall!(self.variables).get(row.clone(), String::from("Icon")); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }, { let java_argument = { let java_object = ({ let receiver = jcall!(self.variables).get(row.clone(), String::from("Category")); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument },); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                        i += 1;
                        }
                    }
                    
                }
                switch_value if switch_value == String::from("SaveToVariable") || switch_value == String::from("LoadFromVariable") => {
                    let mut path: String = format!("{}{}", self.p(1), String::from(".ShopInventory"));
                    if (String::from("SaveToVariable") == op.clone()) {
                        { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(path.clone())); java_argument }, path.clone(), { let java_argument = crate::java_into_object(jcall!(shop).save()); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    } else if { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(path.clone())), path.clone(),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result } {
                        { let java_receiver = shop.clone(); let java_arguments = ({ let java_argument = { let java_object = ({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(path.clone())), path.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument },); jcall!(java_receiver).load(java_arguments.0); };
                    }
                    
                }
                _ => {
                    let mut id: String = self.s(1);
                    if !jcall!(shop).known(id.clone()) {
                        continue;
                    }
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = jcall!(shop).item(id.clone());
                    match op {
                        switch_value if switch_value == String::from("SetItemMaxLevel") => {
                            jcall!(item).as_Item_mut().max = ((0) as i32).max((((self.n(2)) as i32)) as i32);
                            
                        }
                        switch_value if switch_value == String::from("SetItemLevel") => {
                            jcall!(item).as_Item_mut().level = ((0) as i32).max((((self.n(2)) as i32)) as i32);
                            
                        }
                        switch_value if switch_value == String::from("SetItemPriceMultiplier") => {
                            jcall!(item).as_Item_mut().multiplier = ((0) as f64).max((self.n(2)) as f64);
                            
                        }
                        switch_value if switch_value == String::from("SetItemCurrency") => {
                            jcall!(item).as_Item_mut().currency = self.s(2);
                            
                        }
                        switch_value if switch_value == String::from("SetItemCanBeEquipped") => {
                            jcall!(item).as_Item_mut().equip = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
                            
                        }
                        switch_value if switch_value == String::from("EquipItem") => {
                            jcall!(shop).equip(item.clone());
                            
                        }
                        switch_value if switch_value == String::from("LockItem") => {
                            jcall!(item).as_Item_mut().locked = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
                            jcall!(item).as_Item_mut().lockReason = self.s(3);
                            
                        }
                        _ => {
                            return false;
                        }
                    }
                    
                }
            }
            matched = true;
            }
        }
        return self.inverted != matched;
    }
    

    // throws Exception
    pub fn dialog(&mut self) -> bool {
        if (self.r#type == String::from("SettingsDialog::IsToggleOn")) {
            return self.inverted != (({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).dialogs.clone(); java_field }).clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).number(java_arguments.0); java_result }; java_value }) >= 0.5);
        }
        if (self.r#type == String::from("SettingsDialog::ChoiceValue")) {
            return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = ((({ let java_receiver = ({ let java_field = jcall!(self.state).dialogs.clone(); java_field }).clone(); let java_arguments = (self.s(3),); let java_result = jcall!(java_receiver).label(java_arguments.0); java_result }.cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value });
        }
        { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
        let mut matched: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut dialog: Option<Rc<RefCell<GDSettingsDialog>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().dialog.clone(); java_field }).clone();
            if match (&dialog, &crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            jcall!(dialog).input(self.state.clone(), layer.clone());
            match operation {
                switch_value if switch_value == String::from("AddSlider") => {
                    { let java_receiver = dialog.clone(); let java_arguments = (self.state.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, { let java_argument = self.s(7); java_argument }, self.s(8),); jcall!(java_receiver).slider(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8); };
                    
                }
                switch_value if switch_value == String::from("AddChoice") => {
                    { let java_receiver = dialog.clone(); let java_arguments = (self.state.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = ((self.n(4)) as i32); java_argument }, self.s(5),); jcall!(java_receiver).choice(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    
                }
                switch_value if switch_value == String::from("AddToggle") => {
                    { let java_receiver = dialog.clone(); let java_arguments = (self.state.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = ({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(3)); java_value }) || ({ let java_value = self.p(3).eq_ignore_ascii_case("true"); java_value }); java_argument }, self.s(4),); jcall!(java_receiver).toggle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                    
                }
                switch_value if switch_value == String::from("SetDescription") => {
                    { let java_receiver = dialog.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, self.s(2),); jcall!(java_receiver).describe(java_arguments.0, java_arguments.1); };
                    
                }
                switch_value if switch_value == String::from("Open") => {
                    jcall!(dialog).open(self.state.clone(), layer.clone());
                    
                }
                switch_value if switch_value == String::from("IsOpen") => {
                    matched |= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) };
                    continue;
                }
                switch_value if switch_value == String::from("WasClosed") => {
                    matched |= { let java_receiver = dialog.clone(); let java_arguments = (jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).wasClosed(java_arguments.0); java_result };
                    continue;
                }
                switch_value if switch_value == String::from("WasAnySettingChanged") => {
                    matched |= { let java_receiver = dialog.clone(); let java_arguments = (jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).changed(java_arguments.0); java_result };
                    continue;
                }
                switch_value if switch_value == String::from("IsSelectionMoved") => {
                    matched |= { let java_receiver = dialog.clone(); let java_arguments = (jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).moved(java_arguments.0); java_result };
                    continue;
                }
                switch_value if switch_value == String::from("IsButtonClicked") => {
                    matched |= { let java_receiver = dialog.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).clicked(java_arguments.0); java_result };
                    continue;
                }
                _ => {
                    return false;
                }
            }
            matched = true;
            }
        }
        return self.inverted != matched;
    }
    

    pub fn withAbsorptionSlots(&mut self, mut source: i32, mut target: i32) -> &mut Self {
        self.absorptionSource = source.clone();
        self.absorptionTarget = target.clone();
        return self;
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn execute2(&mut self, mut index: i32, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        self.context = picked.clone();
        jcall!(self.selection).clear();
        self.selected = 0;
        if ({ let java_value = !self.directoryResult.is_empty(); java_value }) && !crate::java_object_equals(&crate::java_into_object((crate::org::allbinary::game::canvas::GDDirectories::GDDirectories_OK.with(Clone::clone)).clone()), &({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.directoryResult.clone()); java_argument })) {
            return false;
        }
        if ({ let java_value = ({ let java_value = (self.r#type == String::from("Absorbus::PlaceImage")) || (self.r#type == String::from("Absorbus::RemoveWithImage")); java_value }) || (self.r#type == String::from("Absorbus::Absorb")); java_value }) || (self.r#type == String::from("Absorbus::AreGoingNearer")) {
            return self.inverted != GDAbsorbus::GDAbsorbus::execute(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.r#type.clone(), picked.clone(), self.absorptionSource.clone(), self.absorptionTarget.clone());
        }
        if self.r#type.starts_with(&String::from("JointConnector::")) {
            return GDJointConnector::GDJointConnector::execute(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.r#type.clone(), picked.clone(), index.clone());
        }
        if (self.r#type == String::from("DungeonGenerator::GenerateDungeonRooms")) || (self.r#type == String::from("DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator::GDDungeonGenerator::generate(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.r#type.ends_with(&String::from("Cave")), self.namedObjects.clone(), self.dungeonImages.clone());
        }
        if (self.r#type == String::from("DungeonGenerator::IsRoomEntrance")) {
            { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            return self.inverted != (({ let java_value = !jcall!(self.selection).isEmpty(); java_value }) && ({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!({ let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.IsRoomEntrance"),); self.numericVariable(java_arguments.0, java_arguments.1) }) != 0.0);
        }
        if self.r#type.starts_with(&String::from("DialogueTree::")) {
            return self.inverted != { let java_receiver = ({ let java_field = jcall!(self.state).dialogue.clone(); java_field }).clone(); let java_arguments = (crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), { let java_argument = self.r#type[((String::from("DialogueTree::").chars().count() as i32)) as usize..].to_string(); java_argument }, jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).execute(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
        }
        if self.r#type.starts_with(&String::from("BoidsMovement::BoidsMovement::")) {
            let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
            if (String::from("MoveToObject") == operation.clone()) {
                { let java_arguments = (self.p(2), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(self.selection).isEmpty() {
                    return false;
                }
                let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(0)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut weight: f64 = self.n(3);
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut bird: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    jcall!(({ let java_field = jcall!(self.state).flock.clone(); java_field })).seek(bird.clone(), target.clone(), weight.clone());
                    }
                }
            } else if (String::from("MoveToPosition") == operation.clone()) {
                let mut x: f64 = self.n(2);
                let mut y: f64 = self.n(3);
                let mut weight: f64 = self.n(4);
                { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut bird: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    jcall!(({ let java_field = jcall!(self.state).flock.clone(); java_field })).seek4(bird.clone(), x.clone(), y.clone(), weight.clone());
                    }
                }
            } else if (String::from("AvoidObject") == operation.clone()) {
                let mut radius: f64 = self.n(3);
                let mut weight: f64 = self.n(4);
                let mut obstacles: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), obstacles.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut bird: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    {
                        let java_list = (obstacles).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if !match (&bird, &obstacle) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                            { let java_receiver = ({ let java_field = jcall!(self.state).flock.clone(); java_field }).clone(); let java_arguments = (bird.clone(), { let java_argument = ((jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_argument }, ((jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64), radius.clone(), weight.clone(),); jcall!(java_receiver).avoid(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                        }
                        }
                    }
                    }
                }
            } else if operation.starts_with(&String::from("Set")) {
                { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut key: String = operation[(3) as usize..].to_string();
                let mut value: f64 = self.n(2);
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut bird: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    jcall!(({ let java_field = jcall!(self.state).flock.clone(); java_field })).set(bird.clone(), key.clone(), value.clone());
                    }
                }
            }
            return true;
        }
        if (self.r#type == String::from("GameOverDialog::GameOverDialog::SetScore")) || (self.r#type == String::from("GameOverDialog::GameOverDialog::IsRetryClicked")) {
            { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            let mut accepted: bool = false;
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut dialogLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                let mut gameOver: Option<Rc<RefCell<GDGameOverDialog>>> = ({ let java_field = jcall!(dialogLayer).as_GDGameLayer_mut().gameOverDialog.clone(); java_field }).clone();
                if match (&gameOver, &crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    continue;
                }
                if self.r#type.ends_with(&String::from("::SetScore")) {
                    { let java_receiver = gameOver.clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).setScore(java_arguments.0); };
                    accepted = true;
                } else {
                    accepted |= jcall!(gameOver).retryClicked(self.state.clone(), dialogLayer.clone());
                }
                }
            }
            return self.inverted != accepted;
        }
        if ({ let java_field = jcall!(({ let java_field = jcall!(self.state).quests.clone(); java_field })).enabled.clone(); java_field }) && (({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = self.r#type.starts_with(&String::from("InventoryUI::")) || self.r#type.starts_with(&String::from("Objectives::")); java_value }) || self.r#type.starts_with(&String::from("ObjectiveMarker::")); java_value }) || self.r#type.starts_with(&String::from("PauseMenu::PauseDialog::")); java_value }) || (self.r#type == String::from("Inventories::SetItemCount")); java_value }) || (self.r#type == String::from("Inventories::SetIsItemEquipped")); java_value }) || (self.r#type == String::from("Inventories::RemoveItem"))) {
            return self.inverted != jcall!(({ let java_field = jcall!(self.state).quests.clone(); java_field })).process(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.r#type.clone());
        }
        if self.r#type.starts_with(&String::from("CharacterSelector::CharacterSelector::")) {
            { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            let mut operation: String = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string();
            let mut matched: bool = false;
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().characterSelector.clone(); java_field }), &crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    matched |= jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().characterSelector.clone(); java_field })).process(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), layer.clone(), operation.clone());
                }
                }
            }
            return self.inverted != matched;
        }
        if self.r#type.starts_with(&String::from("WeaponHUD::WeaponHUD::")) {
            return self.weaponHud();
        }
        if self.r#type.starts_with(&String::from("UpgradePicker::UpgradePicker::")) {
            return self.upgradePicker();
        }
        if self.r#type.starts_with(&String::from("DialogueBox::DialogueBox::")) {
            return self.dialogueBox();
        }
        if (self.r#type == String::from("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return self.transition(true);
        }
        if (self.r#type == String::from("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return self.transition(false);
        }
        if self.r#type.starts_with(&String::from("Shop::ShopDialog::")) || self.r#type.starts_with(&String::from("Shop::CurrencyCounter::")) {
            return self.inventory();
        }
        if (self.r#type == String::from("FloatingText::FloatingText::SetText")) {
            { let java_arguments = (self.p(0), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            if jcall!(self.selection).isEmpty() {
                return false;
            }
            let mut label: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = ({ let java_receiver = self.selection.clone(); let java_arguments = (jcall!(self.selection).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            jcall!(label).as_GDGameLayer_mut().floatingLabel = self.s(2);
            { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (label.clone(), String::from("Notice"), false, { let java_argument = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(label)) }) as f64) - self.noticeDistance; java_argument }, String::from("easeOutQuad"), jcall!(self.state).sceneTime(), (((1000.0 * self.noticeSeconds)) as i64), true,); jcall!(java_receiver).start(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
            return true;
        }
        if self.r#type.starts_with(&String::from("SettingsDialog::")) || self.r#type.starts_with(&String::from("PauseMenu::PauseDialog::")) {
            return self.dialog();
        }
        if self.r#type.starts_with(&String::from("TitleMenu::TitleMenu::")) {
            let mut name: String = self.p(0);
            { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            let mut check: bool = self.r#type.ends_with(&String::from("::WasAnyButtonClicked"));
            let mut clicked: bool = false;
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                let mut menu: Option<Rc<RefCell<GDTitleMenu>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().titleMenu.clone(); java_field }).clone();
                if match (&menu, &crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    continue;
                }
                if check && jcall!(menu).input(self.state.clone(), layer.clone()) {
                    { let java_receiver = ({ let java_field = jcall!(self.state).titleClicks.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(name.clone()), crate::java_into_object(jcall!(menu).clicked()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    clicked = true;
                } else if self.r#type.ends_with(&String::from("::SetButtonEnabled")) {
                    { let java_receiver = menu.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, ({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(2)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(2)); java_value }),); jcall!(java_receiver).enable(java_arguments.0, java_arguments.1); };
                } else if self.r#type.ends_with(&String::from("::ShowMenu")) || self.r#type.ends_with(&String::from("::HideMenu")) {
                    { let java_receiver = menu.clone(); let java_arguments = (layer.clone(), self.r#type.ends_with(&String::from("::ShowMenu")),); jcall!(java_receiver).show(java_arguments.0, java_arguments.1); };
                }
                }
            }
            if check && !clicked {
                jcall!(({ let java_field = jcall!(self.state).titleClicks.clone(); java_field })).remove(crate::java_into_object(name.clone()));
            }
            return !check || self.inverted != clicked;
        }
        if (self.choiceBounds.len() as i32) > 0 {
            { let java_arguments = (self.choiceName.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut choice: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if jcall!(self.state).choiceClicked(choice.clone(), self.choiceBounds.clone()) {
                    return !self.inverted;
                }
                }
            }
            return self.inverted.clone();
        }
        if (String::from("RTSUnitSelection::IsSelected") == self.r#type.clone()) || (String::from("RTSUnitSelection::IsPreSelected") == self.r#type.clone()) {
            { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            let mut pending: bool = self.r#type.ends_with(&String::from("::IsPreSelected"));
            for mut unit in (picked).clone() {
                if !crate::java::lang::JavaSelf::java_is_null(&(unit)) && jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(unit.clone())) {
                    return self.inverted != jcall!(({ let java_field = jcall!(self.state).unitSelection.clone(); java_field })).contains(unit.clone(), pending.clone());
                }
            }
            for i in (0..{ let java_bound = jcall!(self.selection).size(); java_bound }) {
                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                if index >= 0 && i != index {
                    continue;
                }
                if self.inverted != jcall!(({ let java_field = jcall!(self.state).unitSelection.clone(); java_field })).contains(candidate.clone(), pending.clone()) {
                    return true;
                }
            }
            return false;
        }
        if (self.r#type == String::from("TileMapTools::TileIdAtObject")) {
            return self.gridCell();
        }
        if self.sceneConditionArguments >= 0 {
            return self.evaluateSceneCondition(index.clone(), picked.clone());
        }
        let mut name: String = self.p(0);
        match self.r#type {
            switch_value if switch_value == String::from("ObjectSlicer::SliceObjectIntoPieces") => {
                return self.sliceObjects(picked.clone());
            }
            switch_value if switch_value == String::from("CreateByName") => {
                {
                    let mut requested: String = self.s(2);
                    if !jcall!(self.namedObjects).containsKey(crate::java_into_object(requested.clone())) {
                        return false;
                    }
                    let mut created: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDExtensionObjectList>>>>(jcall!(self.namedObjects).get(crate::java_into_object(requested.clone())))).create(self.state.clone(), { let java_argument = ((self.n(3)) as i32); java_argument }, { let java_argument = ((self.n(4)) as i32); java_argument }, self.s(5));
                    self.pick(picked.clone(), created.clone());
                    return true;
                }
            }
            switch_value if switch_value == String::from("TileMapTools::SnapOnTile") || switch_value == String::from("TileMapTools::SetTileIdAtObject") || switch_value == String::from("TileMapTools::RemoveTileAtObject") => {
                return self.gridCell();
            }
            switch_value if switch_value == String::from("RTSUnitSelection::RTSUnitSelection") => {
                {
                    if (self.selectionBoxes.len() as i32) == 0 {
                        return false;
                    }
                    let mut boxes: Option<Rc<RefCell<GDExtensionObjectList>>> = self.selectionBoxes[(0) as usize].clone();
                    if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(boxes).instances.clone(); java_field }))) }) == 0 {
                        { let java_receiver = boxes.clone(); let java_arguments = (self.state.clone(), 0, 0, self.s(3),); jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                    }
                    let mut painter: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(boxes).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                    jcall!(({ let java_field = jcall!(painter).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ((self.n(4)) as i32);
                    { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(painter)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(painter)) }; java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(painter).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(painter), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(self.state).updateDepth(painter.clone());
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    { let java_receiver = ({ let java_field = jcall!(self.state).unitSelection.clone(); java_field }).clone(); let java_arguments = (self.state.clone(), self.selection.clone(), painter.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, { let java_argument = jcall!(self.util).MouseY(); java_argument }, { let java_argument = self.p(7); java_argument }, { let java_argument = self.p(5); java_argument }, self.p(6), self.boxColor.clone(),); jcall!(java_receiver).update(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8); };
                    return true;
                }
            }
            switch_value if switch_value == String::from("RoomBasedCameraMovement::ActiveRoomChanged") => {
                return self.inverted != ({ let java_field = jcall!(({ let java_field = jcall!(self.state).roomCamera.clone(); java_field })).changed.clone(); java_field });
            }
            switch_value if switch_value == String::from("RoomBasedCameraMovement::IsCameraMoving") => {
                return self.inverted != ({ let java_field = jcall!(({ let java_field = jcall!(self.state).roomCamera.clone(); java_field })).moving.clone(); java_field });
            }
            switch_value if switch_value == String::from("RoomBasedCameraMovement::IsCameraZooming") => {
                return self.inverted != ({ let java_field = jcall!(({ let java_field = jcall!(self.state).roomCamera.clone(); java_field })).zooming.clone(); java_field });
            }
            switch_value if switch_value == String::from("RoomBasedCameraMovement::MoveCameraToActiveRoom") => {
                {
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    let mut triggers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), triggers.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(triggers).isEmpty() {
                        return false;
                    }
                    { let java_receiver = ({ let java_field = jcall!(self.state).roomCamera.clone(); java_field }).clone(); let java_arguments = (self.state.clone(), self.selection.clone(), { let java_argument = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(triggers).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, { let java_argument = self.n(7); java_argument }, { let java_argument = jcall!(self.util).SceneWindowWidth(); java_argument }, { let java_argument = jcall!(self.util).SceneWindowHeight(); java_argument },); jcall!(java_receiver).follow(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8, java_arguments.9); };
                    return true;
                }
            }
            switch_value if switch_value == String::from("Noise::Create") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noiseFrequencies.clone(); java_field }).clone(); let java_arguments = (self.s(1), 1.0,); jcall!(java_receiver).putIfAbsent(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("Noise::SetSeed") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noise.clone(); java_field }).clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).setSeed(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("Noise::SetFrequency") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noiseFrequencies.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.s(2)); java_argument }, crate::java_into_object(self.n(1)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("Noise::SetOctaves") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noiseOctaves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.s(2)); java_argument }, { let java_argument = crate::java_into_object(((1) as i32).max((((self.n(1)) as i32)) as i32)); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("Noise::SetPersistence") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noisePersistence.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.s(2)); java_argument }, crate::java_into_object(self.n(1)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("Noise::SetLacunarity") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).noiseLacunarity.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.s(2)); java_argument }, crate::java_into_object(self.n(1)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("Checkpoints::SaveCheckpoint") || switch_value == String::from("Checkpoints::CheckpointExist") || switch_value == String::from("Checkpoints::LoadCheckpoint") => {
                {
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    let mut save: bool = self.r#type.ends_with(&String::from("::SaveCheckpoint"));
                    let mut exists: bool = self.r#type.ends_with(&String::from("::CheckpointExist"));
                    if jcall!(self.selection).isEmpty() {
                        return exists && self.inverted;
                    }
                    let mut key: String = self.s((if save { 4 } else { (if exists { 2 } else { 3 }) }));
                    let mut horizontal: String = format!("{}{}", String::from("__Checkpoints.Position.X"), key);
                    let mut vertical: String = format!("{}{}", String::from("__Checkpoints.Position.Y"), key);
                    if save {
                        let mut x: f64 = self.n(2);
                        let mut y: f64 = self.n(3);
                        let mut selectedOwner: bool = false;
                        {
                            let java_iterable = (self.context).clone();
                            let java_iterator = jcall!(java_iterable).iterator();
                            while jcall!(java_iterator).hasNext() {
                                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                            if jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(candidate.clone())) {
                                selectedOwner = true;
                                break;
                            }
                            }
                        }
                        {
                            let java_list = (self.selection).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            if selectedOwner && !match (&owner, &{ let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                                continue;
                            }
                            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), horizontal.clone(), crate::java_into_object(x.clone()));
                            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), vertical.clone(), crate::java_into_object(y.clone()));
                            }
                        }
                        return true;
                    }
                    let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!({ let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) }).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                    let mut present: bool = ({ let java_value = jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), horizontal.clone()); java_value }) && jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), vertical.clone());
                    if exists {
                        return self.inverted != present;
                    }
                    if !present && (({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(4)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(4)); java_value })) {
                        return true;
                    }
                    let mut x: i32 = (if present { ((self.numericVariable(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), horizontal.clone())) as i32) } else { 0 });
                    let mut y: i32 = (if present { ((self.numericVariable(crate::java::lang::JavaSelf::java_box_reference(owner.clone()), vertical.clone())) as i32) } else { 0 });
                    let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), targets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (targets).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        { let java_arguments = (x.clone(), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(target)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(target), java_arguments.0, java_arguments.1, java_arguments.2) };
                        jcall!(target).updateGDObject(0_i64.clone());
                        }
                    }
                    return true;
                }
            }
            switch_value if switch_value == String::from("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject") => {
                {
                    let mut copies: Option<Rc<RefCell<GDExtensionObjectList>>> = { let java_object = ({ let java_receiver = self.namedObjects.clone(); let java_arguments = (crate::java_into_object(self.p(1)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<GDExtensionObjectList>>>>().cloned().expect("ClassCastException")) };
                    if crate::java::lang::JavaSelf::java_is_null(&(copies)) {
                        return false;
                    }
                    { let java_receiver = copies.clone(); let java_arguments = (self.state.clone(), { let java_argument = ((self.n(2)) as i32); java_argument }, { let java_argument = ((self.n(3)) as i32); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, { let java_argument = self.n(7); java_argument }, { let java_argument = self.s(8); java_argument }, { let java_argument = self.s(9); java_argument }, ((self.n(10)) as i32),); jcall!(java_receiver).createGrid(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8, java_arguments.9); };
                    return true;
                }
            }
            switch_value if switch_value == String::from("RectangularFloodFill::RectangularFloodFill") => {
                {
                    if (self.floodTiles.len() as i32) == 0 {
                        return false;
                    }
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut rectangle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        { let java_receiver = self.floodTiles[(0) as usize].clone(); let java_arguments = (self.state.clone(), ({ let java_field = jcall!(rectangle).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.s(5); java_argument }, ((self.n(6)) as i32),); jcall!(java_receiver).fill(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                        }
                    }
                    return true;
                }
            }
            switch_value if switch_value == String::from("ChatBubble::ChatBubble::DrawChatBubble") || switch_value == String::from("ChatBubble::ChatBubble::DrawChatBubbleWithNameTag") => {
                { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(self.selection).isEmpty() || match (&self.bubble, &crate::org::allbinary::game::layer::GDChatBubble::GDChatBubble_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    return false;
                }
                { let java_receiver = self.bubble.clone(); let java_arguments = ({ let java_argument = ((self.n(2)) as i32); java_argument }, { let java_argument = ((self.n(3)) as i32); java_argument }, { let java_argument = self.bubbleString(0); java_argument }, self.bubbleString(1),); jcall!(java_receiver).update(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                return true;
            }
            switch_value if switch_value == String::from("SpriteMasking::Mask") => {
                let mut masks: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), masks.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(masks).isEmpty() {
                    return false;
                }
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut masked: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    { let java_receiver = masked.clone(); let java_arguments = ({ let java_argument = jcall!(masks).get(0); java_argument }, self.maskAnchorX.clone(), self.maskAnchorY.clone(),); jcall!(java_receiver).clipToSprite(java_arguments.0, java_arguments.1, java_arguments.2); };
                    }
                }
                return !jcall!(self.selection).isEmpty();
            }
            switch_value if switch_value == String::from("SpriteMasking::MaskWithShapePainter") => {
                let mut painters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), painters.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(painters).isEmpty() {
                    return false;
                }
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut masked: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    jcall!(masked).as_GDGameLayer_mut().fieldMask = { let java_value = (({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(painters).get(0))).as_GDGameLayer_mut().field.clone(); java_field })).clone(); java_value }.clone();
                    }
                }
                return !jcall!(self.selection).isEmpty();
            }
            switch_value if switch_value == String::from("CurvedMovement::CreatePathFromSvg") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, self.s(2),); jcall!(java_receiver).create(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("CurvedMovement::ScalePath") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, { let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).scale(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("SetSceneVariableAsBoolean") => {
                let mut sceneFlag: bool = self.p(1).eq_ignore_ascii_case("true");
                if ({ let java_value = jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone()); java_value }) && crate::java::lang::Number::java_is_number(&(jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone()))) {
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone(), crate::java_into_object((if sceneFlag { 1 } else { 0 })));
                } else {
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone(), crate::java_into_object(sceneFlag.clone()));
                }
                return true;
            }
            switch_value if switch_value == String::from("SceneVariableAsBoolean") => {
                let mut flagValue: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone());
                let mut actualFlag: bool = (if crate::java::lang::Number::java_is_number(&(flagValue)) { crate::java::lang::Number::java_number_double(&(((flagValue).clone() /* as Number */))) != 0.0 } else { jcall!(true).equals(flagValue.clone()) });
                return self.inverted != (actualFlag == ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }));
            }
            switch_value if switch_value == String::from("ToggleSceneVariableAsBoolean") => {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone(),); self.toggle(java_arguments.0, java_arguments.1) };
                return true;
            }
            switch_value if switch_value == String::from("ToggleGlobalVariableAsBoolean") => {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone(),); self.toggle(java_arguments.0, java_arguments.1) };
                return true;
            }
            switch_value if switch_value == String::from("PushNumber") || switch_value == String::from("SceneVariablePushNumber") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object((if (self.r#type == String::from("PushNumber")) { self.owner(name.clone()) } else { crate::java_into_object(self.scene.clone()) })); java_argument }, name.clone(), 0, self.n(1), true,); jcall!(java_receiver).resize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                return true;
            }
            switch_value if switch_value == String::from("GlobalVariablePushString") || switch_value == String::from("PushString") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object((if (self.r#type == String::from("GlobalVariablePushString")) { crate::java_into_object(self.game.clone()) } else { self.owner(name.clone()) })); java_argument }, name.clone(), self.s(1),); jcall!(java_receiver).pushString(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("ArrayTools::AppendAll") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), { let java_argument = self.p(1); java_argument }, self.p(2),); jcall!(java_receiver).appendAll(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("ArrayTools::ObjectShuffle") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut targetLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(targetLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), self.p(2), true,); jcall!(java_receiver).reorder(java_arguments.0, java_arguments.1, java_arguments.2); };
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("ArrayTools::Shuffle") || switch_value == String::from("ArrayTools::Sort") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), { let java_argument = self.p(1); java_argument }, { let java_argument = (self.r#type == String::from("ArrayTools::Shuffle")); java_argument },); jcall!(java_receiver).reorder(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("VariableClearChildren") || switch_value == String::from("ClearVariableChildren") => {
                let mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(name.clone());
                let mut children: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(owner.clone(), name.clone());
                if (children).is_some() /* instanceof  */ {
                    jcall!(self.variables).set(owner.clone(), name.clone(), crate::java_into_object(vec![vec![String::new(); (0) as usize]; (0) as usize]));
                } else if !crate::java::lang::JavaSelf::java_is_null(&(children)) && crate::java::lang::Object::java_object_is_array(&(children)) {
                    { let java_receiver = self.variables.clone(); let java_arguments = (owner.clone(), name.clone(), crate::java_into_object(Array::newInstance({ let java_argument = jcall!(std::any::type_name_of_val(&children)).getComponentType(); java_argument }, 0)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                } else if (children).is_some() /* instanceof HashMap */ {
                    jcall!(({ let java_object = (children).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>().expect("ClassCastException").clone() }) })).clear();
                }
                return true;
            }
            switch_value if switch_value == String::from("SceneVariableRemoveAt") || switch_value == String::from("GlobalVariableRemoveAt") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object((if (self.r#type == String::from("GlobalVariableRemoveAt")) { self.game.clone() } else { self.scene.clone() })); java_argument }, name.clone(), ((self.n(1)) as i32),); jcall!(java_receiver).removeAt(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("SceneVariableChildCount") => {
                return self.inverted != { let java_arguments = (((jcall!(self.variables).count(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), name.clone())) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("RemoveVariableAt") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, name.clone(), ((self.n(1)) as i32), 0.0, false,); jcall!(java_receiver).resize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                return true;
            }
            switch_value if switch_value == String::from("VariableRemoveChild") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, name.clone(), self.s(1),); jcall!(java_receiver).removeChild(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("VariableChildExists2") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, format!("{}{}", format!("{}{}", name, String::from(".")), self.s(1)),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("VariableChildCount") => {
                return self.inverted != { let java_arguments = ({ let java_argument = (({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(name.clone())), name.clone(),); let java_result = jcall!(java_receiver).count(java_arguments.0, java_arguments.1); java_result }) as f64); java_argument }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CompareArgumentAsNumber") => {
                return self.inverted != { let java_arguments = ({ let java_arguments = (GDInstructionOperands::unquote(name.clone()),); self.number(java_arguments.0) }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CopyVariableToArgument") || switch_value == String::from("CopyVariableToArgument2") => {
                return { let java_arguments = (name.clone(), { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) },); self.copyToArgument(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CopyArgumentToVariable2") => {
                let mut key: String = GDInstructionOperands::unquote(name.clone());
                if !jcall!(self.arguments).containsKey(crate::java_into_object(key.clone())) {
                    return false;
                }
                let mut destination: String = { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) };
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(destination.clone())); java_argument }, destination.clone(), { let java_argument = crate::java_into_object(GDInstruction::copyValue({ let java_argument = crate::java_into_object(jcall!(self.arguments).get(crate::java_into_object(key.clone()))); java_argument })); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("SendAsyncRequest") => {
                { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(0); java_argument }, { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = self.p(4); java_argument }, self.p(5), vec![None; (0) as usize],); jcall!(java_receiver).request(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                return true;
            }
            switch_value if switch_value == String::from("UnloadFile") => {
                { let java_receiver = self.state.clone(); let java_arguments = (self.s(0),); jcall!(java_receiver).unloadStorage(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("SpatialSound::SetSoundPosition") => {
                { let java_receiver = self.game.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, self.n(4),); jcall!(java_receiver).positionSound(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                return true;
            }
            switch_value if switch_value == String::from("SpatialSound::SetListenerPosition") => {
                { let java_receiver = self.game.clone(); let java_arguments = ({ let java_argument = self.n(0); java_argument }, { let java_argument = self.n(1); java_argument }, self.n(2),); jcall!(java_receiver).moveListener(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("GlobalVariableAsBoolean") => {
                let mut globalFlag: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone());
                let mut activeFlag: bool = (if crate::java::lang::Number::java_is_number(&(globalFlag)) { crate::java::lang::Number::java_number_double(&(((globalFlag).clone() /* as Number */))) != 0.0 } else { jcall!(true).equals(globalFlag.clone()) });
                return self.inverted != (activeFlag == ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }));
            }
            switch_value if switch_value == String::from("SetGlobalVariableAsBoolean") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone(), { let java_argument = crate::java_into_object(self.p(1).eq_ignore_ascii_case("true")); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("GlobalVolume") => {
                return self.inverted != { let java_arguments = (jcall!(self.game).masterVolume(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Toolbar::SelectedTool") => {
                return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((({ let java_field = jcall!(self.state).selectedTool.clone(); java_field }).cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value });
            }
            switch_value if switch_value == String::from("Toolbar::SetTool") => {
                jcall!(self.state).selectedTool = self.s(2);
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut button: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    { let java_receiver = self.state.clone(); let java_arguments = (button.clone(), crate::java_object_equals(&crate::java_into_object((({ let java_field = jcall!(self.state).selectedTool.clone(); java_field })).clone()), &({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(button).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("BuildingName")); java_argument })),); jcall!(java_receiver).setSwitch(java_arguments.0, java_arguments.1); };
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("Toolbar::UpdateToolSelection") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut button: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if jcall!(self.state).justSwitched(button.clone(), true) {
                        {
                            let java_list = (self.selection).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut otherButton: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            if !match (&otherButton, &button) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                                jcall!(self.state).setSwitch(otherButton.clone(), false);
                            }
                            }
                        }
                        break;
                    }
                    }
                }
                jcall!(self.state).selectedTool = String::from("None");
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut button: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if jcall!(self.state).checked(button.clone()) {
                        jcall!(self.state).selectedTool = ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(button).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("BuildingName")); java_argument }).to_string();
                        break;
                    }
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("SetGlobalVolume") || switch_value == String::from("ModGlobalVolume") => {
                { let java_receiver = self.game.clone(); let java_arguments = ({ let java_arguments = (jcall!(self.game).masterVolume(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setMasterVolume(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("SetSoundChannelPitch") || switch_value == String::from("SetSoundChannelVolume") || switch_value == String::from("SetMusicChannelVolume") || switch_value == String::from("ModVolumeMusicCanal") || switch_value == String::from("ModPitchMusicChannel") || switch_value == String::from("ModPlayingOffsetMusicChannel") || switch_value == String::from("ModPlayingOffsetSoundChannel") => {
                return self.adjustAudioChannel();
            }
            switch_value if switch_value == String::from("SoundChannelPlayingOffset") || switch_value == String::from("MusicChannelPlayingOffset") => {
                let mut playback: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = jcall!(((if (String::from("SoundChannelPlayingOffset") == self.r#type.clone()) { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone() } else { ({ let java_field = jcall!(self.game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone() }))).get(((self.n(1)) as i32));
                return self.inverted != { let java_arguments = ((if crate::java::lang::JavaSelf::java_is_null(&(playback)) { ((0) as f64) } else { ((jcall!(({ let java_field = jcall!(playback).player.clone(); java_field })).getMediaTime()) as f64) / 1000000.0 }), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("SoundChannelPitch") => {
                return self.inverted != { let java_arguments = ({ let java_argument = GDGlobals::pitch({ let java_argument = { let java_receiver = ({ let java_field = jcall!(self.game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(((self.n(1)) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }; java_argument }); java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("StopSoundChannel") => {
                { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).stopSoundChannel(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("StopMusicChannel") => {
                { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).stopMusicChannel(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("UnloadAllAudio") => {
                jcall!(self.game).unloadAllAudio(self.channels.clone());
                return true;
            }
            switch_value if switch_value == String::from("MusicPlaying") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).musicPlaying(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("MusicPaused") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).musicPaused(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SoundChannelVolume") => {
                {
                    let mut channel: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = { let java_object = ({ let java_receiver = ({ let java_field = jcall!(self.game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(((self.n(1)) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>>>().cloned().expect("ClassCastException")) };
                    return self.inverted != { let java_arguments = ((if crate::java::lang::JavaSelf::java_is_null(&(channel)) { ((0) as f64) } else { ((({ let java_field = jcall!(channel).volume.clone(); java_field })) as f64) + ({ let java_field = jcall!(channel).volumeFraction.clone(); java_field }) }), 2,); self.matches(java_arguments.0, java_arguments.1) };
                }
            }
            switch_value if switch_value == String::from("MusicChannelVolume") || switch_value == String::from("MusicCanalVolume") => {
                let mut music: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = { let java_object = ({ let java_receiver = ({ let java_field = jcall!(self.game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(((self.n(1)) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>>>().cloned().expect("ClassCastException")) };
                return self.inverted != { let java_arguments = ((if crate::java::lang::JavaSelf::java_is_null(&(music)) { ((0) as f64) } else { ((({ let java_field = jcall!(music).volume.clone(); java_field })) as f64) + ({ let java_field = jcall!(music).volumeFraction.clone(); java_field }) }), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("FileSystem::MakeDirectory") || switch_value == String::from("FileSystem.MakeDirectory") => {
                {
                    let mut created: bool = jcall!(GDDirectories::GDDirectories::getInstance()).makeDirectory(self.s(0));
                    if !self.p(1).is_empty() {
                        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(1), crate::java_into_object((if created { crate::org::allbinary::game::canvas::GDDirectories::GDDirectories_OK.with(Clone::clone).clone() } else { crate::org::allbinary::game::canvas::GDDirectories::GDDirectories_ERROR.with(Clone::clone).clone() })),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    }
                    return created.clone();
                }
            }
            switch_value if switch_value == String::from("Screenshot::TakeScreenshot") => {
                jcall!(GDScreenshot::getInstance()).save(self.s(1));
                return true;
            }
            switch_value if switch_value == String::from("ShowLayer") || switch_value == String::from("HideLayer") => {
                { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, { let java_argument = (self.r#type == String::from("ShowLayer")); java_argument },); jcall!(java_receiver).setLayerVisible(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("LayerVisible") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).layerVisible(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SetWindowTitle") => {
                { let java_receiver = ({ let java_field = jcall!(ABToGBUtil::ABToGBUtil::getInstance()).abCanvas.clone(); java_field }).clone(); let java_arguments = (self.s(1),); jcall!(java_receiver).setTitle(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("SetAdaptGameResolutionAtRuntime") => {
                { let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = ({ let java_value = ({ let java_value = (String::from("yes") == self.p(1)); java_value }) || ({ let java_value = (String::from("oui") == self.p(1)); java_value }); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }); java_argument }, { let java_argument = (if (self.parameters.len() as i32) >= 4 { ((self.n(2)) as i32) } else { 0 }); java_argument }, (if (self.parameters.len() as i32) >= 4 { ((self.n(3)) as i32) } else { 0 }),); jcall!(java_receiver).setAdaptResolution(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("SetGameResolutionResizeMode") => {
                { let java_receiver = self.util.clone(); let java_arguments = (self.s(1),); jcall!(java_receiver).setResizeMode(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("HideCursor") || switch_value == String::from("CacheSouris") => {
                { let java_arguments = (false,); crate::org::allbinary::game::layout::GDPointer::GDPointerDyn::setVisible(jcall!(GDPointer::getInstance()), java_arguments.0) };
                return true;
            }
            switch_value if switch_value == String::from("ShowCursor") || switch_value == String::from("MontreSouris") => {
                { let java_arguments = (true,); crate::org::allbinary::game::layout::GDPointer::GDPointerDyn::setVisible(jcall!(GDPointer::getInstance()), java_arguments.0) };
                return true;
            }
            switch_value if switch_value == String::from("IsMouseInsideCanvas") => {
                return self.inverted != jcall!(self.util).mouseInsideCanvas();
            }
            switch_value if switch_value == String::from("CameraBorderLeft") => {
                return self.inverted != { let java_arguments = ({ let java_argument = (({ let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }) as f64); java_argument }, 3,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraBorderTop") => {
                return self.inverted != { let java_arguments = ({ let java_argument = (({ let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }) as f64); java_argument }, 3,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraBorderRight") => {
                return self.inverted != { let java_arguments = (((({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }; java_value }) + ({ let java_value = jcall!(self.util).SceneWindowWidth(); java_value })) as f64), 3,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraBorderBottom") => {
                return self.inverted != { let java_arguments = (((({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }; java_value }) + ({ let java_value = jcall!(self.util).SceneWindowHeight(); java_value })) as f64), 3,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraAngle") => {
                return self.inverted != { let java_arguments = ({ let java_argument = { let java_receiver = ({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field }).clone(); let java_arguments = (self.s(3), 0.0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }; java_argument }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("SetCameraAngle") || switch_value == String::from("RotateCamera") => {
                let mut angleLayer: String = self.s(3);
                let mut previousAngle: f64 = jcall!(({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field })).getOrDefault(angleLayer.clone(), 0.0);
                let mut angleValue: f64 = self.n(2);
                match self.p(1) {
                    switch_value if switch_value == String::from("+") => {
                        angleValue = previousAngle + angleValue;
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        angleValue = previousAngle - angleValue;
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        angleValue = previousAngle * angleValue;
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        if angleValue == 0.0 {
                            return false;
                        }
                        angleValue = previousAngle / angleValue;
                        
                    }
                    switch_value if switch_value == String::from("=") || switch_value == String::from("") => {
                        
                    }
                    _ => {
                        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", ({ let java_argument = format!("{}{}", String::from("Camera rotation operator "), self.p(1)); java_argument })));
                    }
                }
                jcall!(({ let java_field = jcall!(self.state).cameraAngles.clone(); java_field })).put(crate::java_into_object(angleLayer.clone()), crate::java_into_object(angleValue.clone()));
                return true;
            }
            switch_value if switch_value == String::from("SetGameResolutionSize") => {
                { let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, ((self.n(2)) as i32),); jcall!(java_receiver).setResolution(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("FollowObjectsWithCamera::FollowObjectsWithCamera") || switch_value == String::from("FollowObjectsWithCamera::FollowMultipleObjectsWithCamera") => {
                return self.followGroup();
            }
            switch_value if switch_value == String::from("CopyCameraSettings::CopyCameraSettings") => {
                return self.copyView();
            }
            switch_value if switch_value == String::from("TravelToRandomPositions::TravelToRandomPositions") => {
                return self.travel(index.clone(), picked.clone());
            }
            switch_value if switch_value == String::from("Tween::TweenSceneVariableNumber3") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (self.scene.clone(), self.variables.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = { let java_arguments = (self.p(2),); self.structurePath(java_arguments.0) }; java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = ((1000.0 * self.n(5)) as f64).round() as i64; java_argument },); jcall!(java_receiver).startSceneVariable(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                return true;
            }
            switch_value if switch_value == String::from("Tween::TweenCameraPosition") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (self.state.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = ({ let java_value = self.n(2); java_value }) - ((jcall!(self.util).SceneWindowWidth()) as f64) / 2.0; java_argument }, { let java_argument = ({ let java_value = self.n(3); java_value }) - ((jcall!(self.util).SceneWindowHeight()) as f64) / 2.0; java_argument }, { let java_argument = self.s(6); java_argument }, { let java_argument = ((self.n(5)) as f64).round() as i64; java_argument },); jcall!(java_receiver).startCamera(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                return true;
            }
            switch_value if switch_value == String::from("ZoomCamera") => {
                { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(2); java_argument }, self.n(1),); jcall!(java_receiver).setCameraZoom(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("SetCameraCenterX") => {
                return self.moveCamera(true);
            }
            switch_value if switch_value == String::from("SetCameraCenterY") => {
                return self.moveCamera(false);
            }
            switch_value if switch_value == String::from("ClampCamera") => {
                self.clampCamera();
                return true;
            }
            switch_value if switch_value == String::from("DragCameraWithPointer::DragCameraWithPointer") => {
                self.dragCamera();
                return true;
            }
            switch_value if switch_value == String::from("PauseMusicChannel") || switch_value == String::from("ResumeMusicChannel") || switch_value == String::from("RePlaySoundCanal") || switch_value == String::from("PauseSoundCanal") || switch_value == String::from("FadeMusicVolume") || switch_value == String::from("FadeSoundVolume") => {
                let mut channel: i32 = ((self.n(1)) as i32);
                if channel >= 0 {
                    { let java_receiver = self.state.clone(); let java_arguments = (self.game.clone(), channel.clone(), self.r#type.clone(), { let java_argument = ((self.n(2)) as i32); java_argument }, self.n(3),); jcall!(java_receiver).channel5(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                }
                return true;
            }
            switch_value if switch_value == String::from("MouseX") || switch_value == String::from("CursorX") => {
                return self.inverted != { let java_arguments = (({ let java_value = jcall!(self.util).MouseX(); java_value }) + ({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).cameraX.clone(); java_field }).clone(); let java_arguments = (self.s(3), 0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }; java_value }), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("MouseY") || switch_value == String::from("SourisY") => {
                return self.inverted != { let java_arguments = (({ let java_value = jcall!(self.util).MouseY(); java_value }) + ({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).cameraY.clone(); java_field }).clone(); let java_arguments = (self.s(3), 0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }; java_value }), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("SoundPaused") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).soundPaused(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SoundStopped") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.game.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).soundStopped(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SoundPlaying") => {
                let mut soundIndex: i32 = ((self.n(1)) as i32);
                return self.inverted != (({ let java_value = !jcall!(self.game).soundPaused(soundIndex.clone()); java_value }) && !jcall!(self.game).soundStopped(soundIndex.clone()));
            }
            switch_value if switch_value == String::from("VarScene") => {
                if name.contains(&String::from("[")) {
                    let mut reference: String = self.structurePath(name.clone());
                    let mut left: f64 = (if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), reference.clone()) { crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), reference.clone())).clone() /* as Number */))) } else { ((0) as f64) });
                    return self.inverted != self.matches(left.clone(), 1);
                }
            }
            switch_value if switch_value == String::from("NumberVariable") => {
                return self.inverted != { let java_arguments = (self.number(name.clone()), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("StringVariable") => {
                let mut stringField: String = (if name.contains(&String::from("].")) { self.structurePath(name.clone()) } else { name.clone() });
                let mut stringOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(stringField.clone());
                let mut currentText: String = (if jcall!(self.variables).has(stringOwner.clone(), stringField.clone()) { { let java_object = ({ let receiver = jcall!(self.variables).get(stringOwner.clone(), stringField.clone()); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } } } else { String::from("") });
                return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((currentText.cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value });
            }
            switch_value if switch_value == String::from("SetStringVariable") => {
                { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, { let java_argument = (if name.contains(&String::from("].")) { self.structurePath(name.clone()) } else { name.clone() }); java_argument }, crate::java_into_object(self.s(2)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("JSONToVariableStructure2") || switch_value == String::from("JSONToGlobalVariableStructure") => {
                let mut serialized: String = self.s(0);
                if serialized.is_empty() {
                    return false;
                }
                let mut parsed: Option<Rc<RefCell<JSONObject>>> = JSONObject::new1_String(serialized.clone());
                let mut destinationPath: String = self.p(1);
                let mut destinationOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object((if (self.r#type == String::from("JSONToVariableStructure2")) { self.scene.clone() } else { self.game.clone() }));
                if jcall!(self.variables).has(destinationOwner.clone(), destinationPath.clone()) {
                    { let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(self.variables).get(destinationOwner.clone(), destinationPath.clone())); java_argument }, parsed.clone(),); self.readStructure(java_arguments.0, java_arguments.1) };
                } else {
                    { let java_receiver = self.variables.clone(); let java_arguments = (destinationOwner.clone(), destinationPath.clone(), crate::java_into_object(self.jsonValue(crate::java::lang::JavaSelf::java_box_reference(parsed.clone()))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                return true;
            }
            switch_value if switch_value == String::from("ModVarGlobalTxt") => {
                let mut globalTextPath: String = self.structurePath(name.clone());
                let mut fieldDot: i32 = globalTextPath.find('.').map(|index| index as i32).unwrap_or(-1);
                let mut rootField: String = (if fieldDot > 0 { globalTextPath[(0) as usize..(fieldDot) as usize].to_string() } else { globalTextPath.clone() });
                if jcall!(({ let java_field = jcall!(self.game).as_GDGlobals_mut().implicitStructureStrings.clone(); java_field })).containsKey(crate::java_into_object(globalTextPath.clone())) || !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), rootField.clone()) {
                    { let java_receiver = ({ let java_field = jcall!(self.game).as_GDGlobals_mut().implicitStructureStrings.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(globalTextPath.clone()), crate::java_into_object(self.s(2)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    return true;
                }
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), globalTextPath.clone(), crate::java_into_object(self.s(2)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("ModVarGlobal") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone(), crate::java_into_object({ let java_arguments = ({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), name.clone(),); self.numericVariable(java_arguments.0, java_arguments.1) }, 1,); self.adjusted2(java_arguments.0, java_arguments.1) }),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("ModVarSceneTxt") => {
                let mut textPath: String = self.structurePath(name.clone());
                let mut textPrefix: String = (if ({ let java_value = (String::from("+") == self.p(1)); java_value }) && ({ let java_value = jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), textPath.clone()); java_value }) { ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), textPath.clone()); java_argument }).to_string() } else { String::from("") });
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), textPath.clone(), crate::java_into_object(format!("{}{}", textPrefix, self.s(2))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("ModVarScene") => {
                let mut numericPath: String = self.structurePath(name.clone());
                let mut next: f64 = self.n(2);
                let mut accumulate: bool = ({ let java_value = self.p(2).contains(&String::from("TimeDelta(")); java_value }) && (({ let java_value = (String::from("+") == self.p(1)); java_value }) || ({ let java_value = (String::from("-") == self.p(1)); java_value }));
                let mut stored: f64 = (if ({ let java_value = (String::from("=") == self.p(1)); java_value }) || !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), numericPath.clone()) { ((0) as f64) } else { crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), numericPath.clone())).clone() /* as Number */))) });
                let mut prior: f64 = (if accumulate { stored + jcall!(({ let java_field = jcall!(self.state).sceneFractions.clone(); java_field })).getOrDefault(numericPath.clone(), 0.0) } else { stored.clone() });
                let mut result: f64 = 0.0;
                match self.p(1) {
                    switch_value if switch_value == String::from("+") => {
                        result = prior + next;
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        result = prior - next;
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        result = prior * next;
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        result = prior / next;
                        
                    }
                    _ => {
                        result = next.clone();
                    }
                }
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), numericPath.clone(), crate::java_into_object(result.clone()));
                if ({ let java_value = self.p(2).contains(&String::from(".DraggableSliderControl::")); java_value }) || (({ let java_value = ({ let java_value = (String::from("=") == self.p(1)); java_value }) && (({ let java_value = self.p(2).contains(&String::from("/")); java_value }) || ({ let java_value = self.p(2).contains(&String::from("ExtendedMath::")); java_value })); java_value }) && result != ((result.clone()) as f64).round_ties_even()) {
                    jcall!(({ let java_field = jcall!(self.state).sliderNumbers.clone(); java_field })).put(crate::java_into_object(numericPath.clone()), crate::java_into_object(result.clone()));
                } else {
                    jcall!(({ let java_field = jcall!(self.state).sliderNumbers.clone(); java_field })).remove(crate::java_into_object(numericPath.clone()));
                }
                if accumulate {
                    let mut written: f64 = crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), numericPath.clone())).clone() /* as Number */)));
                    jcall!(({ let java_field = jcall!(self.state).sceneFractions.clone(); java_field })).put(crate::java_into_object(numericPath.clone()), crate::java_into_object(result - written));
                } else {
                    jcall!(({ let java_field = jcall!(self.state).sceneFractions.clone(); java_field })).remove(crate::java_into_object(numericPath.clone()));
                }
                return true;
            }
            switch_value if switch_value == String::from("SetNumberVariable") => {
                if name.contains(&String::from("].")) && name.find('[').map(|index| index as i32).unwrap_or(-1) > 0 {
                    let mut field: String = self.structurePath(name.clone());
                    let mut root: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(field.clone());
                    let mut priorChildValue: f64 = (if (String::from("=") == self.p(1)) { ((0) as f64) } else { self.numericVariable(root.clone(), field.clone()) });
                    { let java_receiver = self.variables.clone(); let java_arguments = (root.clone(), field.clone(), crate::java_into_object(self.adjusted2(priorChildValue.clone(), 1)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return true;
                }
                if ({ let java_value = (({ let java_value = name.contains(&String::from(".")) && !name.starts_with(&String::from("this.")); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, { let java_argument = name[(0) as usize..(name.find('.').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(); java_argument },); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value })); java_value }) || (({ let java_value = ({ let java_value = name.find('[').map(|index| index as i32).unwrap_or(-1) > 0; java_value }) && name.ends_with(&String::from("]")); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, { let java_argument = name[(0) as usize..(name.find('[').map(|index| index as i32).unwrap_or(-1)) as usize].to_string(); java_argument },); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value })) {
                    let mut path: String = self.structurePath(name.clone());
                    let mut variableOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(path.clone());
                    let mut oldValue: f64 = (if (String::from("=") == self.p(1)) { ((0) as f64) } else { self.numericVariable(variableOwner.clone(), path.clone()) });
                    { let java_receiver = self.variables.clone(); let java_arguments = (variableOwner.clone(), path.clone(), crate::java_into_object(self.adjusted2(oldValue.clone(), 1)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return true;
                }
                if ({ let java_value = (String::from("=") == self.p(1)); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(name.clone())), name.clone(),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value }) {
                    { let java_receiver = self.variables.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(self.owner(name.clone())); java_argument }, name.clone(), crate::java_into_object(self.n(2)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return true;
                }
                let mut previous: f64 = jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).getOrDefault(name.clone(), 0.0);
                let mut operand: f64 = self.n(2);
                match self.p(1) {
                    switch_value if switch_value == String::from("+") => {
                        jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(previous + operand));
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(previous - operand));
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(previous * operand));
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(previous / operand));
                        
                    }
                    _ => {
                        jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(operand.clone()));
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("PinchGesture::IsPinching") => {
                return self.inverted != jcall!(self.state).pinching();
            }
            switch_value if switch_value == String::from("TouchX") || switch_value == String::from("TouchY") => {
                let mut horizontal: bool = (self.r#type == String::from("TouchX"));
                return self.inverted != { let java_arguments = (((({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (((self.n(1)) as i32), horizontal.clone(),); let java_result = jcall!(java_receiver).touchCoordinate(java_arguments.0, java_arguments.1); java_result }; java_value }) + ((if horizontal { { let java_receiver = self.state.clone(); let java_arguments = (self.s(4),); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result } } else { { let java_receiver = self.state.clone(); let java_arguments = (self.s(4),); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result } }))) as f64), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("HasTouchEnded") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).ended(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SystemInfo::HasTouchScreen") => {
                let mut touchScreenFactory: Option<Rc<RefCell<TouchScreenFactory>>> = TouchScreenFactory::getInstance();
                return self.inverted != (({ let java_value = jcall!(touchScreenFactory).isTouch(); java_value }) && (({ let java_value = !jcall!(GDConfig::getInstance()).isFingerControls(); java_value }) || !match (&jcall!(touchScreenFactory).getTouchScreenType(), &({ let java_field = jcall!(TouchScreenTypesFactory::getInstance()).NOTOUCH.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }));
            }
            switch_value if switch_value == String::from("SystemInfo::IsPreview") => {
                return self.inverted.clone();
            }
            switch_value if switch_value == String::from("AnyKeyReleased") => {
                return self.inverted != jcall!(self.state).anyKeyReleased();
            }
            switch_value if switch_value == String::from("VoiceRecognition::StartListening") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field }).clone(); let java_arguments = (self.s(1),); jcall!(java_receiver).listen(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("VoiceRecognition::OnSuccess") => {
                return self.inverted != jcall!(({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field })).success();
            }
            switch_value if switch_value == String::from("VoiceRecognition::OnError") => {
                return self.inverted != jcall!(({ let java_field = jcall!(self.state).voiceRecognition.clone(); java_field })).failed();
            }
            switch_value if switch_value == String::from("Gamepads::C_Any_Button_pressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (((self.n(1)) as i32), String::from(""),); let java_result = jcall!(java_receiver).buttonHeld(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Gamepads::C_Button_released") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, self.s(2),); let java_result = jcall!(java_receiver).buttonReleased(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::StickForce") || switch_value == String::from("SpriteMultitouchJoystick::StickAngle") => {
                return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = ((self.n(3)) as i32); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("StickAngle")); java_argument },); let java_result = jcall!(java_receiver).touchStick(java_arguments.0, java_arguments.1, java_arguments.2); java_result }; java_argument }, { let java_argument = self.p(1); java_argument }, self.n(2)); java_value });
            }
            switch_value if switch_value == String::from("Gamepads::StickForce") => {
                return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = ((self.n(3)) as i32); java_argument }, self.s(4), false,); let java_result = jcall!(java_receiver).stick3(java_arguments.0, java_arguments.1, java_arguments.2); java_result }; java_argument }, { let java_argument = self.p(1); java_argument }, self.n(2)); java_value });
            }
            switch_value if switch_value == String::from("Gamepads::IsButtonJustPressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, self.s(2),); let java_result = jcall!(java_receiver).gamepadJustPressed(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Gamepads::C_any_button_released") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).anyGamepadButtonReleased(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = String::from("Left").eq_ignore_ascii_case(&self.s(2)); java_argument }, { let java_argument = jcall!(self.util).SceneWindowWidth(); java_argument },); let java_result = jcall!(java_receiver).touchBeganOnSide(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Player::IsSteppingOnFloor") => {
                {
                    let mut end: i32 = (self.parameters.len() as i32) - 1;
                    let mut animationIndex: i32 = self.p(end.clone()).parse::<i32>().unwrap();
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut player: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if ({ let java_value = !jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).grounded(player.clone()); java_value }) || !(self.p(animationIndex.clone()) == { let java_argument = { let java_receiver = ({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result }; java_argument }) {
                            continue;
                        }
                        let mut frame: i32 = { let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!({ let receiver = jcall!(player).getIndexedAnimationInterface(); receiver })) };
                        for i in (animationIndex + 1..end) {
                            if frame == ({ let java_value = self.p(i.clone()).parse::<i32>().unwrap(); java_value }) {
                                return !self.inverted;
                            }
                        }
                        }
                    }
                    return self.inverted.clone();
                }
            }
            switch_value if switch_value == String::from("MousePointerLock::RequestPointerLock") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).relativePointer.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); jcall!(java_receiver).request(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("MousePointerLock::ExitPointerLock") => {
                jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).exit();
                return true;
            }
            switch_value if switch_value == String::from("MousePointerLock::isPointerActuallyLocked") => {
                return self.inverted.clone();
            }
            switch_value if switch_value == String::from("MousePointerLock::isPointerLockUnavailable") => {
                return !self.inverted;
            }
            switch_value if switch_value == String::from("MousePointerLock::isPointerLocked") || switch_value == String::from("MousePointerLock::isEmulatingPointerLock") => {
                return self.inverted != jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).active();
            }
            switch_value if switch_value == String::from("MousePointerLock::IsMoving") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).relativePointer.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); jcall!(java_receiver).hover(java_arguments.0, java_arguments.1); };
                return self.inverted != (({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dx.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dy.clone(); java_field }) != 0.0);
            }
            switch_value if switch_value == String::from("MousePointerLock::MovementX") || switch_value == String::from("MousePointerLock::MovementY") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).relativePointer.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); jcall!(java_receiver).hover(java_arguments.0, java_arguments.1); };
                return self.inverted != { let java_arguments = ((if self.r#type.ends_with(&String::from("MovementX")) { ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dx.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dy.clone(); java_field }).clone() }), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("MousePointerLock::TouchSpeedFactor") => {
                return self.inverted != { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).touchSpeed.clone(); java_field }).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("MousePointerLock::SetMovementX") => {
                jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dx = { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dx.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                return true;
            }
            switch_value if switch_value == String::from("MousePointerLock::SetMovementY") => {
                jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dy = { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).dy.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                return true;
            }
            switch_value if switch_value == String::from("MousePointerLock::SetTouchSpeedFactor") => {
                jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).touchSpeed = { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(self.state).relativePointer.clone(); java_field })).touchSpeed.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                return true;
            }
            switch_value if switch_value == String::from("CursorMovement::CursorIsMoving") => {
                return self.inverted != { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).cursorMoving(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("CursorMovement::CursorStayStill") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = jcall!(self.util).MouseX(); java_argument }, { let java_argument = jcall!(self.util).MouseY(); java_argument }, self.n(1),); let java_result = jcall!(java_receiver).cursorStill(java_arguments.0, java_arguments.1, java_arguments.2); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Gamepads::C_Controller_X_is_connected") => {
                return self.inverted != !{ let java_receiver = self.state.clone(); let java_arguments = (((self.n(1)) as i32),); let java_result = jcall!(java_receiver).gamepadType(java_arguments.0); java_result }.is_empty();
            }
            switch_value if switch_value == String::from("Gamepads::C_Controller_type") => {
                {
                    let mut controllerPlayer: f64 = self.n(1);
                    let mut controllerType: String = self.s(2);
                    if controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != ((((controllerPlayer) as i32)) as f64) || controllerType.is_empty() {
                        return self.inverted.clone();
                    }
                    let mut controllerName: String = jcall!(self.state).gamepadType(((controllerPlayer) as i32));
                    let mut length: i32 = (controllerType.chars().count() as i32);
                    for offset in (0..=(controllerName.chars().count() as i32) - length) {
                        if jcall!(controllerName).regionMatches(true, offset.clone(), controllerType.clone(), 0, length.clone()) {
                            return !self.inverted;
                        }
                    }
                    return self.inverted.clone();
                }
            }
            switch_value if switch_value == String::from("Gamepads::C_Axis_pushed") || switch_value == String::from("SpriteMultitouchJoystick::IsDirectionPushed4Way") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(3),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Gamepads::C_Button_pressed") => {
                if jcall!(self.state).gamepadCount() > 0 {
                    return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32); java_argument }, self.s(2),); let java_result = jcall!(java_receiver).buttonHeld(java_arguments.0, java_arguments.1); java_result }; java_value });
                }
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(2),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::IsButtonPressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(2),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("BackButton::onBackButtonPressed") => {
                return self.inverted != jcall!(self.state).justPressed(String::from("Escape"));
            }
            switch_value if switch_value == String::from("KeyFromTextPressed") || switch_value == String::from("KeyPressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("DeviceVibration::StartVibration") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).vibration.clone(); java_field }).clone(); let java_arguments = (((self.n(0)) as i32),); jcall!(java_receiver).start(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("DeviceVibration::StartVibrationPattern") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).vibration.clone(); java_field }).clone(); let java_arguments = (self.s(0),); jcall!(java_receiver).startPattern(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("SaveState::SetVariableSaveConfiguration") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.p(1); java_argument }, { let java_argument = ({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(2)); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value }); java_argument }, self.s(3),); jcall!(java_receiver).configure(java_arguments.0, java_arguments.1, java_arguments.2); };
                return true;
            }
            switch_value if switch_value == String::from("SaveState::SaveJustSucceeded") || switch_value == String::from("SaveState::SaveJustFailed") || switch_value == String::from("SaveState::LoadJustSucceeded") || switch_value == String::from("SaveState::LoadJustFailed") => {
                return self.inverted != { let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.r#type.starts_with(&String::from("SaveState::Save")); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("Succeeded")); java_argument }, jcall!(self.state).frameIndex(),); let java_result = jcall!(java_receiver).completed(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("SaveState::TimeSinceLastSave") || switch_value == String::from("SaveState::TimeSinceLastLoad") => {
                return self.inverted != { let java_arguments = ({ let java_receiver = ({ let java_field = jcall!(self.state).saves.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.r#type.ends_with(&String::from("Save")); java_argument }, jcall!(self.state).sceneTime(),); let java_result = jcall!(java_receiver).elapsed(java_arguments.0, java_arguments.1); java_result }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("DeviceSensors::ActivateOrientationListener") => {
                jcall!(self.state).listenForOrientation(true);
                return true;
            }
            switch_value if switch_value == String::from("DeviceSensors::DeactivateOrientationListener") => {
                jcall!(self.state).listenForOrientation(false);
                return true;
            }
            switch_value if switch_value == String::from("DeviceSensors::OrientationSensorActive") => {
                return self.inverted != jcall!(self.state).orientationActive();
            }
            switch_value if switch_value == String::from("DeviceVibration::StopVibration") => {
                jcall!(({ let java_field = jcall!(self.state).vibration.clone(); java_field })).stop();
                return true;
            }
            switch_value if switch_value == String::from("ResetTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); jcall!(java_receiver).resetTimer(java_arguments.0); };
                return true;
            }
            switch_value if switch_value == String::from("NoCollisionPoint") || switch_value == String::from("AnyCollisionPoint") => {
                {
                    let mut requireHit: bool = (self.r#type == String::from("AnyCollisionPoint"));
                    let mut pointX: f64 = self.n(1);
                    let mut pointY: f64 = self.n(2);
                    { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(candidate)) }; java_value }) && { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (candidate.clone(), { let java_argument = ((((pointX + self.originX * (((({ let java_field = jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32); java_argument }, ((((pointY + self.originY * (((({ let java_field = jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32),); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                            return self.inverted != requireHit;
                        }
                        }
                    }
                    return self.inverted == requireHit;
                }
            }
            switch_value if switch_value == String::from("NoCursorOnVisibleObject") || switch_value == String::from("NoCursorOnObject") || switch_value == String::from("CursorOnAny") => {
                let mut matchRequired: bool = (self.r#type == String::from("CursorOnAny"));
                let mut visibleOnly: bool = (self.r#type == String::from("NoCursorOnVisibleObject"));
                { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if visibleOnly && !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(candidate)) } {
                        continue;
                    }
                    if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(candidate)) }; java_value }) && { let java_receiver = self.state.clone(); let java_arguments = (candidate.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                        return self.inverted != matchRequired;
                    }
                    }
                }
                return self.inverted == matchRequired;
            }
            switch_value if switch_value == String::from("NoJoystickPressed") || switch_value == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed") => {
                { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut joystickPressed: bool = false;
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut joystick: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if jcall!(self.state).pressing(joystick.clone()) {
                        joystickPressed = true;
                        break;
                    }
                    }
                }
                return self.inverted != ((if (String::from("NoJoystickPressed") == self.r#type.clone()) { !joystickPressed } else { joystickPressed.clone() }));
            }
            switch_value if switch_value == String::from("MouseButtonFromTextPressed") || switch_value == String::from("SourisBouton") || switch_value == String::from("MouseButtonPressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).pointerDown1(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SwipeGesture::EnableSwipeDetection") => {
                jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).enabled = self.p(1).eq_ignore_ascii_case("true");
                if !({ let java_field = jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).enabled.clone(); java_field }) {
                    jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).active = false;
                }
                return true;
            }
            switch_value if switch_value == String::from("SwipeGesture::SetLayer") => {
                jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).layer = self.s(2);
                return true;
            }
            switch_value if switch_value == String::from("SwipeGesture::DrawSwipe") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if ({ let java_field = jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).active.clone(); java_field }) {
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut painter: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(painter).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                            let mut swipe: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Swipe>>> = ({ let java_field = jcall!(self.state).swipe.clone(); java_field }).clone();
                            jcall!(((({ let java_field = jcall!(painter).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } }))).draw(false, { let java_argument = ({ let java_field = jcall!(swipe).x.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(painter)) }; java_argument }, { let java_argument = ({ let java_field = jcall!(swipe).y.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(painter)) }; java_argument }, { let java_argument = ({ let java_field = jcall!(swipe).lastX.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(painter)) }; java_argument }, { let java_argument = ({ let java_field = jcall!(swipe).lastY.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(painter)) }; java_argument }, ((self.n(2)) as i32));
                        }
                        }
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("SwipeGesture::IsSwipeInProgress") => {
                return self.inverted != ({ let java_field = jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).active.clone(); java_field });
            }
            switch_value if switch_value == String::from("SwipeGesture::HasSwipeJustEnded") => {
                return self.inverted != (jcall!(self.state).frameIndex() == ({ let java_field = jcall!(({ let java_field = jcall!(self.state).swipe.clone(); java_field })).endFrame.clone(); java_field }));
            }
            switch_value if switch_value == String::from("SwipeGesture::SwipeDirection_4way") => {
                return self.inverted != ({ let java_value = { let java_receiver = ({ let java_field = jcall!(self.state).swipe.clone(); java_field }).clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).direction(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SwipeGesture::Distance") || switch_value == String::from("SwipeGesture::Duration") => {
                return self.inverted != { let java_arguments = ({ let java_receiver = ({ let java_field = jcall!(self.state).swipe.clone(); java_field }).clone(); let java_arguments = (self.r#type.clone(), jcall!(self.state).sceneTime(),); let java_result = jcall!(java_receiver).value(java_arguments.0, java_arguments.1); java_result }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("AnyKeyPressed") => {
                return self.inverted != jcall!(self.state).anyKeyPressed();
            }
            switch_value if switch_value == String::from("NbObjet") => {
                return self.inverted != { let java_arguments = ((({ let java_arguments = (name.clone(), (self.instanceFilters.len() as i32) > 0,); self.countInstances(java_arguments.0, java_arguments.1) }) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("KeyReleased") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).justReleased(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("MouseButtonReleased") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).pointerReleased(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Physics2::GravityY") => {
                jcall!(jcall!(self.state).physics()).changeGravityY(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)));
                return true;
            }
            switch_value if switch_value == String::from("Physics2::PrismaticJointLimitsEnabled") || switch_value == String::from("Physics2::PrismaticJointMotorEnabled") || switch_value == String::from("Physics2::RevoluteJointLimitsEnabled") || switch_value == String::from("Physics2::RevoluteJointMotorEnabled") || switch_value == String::from("Physics2::WheelJointMotorEnabled") => {
                return self.inverted != (({ let java_value = jcall!(jcall!(self.state).physics()).jointValue({ let java_argument = self.r#type[((String::from("Physics2::").chars().count() as i32)) as usize..].to_string(); java_argument }, ((self.n(2)) as i32)); java_value }) != 0.0);
            }
            switch_value if switch_value == String::from("Physics2::DistanceJointDampingRatio") || switch_value == String::from("Physics2::DistanceJointFrequency") || switch_value == String::from("Physics2::DistanceJointLength") || switch_value == String::from("Physics2::EnablePrismaticJointLimits") || switch_value == String::from("Physics2::EnablePrismaticJointMotor") || switch_value == String::from("Physics2::EnableRevoluteJointMotor") || switch_value == String::from("Physics2::EnableWheelJointMotor") || switch_value == String::from("Physics2::FrictionJointMaxForce") || switch_value == String::from("Physics2::FrictionJointMaxTorque") || switch_value == String::from("Physics2::GearJointRatio") || switch_value == String::from("Physics2::MotorJointAngularOffset") || switch_value == String::from("Physics2::MotorJointCorrectionFactor") || switch_value == String::from("Physics2::MotorJointMaxForce") || switch_value == String::from("Physics2::MotorJointMaxTorque") || switch_value == String::from("Physics2::MotorJointOffset") || switch_value == String::from("Physics2::MouseJointDampingRatio") || switch_value == String::from("Physics2::MouseJointFrequency") || switch_value == String::from("Physics2::MouseJointMaxForce") || switch_value == String::from("Physics2::PrismaticJointLimits") || switch_value == String::from("Physics2::PrismaticJointMaxMotorForce") || switch_value == String::from("Physics2::PrismaticJointMotorSpeed") || switch_value == String::from("Physics2::RevoluteJointLimits") || switch_value == String::from("Physics2::RevoluteJointMaxMotorTorque") || switch_value == String::from("Physics2::RopeJointMaxLength") || switch_value == String::from("Physics2::WeldJointDampingRatio") || switch_value == String::from("Physics2::WeldJointFrequency") || switch_value == String::from("Physics2::WheelJointDampingRatio") || switch_value == String::from("Physics2::WheelJointFrequency") || switch_value == String::from("Physics2::RevoluteJointMotorSpeed") || switch_value == String::from("Physics2::EnableRevoluteJointLimits") || switch_value == String::from("Physics2::WheelJointMaxMotorTorque") || switch_value == String::from("Physics2::WheelJointMotorSpeed") => {
                jcall!(jcall!(self.state).physics()).adjustJoint(self.r#type.clone(), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)));
                return true;
            }
            switch_value if switch_value == String::from("Physics2::Gravity") => {
                jcall!(jcall!(self.state).physics()).gravity({ let java_argument = self.n(2); java_argument }, self.n(3));
                return true;
            }
            switch_value if switch_value == String::from("Physics2::TimeScale") => {
                jcall!(jcall!(self.state).physics()).timeScale1(self.n(2));
                return true;
            }
            switch_value if switch_value == String::from("Physics2::JointReactionForce") => {
                return self.inverted != { let java_arguments = ({ let java_argument = jcall!(jcall!(self.state).physics()).reactionForce(((self.n(2)) as i32)); java_argument }, 3,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Physics2::MouseJointTarget") => {
                jcall!(jcall!(self.state).physics()).target({ let java_argument = ((self.n(2)) as i32); java_argument }, { let java_argument = self.n(3); java_argument }, self.n(4));
                return true;
            }
            switch_value if switch_value == String::from("Physics2::Remove joint") => {
                jcall!(jcall!(self.state).physics()).remove(((self.n(2)) as i32));
                return true;
            }
            switch_value if switch_value == String::from("HasAnyTouchOrMouseStarted") || switch_value == String::from("HasAnyTouchStarted") => {
                return self.inverted != ({ let java_field = jcall!(self.state).touchStarted.clone(); java_field });
            }
            switch_value if switch_value == String::from("KeyFromTextJustPressed") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).justPressed(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("SetBooleanVariable") => {
                if name.contains(&String::from(".")) {
                    let mut booleanOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(name.clone());
                    let mut current: bool = ({ let java_value = jcall!(self.variables).has(booleanOwner.clone(), name.clone()); java_value }) && { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(booleanOwner.clone(), name.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result };
                    { let java_receiver = self.variables.clone(); let java_arguments = (booleanOwner.clone(), name.clone(), crate::java_into_object((if (String::from("Toggle") == self.p(1)) { !current } else { self.p(1).eq_ignore_ascii_case("true") })),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                    return true;
                }
                { let java_receiver = ({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(name.clone()), crate::java_into_object((if self.p(1).eq_ignore_ascii_case("true") { 1.0 } else { 0.0 })),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("BooleanVariable") => {
                if name.contains(&String::from(".")) {
                    let mut booleanOwner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = self.owner(name.clone());
                    let mut current: bool = ({ let java_value = jcall!(self.variables).has(booleanOwner.clone(), name.clone()); java_value }) && { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(booleanOwner.clone(), name.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result };
                    return self.inverted != (current == ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }));
                }
                return self.inverted != (({ let java_value = (jcall!(({ let java_field = jcall!(self.state).eventNumbers.clone(); java_field })).getOrDefault(name.clone(), 0.0) != 0); java_value }) == ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }));
            }
            switch_value if switch_value == String::from("VarGlobalTxt") => {
                {
                    let mut variable: String = self.structurePath(name.clone());
                    let mut value: String = (if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), variable.clone()) { ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.game.clone()), variable.clone()); java_argument }).to_string() } else { jcall!(({ let java_field = jcall!(self.game).as_GDGlobals_mut().implicitStructureStrings.clone(); java_field })).getOrDefault(variable.clone(), String::from("")) });
                    return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((value.cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value });
                }
            }
            switch_value if switch_value == String::from("BuiltinCommonInstructions::CompareStrings") => {
                if name.ends_with(&String::from(".ObjectName()")) && jcall!(self.state).hasPointerInput() {
                    { let java_arguments = (name[(0) as usize..(({ let java_value = (name.chars().count() as i32); java_value }) - (String::from(".ObjectName()").chars().count() as i32)) as usize].to_string(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if ({ let java_value = (({ let java_value = jcall!(self.state).pressing(candidate.clone()); java_value }) || jcall!(self.state).clicked(candidate.clone())); java_value }) && ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((({ let java_field = jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value }) {
                            return !self.inverted;
                        }
                        }
                    }
                    return self.inverted.clone();
                }
                return self.inverted != ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((self.s(0).cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0); java_value });
            }
            switch_value if switch_value == String::from("TimerPaused") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).timerPaused(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("PauseTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (self.s(1), true,); jcall!(java_receiver).pauseTimer(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("UnPauseTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (self.s(1), false,); jcall!(java_receiver).pauseTimer(java_arguments.0, java_arguments.1); };
                return true;
            }
            switch_value if switch_value == String::from("RepeatEveryXSeconds::Repeat") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, self.n(2),); let java_result = jcall!(java_receiver).repeatEvery(java_arguments.0, java_arguments.1); java_result }; java_value });
            }
            switch_value if switch_value == String::from("Timer") => {
                return self.inverted != (({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(2),); let java_result = jcall!(java_receiver).timerSeconds(java_arguments.0); java_result }; java_value }) >= self.n(1));
            }
            switch_value if switch_value == String::from("KeyFromTextReleased") => {
                return self.inverted != ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).justReleased(java_arguments.0); java_result }; java_value });
            }
            switch_value if switch_value == String::from("CompareTimer") => {
                return self.inverted != { let java_arguments = ({ let java_argument = { let java_receiver = self.state.clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).timerSeconds(java_arguments.0); java_result }; java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Inventories::HasItem") => {
                let mut item: String = self.s(2);
                let mut itemCount: String = format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", String::from("Inventories."), self.s(1)), String::from(".")), item), String::from(".Count"));
                return self.inverted != (({ let java_value = ({ let java_value = !item.is_empty(); java_value }) && jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), itemCount.clone()); java_value }) && crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), itemCount.clone())).clone() /* as Number */))) > 0.0);
            }
            switch_value if switch_value == String::from("Inventories::AddItem") || switch_value == String::from("Inventories::RemoveItem") => {
                return jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>(jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone())))).processExtensionParams(vec![crate::java_into_object(String::from("")), crate::java_into_object(self.s(1)), crate::java_into_object(self.s(2))], vec![0; (3) as usize], vec![0_i64; (3) as usize], vec![0.0_f32; (3) as usize]);
            }
            switch_value if switch_value == String::from("Sticker::IsStuck") || switch_value == String::from("Sticker::Sticker::IsStuck") => {
                {
                    let mut first: i32 = (if (self.r#type == String::from("Sticker::IsStuck")) { 1 } else { 0 });
                    { let java_arguments = (self.p(first.clone()), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    let mut parents: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(first + 2), parents.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if self.resultNode >= 0 {
                        let mut matches: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
                        jcall!(matches).reset();
                        let mut found: bool = false;
                        {
                            let java_list = (self.selection).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            jcall!(matches).consider(child.clone());
                            let mut attached: bool = false;
                            {
                                let java_list = (parents).clone();
                                for java_index in 0..jcall!(java_list).size() {
                                    let mut parent: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                                if jcall!(self.state).attached(child.clone(), parent.clone()) {
                                    attached = true;
                                    break;
                                }
                                }
                            }
                            if attached != self.inverted {
                                jcall!(matches).include(child.clone());
                                found = true;
                            }
                            }
                        }
                        return found.clone();
                    }
                    {
                        let java_list = (self.selection).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        {
                            let java_list = (parents).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut parent: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            if jcall!(self.state).attached(child.clone(), parent.clone()) {
                                return !self.inverted;
                            }
                            }
                        }
                        }
                    }
                    return self.inverted.clone();
                }
            }
            switch_value if switch_value == String::from("Distance") => {
                if self.distanceTargets {
                    return self.selectDistanceTargets();
                }
                if self.resultNode >= 0 {
                    return self.objects(name.clone(), index.clone(), picked.clone());
                }
                { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut destinationsForDistance: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(1), destinationsForDistance.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut distanceLimit: f64 = self.n(2);
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut from: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(from)) } {
                        continue;
                    }
                    {
                        let java_list = (destinationsForDistance).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut to: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if match (&from, &to) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(to)) } {
                            continue;
                        }
                        let mut dx: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(to).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(from).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
                        let mut dy: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(to).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(from).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
                        if self.inverted != (((dx * dx + dy * dy) as f64).sqrt() < distanceLimit) {
                            self.pick(picked.clone(), from.clone());
                            return true;
                        }
                        }
                    }
                    }
                }
                return false;
            }
            switch_value if switch_value == String::from("LinkTools::LinkPathFinding::MoveTo") || switch_value == String::from("LinkTools::LinkPathFinding::ForgetPath") || switch_value == String::from("LinkTools::LinkPathFinding::HasReachedNode") || switch_value == String::from("LinkTools::LinkPathFinding::HasReachedDestination") || switch_value == String::from("LinkTools::LinkPathFinding::IsMoving") => {
                return self.inverted != GDLinkedGrid::GDLinkedGrid::pathAction(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string());
            }
            switch_value if switch_value == String::from("LinkTools::CanReach") => {
                return self.canReach(picked.clone());
            }
            switch_value if switch_value == String::from("LinkTools::CanReachWithMaxWeight") || switch_value == String::from("LinkTools::CanReachWithMaxLength") => {
                return self.inverted != GDLinkedGrid::GDLinkedGrid::reach(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.resultNode.clone(), (self.r#type == String::from("LinkTools::CanReachWithMaxWeight")));
            }
            switch_value if switch_value == String::from("Isometry::SnapObjectToIsometricVirtualGrid") => {
                return GDLinkedGrid::GDLinkedGrid::snap(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)));
            }
            switch_value if switch_value == String::from("LinkTools::LinkIsometricRectangularNeighbors") => {
                return GDLinkedGrid::GDLinkedGrid::linkIsometric(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)));
            }
            switch_value if switch_value == String::from("MinesweeperFunctions::CalculateGridNeighbors") => {
                return self.calculateGridNeighbors();
            }
            switch_value if switch_value == String::from("LinkTools::LinkHexagonalNeighbors") => {
                return self.linkHexagonalNeighbors(picked.clone());
            }
            switch_value if switch_value == String::from("LinkedObjects::PickObjectsLinkedTo") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut sources: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), sources.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if !jcall!(sources).isEmpty() && (picked.len() as i32) > 0 {
                    let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.sourceLayer(sources.clone());
                    jcall!(sources).clear();
                    jcall!(sources).add(crate::java::lang::JavaSelf::java_box_reference(source.clone()));
                }
                let mut linked: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
                jcall!(linked).reset();
                let mut foundLink: bool = false;
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    jcall!(linked).consider(candidate.clone());
                    {
                        let java_list = (sources).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if ({ let java_value = jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(source.clone())); java_value }) || jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(candidate.clone())) {
                            jcall!(linked).include(candidate.clone());
                            if !foundLink {
                                self.pick(picked.clone(), candidate.clone());
                            }
                            foundLink = true;
                            break;
                        }
                        }
                    }
                    }
                }
                return self.inverted != foundLink;
            }
            switch_value if switch_value == String::from("LinkedObjects::RemoveLinkBetween") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut linkedPartners: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), linkedPartners.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    {
                        let java_list = (linkedPartners).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut partner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(partner.clone()));
                        jcall!(({ let java_field = jcall!(partner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(source.clone()));
                        }
                    }
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("LinkedObjects::RemoveAllLinksOf") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                for mut selectedOwner in (picked).clone() {
                    if !crate::java::lang::JavaSelf::java_is_null(&(selectedOwner)) && jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(selectedOwner.clone())) {
                        jcall!(self.selection).clear();
                        jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(selectedOwner.clone()));
                        break;
                    }
                }
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut linkedOwner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    GDInstruction::unlinkAll(linkedOwner.clone());
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("RectangleMovement::MoveToNearestCorner") || switch_value == String::from("RectangleMovement::MoveAlongBorderOfObject") => {
                return self.followRectangleBorder(picked.clone());
            }
            switch_value if switch_value == String::from("LinkedObjects::LinkObjects") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if self.createdOrbitTarget && jcall!(self.selection).size() > 1 {
                    { let java_source = (self.selection).clone(); let java_start = 0; let java_end = jcall!(self.selection).size() - 1; assert!(java_start >= 0 && java_start <= java_end && java_end <= jcall!(java_source).size()); for i in (java_start..java_end).rev() { jcall!(java_source).removeIndex(i); } };
                }
                let mut partners: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), partners.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if (self.instanceFilters.len() as i32) > 0 && (picked.len() as i32) == 1 {
                    GDInstruction::restrictLinkSource(self.selection.clone(), picked[(0) as usize].clone());
                    GDInstruction::restrictLinkSource(partners.clone(), picked[(0) as usize].clone());
                }
                if self.nearestNode >= 0 && jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).containsKey(crate::java_into_object(self.nearestNode.clone())) {
                    let mut nearest: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).get(crate::java_into_object(self.nearestNode.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                    if jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(nearest.clone())) {
                        jcall!(self.selection).clear();
                        jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(nearest.clone()));
                    }
                    if jcall!(partners).contains(crate::java::lang::JavaSelf::java_box_reference(nearest.clone())) {
                        jcall!(partners).clear();
                        jcall!(partners).add(crate::java::lang::JavaSelf::java_box_reference(nearest.clone()));
                    }
                }
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    {
                        let java_list = (partners).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        GDInstruction::link(first.clone(), second.clone());
                        }
                    }
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("CharacterMovement::ChooseAnimationDirection") => {
                return { let java_arguments = (self.p(1), index.clone(), picked.clone(),); self.objects(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            switch_value if switch_value == String::from("PickRandomInstance") || switch_value == String::from("AjoutHasard") => {
                return { let java_arguments = ((if self.p(1).is_empty() { name.clone() } else { self.p(1) }), index.clone(), picked.clone(),); self.objects(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            switch_value if switch_value == String::from("ObjectStack::Contains") || switch_value == String::from("ObjectStack::ContainsAt") || switch_value == String::from("ObjectStack::HasOnTop") || switch_value == String::from("ObjectStack::ContainsBetween") => {
                return { let java_arguments = (self.p(3), index.clone(), picked.clone(),); self.objects(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            switch_value if switch_value == String::from("SnapToGrid::SnapObjectToVirtualGrid") => {
                return { let java_arguments = (self.p(1), index.clone(), picked.clone(),); self.objects(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            switch_value if switch_value == String::from("AjoutObjConcern") || switch_value == String::from("PickAllInstances") => {
                { let java_arguments = ((if self.p(1).is_empty() { name.clone() } else { self.p(1) }), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                return !self.inverted;
            }
            switch_value if switch_value == String::from("Raycaster3D::RaycastFromCameraCenter") => {
                return self.inverted != self.castViewRay(picked.clone());
            }
            switch_value if switch_value == String::from("SceneInstancesCount") => {
                return self.inverted != { let java_arguments = ((({ let java_arguments = (self.p(1), false,); self.countInstances(java_arguments.0, java_arguments.1) }) as f64), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("BuiltinCommonInstructions::CompareNumbers") || switch_value == String::from("Egal") => {
                return self.inverted != { let java_arguments = (self.n(0), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("RenderToSprite::RenderObject") => {
                {
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(self.selection).isEmpty() {
                        return false;
                    }
                    let mut sprites: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), sprites.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(sprites).isEmpty() {
                        return false;
                    }
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = (if self.createdOrbitTarget { crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>({ let java_receiver = sprites.clone(); let java_arguments = (jcall!(sprites).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) } else { (self.sourceLayer(sprites.clone())).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) });
                    return { let java_receiver = self.state.clone(); let java_arguments = ({ let java_arguments = (self.selection.clone(),); self.sourceLayer(java_arguments.0) }, target.clone(),); let java_result = jcall!(java_receiver).renderStroke(java_arguments.0, java_arguments.1); java_result };
                }
            }
            switch_value if switch_value == String::from("RenderToSprite::RenderScene") => {
                {
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(self.selection).isEmpty() {
                        return true;
                    }
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.pickedViewLayer();
                    if match (&({ let java_field = jcall!(target).as_GDGameLayer_mut().renderView.clone(); java_field }), &crate::org::allbinary::game::layer::GDRenderView::GDRenderView_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        jcall!(target).as_GDGameLayer_mut().renderView = GDRenderView::new();
                    }
                    { let java_receiver = ({ let java_field = jcall!(target).as_GDGameLayer_mut().renderView.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(self.state).layerManager.clone(); java_field }).clone(), { let java_argument = jcall!(self.state).cameraLeft(String::from("")); java_argument }, { let java_argument = jcall!(self.state).cameraTop(String::from("")); java_argument }, { let java_argument = jcall!(self.util).SceneWindowWidth(); java_argument }, { let java_argument = jcall!(self.util).SceneWindowHeight(); java_argument }, self.p(2),); jcall!(java_receiver).capture(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    return true;
                }
            }
            switch_value if switch_value == String::from("FixCamera") => {
                {
                    { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(self.selection).isEmpty() {
                        return true;
                    }
                    let mut focus: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(self.pickedViewLayer()).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                    let mut camera: String = self.s(6);
                    let mut width: i32 = jcall!(self.util).SceneWindowWidth();
                    let mut height: i32 = jcall!(self.util).SceneWindowHeight();
                    let mut left: i32 = ((((self.n(2)) as i32)) as i32).max((((((self.n(4)) as i32) - width) as i32).min((jcall!(focus).X() + (({ let java_field = jcall!(focus).as_GDObject_mut().width.clone(); java_field }) - width) / 2) as i32)) as i32);
                    let mut top: i32 = ((((self.n(3)) as i32)) as i32).max((((((self.n(5)) as i32) - height) as i32).min((jcall!(focus).Y() + (({ let java_field = jcall!(focus).as_GDObject_mut().height.clone(); java_field }) - height) / 2) as i32)) as i32);
                    jcall!(self.state).centerWorldView(camera.clone(), left.clone(), top.clone());
                    return true;
                }
            }
            switch_value if switch_value == String::from("CentreCamera") || switch_value == String::from("CenterCameraOnObject") => {
                { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if !jcall!(self.selection).isEmpty() {
                    let mut focus: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                    let mut camera: String = self.s(3);
                    let mut left: i32 = ({ let java_value = jcall!(focus).X() + ({ let java_field = jcall!(focus).as_GDObject_mut().width.clone(); java_field }) / 2; java_value }) - jcall!(self.util).SceneWindowWidth() / 2;
                    let mut top: i32 = ({ let java_value = jcall!(focus).Y() + ({ let java_field = jcall!(focus).as_GDObject_mut().height.clone(); java_field }) / 2; java_value }) - jcall!(self.util).SceneWindowHeight() / 2;
                    if self.roomView {
                        jcall!(self.state).centerWorldView(camera.clone(), left.clone(), top.clone());
                        return true;
                    }
                    let mut physicsTarget: bool = ({ let java_value = jcall!(self.state).hasPhysics(); java_value }) && jcall!(jcall!(self.state).physics()).hasAnchor(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0)), String::from("Center"));
                    if physicsTarget && (({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(2)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(2)); java_value })) {
                        jcall!(jcall!(self.state).physics()).followCamera(camera.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0)));
                    }
                    if ({ let java_value = ({ let java_value = ({ let java_value = jcall!(self.state).usesGroupCamera(camera.clone()); java_value }) || jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).hasBodies(); java_value }) || { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0)),); let java_result = jcall!(java_receiver).usesGrid(java_arguments.0); java_result }; java_value }) || jcall!(self.state).hasPhysics() {
                        jcall!(self.state).centerWorldView(camera.clone(), left.clone(), top.clone());
                    } else {
                        { let java_arguments = (camera.clone(), { let java_argument = jcall!(self.state).cameraLeft(camera.clone()) + left; java_argument }, jcall!(self.state).cameraTop(camera.clone()) + top,); self.setCameraOrigin(java_arguments.0, java_arguments.1, java_arguments.2) };
                    }
                }
                return true;
            }
            switch_value if switch_value == String::from("SceneJustResumed") => {
                return self.inverted != ({ let java_field = jcall!(self.state).resumed.clone(); java_field });
            }
            switch_value if switch_value == String::from("WithThreeJS::Rotate3DCameraLikeHead") => {
                let mut sign: i32 = (if (String::from("-") == self.p(1)) { -1 } else { 1 });
                if (String::from("=") == self.p(1)) {
                    jcall!(self.state).cameraPitch = 0.0;
                    jcall!(self.state).cameraYaw = 0.0;
                }
                if !self.p(2).is_empty() {
                    jcall!(self.state).cameraPitch += ((sign) as f64) * self.n(2);
                }
                if !self.p(3).is_empty() {
                    jcall!(self.state).cameraYaw += ((sign) as f64) * self.n(3);
                }
                return true;
            }
            switch_value if switch_value == String::from("ChangeTimeScale") => {
                let mut scale: f64 = self.n(1);
                if scale >= 0.0 && (scale.clone()).is_finite() {
                    jcall!(self.state).timeScale = scale.clone();
                }
                return true;
            }
            switch_value if switch_value == String::from("ChangeLayerTimeScale") => {
                let mut layerScale: f64 = self.n(2);
                if layerScale >= 0.0 && (layerScale.clone()).is_finite() {
                    { let java_receiver = ({ let java_field = jcall!(self.state).layerTimeScale.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(self.s(1)), crate::java_into_object(layerScale.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                }
                return true;
            }
            switch_value if switch_value == String::from("TimeScale") => {
                return self.inverted != { let java_arguments = (({ let java_field = jcall!(self.state).timeScale.clone(); java_field }).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraCenterX") => {
                return self.inverted != { let java_arguments = (({ let java_value = (({ let java_receiver = self.state.clone(); let java_arguments = (self.s(3),); let java_result = jcall!(java_receiver).cameraLeft(java_arguments.0); java_result }) as f64); java_value }) + ((jcall!(self.util).SceneWindowWidth()) as f64) / 2.0, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("CameraCenterY") => {
                return self.inverted != { let java_arguments = (({ let java_value = (({ let java_receiver = self.state.clone(); let java_arguments = (self.s(3),); let java_result = jcall!(java_receiver).cameraTop(java_arguments.0); java_result }) as f64); java_value }) + ((jcall!(self.util).SceneWindowHeight()) as f64) / 2.0, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("LayerTimeScale") => {
                return self.inverted != { let java_arguments = ({ let java_argument = { let java_receiver = ({ let java_field = jcall!(self.state).layerTimeScale.clone(); java_field }).clone(); let java_arguments = (self.s(1), 1.0,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }; java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            _ => {
                return self.objects(name.clone(), index.clone(), picked.clone());
            }
        }
    }
    

    pub fn withNumberFilter(&mut self, mut name: String, mut operator: String, mut value: String, mut inverted: bool) -> &mut Self {
        { let java_receiver = self.numberFilters.clone(); let java_arguments = (crate::java_into_object(vec![name.clone(), operator.clone(), value.clone(), (inverted.clone()).to_string()]),); jcall!(java_receiver).add(java_arguments.0); };
        return self;
    }
    

    // throws Exception
    pub fn matchesNumbers(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> bool {
        {
            let java_list = (self.numberFilters).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut filter: Vec<String> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut value: f64 = self.numericVariable(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), filter[(0) as usize].clone());
            if ({ let java_value = filter[(3) as usize].clone().eq_ignore_ascii_case("true"); java_value }) == ({ let java_value = GDInstructionOperands::compare(value.clone(), filter[(1) as usize].clone(), self.number(filter[(2) as usize].clone())); java_value }) {
                return false;
            }
            }
        }
        return true;
    }
    

    pub fn withStringFilter(&mut self, mut name: String, mut operator: String, mut text: String, mut inverted: bool) -> &mut Self {
        { let java_receiver = self.stringFilters.clone(); let java_arguments = (crate::java_into_object(vec![name.clone(), operator.clone(), text.clone(), (inverted.clone()).to_string()]),); jcall!(java_receiver).add(java_arguments.0); };
        return self;
    }
    

    pub fn withCaptionFilter(&mut self, mut operator: String, mut text: String, mut inverted: bool) -> &mut Self {
        { let java_receiver = self.captionFilters.clone(); let java_arguments = (crate::java_into_object(vec![operator.clone(), text.clone(), (inverted.clone()).to_string()]),); jcall!(java_receiver).add(java_arguments.0); };
        return self;
    }
    

    // throws Exception
    pub fn matchesCaptions(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        {
            let java_list = (self.captionFilters).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut filter: Vec<String> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut comparison: i32 = (jcall!(layer).Text().cmp(&self.text(filter[(1) as usize].clone())) as i32);
            if ({ let java_value = filter[(2) as usize].clone().eq_ignore_ascii_case("true"); java_value }) == GDInstructionOperands::compare(((comparison) as f64).clone(), filter[(0) as usize].clone(), 0.0) {
                return false;
            }
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn matchesStrings(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> bool {
        {
            let java_list = (self.stringFilters).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut filter: Vec<String> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut stored: String = (if jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), filter[(0) as usize].clone()) { { let java_object = ({ let receiver = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), filter[(0) as usize].clone()); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } } } else { String::from("") });
            if ({ let java_value = filter[(3) as usize].clone().eq_ignore_ascii_case("true"); java_value }) == ({ let java_value = GDInstructionOperands::compare({ let java_argument = (((stored.cmp(&self.text(filter[(2) as usize].clone())) as i32)) as f64); java_argument }, filter[(1) as usize].clone(), 0.0); java_value }) {
                return false;
            }
            }
        }
        return true;
    }
    

    pub fn withAccumulatedForce(&mut self) -> &mut Self {
        self.accumulatedForce = true;
        return self;
    }
    

    pub fn withBehaviorAction(&mut self, mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut defaults: Vec<String>) -> &mut Self {
        self.behaviorAction = true;
        jcall!(self.behaviorExpressions).put(crate::java_into_object(self.r#type.clone()), crate::java::lang::JavaSelf::java_box_reference(node.clone()));
        self.behaviorDefaults = defaults.clone();
        return self;
    }
    

    pub fn withHealthDefaults(&mut self, mut initial: String, mut maximum: String) -> &mut Self {
        self.healthDefaults = vec![vec![String::from("Health"), String::from("Number"), initial.clone()], vec![String::from("CurrentHealth"), String::from("Number"), initial.clone()], vec![String::from("MaxHealth"), String::from("Number"), maximum.clone()]];
        return self;
    }
    

    pub fn withSwipe(&mut self, mut seconds: f64, mut distance: f64) -> &mut Self {
        self.swipeSeconds = seconds.clone();
        self.swipeDistance = distance.clone();
        return self;
    }
    

    pub fn withBehaviorExpression(&mut self, mut function: String, mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) -> &mut Self {
        jcall!(self.behaviorExpressions).put(crate::java_into_object(function.clone()), crate::java::lang::JavaSelf::java_box_reference(node.clone()));
        return self;
    }
    

    // throws Exception
    pub fn behaviorValue(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut function: String, mut argument: String) -> f64 {
        let mut name: String = function.replace(&(String::from("::this.gdUtil.")).to_string(), &(String::from("::")).to_string());
        if name.ends_with(&String::from("::JoystickAngle")) {
            return jcall!(self.state).joystick(layer.clone(), true);
        }
        if name.ends_with(&String::from("::JoystickForce")) {
            return jcall!(self.state).joystick(layer.clone(), false);
        }
        if name.ends_with(&String::from(".ObjectStack::Height")) {
            return ((jcall!(jcall!(self.state).stack(layer.clone())).size()) as f64);
        }
        if name.ends_with(&String::from(".ObjectStack::HeightOf")) {
            let mut elements: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            { let java_arguments = (argument.trim().to_string(), elements.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            if jcall!(elements).isEmpty() {
                return ((-1) as f64);
            }
            let mut stack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = jcall!(self.state).stack(layer.clone());
            if ({ let java_value = self.selected < jcall!(self.selection).size(); java_value }) && { let java_receiver = elements.clone(); let java_arguments = (crate::java_into_object(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))),); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result } {
                return { let java_receiver = stack.clone(); let java_arguments = (crate::java_into_object(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(self.selected.clone()))),); let java_result = jcall!(java_receiver).indexOf(java_arguments.0); java_result };
            }
            return { let java_receiver = stack.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.sourceLayer(elements.clone())),); let java_result = jcall!(java_receiver).indexOf(java_arguments.0); java_result };
        }
        if name.ends_with(&String::from(".ObjectSpawner::SpawnerCapacity")) {
            return ((({ let java_field = jcall!(jcall!(self.state).spawner(layer.clone())).capacity.clone(); java_field })) as f64).clone();
        }
        if name.ends_with(&String::from(".ObjectSpawner::SpawnPeriod")) {
            return ({ let java_field = jcall!(jcall!(self.state).spawner(layer.clone())).period.clone(); java_field }).clone();
        }
        if name.ends_with(&String::from("::AimingAngle")) || name.contains(&String::from(".PlayingCard::")) {
            return { let java_arguments = (layer.clone(), function.clone(), argument.clone(),); self.base.behaviorValue(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
        let mut expression: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = { let java_object = (jcall!(self.behaviorExpressions).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(expression)) {
            return { let java_arguments = (layer.clone(), function.clone(), argument.clone(),); self.base.behaviorValue(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
        let mut behavior: String = name[(name.find('.').map(|index| index as i32).unwrap_or(-1) + 1) as usize..(name.find(&String::from("::")).map(|index| index as i32).unwrap_or(-1)) as usize].to_string();
        let mut arguments: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = (if argument.is_empty() { vec![crate::java_into_object(String::from("")), crate::java_into_object(layer.clone()), crate::java_into_object(behavior.clone())] } else { vec![crate::java_into_object(String::from("")), crate::java_into_object(layer.clone()), crate::java_into_object(behavior.clone()), crate::java_into_object(self.number(argument.clone()))] });
        jcall!(expression).processExtensionParams(arguments.clone(), vec![0; ((arguments.len() as i32)) as usize], vec![0_i64; ((arguments.len() as i32)) as usize], vec![0.0_f32; ((arguments.len() as i32)) as usize]);
        return crate::java::lang::Number::java_number_double(&(((jcall!(expression).getReturnValue()).clone() /* as Number */)));
    }
    

    pub fn withButtonFilter(&mut self, mut r#type: String, mut inverted: bool) -> &mut Self {
        self.buttonFilter = r#type.clone();
        self.buttonInverted = inverted.clone();
        return self;
    }
    

    // throws Exception
    pub fn buttonMatches(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut r#type: String) -> bool {
        if !jcall!(self.state).layerVisible(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) {
            return false;
        }
        if r#type.ends_with(&String::from("::IsClicked")) {
            return jcall!(self.state).clicked(layer.clone());
        }
        if r#type.ends_with(&String::from("::IsPressed")) {
            return jcall!(self.state).pressing(layer.clone());
        }
        if r#type.ends_with(&String::from("::IsPressedOutside")) {
            return jcall!(self.state).pressedOutside(layer.clone());
        }
        let mut over: bool = { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
        if r#type.ends_with(&String::from("::IsHovered")) {
            return over && !jcall!(self.state).pressing(layer.clone());
        }
        return ({ let java_value = !over && !jcall!(self.state).pressing(layer.clone()); java_value }) && !jcall!(self.state).pressedOutside(layer.clone());
    }
    

    pub fn withPointerSelection(&mut self, mut name: String) -> &mut Self {
        self.pointerSelection = name.clone();
        return self;
    }
    

    pub fn withCollisionOrigin(&mut self, mut x: f64, mut y: f64) -> &mut Self {
        self.originX = x.clone();
        self.originY = y.clone();
        return self;
    }
    

    pub fn withPointerSource(&mut self) -> &mut Self {
        self.pointerSource = true;
        return self;
    }
    

    pub fn withPointerFilter(&mut self) -> &mut Self {
        self.pointerFilter = true;
        return self;
    }
    

    pub fn withCreatedMarchingField(&mut self, mut width: i32, mut height: i32) -> Option<Rc<RefCell<GDInstruction>>> {
        self.fieldCellWidth = width.clone();
        self.fieldCellHeight = height.clone();
        return { self.withNewestInstance(); None /* Java this: a &mut self method has no Rc of itself */ };
    }
    

    pub fn withNewestStackMember(&mut self) -> &mut Self {
        self.newestStackMember = true;
        return self;
    }
    

    pub fn withCreatedOrbitTarget(&mut self) -> Option<Rc<RefCell<GDInstruction>>> {
        return { self.withNewestInstance(); None /* Java this: a &mut self method has no Rc of itself */ };
    }
    

    pub fn withNewestInstance(&mut self) -> &mut Self {
        self.createdOrbitTarget = true;
        return self;
    }
    

    pub fn withPlatformCollisionSelection(&mut self) -> &mut Self {
        self.platformCollisionSelection = true;
        return self;
    }
    

    pub fn withIteratedCollisionTarget(&mut self) -> &mut Self {
        self.iteratedCollisionTarget = true;
        return self;
    }
    

    pub fn withCollisionSlot(&mut self, mut slot: i32) -> &mut Self {
        self.collisionSlot = slot.clone();
        return self;
    }
    

    pub fn tileOverlap(mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut left: f64, mut top: f64, mut right: f64, mut bottom: f64) -> bool {
        let mut surfaces: Vec<i32> = ({ let java_field = jcall!(map).as_GDGameLayer_mut().tileSurfaces.clone(); java_field }).clone();
        for i in (0..(surfaces.len() as i32)).step_by((4) as usize) {
            if ({ let java_value = ({ let java_value = ({ let java_value = right > ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(map)) }) + surfaces[(i) as usize]) as f64); java_value }) && bottom > ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(map)) }) + surfaces[(i + 1) as usize]) as f64); java_value }) && left < ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(map)) }) + surfaces[(i + 2) as usize]) as f64); java_value }) && top < ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(map)) }) + surfaces[(i + 3) as usize]) as f64) {
                return true;
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn intersectsTiles(mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut other: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut surfaces: Vec<i32> = ({ let java_field = jcall!(other).as_GDGameLayer_mut().tileSurfaces.clone(); java_field }).clone();
        if (surfaces).is_empty() {
            return GDInstruction::tileOverlap(map.clone(), { let java_argument = GDInstructionOperands::property(({ let java_field = jcall!(other).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), String::from("BoundingBoxLeft")); java_argument }, { let java_argument = GDInstructionOperands::property(({ let java_field = jcall!(other).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), String::from("BoundingBoxTop")); java_argument }, { let java_argument = GDInstructionOperands::property(({ let java_field = jcall!(other).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), String::from("BoundingBoxRight")); java_argument }, GDInstructionOperands::property(({ let java_field = jcall!(other).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), String::from("BoundingBoxBottom")));
        }
        for i in (0..(surfaces.len() as i32)).step_by((4) as usize) {
            if GDInstruction::tileOverlap(map.clone(), { let java_argument = ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(other)) }) + surfaces[(i) as usize]) as f64); java_argument }, { let java_argument = ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(other)) }) + surfaces[(i + 1) as usize]) as f64); java_argument }, { let java_argument = ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(other)) }) + surfaces[(i + 2) as usize]) as f64); java_argument }, ((({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(other)) }) + surfaces[(i + 3) as usize]) as f64)) {
                return true;
            }
        }
        return false;
    }
    

    pub fn orbitContact(mut surface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut moving: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut contact: Vec<f64>) -> bool {
        let mut angle: f64 = ((jcall!(surface).Angle()) as f64).to_radians();
        let mut cos: f64 = ((angle.clone()) as f64).cos();
        let mut sin: f64 = ((angle.clone()) as f64).sin();
        let mut dx: f64 = ((({ let java_value = jcall!(moving).CenterX(); java_value }) - jcall!(surface).CenterX()) as f64);
        let mut dy: f64 = ((({ let java_value = jcall!(moving).CenterY(); java_value }) - jcall!(surface).CenterY()) as f64);
        let mut c: f64 = (cos.clone()).abs();
        let mut s: f64 = (sin.clone()).abs();
        if ({ let java_value = 2.0 * (dx.clone()).abs() > ((({ let java_field = jcall!(moving).as_GDObject_mut().width.clone(); java_field })) as f64) + c * ((({ let java_field = jcall!(surface).as_GDObject_mut().width.clone(); java_field })) as f64) + s * ((({ let java_field = jcall!(surface).as_GDObject_mut().height.clone(); java_field })) as f64); java_value }) || 2.0 * (dy.clone()).abs() > ((({ let java_field = jcall!(moving).as_GDObject_mut().height.clone(); java_field })) as f64) + s * ((({ let java_field = jcall!(surface).as_GDObject_mut().width.clone(); java_field })) as f64) + c * ((({ let java_field = jcall!(surface).as_GDObject_mut().height.clone(); java_field })) as f64) {
            return false;
        }
        let mut u: f64 = dx * cos + dy * sin;
        let mut v: f64 = dy * cos - dx * sin;
        let mut along: f64 = (((({ let java_field = jcall!(surface).as_GDObject_mut().width.clone(); java_field })) as f64) + c * ((({ let java_field = jcall!(moving).as_GDObject_mut().width.clone(); java_field })) as f64) + s * ((({ let java_field = jcall!(moving).as_GDObject_mut().height.clone(); java_field })) as f64)) * 0.5 - (u.clone()).abs();
        let mut across: f64 = (((({ let java_field = jcall!(surface).as_GDObject_mut().height.clone(); java_field })) as f64) + s * ((({ let java_field = jcall!(moving).as_GDObject_mut().width.clone(); java_field })) as f64) + c * ((({ let java_field = jcall!(moving).as_GDObject_mut().height.clone(); java_field })) as f64)) * 0.5 - (v.clone()).abs();
        if along < 0.0 || across < 0.0 {
            return false;
        }
        if (contact.len() as i32) == 3 {
            let mut sign: f64 = ((1.0) as f64).copysign(((if along < across { u.clone() } else { v.clone() })) as f64);
            contact[(0) as usize] = sign * ((if along < across { cos.clone() } else { -sin }));
            contact[(1) as usize] = sign * ((if along < across { sin.clone() } else { cos.clone() }));
            contact[(2) as usize] = ((along) as f64).min((across) as f64) + 1.0;
        }
        return true;
    }
    

    pub fn fieldContact(mut field: Option<Rc<RefCell<GDMarchingField>>>, mut body: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut displacement: Vec<f64>) -> bool {
        let mut left: f64 = GDInstructionOperands::edgeCoordinate(body.clone(), String::from("BoundingBoxLeft"));
        let mut right: f64 = GDInstructionOperands::edgeCoordinate(body.clone(), String::from("BoundingBoxRight"));
        let mut top: f64 = GDInstructionOperands::edgeCoordinate(body.clone(), String::from("BoundingBoxTop"));
        let mut bottom: f64 = GDInstructionOperands::edgeCoordinate(body.clone(), String::from("BoundingBoxBottom"));
        let mut west: f64 = 0.0;
        let mut east: f64 = 0.0;
        let mut north: f64 = 0.0;
        let mut south: f64 = 0.0;
        let mut bounds: Vec<i32> = jcall!(field).hitboxes();
        for i in (0..(bounds.len() as i32)).step_by((4) as usize) {
            let mut x: i32 = bounds[(i) as usize].clone();
            let mut y: i32 = bounds[(i + 1) as usize].clone();
            let mut endX: i32 = x + bounds[(i + 2) as usize];
            let mut endY: i32 = y + bounds[(i + 3) as usize];
            if right <= ((x) as f64) || left >= ((endX) as f64) || top >= ((endY) as f64) || bottom <= ((y) as f64) {
                continue;
            }
            if (displacement.len() as i32) == 0 {
                return true;
            }
            west = { let java_value = (((west) as f64).max((right - ((x) as f64)) as f64)).clone(); java_value };
            east = { let java_value = (((east) as f64).max((((endX) as f64) - left) as f64)).clone(); java_value };
            north = { let java_value = (((north) as f64).max((bottom - ((y) as f64)) as f64)).clone(); java_value };
            south = { let java_value = (((south) as f64).max((((endY) as f64) - top) as f64)).clone(); java_value };
        }
        if west == 0.0 {
            return false;
        }
        let mut dx: f64 = (if west < east { -((west.clone()) as f64).ceil() } else { ((east.clone()) as f64).ceil() });
        let mut dy: f64 = (if north < south { -((north.clone()) as f64).ceil() } else { ((south.clone()) as f64).ceil() });
        displacement[(0) as usize] = (if ({ let java_value = (dx.clone()).abs(); java_value }) < (dy.clone()).abs() { dx.clone() } else { ((0) as f64) });
        displacement[(1) as usize] = (if ({ let java_value = (dx.clone()).abs(); java_value }) < (dy.clone()).abs() { ((0) as f64) } else { dy.clone() });
        return true;
    }
    

    // throws Exception
    pub fn intersects(mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        if ({ let java_value = match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
            return false;
        }
        if !match (&({ let java_field = jcall!(first).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return GDInstruction::fieldContact(({ let java_field = jcall!(first).as_GDGameLayer_mut().field.clone(); java_field }).clone(), second.clone(), GDInstruction_NO_CONTACT.with(Clone::clone).clone());
        }
        if !match (&({ let java_field = jcall!(second).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return GDInstruction::fieldContact(({ let java_field = jcall!(second).as_GDGameLayer_mut().field.clone(); java_field }).clone(), first.clone(), GDInstruction_NO_CONTACT.with(Clone::clone).clone());
        }
        if ({ let java_value = jcall!(first).hasPathBox(); java_value }) && jcall!(second).hasPathBox() {
            return jcall!(first).pathContact(second.clone());
        }
        let mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(first).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(second).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if ({ let java_field = jcall!(b).as_GDObject_mut().orbitSurface.clone(); java_field }) && ((jcall!(a).Angle()) as i32) == 0 {
            return GDInstruction::orbitContact(b.clone(), a.clone(), GDInstruction_NO_CONTACT.with(Clone::clone).clone());
        }
        if ({ let java_field = jcall!(a).as_GDObject_mut().orbitSurface.clone(); java_field }) && ((jcall!(b).Angle()) as i32) == 0 {
            return GDInstruction::orbitContact(a.clone(), b.clone(), GDInstruction_NO_CONTACT.with(Clone::clone).clone());
        }
        if ({ let java_value = ((jcall!(a).Angle()) as i32) == 0; java_value }) && ((jcall!(b).Angle()) as i32) == 0 && ({ let java_field = jcall!(a).as_GDObject_mut().width.clone(); java_field }) > 0 && ({ let java_field = jcall!(a).as_GDObject_mut().height.clone(); java_field }) > 0 && ({ let java_field = jcall!(b).as_GDObject_mut().width.clone(); java_field }) > 0 && ({ let java_field = jcall!(b).as_GDObject_mut().height.clone(); java_field }) > 0 {
            if ({ let java_value = (jcall!(a).collisionParts().len() as i32) > 0; java_value }) && (jcall!(b).collisionParts().len() as i32) == 0 {
                return jcall!(a).intersectsCenteredParts(b.clone());
            }
            if ({ let java_value = (jcall!(b).collisionParts().len() as i32) > 0; java_value }) && (jcall!(a).collisionParts().len() as i32) == 0 {
                return jcall!(b).intersectsCenteredParts(a.clone());
            }
        }
        if ({ let java_field = jcall!(a).as_GDObject_mut().width.clone(); java_field }) > 0 && ({ let java_field = jcall!(b).as_GDObject_mut().width.clone(); java_field }) > 0 && ({ let java_field = jcall!(a).as_GDObject_mut().height.clone(); java_field }) > 0 && ({ let java_field = jcall!(b).as_GDObject_mut().height.clone(); java_field }) > 0 && (({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = GDInstructionOperands::property(a.clone(), String::from("BoundingBoxRight")); java_value }) < GDInstructionOperands::property(b.clone(), String::from("BoundingBoxLeft")); java_value }) || ({ let java_value = GDInstructionOperands::property(b.clone(), String::from("BoundingBoxRight")); java_value }) < GDInstructionOperands::property(a.clone(), String::from("BoundingBoxLeft")); java_value }) || ({ let java_value = GDInstructionOperands::property(a.clone(), String::from("BoundingBoxBottom")); java_value }) < GDInstructionOperands::property(b.clone(), String::from("BoundingBoxTop")); java_value }) || ({ let java_value = GDInstructionOperands::property(b.clone(), String::from("BoundingBoxBottom")); java_value }) < GDInstructionOperands::property(a.clone(), String::from("BoundingBoxTop"))) {
            return false;
        }
        if !(({ let java_field = jcall!(first).as_GDGameLayer_mut().tileSurfaces.clone(); java_field })).is_empty() {
            return GDInstruction::intersectsTiles(first.clone(), second.clone());
        }
        if !(({ let java_field = jcall!(second).as_GDGameLayer_mut().tileSurfaces.clone(); java_field })).is_empty() {
            return GDInstruction::intersectsTiles(second.clone(), first.clone());
        }
        if ({ let java_field = jcall!(b).as_GDObject_mut().width.clone(); java_field }) == 0 && ({ let java_field = jcall!(b).as_GDObject_mut().height.clone(); java_field }) == 0 && ({ let java_field = jcall!(a).as_GDObject_mut().width.clone(); java_field }) > 0 && ({ let java_field = jcall!(a).as_GDObject_mut().height.clone(); java_field }) > 0 {
            return { let java_arguments = (second.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>), first.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(second)) }), java_arguments.0, java_arguments.1) };
        }
        return { let java_arguments = (first.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>), second.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>),); crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn::isCollision(jcall!({ let java_arguments = (); crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface::getCollidableInferface(jcall!(first)) }), java_arguments.0, java_arguments.1) };
    }
    

    pub fn restrictLinkSource(mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if jcall!(layers).contains(crate::java::lang::JavaSelf::java_box_reference(source.clone())) {
            jcall!(layers).clear();
            jcall!(layers).add(crate::java::lang::JavaSelf::java_box_reference(source.clone()));
        }
    }
    

    // throws Exception
    pub fn followRectangleBorder(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if (picked.len() as i32) == 1 {
            GDInstruction::restrictLinkSource(self.selection.clone(), picked[(0) as usize].clone());
        }
        let mut centers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(3), centers.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut chooseCorner: bool = (self.r#type == String::from("RectangleMovement::MoveToNearestCorner"));
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut moving: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if ({ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(moving)) }) || match (&({ let java_field = jcall!(moving).as_GDGameLayer_mut().rectanglePath.clone(); java_field }), &crate::org::allbinary::game::layer::GDRectanglePath::GDRectanglePath_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            let mut selectedCenter: i32 = -1;
            let mut distance: f64 = f64::INFINITY.clone();
            for i in (0..{ let java_bound = jcall!(centers).size(); java_bound }) {
                let mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(centers).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                if match (&moving, &center) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(center)) } {
                    continue;
                }
                if jcall!(({ let java_field = jcall!(moving).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(center.clone())) {
                    selectedCenter = i.clone();
                    break;
                }
                let mut nextDistance: f64 = GDInstructionOperands::distanceToClosestEdge(center.clone(), moving.clone());
                if nextDistance < distance {
                    distance = nextDistance.clone();
                    selectedCenter = i.clone();
                }
            }
            if selectedCenter < 0 {
                continue;
            }
            let mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(centers).get(selectedCenter.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if !jcall!(({ let java_field = jcall!(moving).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(center.clone())) {
                GDInstruction::link(moving.clone(), center.clone());
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(moving).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__RectangleMovement.Linked"), crate::java_into_object(true));
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(moving).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__RectangleMovement.DistanceToClosestEdge"), crate::java_into_object(distance.clone()));
            }
            let mut path: Option<Rc<RefCell<GDRectanglePath>>> = ({ let java_field = jcall!(moving).as_GDGameLayer_mut().rectanglePath.clone(); java_field }).clone();
            { let java_receiver = path.clone(); let java_arguments = (String::from("SetLeft"), GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxLeft")),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
            { let java_receiver = path.clone(); let java_arguments = (String::from("SetRight"), GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxRight")),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
            { let java_receiver = path.clone(); let java_arguments = (String::from("SetTop"), GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxTop")),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
            { let java_receiver = path.clone(); let java_arguments = (String::from("SetBottom"), GDInstructionOperands::edgeCoordinate(center.clone(), String::from("BoundingBoxBottom")),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
            if chooseCorner {
                { let java_receiver = path.clone(); let java_arguments = ({ let java_argument = GDInstructionOperands::movingCenter(moving.clone(), true); java_argument }, GDInstructionOperands::movingCenter(moving.clone(), false),); jcall!(java_receiver).nearestCorner(java_arguments.0, java_arguments.1); };
            }
            }
        }
        return true;
    }
    

    pub fn withUnlinkOnDelete(&mut self) -> &mut Self {
        self.unlinkOnDelete = true;
        return self;
    }
    

    // throws Exception
    pub fn unlinkAll(mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut links: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = ({ let java_field = jcall!(owner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field }).clone();
        for n in (0..={ let java_bound = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(links)) }) - 1; java_bound }).rev() {
            let mut partner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (n.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(links), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            jcall!(({ let java_field = jcall!(partner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(owner.clone()));
        }
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(links)) };
    }
    

    // throws Exception
    pub fn link(mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if ({ let java_value = match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
            return;
        }
        if !jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(second.clone())) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(second.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(first).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
        }
        if !jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(first.clone())) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(first.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(second).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
        }
    }
    

    pub fn bombCoordinate(mut position: i32) -> i32 {
        return ((((((position) as f64) / ((GDInstruction_BOMB_CELL.with(Clone::clone)) as f64)) as f64).round() as i64) as i32) * GDInstruction_BOMB_CELL.with(Clone::clone);
    }
    

    // throws Exception
    pub fn canPutBomb(&mut self, mut player: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut settings: String = format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(1)), String::from("."));
        let mut capacity: i32 = (({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", settings, String::from("BombCapacity")),); self.numericVariable(java_arguments.0, java_arguments.1) }) as i32);
        let mut id: i32 = (({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", settings, String::from("Id")),); self.numericVariable(java_arguments.0, java_arguments.1) }) as i32);
        let mut x: i32 = GDInstruction::bombCoordinate(jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).X());
        let mut y: i32 = GDInstruction::bombCoordinate(jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y());
        { let java_arguments = (self.p(2), ({ let java_field = jcall!(self.state).bombCandidates.clone(); java_field }).clone(),); self.collectScene(java_arguments.0, java_arguments.1) };
        let mut owned: i32 = 0;
        {
            let java_iterable = (({ let java_field = jcall!(self.state).bombCandidates.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut bomb: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(bomb)) } {
                continue;
            }
            if ({ let java_value = jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() == x; java_value }) && jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() == y {
                return false;
            }
            if ({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(3)), String::from(".PlayerId")),); self.numericVariable(java_arguments.0, java_arguments.1) }) == ((id) as f64) {
                owned += 1;
            }
            }
        }
        return owned < capacity;
    }
    

    // throws Exception
    pub fn putBomb(&mut self, mut player: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut factory: Option<Rc<RefCell<GDExtensionObjectList>>> = { let java_object = ({ let java_receiver = self.namedObjects.clone(); let java_arguments = (crate::java_into_object(self.p(2)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<GDExtensionObjectList>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(factory)) || !self.canPutBomb(player.clone()) {
            return;
        }
        let mut settings: String = format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(1)), String::from("."));
        let mut id: i32 = (({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", settings, String::from("Id")),); self.numericVariable(java_arguments.0, java_arguments.1) }) as i32);
        let mut range: i32 = (({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", settings, String::from("BombRange")),); self.numericVariable(java_arguments.0, java_arguments.1) }) as i32);
        let mut x: i32 = GDInstruction::bombCoordinate(jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).X());
        let mut y: i32 = GDInstruction::bombCoordinate(jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y());
        let mut bomb: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(factory).create(self.state.clone(), x.clone(), y.clone(), String::from(""));
        let mut behavior: String = format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(3)), String::from("."));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", behavior, String::from("PlayerId")), crate::java_into_object(id.clone()));
        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", self.p(3), String::from("::PlayerId")), crate::java_into_object(id.clone()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", behavior, String::from("ExplosionRange")), crate::java_into_object(range.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", String::from("IsOverlaping."), id), crate::java_into_object(true));
        jcall!(self.state).resetObjectTimer(bomb.clone(), String::from("Detonator"));
        jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ({ let java_field = jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().placementDepthBase.clone(); java_field }) + y + GDInstruction_BOMB_DEPTH.with(Clone::clone);
        { let java_arguments = (0, 0, ({ let java_field = jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(bomb)) },); crate::org::allbinary::layer::Layer::LayerDyn::moveDXYZ(jcall!(bomb), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(self.state).updateDepth(bomb.clone());
    }
    

    // throws Exception
    pub fn bombContact(&mut self, mut player: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut allow: bool) {
        let mut key: String = format!("{}{}", String::from("IsOverlaping."), (({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(1)), String::from(".Id")),); self.numericVariable(java_arguments.0, java_arguments.1) }) as i32));
        { let java_arguments = (self.p(2), ({ let java_field = jcall!(self.state).bombCandidates.clone(); java_field }).clone(),); self.collectScene(java_arguments.0, java_arguments.1) };
        {
            let java_iterable = (({ let java_field = jcall!(self.state).bombCandidates.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut bomb: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(bomb)) } {
                continue;
            }
            let mut touching: bool = GDInstruction::intersects(player.clone(), bomb.clone());
            if allow {
                if touching {
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), key.clone(), crate::java_into_object(true));
                }
                continue;
            }
            if { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), key.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result } {
                let mut distance: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64).hypot((({ let java_value = jcall!(({ let java_field = jcall!(player).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
                if distance <= ((GDInstruction_BOMB_CLEARANCE.with(Clone::clone)) as f64) {
                    continue;
                }
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(bomb).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), key.clone(), crate::java_into_object(false));
            }
            if touching {
                jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).separate(player.clone(), bomb.clone());
            }
            }
        }
    }
    

    // throws Exception
    pub fn calculateGridNeighbors(&mut self) -> bool {
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut neighbors: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(2), neighbors.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut cell: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(cell)) } {
                continue;
            }
            let mut tile: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(cell).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut centerX: i32 = jcall!(tile).CenterX();
            let mut centerY: i32 = jcall!(tile).CenterY();
            let mut count: i32 = 0;
            for row in (-1..=1) {
                for column in (-1..=1) {
                    let mut x: i32 = centerX + column * ({ let java_field = jcall!(tile).as_GDObject_mut().width.clone(); java_field });
                    let mut y: i32 = centerY + row * ({ let java_field = jcall!(tile).as_GDObject_mut().width.clone(); java_field });
                    {
                        let java_list = (neighbors).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut neighbor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if match (&neighbor, &cell) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(neighbor)) } {
                            continue;
                        }
                        if { let java_arguments = (neighbor.clone(), { let java_argument = ((x) as f64) + self.originX * (((({ let java_field = jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64); java_argument }, ((y) as f64) + self.originY * (((({ let java_field = jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64),); self.linkPoint(java_arguments.0, java_arguments.1, java_arguments.2) } {
                            count += 1;
                            break;
                        }
                        }
                    }
                }
            }
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(tile.clone()), crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperands_GRID_NEIGHBORS.with(Clone::clone).clone(), crate::java_into_object(count.clone()));
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn linkHexagonalNeighbors(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if (picked.len() as i32) == 1 {
            GDInstruction::restrictLinkSource(self.selection.clone(), picked[(0) as usize].clone());
        }
        let mut neighbors: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(2), neighbors.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut width: f64 = self.n(3);
        let mut row: f64 = self.n(4) * 0.75;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                continue;
            }
            {
                let java_list = (neighbors).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut neighbor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&neighbor, &source) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(neighbor)) } {
                    continue;
                }
                let mut x: f64 = ({ let java_value = ((jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64); java_value }) + self.originX * (((({ let java_field = jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64);
                let mut y: f64 = ({ let java_value = ((jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64); java_value }) + self.originY * (((({ let java_field = jcall!(({ let java_field = jcall!(neighbor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64);
                if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = self.linkPoint(neighbor.clone(), x + width, y.clone()); java_value }) || self.linkPoint(neighbor.clone(), x - width, y.clone()); java_value }) || self.linkPoint(neighbor.clone(), x + width / 2.0, y + row); java_value }) || self.linkPoint(neighbor.clone(), x - width / 2.0, y + row); java_value }) || self.linkPoint(neighbor.clone(), x + width / 2.0, y - row); java_value }) || self.linkPoint(neighbor.clone(), x - width / 2.0, y - row) {
                    GDInstruction::link(source.clone(), neighbor.clone());
                }
                }
            }
            }
        }
        return true;
    }
    

    pub fn linkPoint(&mut self, mut neighbor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64) -> bool {
        return { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (neighbor.clone(), { let java_argument = ((((x.clone()) as f64).round() as i64) as i32); java_argument }, ((((y.clone()) as f64).round() as i64) as i32),); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
    }
    

    // throws Exception
    pub fn canReach(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut result: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
        jcall!(result).reset();
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collectScene(java_arguments.0, java_arguments.1) };
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(result).consider(candidate.clone());
            }
        }
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut remaining: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>> = IdentityHashMap::new();
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(candidate)) } {
                jcall!(remaining).put(candidate.clone(), true);
            }
            }
        }
        let mut queue: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(2), queue.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut head: i32 = 0;
        let mut distance: i32 = 0;
        let mut found: bool = false;
        while head < jcall!(queue).size() {
            let mut end: i32 = jcall!(queue).size();
            while head < end {
                let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(queue).get({ let value = head; head += 1; value })).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                    continue;
                }
                if distance == 0 {
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__linkTools.weightSum"), crate::java_into_object(0));
                }
                let mut links: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = ({ let java_field = jcall!(source).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field }).clone();
                for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(links)) }; java_bound }) {
                    let mut adjacent: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(links), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                    if crate::java::lang::JavaSelf::java_is_null(&(jcall!(remaining).remove(adjacent.clone()))) {
                        continue;
                    }
                    jcall!(result).include(adjacent.clone());
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(adjacent).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__linkTools.weightSum"), crate::java_into_object(distance + 1));
                    jcall!(queue).add(crate::java::lang::JavaSelf::java_box_reference(adjacent.clone()));
                    if !found {
                        self.pick(picked.clone(), adjacent.clone());
                    }
                    found = true;
                }
            }
            distance += 1;
        }
        return self.inverted != found;
    }
    

    pub fn withCollisionPair(&mut self, mut output: i32, mut moving: bool) -> &mut Self {
        self.resultNode = output.clone();
        self.pairSelection = true;
        self.movingPair = moving.clone();
        return self;
    }
    

    // throws Exception
    pub fn selectPhysicsPairs(&mut self) -> bool {
        let mut matches: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
        jcall!(matches).reset();
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(2), targets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut started: bool = (self.r#type == String::from("Physics2::CollisionStarted"));
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(matches).consider(layer.clone());
            }
        }
        if !self.inverted {
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                jcall!(matches).consider(target.clone());
                }
            }
        }
        let mut found: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut hit: bool = false;
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if ({ let java_value = !match (&layer, &target) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) }; java_value }) && jcall!(jcall!(self.state).physics()).touching_GDGameLayer_GDGameLayer_boolean(layer.clone(), target.clone(), started.clone()) {
                    hit = true;
                    if !self.inverted {
                        jcall!(matches).include(target.clone());
                    }
                }
                }
            }
            if hit != self.inverted {
                jcall!(matches).include(layer.clone());
                found = true;
            }
            }
        }
        return found.clone();
    }
    

    // throws Exception
    pub fn selectPair(&mut self) -> bool {
        let mut matches: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
        jcall!(matches).reset();
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(1), targets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(matches).consider(layer.clone());
            }
        }
        {
            let java_list = (targets).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(matches).consider(layer.clone());
            }
        }
        let mut found: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                continue;
            }
            let mut blocked: bool = false;
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&source, &target) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
                    continue;
                }
                let mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut x: f64 = ({ let java_value = ((jcall!(a).X()) as f64); java_value }) - ({ let java_field = jcall!(a).as_GDObject_mut().boxOriginX.clone(); java_field }) * (((({ let java_field = jcall!(a).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64);
                let mut y: f64 = ({ let java_value = ((jcall!(a).Y()) as f64); java_value }) - ({ let java_field = jcall!(a).as_GDObject_mut().boxOriginY.clone(); java_field }) * (((({ let java_field = jcall!(a).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64);
                let mut u: f64 = ({ let java_value = ((jcall!(b).X()) as f64); java_value }) - ({ let java_field = jcall!(b).as_GDObject_mut().boxOriginX.clone(); java_field }) * (((({ let java_field = jcall!(b).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64);
                let mut v: f64 = ({ let java_value = ((jcall!(b).Y()) as f64); java_value }) - ({ let java_field = jcall!(b).as_GDObject_mut().boxOriginY.clone(); java_field }) * (((({ let java_field = jcall!(b).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64);
                if x + ((({ let java_field = jcall!(a).as_GDObject_mut().width.clone(); java_field })) as f64) <= u || x >= u + ((({ let java_field = jcall!(b).as_GDObject_mut().width.clone(); java_field })) as f64) || y + ((({ let java_field = jcall!(a).as_GDObject_mut().height.clone(); java_field })) as f64) <= v || y >= v + ((({ let java_field = jcall!(b).as_GDObject_mut().height.clone(); java_field })) as f64) {
                    continue;
                }
                if self.inverted {
                    blocked = true;
                    break;
                }
                if self.movingPair {
                    if ({ let java_value = ({ let java_value = self.pairFrame == jcall!(self.state).frameIndex(); java_value }) && self.previousPairX == jcall!(a).X(); java_value }) && self.previousPairY == jcall!(a).Y() {
                        panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("Collision loop did not move "), ({ let java_field = jcall!(a).as_GDObject_mut().name.clone(); java_field })))));
                    }
                    self.pairFrame = { let java_value = (jcall!(self.state).frameIndex()).clone(); java_value };
                    self.previousPairX = { let java_value = (jcall!(a).X()).clone(); java_value };
                    self.previousPairY = { let java_value = (jcall!(a).Y()).clone(); java_value };
                }
                jcall!(matches).include(source.clone());
                jcall!(matches).include(target.clone());
                return true;
                }
            }
            if self.inverted && !blocked {
                jcall!(matches).include(source.clone());
                found = true;
            }
            }
        }
        return found.clone();
    }
    

    pub fn saveActionPair(&mut self, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        self.collisionContext[(0) as usize] = source.clone();
        self.collisionContext[(1) as usize] = target.clone();
        { let java_arguments = (self.collisionContext.clone(), source.clone(),); self.pick(java_arguments.0, java_arguments.1) };
        let mut targetIndex: i32 = self.collisionActionOffset + self.collisionSlot;
        if self.collisionSlot >= 0 && targetIndex < (self.collisionContext.len() as i32) {
            { let java_index = (targetIndex) as usize; self.collisionContext[java_index] = target.clone(); };
        }
    }
    

    // throws Exception
    pub fn filteredContact(&mut self, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut a: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut b: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if ({ let java_value = (self.parameters.len() as i32) > 4 && ((jcall!(a).Angle()) as i32) == 0; java_value }) && ((jcall!(b).Angle()) as i32) == 0 {
            let mut tolerance: i32 = (if (String::from("yes") == self.p(4)) { 1 } else { 0 });
            return ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = jcall!(a).X() + ({ let java_field = jcall!(a).as_GDObject_mut().width.clone(); java_field }); java_value }) >= jcall!(b).X() + tolerance; java_value }) && ({ let java_value = jcall!(b).X() + ({ let java_field = jcall!(b).as_GDObject_mut().width.clone(); java_field }); java_value }) >= jcall!(a).X() + tolerance; java_value }) && ({ let java_value = jcall!(a).Y() + ({ let java_field = jcall!(a).as_GDObject_mut().height.clone(); java_field }); java_value }) >= jcall!(b).Y() + tolerance; java_value }) && ({ let java_value = jcall!(b).Y() + ({ let java_field = jcall!(b).as_GDObject_mut().height.clone(); java_field }); java_value }) >= jcall!(a).Y() + tolerance;
        }
        return GDInstruction::intersects(source.clone(), target.clone());
    }
    

    // throws Exception
    pub fn collisionSelection(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(1), targets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut filter: bool = (self.r#type == String::from("CollisionNP"));
        let mut selection: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
        if filter {
            jcall!(selection).reset();
        }
        let mut matched: bool = false;
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                continue;
            }
            let mut overlap: bool = false;
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&source, &target) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
                    continue;
                }
                overlap = { let java_value = ((if filter { self.filteredContact(source.clone(), target.clone()) } else { GDInstruction::intersects(source.clone(), target.clone()) })).clone(); java_value };
                if overlap {
                    if filter && !matched && !self.inverted && self.collisionActionOffset >= 0 {
                        self.saveActionPair(source.clone(), target.clone());
                    }
                    break;
                }
                }
            }
            if filter {
                jcall!(selection).consider(source.clone());
                if self.inverted != overlap {
                    if !matched {
                        self.pick(picked.clone(), source.clone());
                        { let java_arguments = (self.createSource.clone(), source.clone(),); self.pick(java_arguments.0, java_arguments.1) };
                    }
                    jcall!(selection).include(source.clone());
                    matched = true;
                }
            } else if overlap != (self.r#type == String::from("AllCollide")) {
                return self.inverted.clone();
            }
            }
        }
        return (if filter { matched.clone() } else { !self.inverted });
    }
    

    // throws Exception
    pub fn colliding(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(1), candidates.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if self.iteratedCollisionTarget && self.collisionSlot >= 0 && self.collisionSlot < (picked.len() as i32) {
            let mut iteration: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = picked[(self.collisionSlot) as usize].clone();
            if !jcall!(candidates).contains(crate::java::lang::JavaSelf::java_box_reference(iteration.clone())) {
                return self.inverted.clone();
            }
            jcall!(candidates).clear();
            jcall!(candidates).add(crate::java::lang::JavaSelf::java_box_reference(iteration.clone()));
        }
        if self.targetCollision >= 0 {
            let mut hits: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.targetCollision.clone());
            jcall!(hits).reset();
            let mut found: bool = false;
            {
                let java_list = (candidates).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                jcall!(hits).consider(second.clone());
                if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
                    continue;
                }
                let mut contact: bool = false;
                {
                    let java_list = (self.selection).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if ({ let java_value = !match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) }; java_value }) && self.filteredContact(first.clone(), second.clone()) {
                        contact = true;
                        if self.collisionActionOffset >= 0 {
                            self.saveActionPair(first.clone(), second.clone());
                        } else {
                            { let java_arguments = (self.collisionContext.clone(), first.clone(),); self.pick(java_arguments.0, java_arguments.1) };
                        }
                        if self.collisionSlot >= 0 && self.collisionSlot < (self.collisionContext.len() as i32) {
                            { let java_index = (self.collisionSlot) as usize; self.collisionContext[java_index] = second.clone(); };
                        }
                        break;
                    }
                    }
                }
                if contact != self.inverted {
                    jcall!(hits).include(second.clone());
                    found = true;
                }
                }
            }
            return found.clone();
        }
        {
            let java_list = (self.selection).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(first)) } {
                continue;
            }
            {
                let java_list = (candidates).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(second)) } {
                    continue;
                }
                if GDInstruction::intersects(first.clone(), second.clone()) {
                    if self.inverted {
                        return false;
                    }
                    if self.collisionActionOffset >= 0 {
                        self.saveActionPair(first.clone(), second.clone());
                    }
                    self.pick(picked.clone(), first.clone());
                    if self.collisionSlot >= 0 && self.collisionSlot < (picked.len() as i32) {
                        picked[(self.collisionSlot) as usize] = second.clone();
                    }
                    return true;
                }
                }
            }
            }
        }
        return self.inverted.clone();
    }
    

    // throws Exception
    pub fn dragCamera(&mut self) {
        if ({ let java_value = jcall!(self.state).startedTouches() > 0; java_value }) && !jcall!(self.state).hasPointer(self.cameraPointer.clone()) {
            self.cameraPointer = { let java_value = (jcall!(self.state).startedId(0)).clone(); java_value };
            self.previousPointerX = { let java_value = (jcall!(self.state).touchCoordinate(self.cameraPointer.clone(), true)).clone(); java_value };
            self.previousPointerY = { let java_value = (jcall!(self.state).touchCoordinate(self.cameraPointer.clone(), false)).clone(); java_value };
        }
        if !jcall!(self.state).hasPointer(self.cameraPointer.clone()) {
            self.cameraPointer = -1;
            return;
        }
        let mut name: String = self.s(2);
        let mut direction: String = self.s(3);
        let mut x: i32 = jcall!(self.state).touchCoordinate(self.cameraPointer.clone(), true);
        let mut y: i32 = jcall!(self.state).touchCoordinate(self.cameraPointer.clone(), false);
        let mut dx: i32 = (if (direction == String::from("vertical")) { 0 } else { self.previousPointerX - x });
        let mut dy: i32 = (if (direction == String::from("horizontal")) { 0 } else { self.previousPointerY - y });
        self.previousPointerX = x.clone();
        self.previousPointerY = y.clone();
        if self.roomView {
            let mut zoom: f64 = jcall!(self.state).cameraZoom(name.clone());
            { let java_receiver = self.state.clone(); let java_arguments = (name.clone(), { let java_argument = ({ let java_value = jcall!(self.state).cameraLeft(name.clone()); java_value }) + ((((((dx) as f64) / zoom) as f64).round() as i64) as i32); java_argument }, ({ let java_value = jcall!(self.state).cameraTop(name.clone()); java_value }) + ((((((dy) as f64) / zoom) as f64).round() as i64) as i32),); jcall!(java_receiver).centerWorldView(java_arguments.0, java_arguments.1, java_arguments.2); };
            return;
        }
        { let java_arguments = (name.clone(), { let java_argument = jcall!(self.state).cameraLeft(name.clone()) + dx; java_argument }, jcall!(self.state).cameraTop(name.clone()) + dy,); self.setCameraOrigin(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn withDistanceTargets(&mut self, mut output: i32) -> &mut Self {
        self.distanceTargets = true;
        self.resultNode = output.clone();
        return self;
    }
    

    // throws Exception
    pub fn selectDistanceTargets(&mut self) -> bool {
        let mut result: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
        jcall!(result).reset();
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut nearest: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).get(crate::java_into_object(self.nearestNode.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
        let mut matched: bool = false;
        {
            self.selected = 0;
            while self.selected < jcall!(self.selection).size() {
                'java_next_N142324: {
            let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(self.selected.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            jcall!(result).consider(target.clone());
            if ({ let java_value = crate::java::lang::JavaSelf::java_is_null(&(nearest)) || match (&nearest, &target) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(nearest)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
                break 'java_next_N142324;
            }
            let mut dx: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(nearest).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
            let mut dy: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(nearest).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
            if self.inverted != (({ let java_value = ((dx) as f64).hypot((dy) as f64); java_value }) < self.n(2)) {
                jcall!(result).include(target.clone());
                matched = true;
            }
                }
            self.selected += 1;
            }
        }
        return matched.clone();
    }
    

    pub fn withNearestNode(&mut self, mut node: i32) -> &mut Self {
        self.nearestNode = node.clone();
        return self;
    }
    

    pub fn withObjectSlot(&mut self, mut slot: i32) -> &mut Self {
        self.objectSlot = slot.clone();
        return self;
    }
    

    pub fn pick(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if self.objectSlot >= 0 && self.objectSlot < (picked.len() as i32) {
            picked[(self.objectSlot) as usize] = layer.clone();
        }
    }
    

    // throws Exception
    pub fn objects(&mut self, mut name: String, mut index: i32, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut sceneIndex: bool = ({ let java_value = index >= 0 && (name == self.pointerSelection.clone()); java_value }) && !name.is_empty();
        if (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().is_some_and(Option::is_some)) {
            { let java_receiver = self.selection.clone(); let java_arguments = (crate::java_into_object({ let erased = (jcall!(self.arguments).get(crate::java_into_object(name.clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }),); jcall!(java_receiver).add(java_arguments.0); };
        } else if sceneIndex {
            { let java_arguments = (name.clone(), self.selection.clone(),); self.collectScene(java_arguments.0, java_arguments.1) };
        } else {
            { let java_arguments = (name.clone(), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        }
        if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = (({ let java_value = ({ let java_value = (self.r#type == String::from("VarObjet")); java_value }) && ({ let java_value = self.p(3).contains(&String::from(".Variable(")); java_value }); java_value }) && !self.p(3).starts_with(&format!("{}{}", name, String::from(".")))) || self.platformCollisionSelection; java_value }) || ({ let java_value = (self.r#type == String::from("Raycast")); java_value }); java_value }) || ({ let java_value = (self.r#type == String::from("RaycastToPosition")); java_value }); java_value }) || ({ let java_value = (self.r#type == String::from("CollisionPoint")); java_value }); java_value }) || ({ let java_value = (self.r#type == String::from("PickRandomInstance")); java_value }); java_value }) || ({ let java_value = (self.r#type == String::from("AjoutHasard")); java_value }); java_value }) || ({ let java_value = self.r#type.starts_with(&String::from("ObjectStack::Contains")); java_value }); java_value }) || ({ let java_value = (self.r#type == String::from("ObjectStack::HasOnTop")); java_value }) {
        } else if self.objectSlot >= 0 && self.objectSlot < (picked.len() as i32) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = picked[(self.objectSlot) as usize].clone();
            if ({ let java_value = !crate::java::lang::JavaSelf::java_is_null(&(layer)) && (self.instanceFilters.len() as i32) > 0 && (name == ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()); java_value }) && !jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
                return false;
            }
            if !crate::java::lang::JavaSelf::java_is_null(&(layer)) && ((name == ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()) || jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone()))) {
                jcall!(self.selection).clear();
                jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
            }
        } else {
            for mut layer in (picked).clone() {
                if ({ let java_value = !crate::java::lang::JavaSelf::java_is_null(&(layer)) && (self.instanceFilters.len() as i32) > 0 && (name == ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()); java_value }) && !jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
                    return false;
                }
                if !crate::java::lang::JavaSelf::java_is_null(&(layer)) && ((name == ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()) || jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone()))) {
                    jcall!(self.selection).clear();
                    jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
                    break;
                }
            }
        }
        if self.createdOrbitTarget && index < 0 && jcall!(self.selection).size() > 1 {
            { let java_source = (self.selection).clone(); let java_start = 0; let java_end = jcall!(self.selection).size() - 1; assert!(java_start >= 0 && java_start <= java_end && java_end <= jcall!(java_source).size()); for i in (java_start..java_end).rev() { jcall!(java_source).removeIndex(i); } };
        }
        if index >= 0 {
            if index >= jcall!(self.selection).size() {
                jcall!(self.selection).clear();
            } else {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                jcall!(self.selection).clear();
                if !sceneIndex || { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                    jcall!(self.selection).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
                    if sceneIndex {
                        for mut node in (self.instanceFilters).clone() {
                            jcall!(jcall!(self.state).picks(node.clone())).restrict(self.selection.clone());
                        }
                    }
                }
            }
        }
        if self.behaviorAction {
            let mut action: Option<Rc<RefCell<GDExtensionExpression>>> = { let java_object = (jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone()))).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<GDExtensionExpression, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<GDExtensionExpression>>>>().expect("ClassCastException").clone() }) };
            for i in (0..{ let java_bound = jcall!(self.selection).size(); java_bound }) {
                self.selected = i.clone();
                { let java_receiver = action.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(i.clone())), self.healthDefaults.clone(),); jcall!(java_receiver).applyTo(java_arguments.0, java_arguments.1, java_arguments.2); };
            }
            return true;
        }
        if self.pairSelection {
            return self.selectPair();
        }
        if self.resultNode >= 0 && ((self.r#type == String::from("Physics2::Collision")) || (self.r#type == String::from("Physics2::CollisionStarted"))) {
            return self.selectPhysicsPairs();
        }
        if ({ let java_value = (self.r#type == String::from("NoneCollide")) || (self.r#type == String::from("AllCollide")); java_value }) || ((self.r#type == String::from("CollisionNP")) && self.resultNode >= 0) {
            return self.collisionSelection(picked.clone());
        }
        if (self.r#type == String::from("CollisionNP")) {
            return self.colliding(picked.clone());
        }
        if (self.r#type == String::from("RaycastToPosition")) || (self.r#type == String::from("Raycast")) {
            if self.resultNode >= 0 {
                jcall!(jcall!(self.state).picks(self.resultNode.clone())).reset();
            }
            return self.raycast(picked.clone());
        }
        if ({ let java_value = ({ let java_value = self.resultNode >= 0 || (self.r#type == String::from("PickRandomInstance")); java_value }) || (self.r#type == String::from("AjoutHasard")); java_value }) || (self.r#type == String::from("EstTourne")) {
            let mut matches: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
            jcall!(matches).reset();
            if (self.r#type == String::from("PickRandomInstance")) || (self.r#type == String::from("AjoutHasard")) {
                let mut chosen: bool = jcall!(matches).choose(self.selection.clone(), ({ let java_field = jcall!(self.state).instanceRandom.clone(); java_field }).clone());
                if chosen && !self.inverted {
                    jcall!(matches).restrict(self.selection.clone());
                    { let java_arguments = (picked.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0)),); self.pick(java_arguments.0, java_arguments.1) };
                }
                return self.inverted != chosen;
            }
            if (self.r#type == String::from("EstTourne")) {
                let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(1), targets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                return { let java_receiver = matches.clone(); let java_arguments = (self.selection.clone(), targets.clone(), self.n(2), self.inverted.clone(),); let java_result = jcall!(java_receiver).facing(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
            }
            let mut found: bool = false;
            {
                self.selected = 0;
                while self.selected < jcall!(self.selection).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(self.selected.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                jcall!(matches).consider(layer.clone());
                if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) && self.inverted != self.test(layer.clone()) {
                    jcall!(matches).include(layer.clone());
                    if !found {
                        if (String::from("CollisionPoint") == self.r#type.clone()) {
                            self.pick(picked.clone(), layer.clone());
                        }
                        { let java_arguments = (self.createSource.clone(), layer.clone(),); self.pick(java_arguments.0, java_arguments.1) };
                    }
                    found = true;
                }
                self.selected += 1;
                }
            }
            return found.clone();
        }
        if (self.r#type == String::from("PickNearest")) {
            jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).remove(crate::java_into_object(self.nearestNode.clone()));
            if jcall!(self.selection).isEmpty() {
                return false;
            }
            let mut x: f64 = self.n(1);
            let mut y: f64 = self.n(2);
            let mut nearest: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(0)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            let mut best: f64 = ((((jcall!(({ let java_field = jcall!(nearest).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64) - x) as f64).hypot((((jcall!(({ let java_field = jcall!(nearest).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64) - y) as f64);
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                let mut distance: f64 = ((((jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64) - x) as f64).hypot((((jcall!(({ let java_field = jcall!(candidate).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64) - y) as f64);
                if (if self.inverted { distance > best } else { distance < best }) {
                    nearest = candidate.clone();
                    best = distance.clone();
                }
                }
            }
            self.pick(picked.clone(), nearest.clone());
            if self.nearestNode >= 0 {
                jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).put(crate::java_into_object(self.nearestNode.clone()), crate::java::lang::JavaSelf::java_box_reference(nearest.clone()));
            }
            return true;
        }
        if self.nearestNode >= 0 && { let java_receiver = self.selection.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).get(crate::java_into_object(self.nearestNode.clone())); java_argument },); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result } {
            jcall!(self.selection).clear();
            { let java_receiver = self.selection.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(self.state).nearestByNode.clone(); java_field })).get(crate::java_into_object(self.nearestNode.clone())); java_argument },); jcall!(java_receiver).add(java_arguments.0); };
        }
        if (self.r#type == String::from("PickedInstancesCount")) {
            return self.inverted != { let java_arguments = ((({ let java_arguments = (name.clone(), self.selection.clone(),); self.pickedCount(java_arguments.0, java_arguments.1) }) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
        }
        let mut action: bool = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = (self.r#type.starts_with(&String::from("LevelSelector::LevelSelector::")) && !self.r#type.ends_with(&String::from("::IsAnyLevelChosen"))) || !match (&self.orbitDefaults, &GDInstruction_NO_ORBIT.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || (self.r#type == String::from("ObjectStack::ObjectStack::AddOnTop")); java_value }) || (self.r#type == String::from("ObjectStack::ObjectStack::Remove")); java_value }) || (self.r#type == String::from("ObjectStack::ObjectStack::Clear")); java_value }) || self.r#type.starts_with(&String::from("Recolorizer::")); java_value }) || (self.r#type == String::from("PlayingCard::PlayingCard::SetCardId")); java_value }) || (self.r#type == String::from("GamepadTester::GamepadTester::SetPlayerId")); java_value }) || (self.r#type == String::from("CancellableDraggable::CancellableDraggable::CancelLastDragging")); java_value }) || (self.r#type == String::from("CancellableDraggable::CancellableDraggable::CancelLastDraggingS")); java_value }) || (self.r#type == String::from("Sticker::Sticker::Unstick")); java_value }) || (self.r#type == String::from("ObjectStack::ObjectStack::MoveInto")); java_value }) || (self.r#type == String::from("ObjectStack::ObjectStack::Shuffle")); java_value }) || (self.r#type == String::from("ThreeDFlip::ThreeDFlip::Flip")); java_value }) || (self.r#type == String::from("Territory::Territory::Initialize")); java_value }) || (self.r#type == String::from("PathPainter::PathPainter::Abort")); java_value }) || (self.r#type == String::from("PathPainter::PathPainter::Reset")); java_value }) || (self.r#type == String::from("PathPainter::PathPainter::DrawPathOnField")); java_value }) || (self.r#type == String::from("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")); java_value }) || (self.r#type.starts_with(&String::from("Turret::Turret::")) && !(self.r#type == String::from("Turret::Turret::IsMoving"))); java_value }) || (self.r#type == String::from("ThreeDFlip::ThreeDFlip::FlipToSecond")); java_value }) || (self.r#type.starts_with(&String::from("Flash::Flash")) && !self.r#type.ends_with(&String::from("::IsFlashing"))); java_value }) || (self.r#type == String::from("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")); java_value }) || self.r#type.starts_with(&String::from("VideoAction::")); java_value }) || (self.r#type == String::from("ObjectSpawner::ObjectSpawner::SetSpawnPeriod")); java_value }) || (self.r#type == String::from("ObjectSpawner::ObjectSpawner::SpawnObject")); java_value }) || (({ let java_value = ({ let java_value = self.r#type.starts_with(&String::from("MarchingSquares::MarchingSquaresBehavior::")) && !self.r#type.ends_with(&String::from("::ContainsPoint")); java_value }) && !self.r#type.ends_with(&String::from("::CheckFieldValue")); java_value }) && !self.r#type.ends_with(&String::from("::CheckFillOutside"))); java_value }) || self.r#type.starts_with(&String::from("PrimitiveDrawing::")); java_value }) || (self.r#type.starts_with(&String::from("Physics2::Add")) && self.r#type.contains(&String::from("Joint"))); java_value }) || (self.r#type == String::from("Physics2::SetFixedRotation")); java_value }) || (self.r#type == String::from("Physics2::SetDynamic")); java_value }) || (self.r#type == String::from("Physics2::ApplyImpulse")); java_value }) || (self.r#type == String::from("Physics2::ApplyForceTowardPosition")); java_value }) || (self.r#type == String::from("Physics2::SetStatic")); java_value }) || (self.r#type == String::from("Physics2::LinearVelocityX")); java_value }) || (self.r#type == String::from("Physics2::LinearVelocityY")); java_value }) || (self.r#type == String::from("Physics2::LinearVelocityAngle")); java_value }) || (self.r#type == String::from("Physics2::LinearDamping")); java_value }) || (self.r#type == String::from("Physics2::ApplyForce")); java_value }) || (self.r#type == String::from("Physics2::ApplyImpulseTowardPosition")); java_value }) || (self.r#type == String::from("Physics2::ApplyPolarImpulse")); java_value }) || (self.r#type == String::from("Physics2::ApplyPolarForce")); java_value }) || (self.r#type == String::from("Physics2::ApplyTorque")); java_value }) || (self.r#type == String::from("ModVarObjet")); java_value }) || (self.r#type == String::from("OpacityCapability::OpacityBehavior::SetValue")); java_value }) || (self.r#type == String::from("Player::PlayerBehavior::PutBomb")); java_value }) || (self.r#type == String::from("Player::PlayerBehavior::AllowToWalkOnBomb")); java_value }) || (self.r#type == String::from("Player::PlayerBehavior::SeparateFromBomb")); java_value }) || (self.r#type == String::from("PauseObjectTimer")); java_value }) || (self.r#type == String::from("UnPauseObjectTimer")); java_value }) || (self.r#type == String::from("RemoveObjectTimer")); java_value }) || (self.r#type == String::from("Delete")); java_value }) || (self.r#type == String::from("ResetObjectTimer")); java_value }) || (self.r#type == String::from("SetNumberObjectVariable")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectPositionTween2")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectOpacityTween2")); java_value }) || (self.r#type == String::from("Tween::AddObjectOpacityTween")); java_value }) || (self.r#type == String::from("Tween::AddObjectScaleTween")); java_value }) || (self.r#type == String::from("Tween::AddObjectAngleTween")); java_value }) || (self.r#type == String::from("Tween::AddObjectPositionTween")); java_value }) || (self.r#type == String::from("Tween::AddObjectPositionXTween")); java_value }) || (self.r#type == String::from("Tween::AddObjectPositionYTween")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectPositionXTween2")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectPositionYTween2")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectScaleTween2")); java_value }) || (self.r#type == String::from("SetCenter")); java_value }) || (self.r#type == String::from("SetCenterX")); java_value }) || (self.r#type == String::from("SetCenterY")); java_value }) || (self.r#type == String::from("FlippableCapability::FlippableBehavior::FlipY")); java_value }) || (self.r#type == String::from("FlippableCapability::FlippableBehavior::FlipX")); java_value }) || (self.r#type == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")); java_value }) || (self.r#type == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")); java_value }) || (self.r#type == String::from("ActivateBehavior")); java_value }) || self.r#type.starts_with(&String::from("TopDownMovementBehavior::Simulate")); java_value }) || (self.r#type == String::from("AdvancedJump::HorizontalDash::SimulateDashKey")); java_value }) || (self.r#type == String::from("AdvancedJump::DiveDash::SimulateDiveKey")); java_value }) || self.r#type.starts_with(&String::from("HedgehogPlatformer::HedgehogCharacter::Simulate")); java_value }) || (self.r#type == String::from("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateLeftKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateRightKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateJumpKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateUpKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateDownKey")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateLadderKey")); java_value }) || (self.r#type == String::from("TextContainerCapability::TextContainerBehavior::SetValue")); java_value }) || (self.r#type == String::from("TextInput::TextInputObject::SetText")); java_value }) || (self.r#type == String::from("TextObject::String")); java_value }) || (self.r#type == String::from("EnableEffect")); java_value }) || (self.r#type == String::from("SetEffectStringParameter")); java_value }) || (self.r#type == String::from("SetEffectDoubleParameter")); java_value }) || (self.r#type == String::from("SnapToGrid::SnapObjectToVirtualGrid")); java_value }) || (self.r#type == String::from("SetStringObjectVariable")); java_value }) || (self.r#type == String::from("SetBooleanObjectVariable")); java_value }) || (self.r#type == String::from("SetObjectVariableAsBoolean")); java_value }) || (self.r#type == String::from("Sticker::Sticker::Stick")); java_value }) || (self.r#type == String::from("ToggleObjectVariableAsBoolean")); java_value }) || (self.r#type == String::from("PushStringToObjectVariable")); java_value }) || (self.r#type == String::from("PushNumberToObjectVariable")); java_value }) || (self.r#type == String::from("ObjectVariableRemoveAt")); java_value }) || (self.r#type == String::from("PlatformBehavior::SetCanJump")); java_value }) || (self.r#type == String::from("PlatformBehavior::JumpSpeed")); java_value }) || (self.r#type == String::from("PlatformBehavior::SimulateControl")); java_value }) || (self.r#type == String::from("PlatformBehavior::JumpSustainTime")); java_value }) || (self.r#type == String::from("PlatformBehavior::Gravity")); java_value }) || (self.r#type == String::from("PlatformBehavior::MaxFallingSpeed")); java_value }) || (self.r#type == String::from("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")); java_value }) || (self.r#type == String::from("PlatformerTrajectory::PlatformerEvaluator::DrawJump")); java_value }) || (self.r#type == String::from("SetX")); java_value }) || (self.r#type == String::from("SetY")); java_value }) || (self.r#type == String::from("Show")); java_value }) || (self.r#type == String::from("Hide")); java_value }) || (self.r#type == String::from("BehaviorRemapper::RemapForPlatformer::SetCustom")); java_value }) || (self.r#type == String::from("PauseAnimation")); java_value }) || (self.r#type == String::from("PlayAnimation")); java_value }) || (self.r#type == String::from("AnimatableCapability::AnimatableBehavior::PauseAnimation")); java_value }) || (self.r#type == String::from("AnimatableCapability::AnimatableBehavior::PlayAnimation")); java_value }) || (self.r#type == String::from("BBText::SetWrappingWidth")); java_value }) || (self.r#type == String::from("BBText::SetColor")); java_value }) || (self.r#type == String::from("TextObject::Text::SetFontSize")); java_value }) || (self.r#type == String::from("TextObject::Scale")); java_value }) || (self.r#type == String::from("TextObject::WrappingWidth")); java_value }) || (self.r#type == String::from("ResourceBar::ResourceBar::SetValue")); java_value }) || (self.r#type == String::from("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")); java_value }) || (self.r#type == String::from("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")); java_value }) || (self.r#type == String::from("Tween::StopTween")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectVariableTween3")); java_value }) || (self.r#type == String::from("Tween::TweenBehavior::AddObjectOpacityTween3")); java_value }) || (self.r#type.starts_with(&String::from("AbilityBar::AbilityBar::")) && !self.r#type.ends_with(&String::from("::WasTriggered"))); java_value }) || (self.r#type == String::from("ScoreCounter::ScoreCounter::SetScore")); java_value }) || (self.r#type == String::from("PanelSpriteButton::PanelSpriteButton::SetLabelText")); java_value }) || (self.r#type == String::from("PanelSpriteButton::PanelSpriteButton::SetOpacity")); java_value }) || (self.r#type == String::from("PanelSpriteButton::PanelSpriteButton::Activate")); java_value }) || (self.r#type == String::from("TopDownMovementBehavior::MaxSpeed")); java_value }) || (self.r#type == String::from("TopDownMovementBehavior::Deceleration")); java_value }) || self.r#type.starts_with(&String::from("TileMap::Set")); java_value }) || (self.r#type == String::from("TopDownMovementBehavior::IgnoreDefaultControls")); java_value }) || (self.r#type == String::from("ChangeLayer")); java_value }) || (self.r#type == String::from("ChangeScaleWidth")); java_value }) || (self.r#type == String::from("ChangeScaleHeight")); java_value }) || (self.r#type == String::from("SetXY")); java_value }) || (self.r#type == String::from("MettreXY")); java_value }) || (self.r#type == String::from("MettreX")); java_value }) || (self.r#type == String::from("MettreY")); java_value }) || (self.r#type == String::from("Health::Health::Hit")); java_value }) || (self.r#type == String::from("Health::Health::SetHealth")); java_value }) || (self.r#type == String::from("MagneticEffect::MagneticEffect::Attraction")); java_value }) || (self.r#type == String::from("MagneticEffect::MagneticEffect::StopAttraction")); java_value }) || (self.r#type.starts_with(&String::from("RectangleMovement::RectangleMovement::")) && !self.r#type.contains(&String::from("::Is"))); java_value }) || (self.r#type == String::from("CurvedMovement::SpeedPathMovement::SetPath")); java_value }) || (self.r#type == String::from("CurvedMovement::SpeedPathMovement::SetPositionOnPath")); java_value }) || (self.r#type == String::from("CurvedMovement::SpeedPathMovement::AccelarateAt")); java_value }) || (self.r#type == String::from("AddForceVers")); java_value }) || (self.r#type == String::from("AddForceTowardObject")); java_value }) || (self.r#type == String::from("PutAroundPosition")); java_value }) || (self.r#type == String::from("PutAroundObject")); java_value }) || (self.r#type == String::from("AddForceAL")); java_value }) || (self.r#type == String::from("AddForceXY")); java_value }) || (self.r#type == String::from("ChangeScale")); java_value }) || (self.r#type == String::from("ChangePlan")); java_value }) || (self.r#type == String::from("SetZOrder")); java_value }) || (self.r#type == String::from("AnimatableCapability::AnimatableBehavior::SetSpeedScale")); java_value }) || (self.r#type == String::from("SpineObject::SpineObject::SetAnimation")); java_value }) || (self.r#type == String::from("ChangeAnimationSpeedScale")); java_value }) || (self.r#type == String::from("PlatformBehavior::MaxSpeed")); java_value }) || (self.r#type == String::from("FlipX")); java_value }) || (self.r#type == String::from("AnimatableCapability::AnimatableBehavior::SetName")); java_value }) || self.r#type.starts_with(&String::from("Bounce::Bounce::BounceOff")); java_value }) || (self.r#type == String::from("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")); java_value }) || (self.r#type == String::from("DraggablePhysics::DraggablePhysics::SetMaxForce")); java_value }) || (self.r#type == String::from("DraggablePhysics::DraggablePhysics::SetMouseButton")); java_value }) || (self.r#type == String::from("DraggablePhysics::DraggablePhysics::SetFrequency")); java_value }) || (self.r#type == String::from("DraggablePhysics::DraggablePhysics::SetDamping")); java_value }) || (self.r#type == String::from("DraggablePhysics::DraggablePhysics::ReleaseDrag")); java_value }) || (self.r#type == String::from("PanelSpriteSlider::PanelSpriteSlider::SetValue")); java_value }) || (self.r#type == String::from("PanelSpriteSlider::PanelSpriteSlider::Activate")); java_value }) || (self.r#type == String::from("ScalableCapability::ScalableBehavior::SetX")); java_value }) || (self.r#type == String::from("ScalableCapability::ScalableBehavior::SetY")); java_value }) || (self.r#type == String::from("ResizableCapability::ResizableBehavior::SetWidth")); java_value }) || (self.r#type == String::from("ResizableCapability::ResizableBehavior::SetHeight")); java_value }) || (self.r#type == String::from("FaceForward::FaceForward::SetRotationSpeed")); java_value }) || (self.r#type == String::from("Checkbox::Checkbox::SetChecked")); java_value }) || (self.r#type == String::from("DraggableSliderControl::DraggableSliderControl::SetValue")); java_value }) || (self.r#type == String::from("DraggableSliderControl::DraggableSliderControl::SetValueMax")); java_value }) || (self.r#type == String::from("BitmapText::SetTint")); java_value }) || (self.r#type == String::from("BitmapText::BitmapTextObject::SetText")); java_value }) || (self.r#type == String::from("BitmapText::BitmapTextObject::SetOpacity")); java_value }) || (self.r#type == String::from("ScalableCapability::ScalableBehavior::SetValue")); java_value }) || (self.r#type == String::from("ChangeColor")); java_value }) || (self.r#type == String::from("Opacity")); java_value }) || (self.r#type == String::from("Rotate")); java_value }) || (self.r#type == String::from("RotateTowardPosition")); java_value }) || (self.r#type == String::from("TourneVersPos")); java_value }) || (self.r#type == String::from("TourneVers")); java_value }) || (self.r#type == String::from("MultitouchJoystick::MultitouchJoystick::ActivateJoystick")); java_value }) || (self.r#type == String::from("RotateTowardAngle")); java_value }) || (self.r#type == String::from("TiledUnitsBar::TiledUnitsBar::SetValue")); java_value }) || (self.r#type == String::from("TiledSpriteObject::Width")); java_value }) || (self.r#type == String::from("TiledSpriteObject::SetOpacity")); java_value }) || (self.r#type == String::from("TiledSpriteObject::XOffset")); java_value }) || (self.r#type == String::from("TiledSpriteObject::YOffset")); java_value }) || (self.r#type == String::from("SeparateFromObjects")); java_value }) || (self.r#type == String::from("AddForceTowardPosition")); java_value }) || (self.r#type == String::from("PathfindingBehavior::MaxSpeed")); java_value }) || (self.r#type == String::from("PathfindingBehavior::SetDestination")); java_value }) || (self.r#type == String::from("NavMeshPathfinding::MoveTo")); java_value }) || (self.r#type == String::from("CharacterMovement::ChooseAnimationDirection")); java_value }) || (self.r#type == String::from("DrawPathfinding::DrawPathfinding::DrawPathfinding")); java_value }) || (self.r#type == String::from("SetAngle")); java_value }) || (self.r#type == String::from("ChangeDirection")); java_value }) || (self.r#type == String::from("Arreter")); java_value }) || (self.r#type == String::from("ClearForces")); java_value }) || (self.r#type == String::from("ChangeSprite")); java_value }) || (self.r#type == String::from("ChangeAnimation")); java_value }) || (self.r#type == String::from("SetAnimationName")); java_value }) || (self.r#type == String::from("AnimatableCapability::AnimatableBehavior::SetIndex"));
        let mut end: i32 = jcall!(self.selection).size();
        {
            self.selected = 0;
            while self.selected < end {
                'java_next_N150388: {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(self.selected.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if action {
                if ({ let java_value = !self.buttonFilter.is_empty(); java_value }) && self.buttonInverted == { let java_arguments = (layer.clone(), self.buttonFilter.clone(),); self.buttonMatches(java_arguments.0, java_arguments.1) } {
                    break 'java_next_N150388;
                }
                if ({ let java_value = ({ let java_value = { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(),); self.matchesNumbers(java_arguments.0) }; java_value }) && { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(),); self.matchesStrings(java_arguments.0) }; java_value }) && self.matchesCaptions(layer.clone()) {
                    self.change(layer.clone());
                }
            } else if self.pointerFilter && !{ let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                break 'java_next_N150388;
            } else if self.inverted != self.test(layer.clone()) {
                self.pick(picked.clone(), layer.clone());
                return true;
            }
                }
            self.selected += 1;
            }
        }
        return action.clone();
    }
    

    // throws Exception
    pub fn test(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        if (String::from("GamepadTester::GamepadTester::PlayerId") == self.r#type.clone()) {
            return (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gamepadTester.clone(); java_field }).len() as i32) > 0 && { let java_arguments = (({ let java_field = jcall!(jcall!(layer).as_GDGameLayer_mut().gamepadTester[(0) as usize]).player.clone(); java_field }).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if (String::from("ResizableCapability::ResizableBehavior::Width") == self.r#type.clone()) {
            return { let java_arguments = ((((if match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }), &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).width() })) as f64), 2,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if (String::from("ResizableCapability::ResizableBehavior::Height") == self.r#type.clone()) {
            return { let java_arguments = ((((if match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }), &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).height() })) as f64), 2,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if self.r#type.starts_with(&String::from("PathPainter::PathPainter::")) {
            if !jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).containsKey(layer.clone()) {
                return false;
            }
            let mut path: Option<Rc<RefCell<GDFieldPath>>> = jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).get(layer.clone());
            let mut x: f64 = self.number(String::from("CursorX()"));
            let mut y: f64 = self.number(String::from("CursorY()"));
            if { let java_receiver = path.clone(); let java_arguments = ({ let java_argument = jcall!(self.state).frameIndex(); java_argument }, jcall!(self.state).pointerDown1(String::from("Left")), x.clone(), y.clone(),); let java_result = jcall!(java_receiver).step(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result } {
                jcall!(path).display(layer.clone(), x.clone(), y.clone());
            }
            if self.r#type.ends_with(&String::from("::HasIntersectionWithBall")) {
                let mut fields: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), fields.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (fields).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut field: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(field)) }; java_value }) && jcall!(path).intersects(({ let java_field = jcall!(field).as_GDGameLayer_mut().field.clone(); java_field }).clone(), x.clone(), y.clone()) {
                        return true;
                    }
                    }
                }
                return false;
            }
            return jcall!(path).condition(self.r#type.clone());
        }
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if self.r#type.starts_with(&String::from("PlayingCard::PlayingCard::Check")) {
            return { let java_arguments = (layer.clone(), self.r#type.clone(), { let java_argument = self.p(1); java_argument }, self.p(2),); self.checkCard(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }
        if (String::from("ObjectStack::ObjectStack::CheckHeight") == self.r#type.clone()) {
            return ({ let java_value = ((jcall!(jcall!(self.state).stack(layer.clone())).size()) as f64); java_value }) == self.n(2);
        }
        if (String::from("MarchingSquares::MarchingSquaresBehavior::ContainsPoint") == self.r#type.clone()) {
            return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, self.n(3),); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1); java_result };
        }
        if (String::from("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue") == self.r#type.clone()) {
            return ({ let java_value = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, self.n(3),); let java_result = jcall!(java_receiver).valueAt(java_arguments.0, java_arguments.1); java_result }; java_value }) > self.n(4);
        }
        if (String::from("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside") == self.r#type.clone()) {
            return ({ let java_value = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).fillOutside(); java_value }) == self.copySetting(2);
        }
        if (String::from("ToggleSwitch::ToggleSwitch::IsChecked") == self.r#type.clone()) {
            return jcall!(jcall!(layer).control()).checked();
        }
        if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled") == self.r#type.clone()) {
            return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), jcall!(self.state).checked(layer.clone()),); let java_result = jcall!(java_receiver).justSwitched(java_arguments.0, java_arguments.1); java_result };
        }
        if (String::from("PanelSpriteButton::PanelSpriteButton::IsActivated") == self.r#type.clone()) {
            return jcall!(self.state).enabled(layer.clone(), String::from("ButtonFSM"));
        }
        if ({ let java_value = (self.r#type.starts_with(&String::from("ButtonStates::ButtonFSM::")) || self.r#type.starts_with(&String::from("PanelSpriteButton::PanelSpriteButton::"))); java_value }) && (({ let java_value = ({ let java_value = ({ let java_value = self.r#type.ends_with(&String::from("::IsIdle")) || self.r#type.ends_with(&String::from("::IsClicked")); java_value }) || self.r#type.ends_with(&String::from("::IsPressed")); java_value }) || self.r#type.ends_with(&String::from("::IsPressedOutside")); java_value }) || self.r#type.ends_with(&String::from("::IsHovered"))) {
            let mut buttonBehavior: String = (if self.r#type.starts_with(&String::from("PanelSpriteButton::")) { String::from("ButtonFSM") } else { self.p(1) });
            return ({ let java_value = jcall!(self.state).enabled(layer.clone(), buttonBehavior.clone()); java_value }) && { let java_arguments = (layer.clone(), self.r#type.clone(),); self.buttonMatches(java_arguments.0, java_arguments.1) };
        }
        if (self.r#type == String::from("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return ({ let java_field = jcall!(jcall!(self.state).spawner(layer.clone())).spawned.clone(); java_field }).clone();
        }
        if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked") == self.r#type.clone()) {
            return jcall!(self.state).checked(layer.clone());
        }
        if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") == self.r#type.clone()) {
            return jcall!(self.state).justSwitched(layer.clone(), true);
        }
        if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") == self.r#type.clone()) {
            return jcall!(self.state).justSwitched(layer.clone(), false);
        }
        if (String::from("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") == self.r#type.clone()) {
            return ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }; java_value }) && { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
        }
        if (String::from("DraggablePhysics::DraggablePhysics::IsBeingDragged") == self.r#type.clone()) {
            return jcall!(jcall!(self.state).physics()).dragging(layer.clone());
        }
        if (String::from("MultitouchJoystick::MultitouchJoystick::IsPressed") == self.r#type.clone()) || (String::from("MultitouchJoystick::MultitouchButton::IsPressed") == self.r#type.clone()) {
            return jcall!(self.state).pressing(layer.clone());
        }
        if (String::from("MultitouchJoystick::MultitouchButton::IsReleased") == self.r#type.clone()) {
            return jcall!(self.state).clicked(layer.clone());
        }
        if (String::from("ObjectStack::ObjectStack::Height") == self.r#type.clone()) {
            return { let java_arguments = ({ let java_argument = ((jcall!(jcall!(self.state).stack(layer.clone())).size()) as f64); java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if (String::from("ObjectStack::ObjectStack::IsEmpty") == self.r#type.clone()) {
            return jcall!(jcall!(self.state).stack(layer.clone())).isEmpty();
        }
        if ({ let java_value = ({ let java_value = (String::from("ObjectStack::Contains") == self.r#type.clone()) || (String::from("ObjectStack::ContainsAt") == self.r#type.clone()); java_value }) || (String::from("ObjectStack::HasOnTop") == self.r#type.clone()); java_value }) || (String::from("ObjectStack::ContainsBetween") == self.r#type.clone()) {
            let mut owners: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            { let java_arguments = (self.p(1), owners.clone(),); self.collect(java_arguments.0, java_arguments.1) };
            {
                let java_iterable = (self.context).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                if !crate::java::lang::JavaSelf::java_is_null(&(candidate)) && jcall!(owners).contains(crate::java::lang::JavaSelf::java_box_reference(candidate.clone())) {
                    jcall!(owners).clear();
                    jcall!(owners).add(crate::java::lang::JavaSelf::java_box_reference(candidate.clone()));
                    break;
                }
                }
            }
            let mut interval: bool = (self.r#type == String::from("ObjectStack::ContainsBetween"));
            let mut at: bool = (self.r#type == String::from("ObjectStack::ContainsAt"));
            let mut low: i32 = (if interval || at { ((self.n(4)) as i32) } else { 0 });
            let mut high: i32 = (if interval { ((self.n(5)) as i32) } else { (if at { low.clone() } else { i32::MAX.clone() }) });
            {
                let java_list = (owners).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                let mut stack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = jcall!(self.state).stack(owner.clone());
                let mut position: i32 = jcall!(stack).indexOf(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
                if position < 0 {
                    continue;
                }
                if (self.r#type == String::from("ObjectStack::HasOnTop")) {
                    if position == jcall!(stack).size() - 1 {
                        return true;
                    }
                } else if position >= low && position <= high {
                    return true;
                }
                }
            }
            return false;
        }
        if (String::from("ThreeDFlip::ThreeDFlip::IsFlipped") == self.r#type.clone()) {
            return jcall!(self.state).flipped(layer.clone());
        }
        if (String::from("AdvancedJump::AdvancedJump::CanCoyoteJump") == self.r#type.clone()) {
            return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).canCoyoteJump(layer.clone());
        }
        if (String::from("AbilityBar::AbilityBar::WasTriggered") == self.r#type.clone()) {
            return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).triggered(java_arguments.0); java_result };
        }
        if (String::from("ScoreCounter::ScoreCounter::Score") == self.r#type.clone()) {
            return { let java_arguments = (jcall!(layer).score(), 1,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if (self.r#type == String::from("Swipe::Swipe::IsDone")) {
            let mut gesture: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDInstructionState::Swipe>>> = ({ let java_field = jcall!(self.state).objectSwipe.clone(); java_field }).clone();
            jcall!(gesture).enabled = true;
            return ({ let java_value = ({ let java_field = jcall!(gesture).endFrame.clone(); java_field }) == jcall!(self.state).frameIndex() && ((({ let java_field = jcall!(gesture).end.clone(); java_field }) - ({ let java_field = jcall!(gesture).start.clone(); java_field })) as f64) <= self.swipeSeconds * 1000.0; java_value }) && jcall!(gesture).measure(String::from("Length")) >= self.swipeDistance;
        }
        if (String::from("DraggableSliderControl::DraggableSliderControl::IsBeingDragged") == self.r#type.clone()) && jcall!(self.state).hasViewControl(layer.clone()) {
            return jcall!(self.state).draggingControl(layer.clone());
        }
        if self.r#type.starts_with(&String::from("RectangleMovement::RectangleMovement::Is")) {
            return { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().rectanglePath.clone(); java_field }).clone(); let java_arguments = (self.r#type[(self.r#type.rfind(':').map(|index| index as i32).unwrap_or(-1) + 1) as usize..].to_string(),); let java_result = jcall!(java_receiver).matches(java_arguments.0); java_result };
        }
        if self.r#type.starts_with(&String::from("Flash::Flash")) && self.r#type.ends_with(&String::from("::IsFlashing")) {
            let mut kind: String = self.r#type[(7) as usize..(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1)) as usize].to_string();
            return jcall!({ let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1), kind.clone(), 0.1,); let java_result = jcall!(java_receiver).flash(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result }).running();
        }
        if (self.r#type == String::from("CurvedMovement::SpeedPathMovement::Speed")) {
            return { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).curves.clone(); java_field })).speed(layer.clone()), 2,); self.matches(java_arguments.0, java_arguments.1) };
        }
        if (self.r#type == String::from("Player::PlayerBehavior::CanPutBomb")) {
            return self.canPutBomb(layer.clone());
        }
        if jcall!(self.behaviorExpressions).containsKey(crate::java_into_object(self.r#type.clone())) {
            let mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = { let java_object = (jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>().cloned().expect("ClassCastException")) };
            let mut args: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![None; ((self.parameters.len() as i32) + 1) as usize];
            args[(1) as usize] = crate::java::lang::JavaSelf::java_box_reference(layer.clone());
            args[(2) as usize] = crate::java_into_object(self.p(1));
            let mut others: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            for p in (2..(self.parameters.len() as i32)) {
                { let java_arguments = (self.p(p.clone()), others.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                args[(p + 1) as usize] = crate::java_into_object((if jcall!(others).isEmpty() { self.s(p.clone()) } else { crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(others).get(0)) }));
            }
            jcall!(node).processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
            let mut result: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(node).getReturnValue();
            if (result).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) && (self.parameters.len() as i32) >= 4 {
                return GDInstructionOperands::compare({ let java_argument = (((({ let java_object = (result).clone(); java_object.map(|object| object.borrow().downcast_ref::<String>().cloned().expect("ClassCastException: not a String")).unwrap_or_default() }).cmp(&self.s(3)) as i32)) as f64); java_argument }, self.p(2), 0.0);
            }
            if crate::java::lang::Number::java_is_number(&(result)) && (self.parameters.len() as i32) >= 4 && (({ let java_value = ({ let java_value = ({ let java_value = (String::from("=") == self.p(2)); java_value }) || ({ let java_value = (String::from("!=") == self.p(2)); java_value }); java_value }) || ({ let java_value = self.p(2).starts_with(&String::from("<")); java_value }); java_value }) || ({ let java_value = self.p(2).starts_with(&String::from(">")); java_value })) {
                return { let java_arguments = (crate::java::lang::Number::java_number_double(&(((result).clone() /* as Number */))), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            return jcall!(true).equals(result.clone());
        }
        match self.r#type {
            switch_value if switch_value == String::from("Tween::Exists") || switch_value == String::from("Tween::HasFinished") => {
                return { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.s(2),); let java_result = jcall!(java_receiver).finished(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("Tween::IsPlaying") => {
                return { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.s(2),); let java_result = jcall!(java_receiver).playing(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("CompareObjectTimer") => {
                return { let java_arguments = ({ let java_argument = { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.s(1),); let java_result = jcall!(java_receiver).objectSeconds(java_arguments.0, java_arguments.1); java_result }; java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("AnimatableCapability::AnimatableBehavior::Index") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("OpacityCapability::OpacityBehavior::Value") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().opacity.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way") || switch_value == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way") => {
                if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface, _>(&(anyType)).is_some()) || !jcall!(self.state).pointerDown() {
                    return false;
                }
                let mut stick: Option<Rc<RefCell<dyn SoftJoystickInterface>>> = { let reference = (anyType).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn SoftJoystickInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) };
                if !{ let java_receiver = self.state.clone(); let java_arguments = ({ let java_argument = jcall!(stick).getId(); java_argument },); let java_result = jcall!(java_receiver).hasPointer(java_arguments.0); java_result } {
                    return false;
                }
                let mut stickX: f64 = ((jcall!(stick).StickForceX()) as f64);
                let mut stickY: f64 = ((jcall!(stick).StickForceY()) as f64);
                if (((stickX.clone()).abs()) as f64).max(((stickY.clone()).abs()) as f64) < 0.1 {
                    return false;
                }
                if self.r#type.ends_with(&String::from("8Way")) {
                    let mut vertical: String = (if ({ let java_value = (stickY.clone()).abs(); java_value }) > 0.4142 * (stickX.clone()).abs() { ((if stickY < 0.0 { String::from("Down") } else { String::from("Up") })) } else { String::from("") });
                    let mut horizontal: String = (if ({ let java_value = (stickX.clone()).abs(); java_value }) > 0.4142 * (stickY.clone()).abs() { ((if stickX < 0.0 { String::from("Left") } else { String::from("Right") })) } else { String::from("") });
                    return (format!("{}{}", vertical, horizontal)).eq_ignore_ascii_case(&self.s(1));
                }
                let mut pushed: String = (if ({ let java_value = (stickX.clone()).abs(); java_value }) > (stickY.clone()).abs() { ((if stickX < 0.0 { String::from("Left") } else { String::from("Right") })) } else { ((if stickY < 0.0 { String::from("Down") } else { String::from("Up") })) });
                return pushed.eq_ignore_ascii_case(&self.s(1));
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround") => {
                return { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(2); java_argument }, self.n(3),); let java_result = jcall!(java_receiver).movingAround(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::IsMoving") => {
                return ({ let java_value = ({ let java_value = jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).moving(layer.clone()); java_value }) || jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled() != 0_i64; java_value }) || jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled() != 0_i64;
            }
            switch_value if switch_value == String::from("Distance") => {
                let mut distanceTargets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(1), distanceTargets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                let mut limit: f64 = self.n(2);
                {
                    let java_list = (distanceTargets).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut otherLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if ({ let java_value = !match (&layer, &otherLayer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(otherLayer)) }; java_value }) && ((({ let java_value = jcall!(({ let java_field = jcall!(otherLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(anyType).CenterX()) as f64).hypot((({ let java_value = jcall!(({ let java_field = jcall!(otherLayer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(anyType).CenterY()) as f64) < limit {
                        return true;
                    }
                    }
                }
                return false;
            }
            switch_value if switch_value == String::from("ZOrder") || switch_value == String::from("Plan") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) - ({ let java_field = jcall!(anyType).as_GDObject_mut().placementDepthBase.clone(); java_field })) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("TileMap::TilemapJsonFile") => {
                return (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).file.clone(); java_field }) == self.p(1));
            }
            switch_value if switch_value == String::from("TileMap::DisplayMode") => {
                return (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).mode.clone(); java_field }) == self.s(1));
            }
            switch_value if switch_value == String::from("TileMap::LayerIndex") => {
                return { let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).index.clone(); java_field })) as f64).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Sprite") => {
                return { let java_arguments = ({ let java_argument = (({ let java_arguments = (); crate::org::mapeditor::core::Animation::AnimationDyn::getFrame(jcall!({ let receiver = jcall!(layer).getIndexedAnimationInterface(); receiver })) }) as f64); java_argument }, 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround") => {
                return { let java_receiver = ({ let java_field = jcall!(self.state).paths.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(2); java_argument }, self.n(3),); let java_result = jcall!(java_receiver).movingAround(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("PathfindingBehavior::Speed") => {
                return { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).paths.clone(); java_field })).speed(layer.clone()), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("BehaviorActivated") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("CharacterMovement::IsMoving") => {
                return ({ let java_value = jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).moving(layer.clone()); java_value }) || ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(2),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result }; java_value }) && jcall!(({ let java_field = jcall!(self.state).navigation.clone(); java_field })).distanceSquared(layer.clone()) > 9;
            }
            switch_value if switch_value == String::from("NavMeshPathfinding::DestinationReached") => {
                return jcall!(({ let java_field = jcall!(self.state).navigation.clone(); java_field })).reached(layer.clone());
            }
            switch_value if switch_value == String::from("NavMeshPathfinding::PathFound") => {
                return jcall!(({ let java_field = jcall!(self.state).navigation.clone(); java_field })).found(layer.clone());
            }
            switch_value if switch_value == String::from("Physics2::IsSleeping") => {
                return jcall!(jcall!(self.state).physics()).sleeping(layer.clone());
            }
            switch_value if switch_value == String::from("Physics2::JointFirstObject") => {
                return jcall!(jcall!(self.state).physics()).firstJointBody(layer.clone(), ((self.n(2)) as i32));
            }
            switch_value if switch_value == String::from("PathfindingBehavior::PathFound") => {
                return jcall!(({ let java_field = jcall!(self.state).paths.clone(); java_field })).found(layer.clone());
            }
            switch_value if switch_value == String::from("ScalableCapability::ScalableBehavior::X") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("ScalableCapability::ScalableBehavior::Y") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("ResizableCapability::ResizableBehavior::Width") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("ResizableCapability::ResizableBehavior::Height") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64).clone(), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("ScaleWidth") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("BBText::IsWrappingWidth") => {
                return { let java_arguments = (((({ let java_field = jcall!(jcall!(layer).textStyle()).wrap.clone(); java_field })) as f64).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Video::ToggleRequested") => {
                {
                    if !{ let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).overPointer(java_arguments.0, java_arguments.1, java_arguments.2); java_result } {
                        return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).toggleRequested(false);
                    }
                    if jcall!(self.state).held(String::from("Space")) {
                        return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).toggleRequested(true);
                    }
                    if !jcall!(self.state).pointerReleased(String::from("Left")) {
                        return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).toggleRequested(false);
                    }
                    let mut videoControls: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(1), videoControls.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (videoControls).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut button: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if jcall!(self.state).clicked(button.clone()) {
                            return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).toggleRequested(true);
                        }
                        }
                    }
                    { let java_arguments = (self.p(2), videoControls.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (videoControls).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if jcall!(self.state).clicked(control.clone()) {
                            return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).toggleRequested(false);
                        }
                        }
                    }
                    return { let java_receiver = ({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field }).clone(); let java_arguments = (jcall!(self.state).clicked(layer.clone()),); let java_result = jcall!(java_receiver).toggleRequested(java_arguments.0); java_result };
                }
            }
            switch_value if switch_value == String::from("Video::WasPlaying") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).wasPlaying();
            }
            switch_value if switch_value == String::from("Video::WasPaused") => {
                return !jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).wasPlaying();
            }
            switch_value if switch_value == String::from("Video::Play") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).playing();
            }
            switch_value if switch_value == String::from("Video::Pause") => {
                return !jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).playing();
            }
            switch_value if switch_value == String::from("Video::Mute") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).muted();
            }
            switch_value if switch_value == String::from("Video::Loop") => {
                return jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).looping();
            }
            switch_value if switch_value == String::from("Video::Volume") => {
                return { let java_arguments = (jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).volume(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Video::CurrentTime") => {
                return { let java_arguments = (jcall!(({ let java_field = jcall!(anyType).as_GDObject_mut().video.clone(); java_field })).time(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Opacity") || switch_value == String::from("CompareOpacity") || switch_value == String::from("TextObject::Opacity") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().opacity.clone(); java_field })) as f64).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("PosX") => {
                return { let java_arguments = (((jcall!(anyType).X()) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("PosY") => {
                return { let java_arguments = (((jcall!(anyType).Y()) as f64), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("ObjectVariableChildCount") => {
                return { let java_arguments = ({ let java_argument = (({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) },); let java_result = jcall!(java_receiver).count(java_arguments.0, java_arguments.1); java_result }) as f64); java_argument }, 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("BooleanObjectVariable") => {
                let mut booleanPath: String = (if self.p(1).contains(&String::from("[")) { { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) } } else { self.p(1) });
                return ({ let java_value = (({ let java_value = jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), booleanPath.clone()); java_value }) && { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), booleanPath.clone()); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }); java_value }) == ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
            }
            switch_value if switch_value == String::from("ObjectVariableAsBoolean") => {
                return ({ let java_value = { let java_receiver = true.clone(); let java_arguments = ({ let java_argument = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }; java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value }) == ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
            }
            switch_value if switch_value == String::from("TextInput::TextInputObject::Focused") => {
                return jcall!({ let receiver = jcall!({ let receiver = jcall!(layer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }).hasFocus();
            }
            switch_value if switch_value == String::from("CompareObjectText") || switch_value == String::from("TextInput::TextInputObject::Text") => {
                return GDInstructionOperands::compare({ let java_argument = (((jcall!(layer).Text().cmp(&self.s(2)) as i32)) as f64); java_argument }, self.p(1), 0.0);
            }
            switch_value if switch_value == String::from("TextContainerCapability::TextContainerBehavior::Value") => {
                return GDInstructionOperands::compare({ let java_argument = (((jcall!(layer).Text().cmp(&self.s(3)) as i32)) as f64); java_argument }, self.p(2), 0.0);
            }
            switch_value if switch_value == String::from("VarObjet") => {
                if ({ let java_value = self.p(3).contains(&String::from(".Variable(")); java_value }) || ({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }).as_ref().is_some_and(|value| value.borrow().as_ref().is::<String>()) {
                    return { let java_arguments = ({ let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); self.numericVariable(java_arguments.0, java_arguments.1) }, 2,); self.matches(java_arguments.0, java_arguments.1) };
                }
            }
            switch_value if switch_value == String::from("NumberObjectVariable") => {
                let mut objectNumber: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                return { let java_arguments = ((if crate::java::lang::Number::java_is_number(&(objectNumber)) { crate::java::lang::Number::java_number_double(&(((objectNumber).clone() /* as Number */))) } else { ((0) as f64) }), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("StringObjectVariable") => {
                let mut value: String = (if { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result } { { let java_object = ({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), self.p(1),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } } } else { String::from("") });
                return GDInstructionOperands::compare({ let java_argument = (((value.cmp(&self.s(3)) as i32)) as f64); java_argument }, self.p(2), 0.0);
            }
            switch_value if switch_value == String::from("IsEffectEnabled") => {
                let mut effect: String = self.s(1);
                return ({ let java_value = jcall!(anyType).hasEffect(effect.clone()); java_value }) && !crate::java_object_equals(&crate::java_into_object((String::from("false")).clone()), &({ let java_argument = jcall!(jcall!(self.state).effects(layer.clone())).get(crate::java_into_object(effect.clone())); java_argument }));
            }
            switch_value if switch_value == String::from("Checkbox::Checkbox::IsChecked") => {
                return jcall!(jcall!(layer).control()).checked();
            }
            switch_value if switch_value == String::from("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged") => {
                return ({ let java_value = jcall!(self.state).enabled(layer.clone(), String::from("PanelSpriteSlider")); java_value }) && jcall!(self.state).pressing(layer.clone());
            }
            switch_value if switch_value == String::from("LevelSelector::LevelSelector::IsAnyLevelChosen") => {
                return ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).chosen.clone(); java_field }) > 0;
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::XVelocity") => {
                return { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).velocity(layer.clone(), true), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::YVelocity") => {
                return { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).velocity(layer.clone(), false), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Visible") => {
                return { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) };
            }
            switch_value if switch_value == String::from("Invisible") => {
                return !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) };
            }
            switch_value if switch_value == String::from("Arret") => {
                return ({ let java_value = ({ let java_value = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled() == 0_i64; java_value }) && jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled() == 0_i64; java_value }) && jcall!({ let receiver = jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) }).getVelocityZBasicDecimalP(); receiver }).getUnscaled() == 0_i64;
            }
            switch_value if switch_value == String::from("Animation") => {
                return { let java_arguments = (((({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })) as f64).clone(), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("PlatformBehavior::CanJump") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).canJump(layer.clone());
            }
            switch_value if switch_value == String::from("PlatformBehavior::IsJumping") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).jumping(layer.clone());
            }
            switch_value if switch_value == String::from("Turret::Turret::IsMoving") => {
                return jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).moving();
            }
            switch_value if switch_value == String::from("PlatformBehavior::IsMoving") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).moving(layer.clone());
            }
            switch_value if switch_value == String::from("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).movingEvenALittle(layer.clone());
            }
            switch_value if switch_value == String::from("PlatformBehavior::IsFalling") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).falling(layer.clone());
            }
            switch_value if switch_value == String::from("PlatformBehavior::IsOnLadder") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).onLadder(layer.clone());
            }
            switch_value if switch_value == String::from("PlatformBehavior::IsOnFloor") => {
                return jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).grounded(layer.clone());
            }
            switch_value if switch_value == String::from("PanelSpriteButton::PanelSpriteButton::IsClicked") || switch_value == String::from("ButtonStates::ButtonFSM::IsClicked") => {
                return jcall!(self.state).clicked(layer.clone());
            }
            switch_value if switch_value == String::from("ObjectTimerPaused") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.s(1),); let java_result = jcall!(java_receiver).objectTimerPaused(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("ObjectTimer") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(1); java_argument }, self.n(2),); let java_result = jcall!(java_receiver).objectTimerReached(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("ButtonStates::ButtonFSM::IsHovered") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("PanelSpriteButton::PanelSpriteButton::IsPressed") || switch_value == String::from("ButtonStates::ButtonFSM::IsPressed") => {
                return jcall!(self.state).pressing(layer.clone());
            }
            switch_value if switch_value == String::from("FlippableCapability::FlippableBehavior::FlippedX") => {
                return ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }) < 0.0_f32;
            }
            switch_value if switch_value == String::from("FlippableCapability::FlippableBehavior::FlippedY") => {
                return ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }) < 0.0_f32;
            }
            switch_value if switch_value == String::from("HasNoForces") => {
                return ({ let java_value = ({ let java_value = jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).speed(layer.clone()) == 0.0; java_value }) && jcall!(layer).isMovingX() == 0; java_value }) && jcall!(layer).isMovingY() == 0;
            }
            switch_value if switch_value == String::from("DraggableBehavior::Dragged") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1),); let java_result = jcall!(java_receiver).dragging(java_arguments.0, java_arguments.1); java_result };
            }
            switch_value if switch_value == String::from("CancellableDraggable::CancellableDraggable::DraggingIsCancelled") => {
                return jcall!(self.state).dragCancelled(layer.clone());
            }
            switch_value if switch_value == String::from("DraggableBehavior::Dropped") => {
                return jcall!(self.state).dropped(layer.clone());
            }
            switch_value if switch_value == String::from("Physics2::IsStatic") => {
                return jcall!(jcall!(self.state).physics()).stationary(layer.clone());
            }
            switch_value if switch_value == String::from("Physics2::LinearVelocityLength") => {
                return { let java_arguments = (((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), true)) as f64).hypot((jcall!(jcall!(self.state).physics()).velocity(layer.clone(), false)) as f64), 2,); self.matches(java_arguments.0, java_arguments.1) };
            }
            switch_value if switch_value == String::from("Physics2::CollisionStarted") || switch_value == String::from("Physics2::Collision") => {
                let mut colliders: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), colliders.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                return jcall!(jcall!(self.state).physics()).touching(layer.clone(), colliders.clone(), (String::from("Physics2::CollisionStarted") == self.r#type.clone()));
            }
            switch_value if switch_value == String::from("CollisionPoint") => {
                return { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = ((((({ let java_value = self.n(1); java_value }) + self.originX * (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32); java_argument }, ((((({ let java_value = self.n(2); java_value }) + self.originY * (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32),); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("SpineObject::SpineObject::Animation") => {
                return GDInstructionOperands::compare(((({ let java_field = jcall!(anyType).as_GDObject_mut().animationMixingDuration.clone(); java_field })) as f64).clone(), { let java_argument = self.p(1); java_argument }, ((((self.n(2)) as f32)) as f64));
            }
            switch_value if switch_value == String::from("AnimatableCapability::AnimatableBehavior::Name") => {
                return GDInstructionOperands::compare({ let java_argument = ((({ let java_receiver = anyType.clone(); let java_arguments = (({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result }.cmp(&self.s(3)) as i32)) as f64); java_argument }, self.p(2), 0.0);
            }
            switch_value if switch_value == String::from("AnimationName") => {
                return (self.s(1) == { let java_argument = { let java_receiver = anyType.clone(); let java_arguments = (({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result }; java_argument });
            }
            switch_value if switch_value == String::from("SourisSurObjet") || switch_value == String::from("IsCursorOnObject") => {
                return { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = jcall!(self.util).MouseX(); java_argument }, jcall!(self.util).MouseY(),); let java_result = jcall!(java_receiver).hovered(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            switch_value if switch_value == String::from("AnimatableCapability::AnimatableBehavior::HasAnimationEnded") => {
                return ({ let java_value = jcall!(layer).singleFrameEnded(); java_value }) || jcall!(layer).hasAnimationEnded();
            }
            switch_value if switch_value == String::from("AnimationEnded") || switch_value == String::from("AnimationEnded2") => {
                return jcall!(layer).hasAnimationEnded();
            }
            switch_value if switch_value == String::from("AngleOfDisplacement") || switch_value == String::from("IsTotalForceAngleAround") => {
                let mut vx: f64 = ((jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled()) as f64);
                let mut vy: f64 = ((jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled()) as f64);
                let mut angle: f64 = (if jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).speed(layer.clone()) > 0.0 { jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).angle(layer.clone()) } else { ((((vy) as f64).atan2((vx) as f64)) as f64).to_degrees() });
                if (String::from("AngleOfDisplacement") == self.r#type.clone()) {
                    return ({ let java_value = (self.n(1) - ((if angle < 0.0 { angle + 360.0 } else { angle.clone() }))).abs(); java_value }) < self.n(2) / 2.0;
                }
                return GDInstruction::around(angle.clone(), { let java_argument = self.n(1); java_argument }, self.n(2));
            }
            _ => {
                return { let java_arguments = (GDInstructionOperands::property(anyType.clone(), self.r#type.clone()), 1,); self.matches(java_arguments.0, java_arguments.1) };
            }
        }
    }
    

    pub fn around(mut angle: f64, mut target: f64, mut tolerance: f64) -> bool {
        return ({ let x = (angle - target) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } }).abs() <= tolerance;
    }
    

    // throws Exception
    pub fn centerPosition(&mut self, mut position: i32, mut size: i32, mut op: i32) -> i32 {
        let mut center: f64 = ((position) as f64) + ((size) as f64) * 0.5;
        let mut value: f64 = self.n(op + 1);
        match self.p(op.clone()) {
            switch_value if switch_value == String::from("+") => {
                return position + ((value) as i32);
            }
            switch_value if switch_value == String::from("-") => {
                return position - ((value) as i32);
            }
            switch_value if switch_value == String::from("*") => {
                return (((center * value - ((size) as f64) * 0.5)) as i32);
            }
            switch_value if switch_value == String::from("/") => {
                return (if value == 0.0 { position.clone() } else { (((center / value - ((size) as f64) * 0.5)) as i32) });
            }
            _ => {
                return (((value - ((size) as f64) * 0.5)) as i32);
            }
        }
    }
    

    // throws Exception
    pub fn reflect(&mut self, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>) -> bool {
        { let java_arguments = (self.p(5), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        if jcall!(self.selection).isEmpty() {
            return false;
        }
        let mut surface: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0)))) };
        { let java_arguments = (self.p(2), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        {
            self.selected = 0;
            while self.selected < jcall!(self.selection).size() {
                'java_next_N161352: {
            let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(self.selected.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) } {
                break 'java_next_N161352;
            }
            if !jcall!(({ let java_field = jcall!(self.state).reflections.clone(); java_field })).containsKey(source.clone()) {
                jcall!(({ let java_field = jcall!(self.state).reflections.clone(); java_field })).put(source.clone(), HashMap::new());
            }
            let mut copies: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = jcall!(({ let java_field = jcall!(self.state).reflections.clone(); java_field })).get(source.clone());
            let mut target: String = self.p(1);
            let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(source)) };
            let mut y: i32 = ({ let java_value = 2 * surface - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(source)) } - ({ let java_field = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }); java_value }) + ((self.n(3)) as i32);
            if ({ let java_value = !jcall!(copies).containsKey(crate::java_into_object(target.clone())); java_value }) || jcall!({ let receiver = jcall!(copies).get(crate::java_into_object(target.clone())); receiver }).isDestroyed() {
                { let java_receiver = copies.clone(); let java_arguments = (crate::java_into_object(target.clone()), { let java_argument = crate::java::lang::JavaSelf::java_box_reference({ let java_receiver = factory.clone(); let java_arguments = (self.state.clone(), x.clone(), y.clone(), self.s(7),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result }); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            }
            let mut mirror: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(copies).get(crate::java_into_object(target.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = (String::from("yes") == self.p(8)); java_value }) || ({ let java_value = (String::from("true") == self.p(8)); java_value }) {
                jcall!(mirror).setDestroyed(true);
                jcall!(copies).remove(crate::java_into_object(target.clone()));
                break 'java_next_N161352;
            }
            { let java_arguments = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(source)) }; java_value }) && ((y) as f64) >= ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(source)) }) as f64); java_value }) + self.n(9),); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(mirror), java_arguments.0) };
            { let java_receiver = mirror.clone(); let java_arguments = (source.clone(), x.clone(), y.clone(), ((self.n(4)) as i32),); jcall!(java_receiver).reflect(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                }
            self.selected += 1;
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn bounce(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut obstacles: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        { let java_arguments = (self.p(2), obstacles.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        {
            let java_list = (obstacles).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if match (&obstacle, &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(obstacle)) } {
                continue;
            }
            if !match (&({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                let mut shift: Vec<f64> = vec![0.0; (2) as usize];
                if !GDInstruction::fieldContact(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().field.clone(); java_field }).clone(), layer.clone(), shift.clone()) {
                    continue;
                }
                let mut horizontal: bool = shift[(0) as usize] != 0.0;
                let mut sign: i32 = (if ((if horizontal { shift[(0) as usize].clone() } else { shift[(1) as usize].clone() })) < 0.0 { -1 } else { 1 });
                if horizontal {
                    let mut value: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled();
                    jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).setint(sign * (((value.clone()).abs()) as i32));
                } else {
                    let mut value: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled();
                    jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).setint(sign * (((value.clone()).abs()) as i32));
                }
                jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).reflect(layer.clone(), horizontal.clone(), sign.clone());
                { let java_arguments = ({ let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + ((shift[(0) as usize]) as i32); java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + ((shift[(1) as usize]) as i32); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().forceAngle = jcall!(layer).linearVelocityAngle();
                jcall!(layer).updateGDObject(0_i64.clone());
                break;
            }
            if ({ let java_value = ({ let java_value = ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().orbitSurface.clone(); java_field }) && ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) == 0; java_value }) && jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).speed(layer.clone()) > 0.0; java_value }) && (self.r#type == String::from("Bounce::Bounce::BounceOff")) {
                let mut contact: Vec<f64> = vec![0.0; (3) as usize];
                if !GDInstruction::orbitContact(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), contact.clone()) {
                    continue;
                }
                jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).reflectNormal(layer.clone(), contact[(0) as usize].clone(), contact[(1) as usize].clone());
                { let java_arguments = ({ let java_argument = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_value }) + ((((contact[(0) as usize] * contact[(2) as usize]) as f64).round() as i64) as i32); java_argument }, { let java_argument = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_value }) + ((((contact[(1) as usize] * contact[(2) as usize]) as f64).round() as i64) as i32); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(layer).updateGDObject(0_i64.clone());
                break;
            }
            let mut dx: i32 = ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }) as i32).min(({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(obstacle)) }) as i32); java_value }) - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as i32).max(({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) as i32);
            let mut dy: i32 = ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }) as i32).min(({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(obstacle)) }) as i32); java_value }) - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as i32).max(({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) as i32);
            if dx < 0 || dy < 0 {
                continue;
            }
            let mut horizontal: bool = self.r#type.ends_with(&String::from("Horizontally")) || (!self.r#type.ends_with(&String::from("Vertically")) && dx < dy);
            let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) };
            let mut y: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
            if horizontal {
                let mut sign: i32 = (if ({ let java_value = x + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }; java_value }) < ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(obstacle)) } { -1 } else { 1 });
                let mut value: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled();
                jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).setint(sign * (((value.clone()).abs()) as i32));
                jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).reflect(layer.clone(), true, sign.clone());
                { let java_arguments = (x + sign * (dx + 1), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            } else {
                let mut sign: i32 = (if ({ let java_value = y + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }; java_value }) < ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(obstacle)) } { -1 } else { 1 });
                let mut value: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).getUnscaled();
                jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(jcall!(layer)) })) }).setint(sign * (((value.clone()).abs()) as i32));
                jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).reflect(layer.clone(), false, sign.clone());
                { let java_arguments = (x.clone(), y + sign * (dy + 1), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            }
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().forceAngle = jcall!(layer).linearVelocityAngle();
            jcall!(layer).updateGDObject(0_i64.clone());
            break;
            }
        }
    }
    

    // throws Exception
    pub fn speedValue(&mut self, mut current: f64, mut operator: i32) -> f64 {
        let mut operand: f64 = self.n(operator + 1);
        match self.p(operator.clone()) {
            switch_value if switch_value == String::from("+") => {
                return current + operand;
            }
            switch_value if switch_value == String::from("-") => {
                return current - operand;
            }
            switch_value if switch_value == String::from("*") => {
                return current * operand;
            }
            switch_value if switch_value == String::from("/") => {
                return (if operand == 0.0 { current.clone() } else { current / operand });
            }
            _ => {
                return operand.clone();
            }
        }
    }
    

    // throws Exception
    pub fn spawn(&mut self, mut index: i32, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut target: Option<Rc<RefCell<GDExtensionObjectList>>>) -> bool {
        self.spawnTarget[(0) as usize] = target.clone();
        return self.execute2(index.clone(), picked.clone());
    }
    

    pub fn moveStackRange(mut destination: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut height: i32, mut source: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut lower: i32, mut upper: i32) {
        let mut first: i32 = ((0) as i32).max((lower) as i32);
        let mut last: i32 = ((upper) as i32).min((jcall!(source).size() - 1) as i32);
        if first > last {
            return;
        }
        let mut position: i32 = (if height < 0 { ((0) as i32).max((jcall!(destination).size() + height) as i32) } else { ((height) as i32).min((jcall!(destination).size()) as i32) });
        let mut moved: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = { let java_source = (source).clone(); let java_start = first; let java_end = last + 1; assert!(java_start >= 0 && java_start <= java_end && java_end <= jcall!(java_source).size()); let java_copy = ArrayList::new(); for i in java_start..java_end { let java_item = jcall!(java_source).get(i); jcall!(java_copy).add(java_item); } java_copy };
        { let java_source = (source).clone(); let java_start = first; let java_end = last + 1; assert!(java_start >= 0 && java_start <= java_end && java_end <= jcall!(java_source).size()); for i in (java_start..java_end).rev() { jcall!(java_source).removeIndex(i); } };
        { let java_list = (destination).clone(); let java_pos = ((position) as i32).min((jcall!(destination).size()) as i32); let java_items = (moved).clone(); assert!((0..=jcall!(java_list).size()).contains(&java_pos)); let java_count = jcall!(java_items).size(); let snapshot: Vec<_> = (0..java_count).map(|i| jcall!(java_items).get(i)).collect(); for (i, item) in snapshot.into_iter().enumerate() { jcall!(java_list).insertElementAt(item, java_pos + i as i32); } java_count != 0 };
    }
    

    // throws Exception
    pub fn change(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }), &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && self.r#type.starts_with(&String::from("PrimitiveDrawing::")) {
            let mut surface: Option<Rc<RefCell<GDStrokeSurface>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }).clone();
            match self.r#type {
                switch_value if switch_value == String::from("PrimitiveDrawing::Drawer::ClearShapes") => {
                    jcall!(surface).clear();
                    return;
                }
                switch_value if switch_value == String::from("PrimitiveDrawing::OutlineColor") || switch_value == String::from("PrimitiveDrawing::FillColor") => {
                    { let java_receiver = surface.clone(); let java_arguments = ({ let java_argument = GDRichText::rgb(self.s(1)); java_argument },); jcall!(java_receiver).setColor(java_arguments.0); };
                    return;
                }
                switch_value if switch_value == String::from("PrimitiveDrawing::LineV2") => {
                    {
                        let mut x: f64 = self.n(3);
                        let mut y: f64 = self.n(4);
                        let mut start: bool = ({ let java_value = jcall!(surface).width() == 0; java_value }) && jcall!(self.state).pressNumber() > 0_i64;
                        let mut priorX: f64 = (if start { x.clone() } else { self.n(1) });
                        let mut priorY: f64 = (if start { y.clone() } else { self.n(2) });
                        { let java_receiver = surface.clone(); let java_arguments = ({ let java_argument = priorX - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, { let java_argument = priorY - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64); java_argument }, { let java_argument = x - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_argument }, { let java_argument = y - (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64); java_argument }, self.n(5),); jcall!(java_receiver).stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                        return;
                    }
                }
                switch_value if switch_value == String::from("PrimitiveDrawing::Circle") => {
                    let mut centerX: f64 = ({ let java_value = self.n(1); java_value }) - ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) as f64); java_value });
                    let mut centerY: f64 = ({ let java_value = self.n(2); java_value }) - ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) as f64); java_value });
                    { let java_receiver = surface.clone(); let java_arguments = (centerX.clone(), centerY.clone(), centerX.clone(), centerY.clone(), 2.0 * self.n(3),); jcall!(java_receiver).stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                    return;
                }
                _ => {
                    
                }
            }
        }
        if self.fieldCellWidth > 0 && match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            { let java_receiver = layer.clone(); let java_arguments = ({ let java_argument = jcall!(self.util).SceneWindowWidth(); java_argument }, jcall!(self.util).SceneWindowHeight(), self.fieldCellWidth.clone(), self.fieldCellHeight.clone(),); jcall!(java_receiver).initField(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).setInterpolated(true);
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).setFill(255, 255, 255, 255);
        }
        if self.r#type.starts_with(&String::from("Flash::Flash")) {
            let mut kind: String = self.r#type[(7) as usize..(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1)) as usize].to_string();
            let mut flash: Option<Rc<RefCell<GDFlash>>> = { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1), kind.clone(), 0.1,); let java_result = jcall!(java_receiver).flash(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
            if self.r#type.ends_with(&String::from("::Stop")) {
                jcall!(flash).stop(layer.clone(), self.state.clone());
            } else if self.r#type.ends_with(&String::from("::SetHalfPeriodTime")) {
                { let java_receiver = flash.clone(); let java_arguments = ({ let java_arguments = (jcall!(flash).period(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).period1(java_arguments.0); };
            } else if self.r#type.ends_with(&String::from("::Flash")) {
                let mut opacity: bool = (kind == String::from("FlashOpacity"));
                { let java_receiver = flash.clone(); let java_arguments = (layer.clone(), self.state.clone(), { let java_argument = self.n((if opacity { 3 } else { 2 })); java_argument }, { let java_argument = (if (kind == String::from("FlashColor")) { { let java_receiver = self.util.clone(); let java_arguments = ({ let java_argument = GDInstruction::tintColor(self.s(3)); java_argument },); let java_result = jcall!(java_receiver).createTint(java_arguments.0); java_result } } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone() }); java_argument }, { let java_argument = (if opacity { self.n(4) } else { ((0) as f64) }); java_argument }, (if (kind == String::from("FlashEffect")) { self.s(3) } else { String::from("") }),); jcall!(java_receiver).start(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
            }
            return;
        }
        match self.r#type {
            switch_value if switch_value == String::from("PlayingCard::PlayingCard::SetCardId") => {
                { let java_arguments = (layer.clone(), { let java_argument = self.p(1); java_argument }, self.n(2),); self.setCardId(java_arguments.0, java_arguments.1, java_arguments.2) };
                
            }
            switch_value if switch_value == String::from("GamepadTester::GamepadTester::SetPlayerId") => {
                let mut priorId: i32 = (if (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gamepadTester.clone(); java_field }).len() as i32) == 0 { 1 } else { ({ let java_field = jcall!(jcall!(layer).as_GDGameLayer_mut().gamepadTester[(0) as usize]).player.clone(); java_field }).clone() });
                let mut playerId: i32 = ((self.adjusted2(((priorId) as f64).clone(), 1)) as i32);
                jcall!(layer).as_GDGameLayer_mut().gamepadTester = vec![GDGamepadTester::new(self.state.clone(), playerId.clone(), self.testerControls.clone(), self.testerWidth.clone(), self.testerHeight.clone(), self.testerSceneWidth.clone(), self.testerSceneHeight.clone())];
                jcall!(layer).setTextGeometry(self.testerWidth.clone(), self.testerHeight.clone());
                
            }
            switch_value if switch_value == String::from("Player::PlayerBehavior::PutBomb") => {
                self.putBomb(layer.clone());
                
            }
            switch_value if switch_value == String::from("Player::PlayerBehavior::AllowToWalkOnBomb") => {
                self.bombContact(layer.clone(), true);
                
            }
            switch_value if switch_value == String::from("Player::PlayerBehavior::SeparateFromBomb") => {
                self.bombContact(layer.clone(), false);
                
            }
            switch_value if switch_value == String::from("ObjectStack::ObjectStack::MoveInto") => {
                {
                    let mut sources: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(3), sources.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    let mut height: i32 = ((self.n(2)) as i32);
                    let mut lower: i32 = ((self.n(5)) as i32);
                    let mut upper: i32 = ((self.n(6)) as i32);
                    {
                        let java_list = (sources).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        GDInstruction::moveStackRange({ let java_argument = jcall!(self.state).stack(layer.clone()); java_argument }, height.clone(), jcall!(self.state).stack(source.clone()), lower.clone(), upper.clone());
                        }
                    }
                    
                }
            }
            switch_value if switch_value == String::from("ObjectStack::ObjectStack::AddOnTop") => {
                let mut additions: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), additions.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if self.newestStackMember && jcall!(additions).size() > 1 {
                    { let java_source = (additions).clone(); let java_start = 0; let java_end = jcall!(additions).size() - 1; assert!(java_start >= 0 && java_start <= java_end && java_end <= jcall!(java_source).size()); for i in (java_start..java_end).rev() { jcall!(java_source).removeIndex(i); } };
                }
                let mut stack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = jcall!(self.state).stack(layer.clone());
                {
                    let java_list = (additions).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut addition: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if !jcall!(stack).contains(crate::java::lang::JavaSelf::java_box_reference(addition.clone())) {
                        jcall!(stack).add(crate::java::lang::JavaSelf::java_box_reference(addition.clone()));
                    }
                    }
                }
                
            }
            switch_value if switch_value == String::from("ObjectStack::ObjectStack::Remove") => {
                let mut removals: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), removals.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                jcall!(jcall!(self.state).stack(layer.clone())).removeAll(removals.clone());
                
            }
            switch_value if switch_value == String::from("ObjectStack::ObjectStack::Clear") => {
                jcall!(jcall!(self.state).stack(layer.clone())).clear();
                
            }
            switch_value if switch_value == String::from("ObjectStack::ObjectStack::Shuffle") => {
                {
                    let mut cards: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = jcall!(self.state).stack(layer.clone());
                    for i in ((0) + 1..={ let java_bound = jcall!(cards).size() - 1; java_bound }).rev() {
                        let mut otherIndex: i32 = (((crate::java::lang::Number::java_random() * (((i + 1)) as f64))) as i32);
                        let mut card: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(cards).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                        { let java_receiver = cards.clone(); let java_arguments = (i.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(cards).get(otherIndex.clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
                        jcall!(cards).set(otherIndex.clone(), card.clone());
                    }
                    
                }
            }
            switch_value if switch_value == String::from("ThreeDFlip::ThreeDFlip::Flip") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = -({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field });
                
            }
            switch_value if switch_value == String::from("ThreeDFlip::ThreeDFlip::FlipToSecond") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("true") == self.p(2)); java_value }),); jcall!(java_receiver).flip(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") => {
                let mut owner: Option<Rc<RefCell<GDObjectSpawner>>> = jcall!(self.state).spawner(layer.clone());
                jcall!(owner).capacity = { let assigned = (({ let java_arguments = (((({ let java_field = jcall!(owner).capacity.clone(); java_field })) as f64).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32); assigned };
                
            }
            switch_value if switch_value == String::from("ObjectSpawner::ObjectSpawner::SetSpawnPeriod") => {
                jcall!(jcall!(self.state).spawner(layer.clone())).period = ((0) as f64).max((self.n(2)) as f64);
                
            }
            switch_value if switch_value == String::from("ObjectSpawner::ObjectSpawner::SpawnObject") => {
                jcall!(jcall!(self.state).spawner(layer.clone())).spawn(self.state.clone(), layer.clone(), self.spawnTarget[(0) as usize].clone());
                
            }
            switch_value if switch_value == String::from("FlipX") => {
                let mut legacyFlip: bool = ({ let java_value = ({ let java_value = (String::from("yes") == self.p(1)); java_value }) || ({ let java_value = (String::from("oui") == self.p(1)); java_value }); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value });
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs() * ((((if legacyFlip { -1 } else { 1 }))) as f32);
                
            }
            switch_value if switch_value == String::from("FlippableCapability::FlippableBehavior::FlipX") || switch_value == String::from("FlippableCapability::FlippableBehavior::FlipY") => {
                let mut flip: bool = ({ let java_value = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("oui") == self.p(2)); java_value }); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
                if self.r#type.ends_with(&String::from("FlipY")) {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs() * ((((if flip { -1 } else { 1 }))) as f32);
                } else {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs() * ((((if flip { -1 } else { 1 }))) as f32);
                }
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::ClearField") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).clear();
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::SetCellWidth") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, { let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).cellHeight(); java_argument },); jcall!(java_receiver).setCellSize(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::SetCellHeight") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).cellWidth(); java_argument }, self.n(2),); jcall!(java_receiver).setCellSize(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::SetFillOutside") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = (self.copySetting(2),); jcall!(java_receiver).setFillOutside(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::SetThreshold") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = (self.n(2),); jcall!(java_receiver).setThreshold(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::MergeField") => {
                {
                    let mut fields: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), fields.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    let mut operation: String = self.s(4);
                    {
                        let java_list = (fields).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut field: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(field)) } {
                            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(field).as_GDGameLayer_mut().field.clone(); java_field }).clone(), operation.clone(),); jcall!(java_receiver).merge(java_arguments.0, java_arguments.1); };
                        }
                        }
                    }
                    
                }
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::TransformField") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).transform(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::FloodFrom") || switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = (if self.p(6).is_empty() { ((0) as f64) } else { self.n(6) }); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("::UpsidedownFloodFrom")); java_argument },); jcall!(java_receiver).flood(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                
            }
            switch_value if switch_value == String::from("Territory::Territory::Initialize") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).initializeTerritory(19.0);
                
            }
            switch_value if switch_value == String::from("PathPainter::PathPainter::DrawPathOnField") => {
                {
                    if !jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).containsKey(layer.clone()) {
                        
                    }
                    let mut fields: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), fields.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (fields).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut field: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(field)) } {
                            jcall!({ let receiver = jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).get(layer.clone()); receiver }).deposit(({ let java_field = jcall!(field).as_GDGameLayer_mut().field.clone(); java_field }).clone());
                        }
                        }
                    }
                    
                }
            }
            switch_value if switch_value == String::from("PathPainter::PathPainter::Abort") || switch_value == String::from("PathPainter::PathPainter::Reset") => {
                {
                    if !jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).containsKey(layer.clone()) {
                        
                    }
                    let mut path: Option<Rc<RefCell<GDFieldPath>>> = jcall!(({ let java_field = jcall!(self.state).fieldPaths.clone(); java_field })).get(layer.clone());
                    let mut cursorX: f64 = self.number(String::from("CursorX()"));
                    let mut cursorY: f64 = self.number(String::from("CursorY()"));
                    { let java_receiver = path.clone(); let java_arguments = (self.r#type.ends_with(&String::from("::Reset")) && jcall!(self.state).pointerDown1(String::from("Left")), cursorX.clone(), cursorY.clone(),); jcall!(java_receiver).reset(java_arguments.0, java_arguments.1, java_arguments.2); };
                    jcall!(path).display(layer.clone(), cursorX.clone(), cursorY.clone());
                    
                }
            }
            switch_value if switch_value == String::from("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), !jcall!(self.state).checked(layer.clone()),); jcall!(java_receiver).setSwitch(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::ClampField") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).clamp(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::SetGridValue") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ((self.n(2)) as i32); java_argument }, { let java_argument = ((self.n(3)) as i32); java_argument }, self.n(4),); jcall!(java_receiver).setGridValue(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::AddHill") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, { let java_argument = self.n(7); java_argument }, self.s(8),); jcall!(java_receiver).hill(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::AddLine") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, self.n(7), false,); jcall!(java_receiver).stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::AddDisk") || switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::MaskDisk") => {
                let mut diskX: f64 = self.n(2);
                let mut diskY: f64 = self.n(3);
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = (diskX.clone(), diskY.clone(), diskX.clone(), diskY.clone(), { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("MaskDisk")); java_argument }, ({ let java_value = self.r#type.ends_with(&String::from("AddDisk")); java_value }) && ({ let java_value = (String::from("Addition") == self.s(6)); java_value }),); jcall!(java_receiver).stroke8(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::DrawField") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).draw();
                
            }
            switch_value if switch_value == String::from("MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).updateHitboxes();
                
            }
            switch_value if switch_value == String::from("SnapToGrid::SnapObjectToVirtualGrid") => {
                {
                    let mut cellWidth: f64 = self.n(2);
                    let mut cellHeight: f64 = self.n(3);
                    if cellWidth <= 0.0 || cellHeight <= 0.0 {
                        
                    }
                    let mut offsetX: f64 = self.n(4);
                    let mut offsetY: f64 = self.n(5);
                    let mut x: i32 = ((((cellWidth * (((((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64) - offsetX) / cellWidth + 0.5) as f64).floor() + offsetX) as f64).round() as i64) as i32);
                    let mut y: i32 = ((((cellHeight * (((((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64) - offsetY) / cellHeight + 0.5) as f64).floor() + offsetY) as f64).round() as i64) as i32);
                    { let java_arguments = (x.clone(), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(layer).updateGDObject(0_i64.clone());
                    
                }
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::OutlineOpacity") => {
                if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    let mut outline: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
                    jcall!(outline).outlineOpacity = { let assigned = ((0) as i32).max((((255) as i32).min(((({ let java_arguments = (((({ let java_field = jcall!(outline).outlineOpacity.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32)) as i32)) as i32); assigned };
                }
                
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::OutlineSize") => {
                if self.drawingStyle && crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    let mut outlines: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
                    jcall!(outlines).outlineSize = { let assigned = ((0) as i32).max(((({ let java_arguments = (((({ let java_field = jcall!(outlines).outlineSize.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32)) as i32); assigned };
                    
                }
                jcall!(jcall!(layer).control()).thickness = ((0) as i32).max(((((({ let java_arguments = (((({ let java_field = jcall!(jcall!(layer).control()).thickness.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as f64).round() as i64) as i32)) as i32);
                
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::Rectangle") => {
                if self.drawingStyle && crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    let mut rectangles: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
                    let mut ox: i32 = (if ({ let java_field = jcall!(rectangles).absolute.clone(); java_field }) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { 0 });
                    let mut oy: i32 = (if ({ let java_field = jcall!(rectangles).absolute.clone(); java_field }) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } } else { 0 });
                    { let java_receiver = rectangles.clone(); let java_arguments = ({ let java_argument = ((self.n(1)) as i32) - ox; java_argument }, { let java_argument = ((self.n(2)) as i32) - oy; java_argument }, { let java_argument = ((self.n(3)) as i32) - ox; java_argument }, ((self.n(4)) as i32) - oy,); jcall!(java_receiver).rectangle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                    
                }
                jcall!(self.state).addViewControl(layer.clone());
                let mut absolute: bool = crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() && ({ let java_field = jcall!(((({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } }))).absolute.clone(); java_field });
                let mut shiftX: i32 = (if absolute { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { 0 });
                let mut shiftY: i32 = (if absolute { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } } else { 0 });
                jcall!(jcall!(layer).control()).rectangle({ let java_argument = ((self.n(1)) as i32) - shiftX; java_argument }, { let java_argument = ((self.n(2)) as i32) - shiftY; java_argument }, { let java_argument = ((self.n(3)) as i32) - shiftX; java_argument }, { let java_argument = ((self.n(4)) as i32) - shiftY; java_argument }, ({ let java_field = jcall!(jcall!(layer).control()).outline.clone(); java_field }).clone());
                
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::FillOpacity") => {
                if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ((({ let java_arguments = (((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field })).fillOpacity()) as f64), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32),); jcall!(java_receiver).setFillOpacity(java_arguments.0); };
                }
                if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    let mut painter: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
                    jcall!(painter).fillOpacity = { let assigned = ((0) as i32).max((((255) as i32).min(((({ let java_arguments = (((({ let java_field = jcall!(painter).fillOpacity.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32)) as i32)) as i32); assigned };
                }
                
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::OutlineColor") || switch_value == String::from("PrimitiveDrawing::FillColor") || switch_value == String::from("PrimitiveDrawing::LineV2") || switch_value == String::from("PrimitiveDrawing::Line") || switch_value == String::from("PrimitiveDrawing::Circle") => {
                if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (self.r#type == String::from("PrimitiveDrawing::FillColor")) {
                    { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().field.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = GDRichText::rgb(self.s(1)); java_argument },); jcall!(java_receiver).setFillColor(java_arguments.0); };
                    
                }
                if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    let mut drawing: Option<Rc<RefCell<GDPrimitiveDrawing>>> = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } });
                    if self.r#type.ends_with(&String::from("Color")) {
                        let mut rgb: String = self.s(1);
                        { let java_receiver = drawing.clone(); let java_arguments = ({ let java_argument = self.r#type.ends_with(&String::from("FillColor")); java_argument }, (if (String::from(";;") == rgb.clone()) { 0 } else { GDRichText::rgb(rgb.clone()) }),); jcall!(java_receiver).color(java_arguments.0, java_arguments.1); };
                    } else {
                        let mut originX: i32 = (if ({ let java_field = jcall!(drawing).absolute.clone(); java_field }) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { 0 });
                        let mut originY: i32 = (if ({ let java_field = jcall!(drawing).absolute.clone(); java_field }) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } } else { 0 });
                        let mut circle: bool = self.r#type.ends_with(&String::from("Circle"));
                        { let java_receiver = drawing.clone(); let java_arguments = (circle.clone(), { let java_argument = ((((self.n(1)) as f64).round() as i64) as i32) - originX; java_argument }, { let java_argument = ((((self.n(2)) as f64).round() as i64) as i32) - originY; java_argument }, { let java_argument = (if circle { 0 } else { ((((self.n(3)) as f64).round() as i64) as i32) - originX }); java_argument }, { let java_argument = (if circle { 0 } else { ((((self.n(4)) as f64).round() as i64) as i32) - originY }); java_argument }, ((((self.n((if circle { 3 } else { 5 }))) as f64).round() as i64) as i32),); jcall!(java_receiver).draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    }
                }
                
            }
            switch_value if switch_value == String::from("Physics2::AddDistanceJoint") || switch_value == String::from("Physics2::AddRevoluteJointBetweenTwoBodies") || switch_value == String::from("Physics2::AddPrismaticJoint") || switch_value == String::from("Physics2::AddPulleyJoint") || switch_value == String::from("Physics2::AddGearJoint") || switch_value == String::from("Physics2::AddWheelJoint") || switch_value == String::from("Physics2::AddWeldJoint") || switch_value == String::from("Physics2::AddRopeJoint") || switch_value == String::from("Physics2::AddFrictionJoint") || switch_value == String::from("Physics2::AddMotorJoint") => {
                let mut jointId: i32 = 0;
                if (String::from("Physics2::AddGearJoint") == self.r#type.clone()) {
                    jointId = { let java_value = (jcall!(jcall!(self.state).physics()).gear(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)))).clone(); java_value };
                } else {
                    let mut partners: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = ({ let java_arguments = ((if (String::from("Physics2::AddMotorJoint") == self.r#type.clone()) { 2 } else { 4 }),); self.p(java_arguments.0) }, partners.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(partners).isEmpty() {
                        
                    }
                    jointId = { let java_value = (jcall!(jcall!(self.state).physics()).connect(self.r#type.clone(), layer.clone(), self.sourceLayer(partners.clone()), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstruction::GDInstruction>(crate::java::lang::JavaSelf::java_self_address(&*self)))).clone(); java_value };
                }
                let mut output: String = { let java_arguments = ((self.parameters.len() as i32) - 1,); self.p(java_arguments.0) };
                if jointId > 0 && !output.is_empty() {
                    jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), output.clone(), crate::java_into_object(jointId.clone()));
                }
                
            }
            switch_value if switch_value == String::from("Physics2::AddMouseJoint") => {
                let mut handle: i32 = jcall!(jcall!(self.state).physics()).mouse(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = (if self.p(4).is_empty() { ((500) as f64) } else { self.n(4) }); java_argument }, { let java_argument = (if self.p(5).is_empty() { ((10) as f64) } else { self.n(5) }); java_argument }, (if self.p(6).is_empty() { ((1) as f64) } else { self.n(6) }));
                if !self.p(7).is_empty() {
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(7), crate::java_into_object(handle.clone()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("Physics2::AddRevoluteJoint") => {
                if !jcall!(jcall!(self.state).physics()).ready() {
                    jcall!(self.state).afterSeconds(0.0, GDInstructionAnonymous1::new(self as *const Self as *mut Self, None).map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>));
                    
                }
                let mut joint: i32 = jcall!(jcall!(self.state).physics()).pivot(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = (String::from("yes") == self.p(4)); java_argument }, { let java_argument = self.n(5); java_argument }, { let java_argument = self.n(6); java_argument }, { let java_argument = self.n(7); java_argument }, { let java_argument = (String::from("yes") == self.p(8)); java_argument }, { let java_argument = self.n(9); java_argument }, self.n(10));
                if !self.p(11).is_empty() {
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(11), crate::java_into_object(joint.clone()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("Physics2::SetFixedRotation") => {
                jcall!(jcall!(self.state).physics()).fixedRotation(layer.clone(), ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value }));
                
            }
            switch_value if switch_value == String::from("Physics2::SetDynamic") => {
                jcall!(jcall!(self.state).physics()).dynamic(layer.clone());
                
            }
            switch_value if switch_value == String::from("Physics2::SetStatic") => {
                jcall!(jcall!(self.state).physics()).stationaryMode(layer.clone());
                
            }
            switch_value if switch_value == String::from("Physics2::LinearVelocityX") || switch_value == String::from("Physics2::LinearVelocityY") => {
                let mut physics: Option<Rc<RefCell<GDPhysicsWorld>>> = jcall!(self.state).physics();
                let mut velocityX: bool = self.r#type.ends_with(&String::from("X"));
                let mut v: f64 = { let java_arguments = (jcall!(physics).velocity(layer.clone(), velocityX.clone()), 2,); self.speedValue(java_arguments.0, java_arguments.1) };
                { let java_receiver = physics.clone(); let java_arguments = (layer.clone(), { let java_argument = (if velocityX { v.clone() } else { jcall!(physics).velocity(layer.clone(), true) }); java_argument }, (if velocityX { jcall!(physics).velocity(layer.clone(), false) } else { v.clone() }),); jcall!(java_receiver).velocity3(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("Physics2::LinearVelocityAngle") => {
                let mut radians: f64 = ((self.n(2)) as f64).to_radians();
                let mut velocity: f64 = self.n(3);
                jcall!(jcall!(self.state).physics()).velocity3(layer.clone(), { let java_argument = velocity * ((radians.clone()) as f64).cos(); java_argument }, velocity * ((radians.clone()) as f64).sin());
                
            }
            switch_value if switch_value == String::from("Physics2::LinearDamping") => {
                jcall!(jcall!(self.state).physics()).damping2(layer.clone(), { let java_arguments = ({ let java_argument = jcall!(jcall!(self.state).physics()).damping(layer.clone()); java_argument }, 2,); self.speedValue(java_arguments.0, java_arguments.1) });
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyForce") => {
                jcall!(jcall!(self.state).physics()).forceAt(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, self.n(5));
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyPolarImpulse") || switch_value == String::from("Physics2::ApplyPolarForce") => {
                let mut forceAngleRadians: f64 = ((self.n(2)) as f64).to_radians();
                let mut magnitude: f64 = self.n(3);
                if (self.r#type == String::from("Physics2::ApplyPolarImpulse")) {
                    jcall!(jcall!(self.state).physics()).impulseAt(layer.clone(), { let java_argument = ((forceAngleRadians.clone()) as f64).cos() * magnitude; java_argument }, { let java_argument = ((forceAngleRadians.clone()) as f64).sin() * magnitude; java_argument }, { let java_argument = self.n(4); java_argument }, self.n(5));
                } else {
                    jcall!(jcall!(self.state).physics()).forceAt(layer.clone(), { let java_argument = ((forceAngleRadians.clone()) as f64).cos() * magnitude; java_argument }, { let java_argument = ((forceAngleRadians.clone()) as f64).sin() * magnitude; java_argument }, { let java_argument = self.n(4); java_argument }, self.n(5));
                }
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyTorque") => {
                jcall!(jcall!(self.state).physics()).torque(layer.clone(), self.n(2));
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyImpulse") => {
                jcall!(jcall!(self.state).physics()).impulseAt(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, self.n(5));
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyImpulseTowardPosition") => {
                jcall!(jcall!(self.state).physics()).impulseToward(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, self.n(6));
                
            }
            switch_value if switch_value == String::from("Physics2::ApplyForceTowardPosition") => {
                jcall!(jcall!(self.state).physics()).force(layer.clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.n(5); java_argument }, self.n(6));
                
            }
            switch_value if switch_value == String::from("ActivateBehavior") => {
                let mut enabled: bool = ({ let java_value = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("oui") == self.p(2)); java_value }); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value });
                if (String::from("PlatformerObject") == self.p(1)) {
                    jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).active(layer.clone(), enabled.clone());
                } else {
                    { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1), enabled.clone(),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("PanelSpriteButton::PanelSpriteButton::Activate") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), String::from("ButtonFSM"), ({ let java_value = ({ let java_value = (String::from("yes") == self.p(1)); java_value }) || ({ let java_value = (String::from("oui") == self.p(1)); java_value }); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), String::from("Joystick"), ({ let java_value = (String::from("yes") == self.p(1)); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") => {
                if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }))).is_some() && jcall!(self.state).startedTouches() > 0 {
                    let mut id: i32 = jcall!(self.state).startedId(0);
                    jcall!(({ let reference = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn SoftJoystickInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) })).setId(id.clone());
                    { let java_arguments = ({ let java_argument = jcall!(self.state).touchCoordinate(id.clone(), true) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2; java_argument }, { let java_argument = jcall!(self.state).touchCoordinate(id.clone(), false) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(layer).updateGDObject(0_i64.clone());
                    jcall!(self.state).enableBehavior(layer.clone(), String::from("Joystick"), true);
                }
                
            }
            switch_value if switch_value == String::from("TileMap::SetAnimationSpeedScale") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).speed = { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).speed.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("TileMap::SetDisplayMode") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).mode = self.s(1);
                
            }
            switch_value if switch_value == String::from("TileMap::SetLayerIndex") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).index = (({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).index.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32);
                
            }
            switch_value if switch_value == String::from("TileMap::SetTilemapJsonFile") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().tiledScene.clone(); java_field })).file = self.p(1);
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::IgnoreDefaultControls") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = (layer.clone(), ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(2)); java_value }),); jcall!(java_receiver).ignoreDefaultControls(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::MaxSpeed") || switch_value == String::from("TopDownMovementBehavior::Deceleration") => {
                let mut speedSetting: bool = self.r#type.ends_with(&String::from("::MaxSpeed"));
                let mut motionSetting: f64 = jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).setting(layer.clone(), speedSetting.clone(), self.initialMotionSetting.clone());
                { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = (layer.clone(), speedSetting.clone(), self.adjusted2(motionSetting.clone(), 2),); jcall!(java_receiver).configure(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateLeftKey") => {
                jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).control(layer.clone(), String::from("Left"));
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateRightKey") => {
                jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).control(layer.clone(), String::from("Right"));
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateUpKey") => {
                jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).control(layer.clone(), String::from("Up"));
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateDownKey") => {
                jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).control(layer.clone(), String::from("Down"));
                
            }
            switch_value if switch_value == String::from("TopDownMovementBehavior::SimulateControl") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).topDown.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.s(2),); jcall!(java_receiver).control(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("AdvancedJump::HorizontalDash::SimulateDashKey") => {
                if { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result } {
                    jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).dash(layer.clone());
                }
                
            }
            switch_value if switch_value == String::from("AdvancedJump::DiveDash::SimulateDiveKey") => {
                if { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result } {
                    jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).dive(layer.clone());
                }
                
            }
            switch_value if switch_value == String::from("HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey") => {
                jcall!(({ let java_field = jcall!(self.state).hedgehog.clone(); java_field })).control(layer.clone(), String::from("Left"));
                
            }
            switch_value if switch_value == String::from("HedgehogPlatformer::HedgehogCharacter::SimulateRightKey") => {
                jcall!(({ let java_field = jcall!(self.state).hedgehog.clone(); java_field })).control(layer.clone(), String::from("Right"));
                
            }
            switch_value if switch_value == String::from("HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey") || switch_value == String::from("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") => {
                jcall!(({ let java_field = jcall!(self.state).hedgehog.clone(); java_field })).control(layer.clone(), String::from("Jump"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateLeftKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Left"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateRightKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Right"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateUpKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Up"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateDownKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Down"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateLadderKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Ladder"));
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateJumpKey") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).control(layer.clone(), String::from("Jump"));
                
            }
            switch_value if switch_value == String::from("Tween::StopTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, ({ let java_value = (String::from("yes") == self.p(3)); java_value }) || ({ let java_value = self.p(3).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).stop(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectVariableTween3") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = { let java_arguments = (self.p(3),); self.structurePath(java_arguments.0) }; java_argument }, self.variables.clone(), { let java_argument = self.n(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((1000.0 * self.n(6))) as i64); java_argument }, ({ let java_value = (String::from("yes") == self.p(7)); java_value }) || ({ let java_value = self.p(7).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).startVariable(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectOpacityTween3") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((1000.0 * self.n(6))) as i64); java_argument }, ({ let java_value = (String::from("yes") == self.p(7)); java_value }) || ({ let java_value = self.p(7).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).startOpacity(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectOpacityTween2") || switch_value == String::from("Tween::AddObjectOpacityTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((({ let java_value = self.n(5); java_value }) * ((((if self.r#type.ends_with(&String::from("Tween2")) { 1000 } else { 1 }))) as f64))) as i64); java_argument }, ({ let java_value = ({ let java_value = (String::from("yes") == self.p(6)); java_value }) || ({ let java_value = (String::from("oui") == self.p(6)); java_value }); java_value }) || ({ let java_value = self.p(6).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).startOpacity(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectScaleTween2") || switch_value == String::from("Tween::AddObjectScaleTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = ((({ let java_value = self.n(6); java_value }) * ((((if self.r#type.ends_with(&String::from("Tween2")) { 1000 } else { 1 }))) as f64)) as f64).round() as i64; java_argument }, ({ let java_value = ({ let java_value = (String::from("yes") == self.p(7)); java_value }) || ({ let java_value = (String::from("oui") == self.p(7)); java_value }); java_value }) || ({ let java_value = self.p(7).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).startScale(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                
            }
            switch_value if switch_value == String::from("Tween::AddObjectAngleTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = ((self.n(5)) as i64); java_argument }, ({ let java_value = (String::from("yes") == self.p(6)); java_value }) || ({ let java_value = (String::from("oui") == self.p(6)); java_value }),); jcall!(java_receiver).startAngle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectPositionTween2") || switch_value == String::from("Tween::AddObjectPositionTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.n(4); java_argument }, { let java_argument = self.s(5); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((({ let java_value = self.n(6); java_value }) * ((((if self.r#type.ends_with(&String::from("Tween2")) { 1000 } else { 1 }))) as f64))) as i64); java_argument }, ({ let java_value = (String::from("yes") == self.p(7)); java_value }) || ({ let java_value = (String::from("oui") == self.p(7)); java_value }),); jcall!(java_receiver).startPosition(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                
            }
            switch_value if switch_value == String::from("Tween::TweenBehavior::AddObjectPositionXTween2") || switch_value == String::from("Tween::TweenBehavior::AddObjectPositionYTween2") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("XTween2")); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = (((self.n(5) * 1000.0)) as i64); java_argument }, ({ let java_value = ({ let java_value = (String::from("yes") == self.p(6)); java_value }) || ({ let java_value = (String::from("oui") == self.p(6)); java_value }); java_value }) || ({ let java_value = self.p(6).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).start(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                
            }
            switch_value if switch_value == String::from("Tween::AddObjectPositionXTween") || switch_value == String::from("Tween::AddObjectPositionYTween") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).tweens.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, { let java_argument = self.r#type.ends_with(&String::from("XTween")); java_argument }, { let java_argument = self.n(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = jcall!(self.state).sceneTime(); java_argument }, { let java_argument = ((self.n(5)) as i64); java_argument }, ({ let java_value = (String::from("yes") == self.p(6)); java_value }) || ({ let java_value = (String::from("oui") == self.p(6)); java_value }),); jcall!(java_receiver).start(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                
            }
            switch_value if switch_value == String::from("SetCenter") || switch_value == String::from("SetCenterX") || switch_value == String::from("SetCenterY") => {
                let mut x: i32 = (if (self.r#type == String::from("SetCenterY")) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone(), 1,); self.centerPosition(java_arguments.0, java_arguments.1, java_arguments.2) } });
                let mut y: i32 = (if (self.r#type == String::from("SetCenterX")) { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } } else { { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone(), (if (self.r#type == String::from("SetCenter")) { 3 } else { 1 }),); self.centerPosition(java_arguments.0, java_arguments.1, java_arguments.2) } });
                { let java_arguments = (x.clone(), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(layer).updateGDObject(0_i64.clone());
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::MaxSpeed") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).maximumSpeed(layer.clone()), 2,); self.speedValue(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setMaximumSpeed(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("SpineObject::SpineObject::SetAnimation") => {
                let mut duration: f32 = (({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animationMixingDuration.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as f32);
                if (duration.clone()).is_finite() {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animationMixingDuration = ((0.0_f32) as f32).max((duration) as f32);
                }
                
            }
            switch_value if switch_value == String::from("ChangeAnimationSpeedScale") || switch_value == String::from("AnimatableCapability::AnimatableBehavior::SetSpeedScale") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().timeScale = (({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().timeScale.clone(); java_field })) as f64).clone(), (if (String::from("ChangeAnimationSpeedScale") == self.r#type.clone()) { 1 } else { 2 }),); self.speedValue(java_arguments.0, java_arguments.1) }) as f32);
                
            }
            switch_value if switch_value == String::from("Show") || switch_value == String::from("Hide") => {
                { let java_arguments = ((self.r#type == String::from("Show")),); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
                
            }
            switch_value if switch_value == String::from("PauseAnimation") || switch_value == String::from("AnimatableCapability::AnimatableBehavior::PauseAnimation") => {
                jcall!(layer).pauseAnimation();
                
            }
            switch_value if switch_value == String::from("PlayAnimation") || switch_value == String::from("AnimatableCapability::AnimatableBehavior::PlayAnimation") => {
                jcall!(layer).as_GDGameLayer_mut().animationPaused = false;
                
            }
            switch_value if switch_value == String::from("ChangeSprite") => {
                { let java_receiver = layer.clone(); let java_arguments = (((self.n(2)) as i32),); jcall!(java_receiver).changeFrame(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("ChangeAnimation") || switch_value == String::from("AnimatableCapability::AnimatableBehavior::SetIndex") => {
                let mut animationOperand: i32 = (if (String::from("ChangeAnimation") == self.r#type.clone()) { 2 } else { 3 });
                if ({ let java_value = (String::from("=") == self.p(animationOperand - 1)); java_value }) && ({ let java_value = self.p(animationOperand.clone()).starts_with(&String::from("\"")); java_value }) {
                    if { let java_arguments = ({ let java_argument = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.s(animationOperand.clone()),); let java_result = jcall!(java_receiver).getAnimation(java_arguments.0); java_result }; java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                        jcall!(layer).resetAnimation();
                    }
                    
                }
                let mut oldAnimation: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }).clone();
                let mut change: i32 = ((self.n(animationOperand.clone())) as i32);
                let mut nextAnimation: i32 = 0;
                match self.p(animationOperand - 1) {
                    switch_value if switch_value == String::from("+") => {
                        nextAnimation = oldAnimation + change;
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        nextAnimation = oldAnimation - change;
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        nextAnimation = oldAnimation * change;
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        if change == 0 {
                            return;
                        }
                        nextAnimation = oldAnimation / change;
                        
                    }
                    _ => {
                        nextAnimation = change.clone();
                    }
                }
                if jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).setAnimationByIndex(nextAnimation.clone()) {
                    jcall!(layer).resetAnimation();
                }
                
            }
            switch_value if switch_value == String::from("AnimatableCapability::AnimatableBehavior::SetName") || switch_value == String::from("SetAnimationName") => {
                let mut nameIndex: i32 = (if (self.r#type == String::from("SetAnimationName")) { 1 } else { 3 });
                if { let java_arguments = ({ let java_argument = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.s(nameIndex.clone()),); let java_result = jcall!(java_receiver).getAnimation(java_arguments.0); java_result }; java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                    jcall!(layer).resetAnimation();
                }
                
            }
            switch_value if switch_value == String::from("TextContainerCapability::TextContainerBehavior::SetValue") => {
                { let java_receiver = layer.clone(); let java_arguments = (self.s(3),); jcall!(java_receiver).as_GDGameLayer_mut().setText_String(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("TextInput::TextInputObject::SetText") || switch_value == String::from("TextObject::String") => {
                { let java_receiver = layer.clone(); let java_arguments = ((if (String::from("+") == self.p(1)) { format!("{}{}", ({ let java_value = jcall!(layer).Text(); java_value }), self.s(2)) } else { self.s(2) }),); jcall!(java_receiver).as_GDGameLayer_mut().setText_String(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::JumpSpeed") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).jumpSpeed(layer.clone()), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).jumpSpeed2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::Gravity") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).gravity(layer.clone()), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).gravity2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::MaxFallingSpeed") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).maxFall(layer.clone()), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).maxFall2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::JumpSustainTime") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).sustain(layer.clone()), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).sustain2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.n(2),); jcall!(java_receiver).jumpHeight(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PlatformerTrajectory::PlatformerEvaluator::DrawJump") => {
                {
                    let mut jumpPainters: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(2), jumpPainters.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    {
                        let java_list = (jumpPainters).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut jumpPainter: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(jumpPainter).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                            jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).drawJump(layer.clone(), (({ let java_field = jcall!(jumpPainter).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } }));
                        }
                        }
                    }
                    
                }
            }
            switch_value if switch_value == String::from("PrimitiveDrawing::Drawer::ClearShapes") => {
                if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing, _>(&(({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field }))).is_some() {
                    jcall!(((({ let java_field = jcall!(layer).as_GDGameLayer_mut().primitiveDrawing.clone(); java_field })).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<GDPrimitiveDrawing>() }, "ClassCastException: not a GDPrimitiveDrawing"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<GDPrimitiveDrawing>) } }))).clearShapes();
                }
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SetCanJump") => {
                jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).allowJump(layer.clone());
                
            }
            switch_value if switch_value == String::from("PlatformBehavior::SimulateControl") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.s(2),); jcall!(java_receiver).control(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("ChangeLayer") => {
                {
                    let mut destination: String = self.s(1);
                    let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                    if (destination == ({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) {
                        
                    }
                    let mut offset: i32 = jcall!(self.state).layerDepthOffset(destination.clone());
                    jcall!(anyType).as_GDObject_mut().gdLayerName = destination.clone();
                    if offset > 200 || ({ let java_field = jcall!(anyType).as_GDObject_mut().placementDepthBase.clone(); java_field }) > 200 {
                        let mut logical: i32 = ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) - ({ let java_field = jcall!(anyType).as_GDObject_mut().placementDepthBase.clone(); java_field });
                        jcall!(anyType).as_GDObject_mut().placementDepthBase = offset.clone();
                        jcall!(anyType).as_GDObject_mut().zOrder = logical + offset;
                        if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }) != ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) {
                            { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                            jcall!(self.state).updateDepth(layer.clone());
                        }
                    }
                    
                }
            }
            switch_value if switch_value == String::from("SetXY") || switch_value == String::from("MettreXY") => {
                if ({ let java_value = (String::from("+") == self.p(1)); java_value }) && ({ let java_value = (String::from("+") == self.p(3)); java_value }) {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(2); java_argument }, self.n(4), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); jcall!(java_receiver).moveBy(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                    
                }
                let mut nextX: i32 = (((({ let java_value = self.n(2); java_value }) * ((((if (String::from("*") == self.p(1)) { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() } else { 1 }))) as f64))) as i32);
                let mut nextY: i32 = (((({ let java_value = self.n(4); java_value }) * ((((if (String::from("*") == self.p(3)) { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() } else { 1 }))) as f64))) as i32);
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setX_int(nextX.clone());
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setY_int(nextY.clone());
                jcall!(layer).updatePosition();
                
            }
            switch_value if switch_value == String::from("SetX") || switch_value == String::from("SetY") || switch_value == String::from("MettreX") || switch_value == String::from("MettreY") => {
                let mut horizontal: bool = (self.r#type == String::from("MettreX")) || (self.r#type == String::from("SetX"));
                let mut current: i32 = (if horizontal { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() });
                let mut operand: f64 = self.n(2);
                let mut result: i32 = 0;
                match self.p(1) {
                    switch_value if switch_value == String::from("=") || switch_value == String::from("") => {
                        result = ((operand) as i32);
                        
                    }
                    switch_value if switch_value == String::from("+") => {
                        result = (((((current) as f64) + operand)) as i32);
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        result = (((((current) as f64) - operand)) as i32);
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        result = (((((current) as f64) * operand)) as i32);
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        if operand == 0.0 {
                            return;
                        }
                        result = (((((current) as f64) / operand)) as i32);
                        
                    }
                    _ => {
                        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", ({ let java_argument = self.p(1); java_argument })));
                    }
                }
                if horizontal {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setX_int(result.clone());
                } else {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().setY_int(result.clone());
                }
                jcall!(layer).updatePosition();
                
            }
            switch_value if switch_value == String::from("VideoAction::Play") => {
                jcall!(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field })).play();
                
            }
            switch_value if switch_value == String::from("VideoAction::Pause") => {
                jcall!(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field })).pause();
                
            }
            switch_value if switch_value == String::from("VideoAction::Mute") => {
                { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field }).clone(); let java_arguments = (({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(1)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(1)); java_value }),); jcall!(java_receiver).mute(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("VideoAction::Loop") => {
                { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field }).clone(); let java_arguments = (({ let java_value = String::from("yes").eq_ignore_ascii_case(&self.p(1)); java_value }) || ({ let java_value = String::from("true").eq_ignore_ascii_case(&self.p(1)); java_value }),); jcall!(java_receiver).r#loop(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("VideoAction::SetVolume") => {
                { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (jcall!(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field })).volume(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).volume1(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("VideoAction::SetTime") => {
                { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (jcall!(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().video.clone(); java_field })).time(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).seek(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("ModVarObjet") || switch_value == String::from("SetNumberObjectVariable") => {
                let mut field: String = (if self.p(1).contains(&String::from("[")) { { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) } } else { self.p(1) });
                let mut number: f64 = self.n(3);
                let mut priorNumber: f64 = (if ({ let java_value = (String::from("=") == self.p(2)); java_value }) || !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone()) { ((0) as f64) } else { crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone())).clone() /* as Number */))) });
                let mut updated: f64 = 0.0;
                match self.p(2) {
                    switch_value if switch_value == String::from("+") => {
                        updated = priorNumber + number;
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        updated = priorNumber - number;
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        updated = priorNumber * number;
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        if number == 0.0 {
                            return;
                        }
                        updated = priorNumber / number;
                        
                    }
                    _ => {
                        updated = number.clone();
                    }
                }
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), field.clone(), crate::java_into_object(updated.clone()));
                
            }
            switch_value if switch_value == String::from("Bounce::Bounce::BounceOff") || switch_value == String::from("Bounce::Bounce::BounceOffHorizontally") || switch_value == String::from("Bounce::Bounce::BounceOffVertically") => {
                self.bounce(layer.clone());
                
            }
            switch_value if switch_value == String::from("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") => {
                jcall!(jcall!(layer).control()).setMaximum({ let java_arguments = ({ let java_argument = jcall!(jcall!(layer).control()).maximum(); java_argument }, 1,); self.adjusted2(java_arguments.0, java_arguments.1) });
                
            }
            switch_value if switch_value == String::from("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") => {
                if jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewControl.clone(); java_field })).isMeter() {
                    jcall!(jcall!(layer).control()).setValue({ let java_arguments = ({ let java_argument = jcall!(jcall!(layer).control()).value(); java_argument }, 1,); self.adjusted2(java_arguments.0, java_arguments.1) });
                    
                }
                { let java_receiver = layer.clone(); let java_arguments = ({ let java_arguments = (jcall!(layer).barValue(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setBarValue(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("ResourceBar::ResourceBar::SetValue") => {
                { let java_receiver = layer.clone(); let java_arguments = ({ let java_arguments = (jcall!(layer).barValue(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setBarValue(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("AbilityBar::AbilityBar::AddAbility") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, { let java_argument = self.s(2); java_argument }, { let java_argument = self.s(3); java_argument }, { let java_argument = self.s(4); java_argument }, { let java_argument = self.n(5); java_argument }, ((self.n(6)) as i32),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                
            }
            switch_value if switch_value == String::from("AbilityBar::AbilityBar::SetLocked") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, ({ let java_value = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("oui") == self.p(2)); java_value }); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).lock(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("AbilityBar::AbilityBar::SetHighlighted") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.s(1); java_argument }, ({ let java_value = ({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("oui") == self.p(2)); java_value }); java_value }) || ({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).highlight(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("AbilityBar::AbilityBar::ResetAllCooldowns") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field })).reset();
                
            }
            switch_value if switch_value == String::from("ScoreCounter::ScoreCounter::SetScore") => {
                { let java_receiver = layer.clone(); let java_arguments = ({ let java_arguments = (jcall!(layer).score(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setScore(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("PanelSpriteButton::PanelSpriteButton::SetLabelText") => {
                if { let java_arguments = ({ let java_argument = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.s(1),); let java_result = jcall!(java_receiver).getAnimation(java_arguments.0); java_result }; java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                    jcall!(layer).resetAnimation();
                }
                
            }
            switch_value if switch_value == String::from("TextObject::Text::SetFontSize") => {
                jcall!(jcall!(layer).textStyle()).fontPixels = { let java_arguments = (({ let java_field = jcall!(jcall!(layer).textStyle()).fontPixels.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                jcall!(jcall!(layer).textStyle()).refreshDimensions();
                
            }
            switch_value if switch_value == String::from("TextObject::Scale") => {
                jcall!(jcall!(layer).textStyle()).fontScale = ({ let java_arguments = (({ let java_field = jcall!(jcall!(layer).textStyle()).fontScale.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }).abs();
                jcall!(jcall!(layer).textStyle()).refreshDimensions();
                
            }
            switch_value if switch_value == String::from("TextObject::WrappingWidth") => {
                jcall!(jcall!(layer).textStyle()).naturalWrap = { let java_arguments = (({ let java_field = jcall!(jcall!(layer).textStyle()).naturalWrap.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) };
                jcall!(jcall!(layer).textStyle()).refreshDimensions();
                
            }
            switch_value if switch_value == String::from("BBText::SetWrappingWidth") => {
                jcall!(jcall!(layer).textStyle()).wrap = ((0) as i32).max(((({ let java_arguments = (((({ let java_field = jcall!(jcall!(layer).textStyle()).wrap.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32)) as i32);
                
            }
            switch_value if switch_value == String::from("BBText::SetColor") => {
                jcall!(jcall!(layer).textStyle()).color = GDRichText::rgb(self.s(1));
                
            }
            switch_value if switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX") || switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::SetRadiusY") || switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::SetQuantity") || switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed") || switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed") || switch_value == String::from("OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects") => {
                self.orbit(layer.clone());
                
            }
            switch_value if switch_value == String::from("ScalableCapability::ScalableBehavior::SetY") || switch_value == String::from("ChangeScaleHeight") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = ((((0) as f64).max(({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field })) as f64).clone(), (if (self.r#type == String::from("ChangeScaleHeight")) { 1 } else { 2 }),); self.adjusted2(java_arguments.0, java_arguments.1) }) as f64)) as f32);
                jcall!(layer).setScalable();
                jcall!(layer).updateGDObject(0_i64.clone());
                jcall!(layer).updateSize();
                
            }
            switch_value if switch_value == String::from("ScalableCapability::ScalableBehavior::SetX") || switch_value == String::from("ChangeScaleWidth") => {
                { let java_receiver = layer.clone(); let java_arguments = (((((0) as f64).max(({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone(), (if (self.r#type == String::from("ChangeScaleWidth")) { 1 } else { 2 }),); self.adjusted2(java_arguments.0, java_arguments.1) }) as f64)) as f32),); jcall!(java_receiver).setScaleWidth(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("ChangeScale") => {
                let mut scaleValue: f32 = ((self.n(2)) as f32);
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = scaleValue.clone();
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = scaleValue.clone();
                jcall!(layer).updateSize();
                
            }
            switch_value if switch_value == String::from("LevelSelector::LevelSelector::SetUnlockedLevelCount") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).unlocked = (({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).unlocked.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as i32);
                
            }
            switch_value if switch_value == String::from("LevelSelector::LevelSelector::SetStarsFromArray") => {
                let mut starPath: String = { let java_arguments = (self.p(1),); self.structurePath(java_arguments.0) };
                let mut stars: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java_into_object(self.owner(starPath.clone())), starPath.clone(),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result };
                if (stars).is_some() /* instanceof  */ {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).setStars({ let java_object = (stars).clone(); java_object.map(|object| object.borrow().downcast_ref::<Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>>().cloned().expect("ClassCastException")).unwrap_or_default() });
                }
                
            }
            switch_value if switch_value == String::from("LevelSelector::LevelSelector::GoToPageOfLevel") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field }).clone(); let java_arguments = (((self.n(1)) as i32),); jcall!(java_receiver).goToLevel(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("SetZOrder") || switch_value == String::from("ChangePlan") => {
                let mut operandZ: f64 = self.n(2);
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ((((if (String::from("+") == self.p(1)) { ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field })) as f64) + operandZ } else { (if (String::from("-") == self.p(1)) { ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field })) as f64) - operandZ } else { operandZ.clone() }) }))) as i32);
                if (String::from("=") == self.p(1)) {
                    jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder += ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().placementDepthBase.clone(); java_field }).clone();
                }
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }) != ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) {
                    { let java_arguments = (0, 0, ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) },); crate::org::allbinary::layer::Layer::LayerDyn::moveDXYZ(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(self.state).updateDepth(layer.clone());
                }
                
            }
            switch_value if switch_value == String::from("Health::Health::Hit") => {
                let mut hitArgs: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(self.healthDefaults.clone()), crate::java_into_object(layer.clone()), crate::java_into_object(self.p(1)), crate::java_into_object(self.n(2)), crate::java_into_object(self.p(3)), crate::java_into_object(self.p(4))];
                jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>(jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone())))).processExtensionParams(hitArgs.clone(), vec![0; (6) as usize], vec![0_i64; (6) as usize], vec![0.0_f32; (6) as usize]);
                
            }
            switch_value if switch_value == String::from("Health::Health::SetHealth") => {
                let mut healthArgs: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(String::from("")), crate::java_into_object(layer.clone()), crate::java_into_object(self.p(1)), crate::java_into_object(self.n(2))];
                jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>(jcall!(self.behaviorExpressions).get(crate::java_into_object(self.r#type.clone())))).processExtensionParams(healthArgs.clone(), vec![0; (4) as usize], vec![0_i64; (4) as usize], vec![0.0_f32; (4) as usize]);
                
            }
            switch_value if switch_value == String::from("Turret::Turret::MoveClockwise") => {
                jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).moveClockwise();
                
            }
            switch_value if switch_value == String::from("Turret::Turret::MoveCounterClockwise") => {
                jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).moveCounterClockwise();
                
            }
            switch_value if switch_value == String::from("Turret::Turret::MoveToward") => {
                jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).moveToward(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), { let java_argument = self.n(2); java_argument }, { let java_argument = self.n(3); java_argument }, self.n(4));
                
            }
            switch_value if switch_value == String::from("Turret::Turret::SetAimingAngleToward") => {
                jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).aimToward(layer.clone(), { let java_argument = self.n(2); java_argument }, self.n(3));
                
            }
            switch_value if switch_value == String::from("Turret::Turret::SetAimingAngle") => {
                jcall!({ let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (self.p(1),); let java_result = jcall!(java_receiver).turret(java_arguments.0); java_result }).aim(layer.clone(), self.n(2));
                
            }
            switch_value if switch_value == String::from("PutAroundObject") => {
                {
                    let mut centers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                    { let java_arguments = (self.p(1), centers.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                    if jcall!(centers).isEmpty() {
                        
                    }
                    let mut pivot: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(self.sourceLayer(centers.clone())).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                    let mut radius: f64 = self.n(2);
                    let mut bearing: f64 = ((self.n(3)) as f64).to_radians();
                    { let java_arguments = ({ let java_argument = ((((({ let java_value = ((jcall!(pivot).CenterX()) as f64); java_value }) + radius * ((bearing.clone()) as f64).cos()) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2; java_argument }, { let java_argument = ((((({ let java_value = ((jcall!(pivot).CenterY()) as f64); java_value }) + radius * ((bearing.clone()) as f64).sin()) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(layer).updateGDObject(0_i64.clone());
                    
                }
            }
            switch_value if switch_value == String::from("PutAroundPosition") => {
                {
                    let mut radius: f64 = self.n(3);
                    let mut bearing: f64 = ((self.n(4)) as f64).to_radians();
                    { let java_arguments = ({ let java_argument = ((((({ let java_value = self.n(1); java_value }) + radius * ((bearing.clone()) as f64).cos()) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2; java_argument }, { let java_argument = ((((({ let java_value = self.n(2); java_value }) + radius * ((bearing.clone()) as f64).sin()) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(layer).updateGDObject(0_i64.clone());
                    
                }
            }
            switch_value if switch_value == String::from("MagneticEffect::MagneticEffect::StopAttraction") => {
                jcall!(({ let java_field = jcall!(self.state).attracted.clone(); java_field })).remove(layer.clone());
                
            }
            switch_value if switch_value == String::from("MagneticEffect::MagneticEffect::Attraction") => {
                let mut magnets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), magnets.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(magnets).isEmpty() {
                    
                }
                let mut magnet: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.sourceLayer(magnets.clone());
                let mut magneticX: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(magnet).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
                let mut magneticY: f64 = ((({ let java_value = jcall!(({ let java_field = jcall!(magnet).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
                let mut separation: f64 = ((magneticX) as f64).hypot((magneticY) as f64);
                if separation < self.n(3) {
                    jcall!(({ let java_field = jcall!(self.state).attracted.clone(); java_field })).put(layer.clone(), true);
                }
                if jcall!(({ let java_field = jcall!(self.state).attracted.clone(); java_field })).containsKey(layer.clone()) {
                    if separation == 0.0 || GDInstruction::intersects(layer.clone(), magnet.clone()) {
                        jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).stop(layer.clone());
                    } else {
                        let mut speed: f64 = self.n(4);
                        if (speed.clone()).is_finite() {
                            { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), ((((magneticY) as f64).atan2((magneticX) as f64)) as f64).to_degrees(), speed.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); jcall!(java_receiver).impulse(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                        }
                    }
                    if ({ let java_value = ({ let java_value = !(String::from("yes") == self.p(5)); java_value }) && !self.p(5).eq_ignore_ascii_case("true"); java_value }) && separation >= self.n(3) {
                        jcall!(({ let java_field = jcall!(self.state).attracted.clone(); java_field })).remove(layer.clone());
                    }
                }
                
            }
            switch_value if switch_value == String::from("RectangleMovement::RectangleMovement::ToogleClockwise") => {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().rectanglePath.clone(); java_field })).toggle();
                
            }
            switch_value if switch_value == String::from("RectangleMovement::RectangleMovement::TeleportToCorner") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().rectanglePath.clone(); java_field }).clone(); let java_arguments = (self.s(2),); jcall!(java_receiver).corner(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("RectangleMovement::RectangleMovement::SetLeft") || switch_value == String::from("RectangleMovement::RectangleMovement::SetRight") || switch_value == String::from("RectangleMovement::RectangleMovement::SetTop") || switch_value == String::from("RectangleMovement::RectangleMovement::SetBottom") || switch_value == String::from("RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration") || switch_value == String::from("RectangleMovement::RectangleMovement::SetVerticalEdgeDuration") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().rectanglePath.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.r#type[(self.r#type.rfind(':').map(|index| index as i32).unwrap_or(-1) + 1) as usize..].to_string(); java_argument }, self.n(2),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("CurvedMovement::SpeedPathMovement::SetPath") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(2); java_argument }, ({ let java_value = (String::from("yes") == self.p(4)); java_value }) || ({ let java_value = (String::from("true") == self.p(4)); java_value }),); jcall!(java_receiver).assign(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("CurvedMovement::SpeedPathMovement::SetPositionOnPath") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.n(3),); jcall!(java_receiver).position(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("CurvedMovement::SpeedPathMovement::AccelarateAt") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).curves.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).accelerate(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("TourneVers") || switch_value == String::from("AddForceTowardObject") || switch_value == String::from("AddForceVers") => {
                let mut destinations: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(1), destinations.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if jcall!(destinations).isEmpty() {
                    
                }
                let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(destinations).get(0))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut heading: f64 = ((((({ let java_value = jcall!(target).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64).atan2((({ let java_value = jcall!(target).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64)) as f64).to_degrees();
                if (String::from("TourneVers") == self.r#type.clone()) {
                    if ({ let java_value = ({ let java_value = jcall!(target).CenterX(); java_value }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) || ({ let java_value = jcall!(target).CenterY(); java_value }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() {
                        { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((heading.clone()) as f64).round() as i64) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                    }
                    
                }
                if self.n(3) == 0.0 {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), heading.clone(), self.n(2), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); jcall!(java_receiver).impulse(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                } else if ({ let java_value = (self.r#type == String::from("AddForceTowardObject")); java_value }) && ({ let java_value = (String::from("1") == self.p(3)); java_value }) {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), heading.clone(), self.n(2),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2); };
                } else {
                    { let java_receiver = layer.clone(); let java_arguments = (heading.clone(), { let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).as_GDGameLayer_mut().AddForceUsingPolarCoordinates(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("AddForceAL") => {
                if ({ let java_value = (self.accumulatedForce || self.createdOrbitTarget || ({ let java_value = self.p(2).contains(&String::from(".Value(")); java_value })); java_value }) && self.n(3) != 0.0 {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(1); java_argument }, self.n(2),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2); };
                } else if ({ let java_value = self.n(3) == 0.0; java_value }) && !self.p(1).contains(&String::from("LinearVelocityAngle(")) {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.n(1); java_argument }, self.n(2), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); jcall!(java_receiver).impulse(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                } else {
                    { let java_receiver = layer.clone(); let java_arguments = ({ let java_argument = (if self.p(1).contains(&String::from("LinearVelocityAngle(")) { ((jcall!(layer).linearVelocityAngle()) as f64) } else { self.n(1) }); java_argument }, { let java_argument = self.n(2); java_argument }, self.n(3),); jcall!(java_receiver).as_GDGameLayer_mut().AddForceUsingPolarCoordinates(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("AddForceXY") => {
                let mut forceX: f64 = self.n(1);
                let mut forceY: f64 = self.n(2);
                if (String::from("1") == self.p(3)) {
                    jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).setVelocity(layer.clone(), forceX.clone(), forceY.clone());
                } else {
                    { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), forceX.clone(), forceY.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(), jcall!(self.state).frameIndex(),); jcall!(java_receiver).impulseXY5(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                }
                
            }
            switch_value if switch_value == String::from("Delete") => {
                if self.unlinkOnDelete {
                    GDInstruction::unlinkAll(layer.clone());
                }
                jcall!(self.state).forgetStroke(layer.clone());
                jcall!(({ let java_field = jcall!(self.state).flock.clone(); java_field })).remove(layer.clone());
                jcall!(layer).setDestroyed(true);
                
            }
            switch_value if switch_value == String::from("PauseObjectTimer") || switch_value == String::from("UnPauseObjectTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = self.s(1); java_argument }, { let java_argument = (String::from("PauseObjectTimer") == self.r#type.clone()); java_argument },); jcall!(java_receiver).pauseObjectTimer(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("RemoveObjectTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.s(1),); jcall!(java_receiver).removeObjectTimer(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("ResetObjectTimer") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.s(1),); jcall!(java_receiver).resetObjectTimer(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("DrawPathfinding::DrawPathfinding::DrawPathfinding") => {
                jcall!(layer).as_GDGameLayer_mut().pathOverlay = { let java_value = (({ let java_field = jcall!(self.state).paths.clone(); java_field })).clone(); java_value }.clone();
                
            }
            switch_value if switch_value == String::from("PathfindingBehavior::MaxSpeed") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).paths.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_arguments = (jcall!(({ let java_field = jcall!(self.state).paths.clone(); java_field })).limit(layer.clone()), 2,); self.adjusted2(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).setSpeedLimit(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("CharacterMovement::ChooseAnimationDirection") => {
                let mut walking: bool = jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).moving(layer.clone());
                let mut navigating: bool = ({ let java_value = { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(2),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result }; java_value }) && jcall!(({ let java_field = jcall!(self.state).navigation.clone(); java_field })).distanceSquared(layer.clone()) > 9;
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(4), walking.clone(),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(5), navigating.clone(),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                if !walking && !navigating && { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimation(String::from("Idle")); java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                    jcall!(layer).resetAnimation();
                }
                
            }
            switch_value if switch_value == String::from("NavMeshPathfinding::MoveTo") => {
                if { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), self.p(1),); let java_result = jcall!(java_receiver).enabled(java_arguments.0, java_arguments.1); java_result } {
                    { let java_receiver = ({ let java_field = jcall!(self.state).navigation.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = ((((self.n(2)) as f64).round() as i64) as i32); java_argument }, ((((self.n(3)) as f64).round() as i64) as i32),); jcall!(java_receiver).destination(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("PathfindingBehavior::SetDestination") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).paths.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = ((self.n(3)) as i32); java_argument }, ((self.n(4)) as i32),); jcall!(java_receiver).destination(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("MultitouchJoystick::MultitouchJoystick::ActivateJoystick") => {
                if !jcall!(self.creationBindings).isEmpty() {
                    { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDExtensionObjectList>>>>(jcall!(self.creationBindings).get(0)),); jcall!(java_receiver).activateJoystick(java_arguments.0, java_arguments.1); };
                }
                
            }
            switch_value if switch_value == String::from("RotateTowardAngle") => {
                let mut fromAngle: f64 = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64);
                let mut angleDistance: f64 = { let x = (self.n(1) - fromAngle) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                let mut turnLimit: f64 = (if self.n(2) == 0.0 { ((180) as f64) } else { ({ let java_value = (self.n(2)).abs(); java_value }) * ({ let java_value = jcall!(self.util).TimeDelta(); java_value }) });
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((fromAngle + ((-turnLimit) as f64).max((((turnLimit) as f64).min((angleDistance) as f64)) as f64)) as f64).round() as i64) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("TiledUnitsBar::TiledUnitsBar::SetValue") => {
                { let java_receiver = layer.clone(); let java_arguments = (self.n(2),); jcall!(java_receiver).setUnits(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("TiledSpriteObject::XOffset") => {
                jcall!(layer).as_GDGameLayer_mut().textureOffsetX = { let assigned = { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().textureOffsetX.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("TiledSpriteObject::YOffset") => {
                jcall!(layer).as_GDGameLayer_mut().textureOffsetY = { let assigned = { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().textureOffsetY.clone(); java_field }).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }; assigned };
                
            }
            switch_value if switch_value == String::from("SeparateFromObjects") => {
                let mut barriers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(1), barriers.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                {
                    let java_list = (barriers).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut barrier: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    if !match (&barrier, &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(barrier)) } {
                        if jcall!(({ let java_field = jcall!(self.state).navigation.clone(); java_field })).containsObstacle(barrier.clone()) {
                            jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).useNavigationCollision(layer.clone());
                        } else {
                            jcall!(({ let java_field = jcall!(self.state).topDown.clone(); java_field })).separate(layer.clone(), barrier.clone());
                        }
                    }
                    }
                }
                
            }
            switch_value if switch_value == String::from("AddForceTowardPosition") => {
                let mut aimX: f64 = ({ let java_value = self.n(1); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64); java_value });
                let mut aimY: f64 = ({ let java_value = self.n(2); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64); java_value });
                if aimX != 0.0 || aimY != 0.0 {
                    let mut targetHeading: f64 = ((((aimY) as f64).atan2((aimX) as f64)) as f64).to_degrees();
                    if (String::from("1") == self.p(4)) {
                        { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), targetHeading.clone(), self.n(3),); jcall!(java_receiver).add(java_arguments.0, java_arguments.1, java_arguments.2); };
                    } else {
                        { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), targetHeading.clone(), self.n(3), ({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone(),); jcall!(java_receiver).impulse(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                    }
                }
                
            }
            switch_value if switch_value == String::from("TourneVersPos") || switch_value == String::from("RotateTowardPosition") => {
                let mut dx: f64 = ({ let java_value = self.n(1); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64); java_value }) - ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5;
                let mut dy: f64 = ({ let java_value = self.n(2); java_value }) - ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64); java_value }) - ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5;
                if dx != 0.0 || dy != 0.0 {
                    let mut destination: f64 = ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
                    let mut speed: f64 = (self.n(3)).abs();
                    let mut limit: f64 = (if speed == 0.0 { ((180) as f64) } else { speed * jcall!(self.util).TimeDelta() });
                    let mut rotation: f64 = { let x = (destination - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64)) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                    let mut angle: f64 = ({ let java_value = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64); java_value }) + ((-limit) as f64).max((((limit) as f64).min((rotation) as f64)) as f64);
                    { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((angle.clone()) as f64).round() as i64) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                }
                
            }
            switch_value if switch_value == String::from("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") => {
                let mut setting: String = (if (self.parameters.len() as i32) > 2 && !self.p(2).is_empty() { self.p(2) } else { self.p(1) });
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), String::from("yes").eq_ignore_ascii_case(&setting.clone()) || setting.clone().eq_ignore_ascii_case("true"),); jcall!(java_receiver).setSwitch(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("DraggablePhysics::DraggablePhysics::SetMouseButton") => {
                jcall!(jcall!(self.state).physics()).dragButton(layer.clone(), self.s(3));
                
            }
            switch_value if switch_value == String::from("DraggablePhysics::DraggablePhysics::ReleaseDrag") => {
                jcall!(jcall!(self.state).physics()).release(layer.clone());
                
            }
            switch_value if switch_value == String::from("DraggablePhysics::DraggablePhysics::SetMaxForce") || switch_value == String::from("DraggablePhysics::DraggablePhysics::SetFrequency") || switch_value == String::from("DraggablePhysics::DraggablePhysics::SetDamping") => {
                jcall!(jcall!(self.state).physics()).dragSetting(layer.clone(), { let java_argument = self.r#type[(self.r#type.rfind(&String::from("::")).map(|index| index as i32).unwrap_or(-1) + 2) as usize..].to_string(); java_argument }, self.n(3));
                
            }
            switch_value if switch_value == String::from("FaceForward::FaceForward::SetRotationSpeed") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = format!("{}{}", format!("{}{}", String::from("__behavior."), self.p(1)), String::from(".RotationSpeed")); java_argument }, crate::java_into_object(self.n(2)),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("PanelSpriteSlider::PanelSpriteSlider::SetValue") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).panelControls.clone(); java_field }).clone(); let java_arguments = (layer.clone(), self.n(2),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("PanelSpriteSlider::PanelSpriteSlider::Activate") => {
                { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), String::from("PanelSpriteSlider"), ({ let java_value = ({ let java_value = (String::from("yes") == self.p(1)); java_value }) || ({ let java_value = (String::from("oui") == self.p(1)); java_value }); java_value }) || ({ let java_value = self.p(1).eq_ignore_ascii_case("true"); java_value }),); jcall!(java_receiver).enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("Checkbox::Checkbox::SetChecked") => {
                jcall!(jcall!(layer).control()).setChecked(self.copySetting(2));
                
            }
            switch_value if switch_value == String::from("DraggableSliderControl::DraggableSliderControl::SetValue") => {
                let mut inputValue: f64 = (self.n(2)).min(jcall!(({ let java_field = jcall!(self.state).sliderMaximum.clone(); java_field })).getOrDefault(layer.clone(), f64::MAX.clone()));
                jcall!(({ let java_field = jcall!(self.state).sliderValues.clone(); java_field })).put(layer.clone(), inputValue.clone());
                if jcall!(self.state).hasViewControl(layer.clone()) {
                    jcall!(jcall!(layer).control()).setValue(inputValue.clone());
                }
                
            }
            switch_value if switch_value == String::from("DraggableSliderControl::DraggableSliderControl::SetValueMax") => {
                {
                    let mut maximum: f64 = self.n(2);
                    jcall!(({ let java_field = jcall!(self.state).sliderMaximum.clone(); java_field })).put(layer.clone(), maximum.clone());
                    { let java_receiver = ({ let java_field = jcall!(self.state).sliderValues.clone(); java_field }).clone(); let java_arguments = (layer.clone(), (maximum).min(jcall!(({ let java_field = jcall!(self.state).sliderValues.clone(); java_field })).getOrDefault(layer.clone(), 0.0)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    if jcall!(self.state).hasViewControl(layer.clone()) {
                        jcall!(jcall!(layer).control()).setMaximum(maximum.clone());
                    }
                    
                }
            }
            switch_value if switch_value == String::from("BitmapText::SetTint") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = GDInstruction::tintColor(self.s(1)); java_argument },); jcall!(java_receiver).setTint(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("BitmapText::BitmapTextObject::SetText") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }).clone(); let java_arguments = (format!("{}{}", ((if (String::from("+") == self.p(1)) { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).text() } else { String::from("") })), self.s(2)),); jcall!(java_receiver).setText(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("BehaviorRemapper::RemapForPlatformer::SetCustom") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).platforms.clone(); java_field }).clone(); let java_arguments = (layer.clone(), { let java_argument = self.p(2); java_argument }, { let java_argument = self.p(3); java_argument }, { let java_argument = self.p(4); java_argument }, { let java_argument = self.p(5); java_argument }, self.p(6),); jcall!(java_receiver).mapControls(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                
            }
            switch_value if switch_value == String::from("Recolorizer::SpriteRecolorizer::Recolorize") || switch_value == String::from("Recolorizer::PanelSpriteRecolorizer::Recolorize") || switch_value == String::from("Recolorizer::TiledSpriteRecolorizer::Recolorize") => {
                self.recolor(layer.clone());
                
            }
            switch_value if switch_value == String::from("Recolorizer::SpriteRecolorizer::ResetColor") || switch_value == String::from("Recolorizer::PanelSpriteRecolorizer::ResetColor") || switch_value == String::from("Recolorizer::TiledSpriteRecolorizer::ResetColor") => {
                jcall!(layer).as_GDGameLayer_mut().recolorizer = { let java_value = (crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
                
            }
            switch_value if switch_value == String::from("ChangeColor") => {
                let mut tint: i32 = (if self.p(1).contains(&String::from("RandomColor::")) { (0xff000000_u32 as i32 | jcall!(self.util).Random(0xffffff)) } else { GDInstruction::tintColor(self.s(1)) });
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = jcall!(self.util).createTint(tint.clone());
                { let java_receiver = layer.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
                
            }
            switch_value if switch_value == String::from("ResizableCapability::ResizableBehavior::SetWidth") || switch_value == String::from("ResizableCapability::ResizableBehavior::SetHeight") => {
                let mut changeWidth: bool = self.r#type.ends_with(&String::from("::SetWidth"));
                let mut dimension: i32 = ((0) as i32).max(((((({ let java_arguments = ((((if changeWidth { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() })) as f64), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }) as f64).round() as i64) as i32)) as i32);
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ((if changeWidth { dimension.clone() } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() }), (if changeWidth { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() } else { dimension.clone() }),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
                jcall!(layer).updateSize();
                
            }
            switch_value if switch_value == String::from("TiledSpriteObject::Width") => {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ((0) as i32).max(((((({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as f64).clone(), 1,); self.adjusted2(java_arguments.0, java_arguments.1) }) as f64).round() as i64) as i32)) as i32); java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone(),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
                jcall!(layer).updateSize();
                
            }
            switch_value if switch_value == String::from("OpacityCapability::OpacityBehavior::SetValue") || switch_value == String::from("TiledSpriteObject::SetOpacity") || switch_value == String::from("PanelSpriteButton::PanelSpriteButton::SetOpacity") || switch_value == String::from("BitmapText::BitmapTextObject::SetOpacity") || switch_value == String::from("Opacity") => {
                let mut operatorIndex: i32 = (if (self.r#type == String::from("OpacityCapability::OpacityBehavior::SetValue")) { 2 } else { 1 });
                let mut value: f64 = self.n(operatorIndex + 1);
                let mut opacity: f64 = 0.0;
                match self.p(operatorIndex.clone()) {
                    switch_value if switch_value == String::from("+") => {
                        opacity = { let java_value = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as f64) + value).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("-") => {
                        opacity = { let java_value = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as f64) - value).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("*") => {
                        opacity = { let java_value = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as f64) * value).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("/") => {
                        opacity = { let java_value = ((if value == 0.0 { ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field }).clone()) as f64) } else { ((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as f64) / value })).clone(); java_value };
                        
                    }
                    _ => {
                        opacity = value.clone();
                    }
                }
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity = ((((0) as f64).max((((255) as f64).min((opacity) as f64)) as f64)) as f32);
                jcall!(layer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                
            }
            switch_value if switch_value == String::from("ScalableCapability::ScalableBehavior::SetValue") => {
                let mut scale: f32 = (({ let java_arguments = (((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field })) as f64).clone(), 2,); self.adjusted2(java_arguments.0, java_arguments.1) }) as f32);
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = scale.clone();
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = scale.clone();
                jcall!(layer).setScalable();
                jcall!(layer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                
            }
            switch_value if switch_value == String::from("Rotate") => {
                { let java_receiver = ({ let java_field = jcall!(self.state).eventForces.clone(); java_field }).clone(); let java_arguments = (layer.clone(), ({ let java_value = self.n(1); java_value }) * ({ let java_value = jcall!(self.util).TimeDelta(); java_value }),); jcall!(java_receiver).rotate(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("ChangeDirection") || switch_value == String::from("SetAngle") => {
                let mut delta: f64 = self.n(2);
                let mut previous: i16 = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle();
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((if (String::from("+") == self.p(1)) { ((previous) as f64) + delta } else { (if (String::from("-") == self.p(1)) { ((previous) as f64) - delta } else { delta.clone() }) }))) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("Arreter") || switch_value == String::from("ClearForces") => {
                jcall!(({ let java_field = jcall!(self.state).eventForces.clone(); java_field })).stop(layer.clone());
                
            }
            switch_value if switch_value == String::from("SetStringObjectVariable") => {
                let mut prefix: String = (if ({ let java_value = (String::from("+") == self.p(2)); java_value }) && ({ let java_value = { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), self.p(1),); let java_result = jcall!(java_receiver).has(java_arguments.0, java_arguments.1); java_result }; java_value }) { { let java_object = ({ let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), self.p(1),); let java_result = jcall!(java_receiver).get(java_arguments.0, java_arguments.1); java_result }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } } } else { String::from("") });
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = self.p(1); java_argument }, crate::java_into_object(format!("{}{}", prefix, self.s(3))),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("CancellableDraggable::CancellableDraggable::CancelLastDragging") || switch_value == String::from("CancellableDraggable::CancellableDraggable::CancelLastDraggingS") => {
                if ({ let java_value = jcall!(self.selection).size() == 1; java_value }) || jcall!(self.state).dropped(layer.clone()) {
                    let mut milliseconds: f64 = ({ let java_value = self.n(2); java_value }) * ((((if self.r#type.ends_with(&String::from("DraggingS")) { 1000 } else { 1 }))) as f64);
                    { let java_receiver = self.state.clone(); let java_arguments = (layer.clone(), { let java_argument = ((milliseconds.clone()) as f64).round() as i64; java_argument }, self.s(3),); jcall!(java_receiver).cancelDrag(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("Sticker::Sticker::Unstick") => {
                jcall!(self.state).unstick(layer.clone());
                
            }
            switch_value if switch_value == String::from("Sticker::Sticker::Stick") => {
                let mut bases: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
                { let java_arguments = (self.p(2), bases.clone(),); self.collect(java_arguments.0, java_arguments.1) };
                if !jcall!(bases).isEmpty() {
                    let mut base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.sourceLayer(bases.clone());
                    if (self.instanceFilters.len() as i32) > 0 && jcall!(bases).size() > 1 {
                        {
                            let java_list = (bases).clone();
                            for java_index in 0..jcall!(java_list).size() {
                                let mut candidate: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                            if GDInstruction::intersects(layer.clone(), candidate.clone()) {
                                base = candidate.clone();
                                break;
                            }
                            }
                        }
                    }
                    jcall!(self.state).stick(layer.clone(), base.clone());
                }
                
            }
            switch_value if switch_value == String::from("SetObjectVariableAsBoolean") || switch_value == String::from("SetBooleanObjectVariable") => {
                if String::from("Toggle").eq_ignore_ascii_case(&self.p(2)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), self.p(1),); self.toggle(java_arguments.0, java_arguments.1) };
                } else {
                    { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = self.p(1); java_argument }, crate::java_into_object(({ let java_value = self.p(2).eq_ignore_ascii_case("true"); java_value }) || ({ let java_value = (String::from("yes") == self.p(2)); java_value })),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
                
            }
            switch_value if switch_value == String::from("ToggleObjectVariableAsBoolean") => {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), self.p(1),); self.toggle(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("PushStringToObjectVariable") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = self.p(1); java_argument }, self.s(2),); jcall!(java_receiver).pushString(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("ObjectVariableRemoveAt") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = self.p(1); java_argument }, ((self.n(2)) as i32), 0.0, false,); jcall!(java_receiver).resize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                
            }
            switch_value if switch_value == String::from("PushNumberToObjectVariable") => {
                { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), { let java_argument = self.p(1); java_argument }, 0, self.n(2), true,); jcall!(java_receiver).resize(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
                
            }
            _ => {
                let mut effect: String = self.s(1);
                if !jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).hasEffect(effect.clone()) {
                    return;
                }
                let mut effects: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = jcall!(self.state).effects(layer.clone());
                if (self.r#type == String::from("EnableEffect")) {
                    { let java_receiver = effects.clone(); let java_arguments = (crate::java_into_object(effect.clone()), { let java_argument = crate::java_into_object((({ let java_value = (String::from("yes") == self.p(2)); java_value }) || ({ let java_value = (String::from("oui") == self.p(2)); java_value })).to_string()); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                } else {
                    { let java_receiver = effects.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(format!("{}{}", format!("{}{}", effect, String::from("/")), self.s(2))); java_argument }, crate::java_into_object((if (self.r#type == String::from("SetEffectDoubleParameter")) { (self.n(3)).to_string() } else { self.s(3) })),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                }
                self.applyEffectColor(layer.clone(), effect.clone(), effects.clone());
            }
        }
    }
    

    pub fn tintColor(mut color: String) -> i32 {
        if ({ let java_value = (color.chars().count() as i32) == 7; java_value }) && color.starts_with(&String::from("#")) {
            return 0xff000000_u32 as i32 | i32::from_str_radix(&(color[(1) as usize..].to_string()), (16) as u32).expect("NumberFormatException");
        }
        let mut first: i32 = color.find(';').map(|index| index as i32).unwrap_or(-1);
        let mut last: i32 = color.rfind(';').map(|index| index as i32).unwrap_or(-1);
        if first < 1 || last <= first {
            panic!("{:?}", format!("{}: {:?}", "NumberFormatException", (color.clone())));
        }
        return jcall!(BasicColorUtil::getInstance()).getARGB(255, { let java_argument = { let java_argument = color[(0) as usize..(first) as usize].to_string().trim().to_string(); java_argument }.parse::<i32>().unwrap(); java_argument }, { let java_argument = { let java_argument = color[(first + 1) as usize..(last) as usize].to_string().trim().to_string(); java_argument }.parse::<i32>().unwrap(); java_argument }, { let java_argument = color[(last + 1) as usize..].to_string().trim().to_string(); java_argument }.parse::<i32>().unwrap());
    }
    

    pub fn applyEffectColor(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut effect: String, mut effects: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>) {
        let mut color: String = jcall!(effects).getOrDefault(format!("{}{}", effect, String::from("/color")), String::from(""));
        if (String::from("false") == crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(effects).get(crate::java_into_object(effect.clone())))) {
            if (effect == crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(effects).get(crate::java_into_object(String::from("/activeColor"))))) && jcall!(({ let java_field = jcall!(self.state).originalColors.clone(); java_field })).containsKey(layer.clone()) {
                jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = jcall!(({ let java_field = jcall!(self.state).originalColors.clone(); java_field })).remove(layer.clone());
                { let java_receiver = layer.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
                jcall!(effects).remove(crate::java_into_object(String::from("/activeColor")));
            }
            return;
        }
        if color.is_empty() {
            return;
        }
        let mut argb: i32 = 0;
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            argb = { let java_value = (GDInstruction::tintColor(color.clone())).clone(); java_value };
        })) {
            Ok(_) => {}
            Err(invalidColor) => {
            let invalidColor: String = crate::java::lang::Exception::java_panic_message(&invalidColor);

            return;
            }
        }
        if !jcall!(({ let java_field = jcall!(self.state).originalColors.clone(); java_field })).containsKey(layer.clone()) {
            jcall!(({ let java_field = jcall!(self.state).originalColors.clone(); java_field })).put(layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone());
        }
        jcall!(effects).put(crate::java_into_object(String::from("/activeColor")), crate::java_into_object(effect.clone()));
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = jcall!(SmallBasicColorCacheFactory::getInstance()).getAndOrCreate(argb.clone());
        { let java_receiver = layer.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
    }
    

    pub fn clamp(mut offset: i32, mut min: i32, mut max: i32, mut size: i32) -> i32 {
        if max - min < size {
            return min + (max - min - size) / 2;
        }
        return ((min) as i32).max((((offset) as i32).min((max - size) as i32)) as i32);
    }
    

    pub fn expressionProperty(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut name: String) -> f64 {
        if ({ let java_value = (String::from("ClampCamera") == self.r#type.clone()) || (String::from("SetCameraCenterX") == self.r#type.clone()); java_value }) || (String::from("SetCameraCenterY") == self.r#type.clone()) {
            if (String::from("X") == name.clone()) {
                return ((({ let java_value = ({ let java_value = jcall!(anyType).X(); java_value }) + jcall!(self.state).cameraLeft(({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()); java_value }) - jcall!(self.state).projectedOrigin(({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(), true)) as f64);
            }
            if (String::from("Y") == name.clone()) {
                return ((({ let java_value = ({ let java_value = jcall!(anyType).Y(); java_value }) + jcall!(self.state).cameraTop(({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()); java_value }) - jcall!(self.state).projectedOrigin(({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(), false)) as f64);
            }
        }
        return { let java_arguments = (anyType.clone(), name.clone(),); self.base.expressionProperty(java_arguments.0, java_arguments.1) };
    }
    

    pub fn pickedViewLayer(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        {
            let java_iterable = (self.context).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !crate::java::lang::JavaSelf::java_is_null(&(layer)) && jcall!(self.selection).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
                return layer.clone();
            }
            }
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(0));
    }
    

    // throws Exception
    pub fn clampCamera(&mut self) {
        let mut name: String = self.s(5);
        let mut width: i32 = jcall!(self.util).SceneWindowWidth();
        let mut height: i32 = jcall!(self.util).SceneWindowHeight();
        let mut zoom: f64 = jcall!(self.state).cameraZoom(name.clone());
        let mut visibleWidth: i32 = ((1) as i32).max((((((((width) as f64) / zoom) as f64).round() as i64) as i32)) as i32);
        let mut visibleHeight: i32 = ((1) as i32).max((((((((height) as f64) / zoom) as f64).round() as i64) as i32)) as i32);
        let mut dx: i32 = (width - visibleWidth) / 2;
        let mut dy: i32 = (height - visibleHeight) / 2;
        let mut left: i32 = ((self.n(1)) as i32) - dx;
        let mut top: i32 = ((self.n(2)) as i32) - dy;
        let mut right: i32 = ((self.n(3)) as i32) - dx;
        let mut bottom: i32 = ((self.n(4)) as i32) - dy;
        jcall!(self.state).limitFollow(name.clone(), left.clone(), top.clone(), right.clone(), bottom.clone(), visibleWidth.clone(), visibleHeight.clone());
        { let java_arguments = (name.clone(), { let java_argument = GDInstruction::clamp(jcall!(self.state).cameraLeft(name.clone()), left.clone(), right.clone(), visibleWidth.clone()); java_argument }, GDInstruction::clamp(jcall!(self.state).cameraTop(name.clone()), top.clone(), bottom.clone(), visibleHeight.clone()),); self.setCameraOrigin(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    // throws Exception
    pub fn moveCamera(&mut self, mut horizontal: bool) -> bool {
        let mut name: String = self.s(3);
        let mut left: i32 = jcall!(self.state).cameraLeft(name.clone());
        let mut top: i32 = jcall!(self.state).cameraTop(name.clone());
        let mut halfSize: i32 = ((if horizontal { jcall!(self.util).SceneWindowWidth() } else { jcall!(self.util).SceneWindowHeight() })) / 2;
        let mut center: i32 = ((if horizontal { left.clone() } else { top.clone() })) + halfSize;
        let mut operand: f64 = self.n(2);
        let mut next: i32 = 0;
        match self.p(1) {
            switch_value if switch_value == String::from("+") => {
                next = (((((center) as f64) + operand)) as i32);
                
            }
            switch_value if switch_value == String::from("-") => {
                next = (((((center) as f64) - operand)) as i32);
                
            }
            switch_value if switch_value == String::from("*") => {
                next = (((((center) as f64) * operand)) as i32);
                
            }
            switch_value if switch_value == String::from("/") => {
                if operand == 0.0 {
                    return false;
                }
                next = (((((center) as f64) / operand)) as i32);
                
            }
            switch_value if switch_value == String::from("=") || switch_value == String::from("") => {
                next = ((operand) as i32);
                
            }
            _ => {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", ({ let java_argument = format!("{}{}", String::from("Camera operator "), self.p(1)); java_argument })));
            }
        }
        if self.roomView {
            jcall!(self.state).centerWorldView(name.clone(), (if horizontal { next - halfSize } else { left.clone() }), (if horizontal { top.clone() } else { next - halfSize }));
        } else {
            self.setCameraOrigin(name.clone(), (if horizontal { next - halfSize } else { left.clone() }), (if horizontal { top.clone() } else { next - halfSize }));
        }
        return true;
    }
    

    // throws Exception
    pub fn setCameraOrigin(&mut self, mut name: String, mut nextX: i32, mut nextY: i32) {
        if ({ let java_value = jcall!(self.state).hasPhysics(); java_value }) || jcall!(({ let java_field = jcall!(self.state).platforms.clone(); java_field })).hasBodies() {
            jcall!(self.state).centerWorldView(name.clone(), nextX.clone(), nextY.clone());
            return;
        }
        let mut deltaX: i32 = jcall!(self.state).cameraLeft(name.clone()) - nextX;
        let mut deltaY: i32 = jcall!(self.state).cameraTop(name.clone()) - nextY;
        if deltaX == 0 && deltaY == 0 {
            return;
        }
        let mut manager: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>> = ({ let java_field = jcall!(self.state).layerManager.clone(); java_field }).clone();
        if !crate::java::lang::JavaSelf::java_is_null(&(manager)) {
            for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::getSize(jcall!(manager)) }; java_bound }) {
                if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn, _>(&(jcall!(manager).getLayerAt(i.clone()))).is_some() {
                    let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = (jcall!(manager).getLayerAt(i.clone())).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                    if (name == ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) {
                        { let java_arguments = ({ let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + deltaX; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + deltaY; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
                        jcall!(layer).updateGDObject(({ let java_field = jcall!(({ let java_field = jcall!(self.util).globalsGameTickTimeDelayHelper.clone(); java_field })).timeDelta.clone(); java_field }).clone());
                    }
                }
            }
        }
        jcall!(({ let java_field = jcall!(self.state).cameraX.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(nextX.clone()));
        jcall!(({ let java_field = jcall!(self.state).cameraY.clone(); java_field })).put(crate::java_into_object(name.clone()), crate::java_into_object(nextY.clone()));
    }
    

    pub fn hit(mut x: f64, mut y: f64, mut dx: f64, mut dy: f64, mut left: f64, mut top: f64, mut right: f64, mut bottom: f64, mut far: bool) -> f64 {
        let mut enter: f64 = 0.0;
        let mut exit: f64 = 1.0;
        if dx == 0.0 {
            if x < left || x > right {
                return f64::NAN.clone();
            }
        } else {
            enter = { let java_value = (((enter) as f64).max(((((if dx > 0.0 { left.clone() } else { right.clone() })) - x) / dx) as f64)).clone(); java_value };
            exit = { let java_value = (((exit) as f64).min(((((if dx > 0.0 { right.clone() } else { left.clone() })) - x) / dx) as f64)).clone(); java_value };
        }
        if dy == 0.0 {
            if y < top || y > bottom {
                return f64::NAN.clone();
            }
        } else {
            enter = { let java_value = (((enter) as f64).max(((((if dy > 0.0 { top.clone() } else { bottom.clone() })) - y) / dy) as f64)).clone(); java_value };
            exit = { let java_value = (((exit) as f64).min(((((if dy > 0.0 { bottom.clone() } else { top.clone() })) - y) / dy) as f64)).clone(); java_value };
        }
        return (if enter > exit { f64::NAN.clone() } else { (if far { exit.clone() } else { enter.clone() }) });
    }
    

    pub fn boxHit(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut distance: f64, mut left: f64, mut top: f64, mut right: f64, mut bottom: f64, mut z: f64, mut depth: f64) -> f64 {
        let mut dx: f64 = ({ let java_field = jcall!(state).rayDX.clone(); java_field }) * distance;
        let mut dy: f64 = ({ let java_field = jcall!(state).rayDY.clone(); java_field }) * distance;
        let mut entry: f64 = GDInstruction::hit(({ let java_field = jcall!(state).rayX.clone(); java_field }).clone(), ({ let java_field = jcall!(state).rayY.clone(); java_field }).clone(), dx.clone(), dy.clone(), left.clone(), top.clone(), right.clone(), bottom.clone(), false);
        let mut exit: f64 = GDInstruction::hit(({ let java_field = jcall!(state).rayX.clone(); java_field }).clone(), ({ let java_field = jcall!(state).rayY.clone(); java_field }).clone(), dx.clone(), dy.clone(), left.clone(), top.clone(), right.clone(), bottom.clone(), true);
        let mut dz: f64 = ({ let java_field = jcall!(state).rayDZ.clone(); java_field }) * distance;
        if dz == 0.0 {
            if ({ let java_field = jcall!(state).rayZ.clone(); java_field }) < z || ({ let java_field = jcall!(state).rayZ.clone(); java_field }) > z + depth {
                return f64::NAN.clone();
            }
        } else {
            entry = { let java_value = (((entry) as f64).max(((((if dz > 0.0 { z.clone() } else { z + depth })) - ({ let java_field = jcall!(state).rayZ.clone(); java_field })) / dz) as f64)).clone(); java_value };
            exit = { let java_value = (((exit) as f64).min(((((if dz > 0.0 { z + depth } else { z.clone() })) - ({ let java_field = jcall!(state).rayZ.clone(); java_field })) / dz) as f64)).clone(); java_value };
        }
        return (if entry <= exit { entry * distance } else { f64::NAN.clone() });
    }
    

    // throws Exception
    pub fn castViewRay(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        if !({ let java_field = jcall!(self.state).hasViewRay.clone(); java_field }) {
            panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (String::from("Camera view ray unavailable"))));
        }
        let mut range: f64 = self.n(2);
        if !(range > 0.0) {
            return false;
        }
        { let java_arguments = (self.p(1), self.selection.clone(),); self.collect(java_arguments.0, java_arguments.1) };
        let mut best: i32 = -1;
        let mut nearest: f64 = f64::INFINITY.clone();
        for index in (0..{ let java_bound = jcall!(self.selection).size(); java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.selection).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            if !jcall!(self.variables).has(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), String::from("ProjectionDepth")) {
                continue;
            }
            let mut z: f64 = crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), String::from("ProjectionZ"))).clone() /* as Number */)));
            let mut depth: f64 = crate::java::lang::Number::java_number_double(&(((jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(anyType.clone()), String::from("ProjectionDepth"))).clone() /* as Number */)));
            let mut hit: f64 = GDInstruction::boxHit(self.state.clone(), range.clone(), { let java_argument = ((jcall!(anyType).X()) as f64); java_argument }, { let java_argument = ((jcall!(anyType).Y()) as f64); java_argument }, { let java_argument = ((jcall!(anyType).X2()) as f64); java_argument }, ((jcall!(anyType).Y2()) as f64), z.clone(), depth.clone());
            if hit < nearest {
                nearest = hit.clone();
                best = index.clone();
            }
        }
        if best < 0 {
            return false;
        }
        jcall!(self.state).intersectionX = ({ let java_field = jcall!(self.state).rayX.clone(); java_field }) + nearest * ({ let java_field = jcall!(self.state).rayDX.clone(); java_field });
        jcall!(self.state).intersectionY = ({ let java_field = jcall!(self.state).rayY.clone(); java_field }) + nearest * ({ let java_field = jcall!(self.state).rayDY.clone(); java_field });
        { let java_arguments = (picked.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(best.clone())),); self.pick(java_arguments.0, java_arguments.1) };
        return true;
    }
    

    pub fn withRayMask(&mut self, mut name: String, mut animation: i32, mut polygons: Vec<Vec<f64>>) -> &mut Self {
        let mut masks: Vec<Option<Rc<RefCell<RayMask>>>> = vec![None; ((self.rayMasks.len() as i32) + 1) as usize];
        
                { let java_copy_source = self.rayMasks[(0) as usize..(0 + (self.rayMasks.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); masks[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        masks[((self.rayMasks.len() as i32)) as usize] = RayMask::new(name.clone(), animation.clone(), polygons.clone());
        self.rayMasks = masks.clone();
        return self;
    }
    

    pub fn hitPolygon(mut points: Vec<f64>, mut x: f64, mut y: f64, mut dx: f64, mut dy: f64, mut far: bool) -> f64 {
        let mut best: f64 = f64::NAN.clone();
        for i in (0..(points.len() as i32)).step_by((2) as usize) {
            let mut next: i32 = (i + 2) % (points.len() as i32);
            let mut edgeX: f64 = points[(next) as usize] - points[(i) as usize];
            let mut edgeY: f64 = points[(next + 1) as usize] - points[(i + 1) as usize];
            let mut cross: f64 = dx * edgeY - dy * edgeX;
            if (cross.clone()).abs() < 1e-10 {
                continue;
            }
            let mut px: f64 = points[(i) as usize] - x;
            let mut py: f64 = points[(i + 1) as usize] - y;
            let mut t: f64 = (px * edgeY - py * edgeX) / cross;
            let mut u: f64 = (px * dy - py * dx) / cross;
            if u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0 {
                continue;
            }
            if (best.clone()).is_nan() || ((if far { t > best } else { t < best })) {
                best = t.clone();
            }
        }
        return best.clone();
    }
    

    pub fn spriteHit(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: f64, mut y: f64, mut dx: f64, mut dy: f64, mut far: bool) -> f64 {
        for mut mask in (self.rayMasks).clone() {
            if !(({ let java_field = jcall!(mask).name.clone(); java_field }) == ({ let java_field = jcall!(anyType).as_GDObject_mut().name.clone(); java_field }).clone()) || ({ let java_field = jcall!(mask).animation.clone(); java_field }) != ({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field }) {
                continue;
            }
            if ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }) == 0.0_f32 || ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }) == 0.0_f32 {
                return f64::NAN.clone();
            }
            let mut originX: f64 = (((if ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }) < 0.0_f32 { jcall!(anyType).X2() } else { jcall!(anyType).X() })) as f64);
            let mut originY: f64 = (((if ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }) < 0.0_f32 { jcall!(anyType).Y2() } else { jcall!(anyType).Y() })) as f64);
            let mut best: f64 = f64::NAN.clone();
            {
                let java_iterable = (({ let java_field = jcall!(mask).polygons.clone(); java_field })).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut polygon: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                let mut t: f64 = GDInstruction::hitPolygon(polygon.clone(), (x - originX) / ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64), (y - originY) / ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })) as f64), dx / ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64), dy / ((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })) as f64), far.clone());
                if (best.clone()).is_nan() || ((if far { t > best } else { t < best })) {
                    best = t.clone();
                }
                }
            }
            return best.clone();
        }
        return GDInstruction::hit(x.clone(), y.clone(), dx.clone(), dy.clone(), { let java_argument = ((jcall!(anyType).X()) as f64); java_argument }, { let java_argument = ((jcall!(anyType).Y()) as f64); java_argument }, { let java_argument = ((jcall!(anyType).X2()) as f64); java_argument }, ((jcall!(anyType).Y2()) as f64), far.clone());
    }
    

    // throws Exception
    pub fn raycast(&mut self, mut picked: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        let mut x: f64 = self.n(1);
        let mut y: f64 = self.n(2);
        let mut polar: bool = (self.r#type == String::from("Raycast"));
        let mut first: f64 = self.n(3);
        let mut second: f64 = self.n(4);
        let mut dx: f64 = (if polar { ((((first.clone()) as f64).to_radians()) as f64).cos() * second } else { first - x });
        let mut dy: f64 = (if polar { ((((first.clone()) as f64).to_radians()) as f64).sin() * second } else { second - y });
        let mut far: bool = self.inverted.clone();
        let mut best: f64 = (((if far { -1 } else { 2 })) as f64);
        let mut found: i32 = -1;
        for i in (0..{ let java_bound = jcall!(self.selection).size(); java_bound }) {
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(i.clone()))).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut radians: f64 = (((if polar { ((jcall!(anyType).Angle()) as i32) } else { 0 })) as f64).to_radians();
            let mut cos: f64 = ((radians.clone()) as f64).cos();
            let mut sin: f64 = ((radians.clone()) as f64).sin();
            let mut ox: f64 = ({ let java_value = x + self.originX * (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64); java_value }) - ((jcall!(anyType).CenterX()) as f64);
            let mut oy: f64 = ({ let java_value = y + self.originY * (((({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64); java_value }) - ((jcall!(anyType).CenterY()) as f64);
            let mut fraction: f64 = { let java_arguments = (anyType.clone(), { let java_argument = ((jcall!(anyType).CenterX()) as f64) + ox * cos + oy * sin; java_argument }, ((jcall!(anyType).CenterY()) as f64) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far.clone(),); self.spriteHit(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            if (if far { fraction >= best } else { fraction <= best }) {
                best = fraction.clone();
                found = i.clone();
            }
        }
        if found < 0 {
            return false;
        }
        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(5), crate::java_into_object(x + best * dx),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(self.scene.clone()), self.p(6), crate::java_into_object(y + best * dy),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        if self.resultNode >= 0 {
            let mut hits: Option<Rc<RefCell<GDInstanceSelection>>> = jcall!(self.state).picks(self.resultNode.clone());
            {
                let java_list = (self.selection).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                jcall!(hits).consider(target.clone());
                }
            }
            { let java_receiver = hits.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(found.clone())),); jcall!(java_receiver).include(java_arguments.0); };
        }
        { let java_arguments = (picked.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.selection).get(found.clone())),); self.pick(java_arguments.0, java_arguments.1) };
        return true;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDInstruction GDInstructionOperands ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDInstruction GDInstructionOperands ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDInstructionOperands::default_struct(),
            r#type: String::new(),
            parameters: Vec::new(),
            inverted: false,
            channels: Vec::new(),
            creationBindings: None,
            orbitDefaults: None,
            namedObjects: None,
            dungeonImages: None,
            sliceImages: None,
            recolorImages: Vec::new(),
            recolorNames: Vec::new(),
            targetCollision: 0,
            maskAnchorX: 0.0,
            maskAnchorY: 0.0,
            collisionContext: Vec::new(),
            createSource: Vec::new(),
            collisionActionOffset: 0,
            choiceBounds: Vec::new(),
            choiceName: String::new(),
            selectionBoxes: Vec::new(),
            boxColor: 0,
            drawingStyle: false,
            roomView: false,
            initialMotionSetting: 0.0,
            floodTiles: Vec::new(),
            bubble: None,
            bubbleText: Vec::new(),
            bubbleInitial: Vec::new(),
            resultNode: 0,
            saveBindings: None,
            sceneConditionArguments: 0,
            noticeDistance: 0.0,
            noticeSeconds: 0.0,
            directoryResult: String::new(),
            testerControls: Vec::new(),
            testerWidth: 0,
            testerHeight: 0,
            testerSceneWidth: 0,
            testerSceneHeight: 0,
            absorptionSource: 0,
            absorptionTarget: 0,
            numberFilters: None,
            stringFilters: None,
            captionFilters: None,
            behaviorExpressions: None,
            behaviorAction: false,
            behaviorDefaults: Vec::new(),
            accumulatedForce: false,
            healthDefaults: Vec::new(),
            swipeSeconds: 0.0,
            swipeDistance: 0.0,
            pointerFilter: false,
            buttonFilter: String::new(),
            buttonInverted: false,
            originX: 0.0,
            originY: 0.0,
            objectSlot: 0,
            createdOrbitTarget: false,
            fieldCellWidth: 0,
            fieldCellHeight: 0,
            newestStackMember: false,
            platformCollisionSelection: false,
            collisionSlot: 0,
            iteratedCollisionTarget: false,
            pairSelection: false,
            movingPair: false,
            pairFrame: 0_i64,
            previousPairX: 0,
            previousPairY: 0,
            unlinkOnDelete: false,
            cameraPointer: 0,
            previousPointerX: 0,
            previousPointerY: 0,
            distanceTargets: false,
            spawnTarget: Vec::new(),
            rayMasks: Vec::new(),
        }
    }
}
impl std::ops::Deref for GDInstruction {
    type Target = GDInstructionOperands;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDInstruction {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn for GDInstruction {
    fn as_GDInstructionOperands(&self) -> &crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperands { &self.base }
    fn as_GDInstructionOperands_mut(&mut self) -> &mut crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperands { &mut self.base }
    fn expressionProperty(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut name: String) -> f64 { Self::expressionProperty(self, anyType, name) }
    fn behaviorValue(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut function: String, mut argument: String) -> f64 { Self::behaviorValue(self, layer, function, argument) }
}


pub struct RayMask {
    pub name: String,
    pub animation: i32,
    pub polygons: Vec<Vec<f64>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of RayMask
impl crate::java::lang::JavaCycles::JavaTrace for RayMask {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl RayMask {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut name: String, mut animation: i32, mut polygons: Vec<Vec<f64>>) -> Self {
            let mut this = Self {
            name: String::new(),
            animation: 0,
            polygons: Vec::new(),
            };
            this.name = name.clone();
            this.animation = animation.clone();
            this.polygons = polygons.clone();
            this
        }

        pub fn new(mut name: String, mut animation: i32, mut polygons: Vec<Vec<f64>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(name, animation, polygons))))
        }
}

pub struct GDInstructionAnonymous1 {
    pub jouter: *mut GDInstruction,
    pub jouter_rc: Option<Rc<RefCell<GDInstruction>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionAnonymous1 {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}

impl Runnable for GDInstructionAnonymous1 {
    fn run(&mut self) { Self::run(self) }
}

impl GDInstructionAnonymous1 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct(jouter: *mut GDInstruction, jouter_rc: Option<Rc<RefCell<GDInstruction>>>) -> Self {
        let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GDInstruction, jouter_rc: Option<Rc<RefCell<GDInstruction>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn run(&mut self) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                (unsafe { &mut *self.jouter }).execute();
            })) {
                Ok(_) => {}
                Err(error) => {
            let error: String = crate::java::lang::Exception::java_panic_message(&error);

                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (error.clone())));
                }
            }
        }
}

