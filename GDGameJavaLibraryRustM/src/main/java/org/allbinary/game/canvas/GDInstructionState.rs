// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
// use crate::java::io::ByteArrayOutputStream::ByteArrayOutputStream;
use crate::java::io::InputStream::InputStream;
use crate::java::io::OutputStream::OutputStream;
use crate::java::net::HttpURLConnection::HttpURLConnection;
use crate::java::net::URL::URL;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::ArrayDeque::ArrayDeque;
use crate::java::util::HashMap::HashMap;
use crate::java::util::Iterator::Iterator;
use crate::java::util::HashSet::HashSet;
// use crate::java::util::Random::Random;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::java::util::concurrent::ConcurrentLinkedQueue::ConcurrentLinkedQueue;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::org::allbinary::game::configuration::persistance::JSONPersistance::JSONPersistance;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface;
use crate::org::allbinary::game::layer::GDLightMap::GDLightMap;
use crate::org::allbinary::game::layer::GDRichText::GDRichText;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::game::layer::GDViewControl::GDViewControl;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::org::allbinary::game::layer::GDButtonEffect::GDButtonEffect;
use crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDPointer::GDPointer;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::math::RectangleCollisionUtil::RectangleCollisionUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;

// java.util.Random's seeded 48-bit linear congruential generator.
pub struct Random { seed: u64 }
impl Random {
    pub fn new(seed: i64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self { seed: (seed as u64 ^ 0x5DEECE66D) & ((1u64 << 48) - 1) })))
    }
    pub fn nextInt(&mut self) -> i32 {
        self.seed = self.seed.wrapping_mul(0x5DEECE66D).wrapping_add(11) & ((1u64 << 48) - 1);
        (self.seed >> 16) as u32 as i32
    }
    pub fn nextDouble(&mut self) -> f64 {
        let high = (self.nextInt() as u32 >> 6) as u64;
        let low = (self.nextInt() as u32 >> 5) as u64;
        ((high << 27) | low) as f64 / 9007199254740992.0
    }
    // Java nextBytes(bytes) fills the array: the converted code assigns the array these count random bytes
    pub fn java_next_bytes(&mut self, count: usize) -> Vec<i8> {
        let mut bytes: Vec<i8> = Vec::with_capacity(count);
        while bytes.len() < count {
            let value = self.nextInt();
            for shift in 0..4 { if bytes.len() < count { bytes.push((value >> (8 * shift)) as i8); } }
        }
        bytes
    }
}
use crate::java::lang::Thread::*;
use crate::java::lang::Exception::*;
use super::GDDialogueTree::GDDialogueTree;
use super::GDInstructionVariables::GDInstructionVariables;
use super::GDQuestUI::GDQuestUI;
use super::GDVoiceRecognition::GDVoiceRecognition;
use super::GDCurvePath::GDCurvePath;
use super::GDShadowClones::GDShadowClones;
use super::GDPanelControls::GDPanelControls;
use super::GDEventForces::GDEventForces;
use super::GDExtensionObjectList::GDExtensionObjectList;
use crate::org::allbinary::game::canvas::GDSettingsDialog::Values;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGlobals::GDGlobals;
use super::GDObjectSpawner::GDObjectSpawner;
use crate::org::allbinary::game::canvas::GDCurvePath::Motion;
use super::GDNoise2D::GDNoise2D;
use super::GDFieldPath::GDFieldPath;
use super::GDRelativePointer::GDRelativePointer;
use super::GDSceneSave::GDSceneSave;
use super::GDFlock::GDFlock;
use super::GDDeviceVibration::GDDeviceVibration;
use super::GDPositionTweens::GDPositionTweens;
use super::GDTopDownMotion::GDTopDownMotion;
use super::GDRoomCamera::GDRoomCamera;
use super::GDRtsSelection::GDRtsSelection;
use super::GDPathMotion::GDPathMotion;
use super::GDFlash::GDFlash;
use super::GDPlatformMotion::GDPlatformMotion;
use super::GDHedgehogMotion::GDHedgehogMotion;
use super::GDPhysicsWorld::GDPhysicsWorld;
use super::GDJointConnector::GDJointConnector;
use super::GDInstanceSelection::GDInstanceSelection;
use super::GDInstructionOperands::GDInstructionOperands;
use crate::org::allbinary::game::canvas::GDGlobals::Channel;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Mutable state shared by the instruction nodes of one scene. 
pub struct GDInstructionState {
    pub dialogue: Option<Rc<RefCell<GDDialogueTree>>>,
    pub layerManager: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>,
    pub variables: Option<Rc<RefCell<GDInstructionVariables>>>,
    pub quests: Option<Rc<RefCell<GDQuestUI>>>,
    pub layerTimeScale: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub cameraZooms: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub dungeonLayers: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub cameraAngles: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub cameraX: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub cameraY: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub originalColors: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<BasicColor>>>>>>>,
    pub effects: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub storage: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub down: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub pressed: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub released: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub releasedControllers: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub voiceRecognition: Option<Rc<RefCell<GDVoiceRecognition>>>,
    pub controllerPresses: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub controllerReleases: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub heldButtons: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub controllerDown: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub sceneStarted: bool,
    pub fades: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub responses: Option<Rc<RefCell<ConcurrentLinkedQueue<Option<Rc<RefCell<Response>>>>>>>,
    pub heldEvents: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub opened: bool,
    pub resumed: bool,
    pub touchStarted: bool,
    pub attracted: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>>,
    pub curves: Option<Rc<RefCell<GDCurvePath>>>,
    pub swipe: Option<Rc<RefCell<Swipe>>>,
    pub objectSwipe: Option<Rc<RefCell<Swipe>>>,
    pub touchStarts: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub touchEnds: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub layerListMap: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub touchPoints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub structureStrings: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub clickedObject: String,
    pub pressedPoints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub clickStarts: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub clickEnds: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub layersVisible: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub disabledBehaviors: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>>>>,
    pub bombCandidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub stacks: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>>>>>,
    pub flipNames: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Vec<String>>>>>,
    pub spritePoints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub reflections: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub pressedButton: i32,
    pub pressNumber: i64,
    pub randomIndex: i32,
    pub selectorStart: i64,
    pub switches: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>>,
    pub previousSwitches: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<bool>>>>>,
    pub selectedTool: String,
    pub shadows: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub panelControls: Option<Rc<RefCell<GDPanelControls>>>,
    pub eventForces: Option<Rc<RefCell<GDEventForces>>>,
    pub joystickPads: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub stickAngles: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub touchSticks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub idlePoint: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>,
    pub dialogs: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDSettingsDialog::Values>>>,
    pub titleClicks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub orbits: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub sceneFractions: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub eventNumbers: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub groupCamera: bool,
    pub drags: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub dropped: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub dragOrigins: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<DragOrigin>>>>>>>,
    pub dragReturns: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub cancelledDrags: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub spawners: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<GDObjectSpawner>>>>>>>,
    pub linkMotion: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDLinkedGrid::Motion>>>>>>>,
    pub sliderValues: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<f64>>>>>,
    pub sliderMaximum: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<f64>>>>>,
    pub viewControls: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub controlPointers: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub sampledX: i32,
    pub sampledY: i32,
    pub sampledColor: i32,
    pub sampled: bool,
    pub strokeLayers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub strokeBackground: i32,
    pub displayImageUnavailable: bool,
    pub noise: Option<Rc<RefCell<GDNoise2D>>>,
    pub fieldPaths: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<GDFieldPath>>>>>>>,
    pub noiseFrequencies: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub noiseOctaves: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub noisePersistence: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub noiseLacunarity: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub rayX: f64,
    pub rayY: f64,
    pub rayZ: f64,
    pub rayDX: f64,
    pub rayDY: f64,
    pub rayDZ: f64,
    pub intersectionX: f64,
    pub intersectionY: f64,
    pub hasViewRay: bool,
    pub cameraPitch: f64,
    pub cameraYaw: f64,
    pub relativePointer: Option<Rc<RefCell<GDRelativePointer>>>,
    pub timeScale: f64,
    pub dialogueDelta: f64,
    pub orientationListening: bool,
    pub orientationAvailable: bool,
    pub orientationFromDevice: bool,
    pub alpha: f64,
    pub beta: f64,
    pub gamma: f64,
    pub saves: Option<Rc<RefCell<GDSceneSave>>>,
    pub flock: Option<Rc<RefCell<GDFlock>>>,
    pub vibration: Option<Rc<RefCell<GDDeviceVibration>>>,
    pub sceneMillis: i64,
    pub objectTimers: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub tweens: Option<Rc<RefCell<GDPositionTweens>>>,
    pub cursorSampleFrame: i64,
    pub lastCursorMotion: i64,
    pub cursorX: i32,
    pub cursorY: i32,
    pub movedCursor: bool,
    pub deferred: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub timerStarts: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub pausedTimers: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub sceneRemainder: f64,
    pub layerRemainders: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub layerDeltas: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub frameTimes: Option<Rc<RefCell<ArrayDeque<Option<i64>>>>>,
    pub framesPerSecond: f64,
    pub frameIndex: i64,
    pub generation: i32,
    pub lights: Option<Rc<RefCell<GDLightMap>>>,
    pub topDown: Option<Rc<RefCell<GDTopDownMotion>>>,
    pub roomCamera: Option<Rc<RefCell<GDRoomCamera>>>,
    pub unitSelection: Option<Rc<RefCell<GDRtsSelection>>>,
    pub sliderNumbers: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub paths: Option<Rc<RefCell<GDPathMotion>>>,
    pub navigation: Option<Rc<RefCell<GDPathMotion>>>,
    pub flashes: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>>>>,
    pub platforms: Option<Rc<RefCell<GDPlatformMotion>>>,
    pub hedgehog: Option<Rc<RefCell<GDHedgehogMotion>>>,
    pub worlds: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub jointConnectors: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<GDJointConnector>>>>>>>,
    pub externalX: i32,
    pub externalY: i32,
    pub worldImages: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub followedViews: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub followLimits: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub lastPressedCode: i32,
    pub keySeen: bool,
    pub polledLetters: i32,
    pub controllerNames: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub controllerButtons: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub lastButtonIds: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub stickPositions: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub pollsSpace: bool,
    pub pollsControl: bool,
    pub releasedGroups: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub linkedPresses: Option<Rc<RefCell<ArrayDeque<Option<Rc<RefCell<LinkedPress>>>>>>>,
    pub nearestByNode: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub instanceRandom: Option<Rc<RefCell<Random>>>,
    pub instancePicks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub oscillations: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Vec<f64>>>>>,
    pub attachments: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Attachment>>>>>>>,
    pub depthOffsets: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub creationDepths: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub initialDepthPending: bool,
    pub initialDepthChecked: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionState
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionState {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dialogue, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layerManager, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.variables, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.quests, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layerTimeScale, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraZooms, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dungeonLayers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraAngles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraX, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraY, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.originalColors, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.effects, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.storage, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.down, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pressed, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.released, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.releasedControllers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.voiceRecognition, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controllerPresses, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controllerReleases, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.heldButtons, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controllerDown, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fades, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.responses, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.heldEvents, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.attracted, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.curves, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.swipe, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.objectSwipe, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.touchStarts, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.touchEnds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layerListMap, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.touchPoints, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.structureStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pressedPoints, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.clickStarts, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.clickEnds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layersVisible, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.disabledBehaviors, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bombCandidates, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stacks, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.flipNames, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.spritePoints, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.reflections, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.switches, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.previousSwitches, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.shadows, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.panelControls, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.eventForces, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.joystickPads, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stickAngles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.touchSticks, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.idlePoint, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dialogs, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.titleClicks, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.orbits, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sceneFractions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.eventNumbers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.drags, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dropped, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dragOrigins, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dragReturns, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cancelledDrags, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.spawners, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.linkMotion, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sliderValues, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sliderMaximum, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.viewControls, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controlPointers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.strokeLayers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noise, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fieldPaths, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noiseFrequencies, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noiseOctaves, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noisePersistence, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noiseLacunarity, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.relativePointer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.saves, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.flock, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.vibration, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.objectTimers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.tweens, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.deferred, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.timerStarts, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pausedTimers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layerRemainders, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layerDeltas, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.frameTimes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lights, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.topDown, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.roomCamera, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.unitSelection, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sliderNumbers, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.paths, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.navigation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.flashes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.platforms, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.hedgehog, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.worlds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jointConnectors, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.worldImages, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.followedViews, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.followLimits, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controllerNames, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.controllerButtons, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lastButtonIds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stickPositions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.releasedGroups, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.linkedPresses, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.nearestByNode, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.instanceRandom, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.instancePicks, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.oscillations, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.attachments, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.depthOffsets, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.creationDepths, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dialogue);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layerManager);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.variables);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.quests);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layerTimeScale);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraZooms);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dungeonLayers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraAngles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraX);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraY);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.originalColors);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.effects);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.storage);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.down);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pressed);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.released);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.releasedControllers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.voiceRecognition);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controllerPresses);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controllerReleases);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.heldButtons);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controllerDown);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fades);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.responses);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.heldEvents);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.attracted);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.curves);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.swipe);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.objectSwipe);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.touchStarts);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.touchEnds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layerListMap);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.touchPoints);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.structureStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pressedPoints);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.clickStarts);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.clickEnds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layersVisible);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.disabledBehaviors);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bombCandidates);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stacks);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.flipNames);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.spritePoints);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.reflections);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.switches);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.previousSwitches);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.shadows);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.panelControls);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.eventForces);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.joystickPads);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stickAngles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.touchSticks);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.idlePoint);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dialogs);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.titleClicks);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.orbits);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sceneFractions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.eventNumbers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.drags);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dropped);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dragOrigins);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dragReturns);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cancelledDrags);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.spawners);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.linkMotion);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sliderValues);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sliderMaximum);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.viewControls);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controlPointers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.strokeLayers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noise);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fieldPaths);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noiseFrequencies);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noiseOctaves);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noisePersistence);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noiseLacunarity);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.relativePointer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.saves);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.flock);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.vibration);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.objectTimers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.tweens);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.deferred);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.timerStarts);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pausedTimers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layerRemainders);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layerDeltas);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.frameTimes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lights);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.topDown);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.roomCamera);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.unitSelection);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sliderNumbers);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.paths);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.navigation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.flashes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.platforms);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.hedgehog);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.worlds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jointConnectors);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.worldImages);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.followedViews);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.followLimits);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controllerNames);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.controllerButtons);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lastButtonIds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stickPositions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.releasedGroups);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.linkedPresses);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.nearestByNode);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.instanceRandom);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.instancePicks);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.oscillations);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.attachments);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.depthOffsets);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.creationDepths);
    }
}

pub static GDInstructionState_RETURN_TWEEN: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("__CancellableDraggable"));
pub static mut GDInstructionState_orientationSource: std::cell::LazyCell<Option<Rc<RefCell<OrientationSource>>>> = std::cell::LazyCell::new(|| OrientationSource::new());
pub static GDInstructionState_NO_PHYSICS_POINTER: crate::JavaStatic<i32> = crate::JavaStatic::new(|| i32::MIN.clone());

impl GDInstructionState {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            dialogue: None,
            layerManager: None,
            variables: None,
            quests: None,
            layerTimeScale: None,
            cameraZooms: None,
            dungeonLayers: None,
            cameraAngles: None,
            cameraX: None,
            cameraY: None,
            originalColors: None,
            effects: None,
            storage: None,
            down: None,
            pressed: None,
            released: None,
            releasedControllers: None,
            voiceRecognition: None,
            controllerPresses: None,
            controllerReleases: None,
            heldButtons: None,
            controllerDown: None,
            sceneStarted: false,
            fades: None,
            responses: None,
            heldEvents: None,
            opened: false,
            resumed: false,
            touchStarted: false,
            attracted: None,
            curves: None,
            swipe: None,
            objectSwipe: None,
            touchStarts: None,
            touchEnds: None,
            layerListMap: None,
            touchPoints: None,
            structureStrings: None,
            clickedObject: String::new(),
            pressedPoints: None,
            clickStarts: None,
            clickEnds: None,
            layersVisible: None,
            disabledBehaviors: None,
            bombCandidates: None,
            stacks: None,
            flipNames: None,
            spritePoints: None,
            reflections: None,
            pressedButton: 0,
            pressNumber: 0_i64,
            randomIndex: 0,
            selectorStart: 0_i64,
            switches: None,
            previousSwitches: None,
            selectedTool: String::new(),
            shadows: None,
            panelControls: None,
            eventForces: None,
            joystickPads: None,
            stickAngles: None,
            touchSticks: None,
            idlePoint: None,
            dialogs: None,
            titleClicks: None,
            orbits: None,
            sceneFractions: None,
            eventNumbers: None,
            groupCamera: false,
            drags: None,
            dropped: None,
            dragOrigins: None,
            dragReturns: None,
            cancelledDrags: None,
            spawners: None,
            linkMotion: None,
            sliderValues: None,
            sliderMaximum: None,
            viewControls: None,
            controlPointers: None,
            sampledX: 0,
            sampledY: 0,
            sampledColor: 0,
            sampled: false,
            strokeLayers: None,
            strokeBackground: 0,
            displayImageUnavailable: false,
            noise: None,
            fieldPaths: None,
            noiseFrequencies: None,
            noiseOctaves: None,
            noisePersistence: None,
            noiseLacunarity: None,
            rayX: 0.0,
            rayY: 0.0,
            rayZ: 0.0,
            rayDX: 0.0,
            rayDY: 0.0,
            rayDZ: 0.0,
            intersectionX: 0.0,
            intersectionY: 0.0,
            hasViewRay: false,
            cameraPitch: 0.0,
            cameraYaw: 0.0,
            relativePointer: None,
            timeScale: 0.0,
            dialogueDelta: 0.0,
            orientationListening: false,
            orientationAvailable: false,
            orientationFromDevice: false,
            alpha: 0.0,
            beta: 0.0,
            gamma: 0.0,
            saves: None,
            flock: None,
            vibration: None,
            sceneMillis: 0_i64,
            objectTimers: None,
            tweens: None,
            cursorSampleFrame: 0_i64,
            lastCursorMotion: 0_i64,
            cursorX: 0,
            cursorY: 0,
            movedCursor: false,
            deferred: None,
            timerStarts: None,
            pausedTimers: None,
            sceneRemainder: 0.0,
            layerRemainders: None,
            layerDeltas: None,
            frameTimes: None,
            framesPerSecond: 0.0,
            frameIndex: 0_i64,
            generation: 0,
            lights: None,
            topDown: None,
            roomCamera: None,
            unitSelection: None,
            sliderNumbers: None,
            paths: None,
            navigation: None,
            flashes: None,
            platforms: None,
            hedgehog: None,
            worlds: None,
            jointConnectors: None,
            externalX: 0,
            externalY: 0,
            worldImages: None,
            followedViews: None,
            followLimits: None,
            lastPressedCode: 0,
            keySeen: false,
            polledLetters: 0,
            controllerNames: None,
            controllerButtons: None,
            lastButtonIds: None,
            stickPositions: None,
            pollsSpace: false,
            pollsControl: false,
            releasedGroups: None,
            linkedPresses: None,
            nearestByNode: None,
            instanceRandom: None,
            instancePicks: None,
            oscillations: None,
            attachments: None,
            depthOffsets: None,
            creationDepths: None,
            initialDepthPending: false,
            initialDepthChecked: false,
        };
        this.dialogue = GDDialogueTree::new();
        this.layerManager = AllBinaryGameLayerManager::getNullInstance();
        this.variables = GDInstructionVariables::new();
        this.quests = GDQuestUI::new();
        this.layerTimeScale = HashMap::new();
        this.cameraZooms = HashMap::new();
        this.dungeonLayers = HashSet::new();
        this.cameraAngles = HashMap::new();
        this.cameraX = HashMap::new();
        this.cameraY = HashMap::new();
        this.originalColors = WeakHashMap::new();
        this.effects = WeakHashMap::new();
        this.storage = HashMap::new();
        this.down = HashSet::new();
        this.pressed = HashSet::new();
        this.released = HashSet::new();
        this.releasedControllers = HashSet::new();
        this.voiceRecognition = GDVoiceRecognition::new();
        this.controllerPresses = HashMap::new();
        this.controllerReleases = HashMap::new();
        this.heldButtons = HashMap::new();
        this.controllerDown = HashMap::new();
        this.fades = ArrayList::new();
        this.responses = ConcurrentLinkedQueue::new();
        this.heldEvents = HashSet::new();
        this.attracted = WeakHashMap::new();
        this.curves = GDCurvePath::new();
        this.swipe = Swipe::new();
        this.objectSwipe = Swipe::new();
        this.touchStarts = ArrayList::new();
        this.touchEnds = HashSet::new();
        this.layerListMap = HashMap::new();
        this.touchPoints = HashMap::new();
        this.structureStrings = HashMap::new();
        this.clickedObject = String::from("");
        this.pressedPoints = HashMap::new();
        this.clickStarts = ArrayList::new();
        this.clickEnds = ArrayList::new();
        this.layersVisible = HashMap::new();
        this.disabledBehaviors = WeakHashMap::new();
        this.bombCandidates = ArrayList::new();
        this.stacks = WeakHashMap::new();
        this.flipNames = WeakHashMap::new();
        this.spritePoints = HashMap::new();
        this.reflections = WeakHashMap::new();
        this.pressedButton = 1;
        this.selectorStart = ((-1) as i64);
        this.switches = WeakHashMap::new();
        this.previousSwitches = WeakHashMap::new();
        this.selectedTool = String::from("None");
        this.shadows = HashMap::new();
        this.panelControls = GDPanelControls::new();
        this.eventForces = GDEventForces::new();
        this.joystickPads = HashMap::new();
        this.stickAngles = HashMap::new();
        this.touchSticks = HashMap::new();
        this.idlePoint = GPoint::new(0, 0, 0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>);
        this.dialogs = Values::new();
        this.titleClicks = HashMap::new();
        this.orbits = WeakHashMap::new();
        this.sceneFractions = HashMap::new();
        this.eventNumbers = HashMap::new();
        this.drags = HashMap::new();
        this.dropped = HashSet::new();
        this.dragOrigins = WeakHashMap::new();
        this.dragReturns = HashMap::new();
        this.cancelledDrags = HashSet::new();
        this.spawners = WeakHashMap::new();
        this.linkMotion = WeakHashMap::new();
        this.sliderValues = WeakHashMap::new();
        this.sliderMaximum = WeakHashMap::new();
        this.viewControls = ArrayList::new();
        this.controlPointers = HashMap::new();
        this.strokeLayers = ArrayList::new();
        this.noise = GDNoise2D::new();
        this.fieldPaths = WeakHashMap::new();
        this.noiseFrequencies = HashMap::new();
        this.noiseOctaves = HashMap::new();
        this.noisePersistence = HashMap::new();
        this.noiseLacunarity = HashMap::new();
        this.relativePointer = GDRelativePointer::new();
        this.timeScale = 1.0;
        this.saves = GDSceneSave::new();
        this.flock = GDFlock::new();
        this.vibration = GDDeviceVibration::new();
        this.objectTimers = WeakHashMap::new();
        this.tweens = GDPositionTweens::new();
        this.cursorSampleFrame = ((-1) as i64);
        this.deferred = ArrayList::new();
        this.timerStarts = HashMap::new();
        this.pausedTimers = HashMap::new();
        this.layerRemainders = HashMap::new();
        this.layerDeltas = HashMap::new();
        this.frameTimes = ArrayDeque::new();
        this.lights = GDLightMap::new();
        this.topDown = GDTopDownMotion::new();
        this.roomCamera = GDRoomCamera::new();
        this.unitSelection = GDRtsSelection::new();
        this.sliderNumbers = HashMap::new();
        this.paths = GDPathMotion::new();
        this.navigation = GDPathMotion::new();
        this.flashes = WeakHashMap::new();
        this.platforms = GDPlatformMotion::new();
        this.hedgehog = GDHedgehogMotion::new();
        this.worlds = ArrayList::new1(1);
        this.jointConnectors = WeakHashMap::new();
        this.worldImages = HashMap::new();
        this.followedViews = HashMap::new();
        this.followLimits = HashMap::new();
        this.controllerNames = HashMap::new();
        this.controllerButtons = HashMap::new();
        this.lastButtonIds = HashMap::new();
        this.stickPositions = HashMap::new();
        this.releasedGroups = HashMap::new();
        this.linkedPresses = ArrayDeque::new();
        this.nearestByNode = HashMap::new();
        this.instanceRandom = Random::new(std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map(|java_time| java_time.as_nanos() as i64).unwrap_or(0));
        this.instancePicks = HashMap::new();
        this.oscillations = WeakHashMap::new();
        this.attachments = WeakHashMap::new();
        this.depthOffsets = HashMap::new();
        this.creationDepths = HashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn cameraZoom(&mut self, mut layer: String) -> f64 {
        return jcall!(self.cameraZooms).getOrDefault(layer.clone(), 1.0);
    }
    

    pub fn setCameraZoom(&mut self, mut layer: String, mut zoom: f64) {
        if zoom > 0.0 && (zoom.clone()).is_finite() {
            jcall!(self.cameraZooms).put(crate::java_into_object(layer.clone()), crate::java_into_object(zoom.clone()));
            if jcall!(self.dungeonLayers).contains(crate::java_into_object(layer.clone())) {
                { let java_arguments = (layer.clone(), { let java_argument = self.cameraLeft(layer.clone()); java_argument }, self.cameraTop(layer.clone()),); self.projectView(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
        }
    }
    

    pub fn copyCameraAngle(&mut self, mut source: String, mut destination: String) {
        { let java_receiver = self.cameraAngles.clone(); let java_arguments = (crate::java_into_object(destination.clone()), { let java_argument = crate::java_into_object(jcall!(self.cameraAngles).getOrDefault(source.clone(), 0.0)); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    pub fn cameraLeft(&mut self, mut layer: String) -> i32 {
        return jcall!(self.cameraX).getOrDefault(layer.clone(), 0);
    }
    

    pub fn cameraTop(&mut self, mut layer: String) -> i32 {
        return jcall!(self.cameraY).getOrDefault(layer.clone(), 0);
    }
    

    pub fn installVoiceRecognition(&mut self, mut service: Option<Rc<RefCell<GDVoiceRecognition>>>) {
        self.voiceRecognition = service.clone();
    }
    

    pub fn firstMatch(&mut self, mut event: i32, mut active: bool) -> bool {
        if active {
            return jcall!(self.heldEvents).add(crate::java_into_object(event.clone()));
        }
        jcall!(self.heldEvents).remove(crate::java_into_object(event.clone()));
        return false;
    }
    

    pub fn booleanArgument(&mut self, mut values: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut numbers: Vec<i32>, mut index: i32) -> bool {
        if !values.is_empty() && index < (values.len() as i32) && !crate::java::lang::JavaSelf::java_is_null(&(values[(index) as usize])) {
            let mut value: String = { let java_object = (values[(index) as usize]).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } };
            return ({ let java_value = ({ let java_value = value.clone().eq_ignore_ascii_case("true"); java_value }) || (String::from("1") == value.clone()); java_value }) || String::from("yes").eq_ignore_ascii_case(&value.clone());
        }
        return !numbers.is_empty() && index < (numbers.len() as i32) && numbers[(index) as usize] != 0;
    }
    

    pub fn swipePoint(&mut self, mut expression: String) -> i32 {
        return ((jcall!(self.objectSwipe).measure(expression.clone())) as i32);
    }
    

    pub fn layerVisible(&mut self, mut name: String) -> bool {
        return jcall!(self.layersVisible).getOrDefault(name.clone(), true);
    }
    

    pub fn setLayerVisible(&mut self, mut name: String, mut visible: bool) {
        jcall!(self.layersVisible).put(crate::java_into_object(name.clone()), crate::java_into_object(visible.clone()));
    }
    

    pub fn initiallyHidden(&mut self, mut name: String) {
        jcall!(self.layersVisible).putIfAbsent(name.clone(), false);
    }
    

    pub fn inside(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> bool {
        return { let java_arguments = (layer.clone(), { let java_argument = { let java_arguments = (layer.clone(), { let java_argument = jcall!(point).getX(); java_argument }, true,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) }; java_argument }, { let java_arguments = (layer.clone(), { let java_argument = jcall!(point).getY(); java_argument }, false,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) },); self.inside3(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn inside3(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        if !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) } {
            return false;
        }
        if jcall!(layer).hasPathOrigin() {
            return jcall!(layer).pathContains(x.clone(), y.clone());
        }
        return jcall!(RectangleCollisionUtil::getInstance()).isInside({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = jcall!(layer).hitTop(); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }; java_argument }, { let java_argument = jcall!(layer).hitBottom(); java_argument }, { let java_argument = jcall!(layer).sliderCoordinate(x.clone(), y.clone(), true); java_argument }, jcall!(layer).sliderCoordinate(x.clone(), y.clone(), false));
    }
    

    pub fn enableBehavior(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut enabled: bool) {
        if enabled {
            if jcall!(self.disabledBehaviors).containsKey(layer.clone()) {
                jcall!({ let receiver = jcall!(self.disabledBehaviors).get(layer.clone()); receiver }).remove(behavior.clone());
            }
        } else {
            if !jcall!(self.disabledBehaviors).containsKey(layer.clone()) {
                jcall!(self.disabledBehaviors).put(layer.clone(), HashSet::new());
            }
            jcall!({ let receiver = jcall!(self.disabledBehaviors).get(layer.clone()); receiver }).add(behavior.clone());
        }
    }
    

    // throws Exception
    pub fn initializeBombPlayer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut id: f64, mut capacity: f64, mut range: f64, mut bombKey: String) {
        let mut prefix: String = format!("{}{}", format!("{}{}", String::from("__behavior."), behavior), String::from("."));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("Id")), crate::java_into_object(id.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("InitialBombCapacity")), crate::java_into_object(capacity.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("InitialBombRange")), crate::java_into_object(range.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("BombCapacity")), crate::java_into_object(capacity.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("BombRange")), crate::java_into_object(range.clone()));
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), format!("{}{}", prefix, String::from("IsDead")), crate::java_into_object(false));
        if !bombKey.is_empty() {
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("Keys.Bomb"), crate::java_into_object(bombKey.clone()));
        }
    }
    

    pub fn enabled(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> bool {
        return ({ let java_value = !jcall!(self.disabledBehaviors).containsKey(layer.clone()); java_value }) || !jcall!({ let receiver = jcall!(self.disabledBehaviors).get(layer.clone()); receiver }).contains(behavior.clone());
    }
    

    // throws Exception
    pub fn stack(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> {
        if !jcall!(self.stacks).containsKey(owner.clone()) {
            jcall!(self.stacks).put(owner.clone(), ArrayList::new());
        }
        let mut stack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = jcall!(self.stacks).get(owner.clone());
        for i in (0..={ let java_bound = jcall!(stack).size() - 1; java_bound }).rev() {
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(stack).get(i.clone())))) } {
                jcall!(stack).removeIndex(i);
            }
        }
        return stack.clone();
    }
    

    pub fn configureFlip(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut front: String, mut back: String) {
        if !jcall!(self.flipNames).containsKey(layer.clone()) {
            jcall!(self.flipNames).put(layer.clone(), vec![front.clone(), back.clone()]);
        }
    }
    

    pub fn flipped(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.flipNames).containsKey(layer.clone()) && jcall!(jcall!(self.flipNames).get(layer.clone())[(1) as usize]).equals({ let java_argument = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result }; java_argument });
    }
    

    // throws Exception
    pub fn flip(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut back: bool) {
        if jcall!(self.flipNames).containsKey(layer.clone()) {
            let mut name: String = jcall!(self.flipNames).get(layer.clone())[((if back { 1 } else { 0 })) as usize].clone();
            if { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimation(name.clone()); java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                jcall!(layer).resetAnimation();
            }
        }
    }
    

    pub fn needsSpritePoints(&mut self) -> bool {
        return jcall!(self.spritePoints).isEmpty();
    }
    

    pub fn registerPoint(&mut self, mut name: String, mut animation: i32, mut point: String, mut x: i32, mut y: i32) {
        self.registerPoint7(name.clone(), animation.clone(), point.clone(), x.clone(), y.clone(), 0, 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn registerPoint7(&mut self, mut name: String, mut animation: i32, mut point: String, mut x: i32, mut y: i32, mut originX: i32, mut originY: i32) {
        jcall!(self.spritePoints).put(crate::java_into_object(format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", name, String::from("/")), animation), String::from("/")), point)), crate::java_into_object(vec![x.clone(), y.clone(), originX.clone(), originY.clone()]));
    }
    

    pub fn hasOffsetOrigin(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut point: String) -> bool {
        let mut xy: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.spritePoints).get(crate::java_into_object(format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", ({ let java_field = jcall!(anyType).as_GDObject_mut().name.clone(); java_field }), String::from("/")), ({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })), String::from("/")), point))));
        return !xy.is_empty() && (xy[(2) as usize] != 0 || xy[(3) as usize] != 0);
    }
    

    pub fn spriteWorldPoint(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut point: String, mut horizontal: bool) -> i32 {
        let mut xy: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.spritePoints).get(crate::java_into_object(format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", ({ let java_field = jcall!(anyType).as_GDObject_mut().name.clone(); java_field }), String::from("/")), ({ let java_field = jcall!(anyType).as_GDObject_mut().animation.clone(); java_field })), String::from("/")), point))));
        let mut base: i32 = (if horizontal { jcall!(anyType).X() } else { jcall!(anyType).Y() });
        if xy.is_empty() {
            return base.clone();
        }
        let mut x: f64 = (((((xy[(0) as usize] - xy[(2) as usize])) as f32) * ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field })) as f64);
        let mut y: f64 = (((((xy[(1) as usize] - xy[(3) as usize])) as f32) * ({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field })) as f64);
        let mut angle: f64 = ((jcall!(anyType).Angle()) as f64).to_radians();
        let mut offset: f64 = (if horizontal { ({ let java_value = x * ((angle.clone()) as f64).cos(); java_value }) - y * ((angle.clone()) as f64).sin() } else { ({ let java_value = x * ((angle.clone()) as f64).sin(); java_value }) + y * ((angle.clone()) as f64).cos() });
        return base + ((((offset.clone()) as f64).round() as i64) as i32);
    }
    

    pub fn pointOffset(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut point: String, mut axis: i32, mut fallback: i32) -> i32 {
        if jcall!(self.spritePoints).isEmpty() {
            return fallback.clone();
        }
        let mut key: String = format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }), String::from("/")), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field })), String::from("/")), point);
        return (if jcall!(self.spritePoints).containsKey(crate::java_into_object(key.clone())) { crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.spritePoints).get(crate::java_into_object(key.clone())))[(axis) as usize].clone() } else { fallback.clone() });
    }
    

    pub fn pointerDown1(&mut self, mut name: String) -> bool {
        let mut code: i32 = (if String::from("Right").eq_ignore_ascii_case(&name.clone()) { 3 } else { (if String::from("Middle").eq_ignore_ascii_case(&name.clone()) { 2 } else { 1 }) });
        return self.pointerDown() && self.pressedButton == code;
    }
    

    pub fn pressNumber(&mut self) -> i64 {
        return self.pressNumber.clone();
    }
    

    pub fn touchBeganOnSide(&mut self, mut left: bool, mut width: i32) -> bool {
        {
            let java_list = (self.touchStarts).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if jcall!(self.pressedPoints).containsKey(crate::java_into_object((id.clone()).expect("NullPointerException"))) && (jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException"))))).getX() < width / 2) == left {
                return true;
            }
            }
        }
        return false;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn pointerDown(&mut self) -> bool {
        return !jcall!(self.pressedPoints).isEmpty();
    }
    

    pub fn randomIndex(&mut self) -> i32 {
        return self.randomIndex.clone();
    }
    

    // throws Exception
    pub fn chooseRandom(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut visibility: i32) -> bool {
        let mut count: i32 = 0;
        self.randomIndex = 0;
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) || (visibility != 0 && (visibility > 0) != { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }) {
                continue;
            }
            count += 1;
            if crate::java::lang::Number::java_random() * ((count) as f64) < 1.0 {
                self.randomIndex = index.clone();
            }
        }
        return count > 0;
    }
    

    pub fn pressedCenter(&mut self, mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut horizontal: bool, mut fallback: i32) -> i32 {
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(objects)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(objects), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if self.pressing(layer.clone()) {
                return (if horizontal { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX() } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() });
            }
        }
        return fallback.clone();
    }
    

    pub fn startingSelectors(&mut self) -> bool {
        return self.selectorStart >= 0_i64 && self.selectorStart == self.frameIndex;
    }
    

    pub fn updateSelector(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if self.selectorStart < 0_i64 {
            self.selectorStart = self.frameIndex.clone();
        }
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field })).chosen = 0;
        for index in (0..{ let java_bound = jcall!(self.clickEnds).size(); java_bound }) {
            let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickEnds).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickStarts).get(index.clone())),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && self.inside(layer.clone(), point.clone()) {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().selector.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ({ let java_value = jcall!(point).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, ({ let java_value = jcall!(point).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) },); jcall!(java_receiver).click(java_arguments.0, java_arguments.1); };
            }
        }
    }
    

    pub fn pressingAny(&mut self, mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) -> bool {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(objects)) }; java_bound }) {
            if { let java_arguments = ({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(objects), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) },); self.pressing(java_arguments.0) } {
                return true;
            }
        }
        return false;
    }
    

    pub fn hasPointerInput(&mut self) -> bool {
        return ({ let java_value = !jcall!(self.pressedPoints).isEmpty(); java_value }) || !jcall!(self.clickEnds).isEmpty();
    }
    

    // throws Exception
    pub fn updateSwitch(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initial: bool) {
        let mut value: bool = jcall!(self.switches).getOrDefault(layer.clone(), initial.clone());
        jcall!(self.previousSwitches).put(layer.clone(), value.clone());
        if !jcall!(self.switches).containsKey(layer.clone()) {
            self.setSwitch(layer.clone(), value.clone());
        }
        if self.clicked(layer.clone()) {
            self.setSwitch(layer.clone(), !value);
        }
    }
    

    // throws Exception
    pub fn setSwitch(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut checked: bool) {
        jcall!(self.switches).put(layer.clone(), checked.clone());
        if { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimationFromIndex((if checked { 1 } else { 0 })); java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
            jcall!(layer).resetAnimation();
        }
    }
    

    pub fn checked(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.switches).getOrDefault(layer.clone(), false);
    }
    

    pub fn justSwitched(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: bool) -> bool {
        return ({ let java_value = self.checked(layer.clone()) == value; java_value }) && jcall!(self.previousSwitches).getOrDefault(layer.clone(), false) != value;
    }
    

    pub fn registerTouchStick(&mut self, mut player: i32, mut identifier: String, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        jcall!(self.touchSticks).put(crate::java_into_object(format!("{}{}", format!("{}{}", player, String::from(":")), identifier)), crate::java::lang::JavaSelf::java_box_reference(layers.clone()));
    }
    

    pub fn touchStick(&mut self, mut player: i32, mut identifier: String, mut angle: bool) -> f64 {
        let mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = { let java_object = (jcall!(self.touchSticks).get(crate::java_into_object(format!("{}{}", format!("{}{}", player, String::from(":")), identifier)))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(layers)) || ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }) == 0 {
            return 0.0;
        }
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if !match (&self.stickPosition(layer.clone()), &self.idlePoint) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return self.joystick(layer.clone(), angle.clone());
            }
        }
        return (if angle { { let java_arguments = ({ let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }, true,); self.joystick(java_arguments.0, java_arguments.1) } } else { ((0) as f64) });
    }
    

    pub fn stickPosition(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> {
        {
            let java_iterable = (jcall!(self.pressedPoints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && ({ let java_value = jcall!(self.touchPoints).containsKey(crate::java_into_object((id.clone()).expect("NullPointerException"))); java_value }) {
                return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException"))));
            }
            }
        }
        return self.idlePoint.clone();
    }
    

    pub fn joystick(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angle: bool) -> f64 {
        let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = self.stickPosition(layer.clone());
        if match (&point, &self.idlePoint) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return (if angle { jcall!(self.stickAngles).getOrDefault(layer.clone(), 0.0) } else { 0 });
        }
        let mut x: f64 = ((({ let java_value = jcall!(point).getX(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64);
        let mut y: f64 = ((({ let java_value = jcall!(point).getY(); java_value }) - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64);
        let mut radius: f64 = ((1) as f64).max((((((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as i32).min((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })) as i32)) as f64) * 0.5) as f64);
        if x != 0.0 || y != 0.0 {
            { let java_receiver = self.stickAngles.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layer.clone()), crate::java_into_object(((((y) as f64).atan2((x) as f64)) as f64).to_degrees()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        return (if angle { jcall!(self.stickAngles).getOrDefault(layer.clone(), 0.0) } else { ((1) as f64).min((((x) as f64).hypot((y) as f64) / radius) as f64) });
    }
    

    // throws Exception
    pub fn activateJoystick(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut pad: Option<Rc<RefCell<GDExtensionObjectList>>>) {
        if !jcall!(self.joystickPads).containsKey(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
            { let java_receiver = self.joystickPads.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layer.clone()), crate::java::lang::JavaSelf::java_box_reference({ let java_receiver = pad.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstructionState::GDInstructionState>(crate::java::lang::JavaSelf::java_self_address(&*self)), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result }),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        let mut handle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.joystickPads).get(crate::java::lang::JavaSelf::java_box_reference(layer.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
        let mut radians: f64 = ((self.joystick(layer.clone(), true)) as f64).to_radians();
        let mut distance: f64 = ({ let java_value = self.joystick(layer.clone(), false); java_value }) * ({ let java_value = ((((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field })) as i32).min((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })) as i32)) as f64); java_value }) * 0.5;
        let mut x: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX() - ({ let java_field = jcall!(({ let java_field = jcall!(handle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2; java_value }) + ((((distance * ((radians.clone()) as f64).cos()) as f64).round() as i64) as i32);
        let mut y: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() - ({ let java_field = jcall!(({ let java_field = jcall!(handle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2; java_value }) + ((((distance * ((radians.clone()) as f64).sin()) as f64).round() as i64) as i32);
        { let java_arguments = (x.clone(), y.clone(), ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }) + 1,); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(handle), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(handle).updateGDObject(0_i64.clone());
    }
    

    pub fn pressingX(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i32 {
        {
            let java_iterable = (jcall!(self.pressedPoints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && ({ let java_value = jcall!(self.touchPoints).containsKey(crate::java_into_object((id.clone()).expect("NullPointerException"))); java_value }) {
                let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.touchPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
                return { let java_receiver = layer.clone(); let java_arguments = ({ let java_argument = jcall!(point).getX(); java_argument }, { let java_argument = jcall!(point).getY(); java_argument }, true,); let java_result = jcall!(java_receiver).sliderCoordinate(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
            }
            }
        }
        return { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) };
    }
    

    pub fn pressedOutside(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        {
            let java_iterable = (jcall!(self.pressedPoints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && ({ let java_value = jcall!(self.touchPoints).containsKey(crate::java_into_object((id.clone()).expect("NullPointerException"))); java_value }); java_value }) && !{ let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) } {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn pressing(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        {
            let java_iterable = (jcall!(self.pressedPoints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))),); self.inside(java_arguments.0, java_arguments.1) } {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn overPointer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        {
            let java_list = (self.clickEnds).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if self.inside(layer.clone(), point.clone()) {
                return true;
            }
            }
        }
        if !jcall!(self.clickEnds).isEmpty() {
            return false;
        }
        return self.hovered(layer.clone(), x.clone(), y.clone());
    }
    

    pub fn hovered(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        if !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) } {
            return false;
        }
        {
            let java_iterable = (jcall!(self.touchPoints).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if self.inside(layer.clone(), point.clone()) {
                return true;
            }
            }
        }
        if jcall!(layer).hasPathOrigin() {
            return jcall!(layer).pathContains(x.clone(), y.clone());
        }
        return jcall!(RectangleCollisionUtil::getInstance()).isInside({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = jcall!(layer).hitTop(); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }; java_argument }, jcall!(layer).hitBottom(), x.clone(), y.clone());
    }
    

    // throws Exception
    pub fn clickedIndex(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) -> i32 {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) && self.clicked(layer.clone()) {
                return i.clone();
            }
        }
        return -1;
    }
    

    pub fn updateInputFocus(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !jcall!(self.clickEnds).isEmpty() {
            let mut last: i32 = jcall!(self.clickEnds).size() - 1;
            let mut focused: bool = ({ let java_value = ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }) && ({ let java_field = jcall!(layer).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }); java_value }) && { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickStarts).get(last.clone())),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickEnds).get(last.clone())),); self.inside(java_arguments.0, java_arguments.1) };
            jcall!({ let receiver = jcall!({ let receiver = jcall!(layer).getDimensionalBehavior(); receiver }).getAnimationBehavior(); receiver }).setFocus(focused.clone());
        }
    }
    

    pub fn insideChoice(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut bounds: Vec<i32>, mut start: i32) -> bool {
        let mut x: i32 = (({ let java_value = jcall!(point).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) * bounds[(0) as usize];
        let mut y: i32 = (({ let java_value = jcall!(point).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) * bounds[(1) as usize];
        let mut width: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone();
        let mut height: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone();
        return x >= bounds[(start) as usize] * width && x < (bounds[(start) as usize] + bounds[(start + 2) as usize]) * width && y >= bounds[(start + 1) as usize] * height && y < (bounds[(start + 1) as usize] + bounds[(start + 3) as usize]) * height;
    }
    

    pub fn dialogCoordinate(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool) -> i32 {
        if jcall!(self.clickEnds).isEmpty() {
            return -1;
        }
        let mut index: i32 = jcall!(self.clickEnds).size() - 1;
        let mut start: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickStarts).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
        if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = jcall!(start).getX(); java_value }) < { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_value }) || ({ let java_value = jcall!(start).getX(); java_value }) >= { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }; java_value }) || ({ let java_value = jcall!(start).getY(); java_value }) < { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_value }) || ({ let java_value = jcall!(start).getY(); java_value }) >= { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) } {
            return -1;
        }
        let mut end: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickEnds).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
        return (if horizontal { ({ let java_value = jcall!(end).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } } else { ({ let java_value = jcall!(end).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } });
    }
    

    pub fn titleHit(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut bounds: Vec<i32>) -> i32 {
        if !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) } {
            return -1;
        }
        for i in (0..{ let java_bound = jcall!(self.clickEnds).size(); java_bound }) {
            {
                let mut start: i32 = 2;
                while start + 3 < (bounds.len() as i32) {
                if ({ let java_value = GDInstructionState::insideChoice(layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickStarts).get(i.clone())), bounds.clone(), start.clone()); java_value }) && GDInstructionState::insideChoice(layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickEnds).get(i.clone())), bounds.clone(), start.clone()) {
                    return (start - 2) / 4;
                }
                start += 4;
                }
            }
        }
        return -1;
    }
    

    pub fn choiceClicked(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut bounds: Vec<i32>) -> bool {
        if !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) } {
            return false;
        }
        for i in (0..{ let java_bound = jcall!(self.clickEnds).size(); java_bound }) {
            {
                let mut start: i32 = 2;
                while start + 3 < (bounds.len() as i32) {
                if ({ let java_value = GDInstructionState::insideChoice(layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickStarts).get(i.clone())), bounds.clone(), start.clone()); java_value }) && GDInstructionState::insideChoice(layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickEnds).get(i.clone())), bounds.clone(), start.clone()) {
                    return true;
                }
                start += 4;
                }
            }
        }
        return false;
    }
    

    pub fn hasDialogueClick(&mut self) -> bool {
        return !jcall!(self.clickEnds).isEmpty();
    }
    

    pub fn clicked(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        for i in (0..{ let java_bound = jcall!(self.clickEnds).size(); java_bound }) {
            if ({ let java_value = { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickStarts).get(i.clone())),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) && { let java_arguments = (layer.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickEnds).get(i.clone())),); self.inside(java_arguments.0, java_arguments.1) } {
                self.clickedObject = { let java_value = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field })).clone(); java_value }.clone();
                return true;
            }
        }
        return false;
    }
    

    pub fn groupCoordinate(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut pixel: i32, mut horizontal: bool) -> i32 {
        let mut name: String = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
        if !self.groupCamera || !jcall!(self.followedViews).containsKey(crate::java_into_object(name.clone())) {
            return pixel.clone();
        }
        let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
        let mut center: i32 = ((if horizontal { jcall!(util).SceneWindowWidth() } else { jcall!(util).SceneWindowHeight() })) / 2;
        return ({ let java_value = self.projectedOrigin(name.clone(), horizontal.clone()) + center; java_value }) + (((((((pixel - center)) as f64) / self.cameraZoom(name.clone())) as f64).round() as i64) as i32);
    }
    

    // throws Exception
    pub fn overNamedObjects(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut name: String, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> bool {
        let mut members: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), name.clone(), members.clone());
        if jcall!(members).isEmpty() {
            jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(game.clone()), name.clone(), members.clone());
        }
        {
            let java_list = (members).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(item)) }; java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(item)) }; java_value }) || !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) } {
                continue;
            }
            let mut x: i32 = { let java_arguments = (item.clone(), { let java_argument = jcall!(point).getX(); java_argument }, true,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) };
            let mut y: i32 = { let java_arguments = (item.clone(), { let java_argument = jcall!(point).getY(); java_argument }, false,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) };
            if !match (&({ let java_field = jcall!(item).as_GDGameLayer_mut().viewControl.clone(); java_field }), &crate::org::allbinary::game::layer::GDViewControl::GDViewControl_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                if { let java_receiver = ({ let java_field = jcall!(item).as_GDGameLayer_mut().viewControl.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = x - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(item)) }; java_argument }, y - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(item)) },); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1); java_result } {
                    return true;
                }
            } else if ({ let java_value = ({ let java_value = ({ let java_value = x >= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(item)) }; java_value }) && x < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(item)) }; java_value }) && y >= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(item)) }; java_value }) && y < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(item)) } {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn usesGroupCamera(&mut self, mut layer: String) -> bool {
        return self.groupCamera && jcall!(self.followedViews).containsKey(crate::java_into_object(layer.clone()));
    }
    

    pub fn dragCancelled(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.cancelledDrags).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
    }
    

    // throws Exception
    pub fn cancelDrag(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut duration: i64, mut easing: String) {
        let mut origin: Option<Rc<RefCell<DragOrigin>>> = jcall!(self.dragOrigins).get(layer.clone());
        if ({ let java_value = ({ let java_value = crate::java::lang::JavaSelf::java_is_null(&(origin)) || !match (&({ let java_field = jcall!(origin).anyType.clone(); java_field }), &({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) || { let java_arguments = (layer.clone(), ({ let java_field = jcall!(origin).behavior.clone(); java_field }).clone(),); self.dragging(java_arguments.0, java_arguments.1) }; java_value }) || ({ let java_value = jcall!(self.dragReturns).containsKey(crate::java::lang::JavaSelf::java_box_reference(layer.clone())); java_value }) {
            return;
        }
        { let java_receiver = self.tweens.clone(); let java_arguments = (layer.clone(), GDInstructionState_RETURN_TWEEN.with(Clone::clone).clone(), ((({ let java_field = jcall!(origin).x.clone(); java_field })) as f64).clone(), ((({ let java_field = jcall!(origin).y.clone(); java_field })) as f64).clone(), easing.clone(), { let java_argument = self.sceneTime(); java_argument }, { let java_argument = ((0) as i64).max((duration) as i64); java_argument }, false,); jcall!(java_receiver).startPosition(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
        { let java_arguments = (layer.clone(), ({ let java_field = jcall!(origin).behavior.clone(); java_field }).clone(), false,); self.enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(self.dragReturns).put(crate::java::lang::JavaSelf::java_box_reference(layer.clone()), crate::java::lang::JavaSelf::java_box_reference(origin.clone()));
        jcall!(self.dragOrigins).remove(layer.clone());
    }
    

    // throws Exception
    pub fn finishDragReturns(&mut self) {
        if jcall!(self.dragReturns).isEmpty() {
            return;
        }
        let mut layers: Option<Rc<RefCell<dyn crate::java::util::Iterator::Iterator>>> = jcall!(jcall!(self.dragReturns).keySet()).iterator();
        while jcall!(layers).hasNext() {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(layers).next()).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            let mut origin: Option<Rc<RefCell<DragOrigin>>> = { let java_object = (jcall!(self.dragReturns).get(crate::java::lang::JavaSelf::java_box_reference(layer.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<DragOrigin>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }) || !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }), &({ let java_field = jcall!(origin).anyType.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(layers).remove();
            } else if jcall!(self.tweens).finished(layer.clone(), GDInstructionState_RETURN_TWEEN.with(Clone::clone).clone()) {
                { let java_arguments = (layer.clone(), ({ let java_field = jcall!(origin).behavior.clone(); java_field }).clone(), true,); self.enableBehavior(java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(self.cancelledDrags).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
                jcall!(layers).remove();
            }
        }
    }
    

    pub fn dragging(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> bool {
        {
            let java_iterable = (jcall!(self.drags).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut drag: Option<Rc<RefCell<Drag>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if match (&({ let java_field = jcall!(drag).layer.clone(); java_field }), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (behavior == ({ let java_field = jcall!(drag).behavior.clone(); java_field }).clone()) {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn dropped(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.dropped).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
    }
    

    // throws Exception
    pub fn beginDrag(&mut self, mut id: i32, mut candidates: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behavior: String, mut originX: f64, mut originY: f64) {
        if !jcall!(self.pressedPoints).containsKey(crate::java_into_object(id.clone())) {
            return;
        }
        let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.pressedPoints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
        let mut selected: i32 = { let java_arguments = (candidates.clone(), { let java_argument = ({ let java_value = jcall!(point).getX(); java_value }) + ((((originX.clone()) as f64).round() as i64) as i32); java_argument }, ({ let java_value = jcall!(point).getY(); java_value }) + ((((originY.clone()) as f64).round() as i64) as i32),); self.pickAt(java_arguments.0, java_arguments.1, java_arguments.2) };
        if selected < 0 {
            return;
        }
        let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (selected.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(candidates), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        if ({ let java_value = !self.enabled(layer.clone(), behavior.clone()); java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        if jcall!(self.drags).containsKey(crate::java_into_object(id.clone())) && ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Drag>>>>(jcall!(self.drags).get(crate::java_into_object(id.clone())))).layer.clone(); java_field }))) }; java_value }) > { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) } {
            return;
        }
        {
            let java_iterable = (jcall!(self.drags).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut active: Option<Rc<RefCell<Drag>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if match (&({ let java_field = jcall!(active).layer.clone(); java_field }), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return;
            }
            }
        }
        jcall!(self.dragOrigins).put(layer.clone(), DragOrigin::new(layer.clone(), behavior.clone()));
        { let java_receiver = self.drags.clone(); let java_arguments = (crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(Drag::new(layer.clone(), behavior.clone(), { let java_argument = { let java_arguments = (layer.clone(), { let java_argument = jcall!(point).getX(); java_argument }, true,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) }; java_argument }, { let java_argument = { let java_arguments = (layer.clone(), { let java_argument = jcall!(point).getY(); java_argument }, false,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) }; java_argument })),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    // throws Exception
    pub fn startTouch(&mut self, mut id: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) {
        jcall!(self.relativePointer).pressed(id.clone(), point.clone());
        jcall!(self.drags).remove(crate::java_into_object(id.clone()));
        self.pressedButton = { let java_value = (jcall!(GDPointer::getInstance()).latestButton()).clone(); java_value };
        if self.pressedButton == 1 {
            self.controlInput(id.clone(), point.clone(), true, false);
        }
        self.pressNumber += 1;
        self.touchStarted = true;
        if self.pressedButton == 1 {
            jcall!(self.swipe).begin(id.clone(), point.clone(), self.sceneMillis.clone());
            jcall!(self.objectSwipe).begin(id.clone(), point.clone(), self.sceneMillis.clone());
        }
        jcall!(self.touchStarts).add(crate::java_into_object(id.clone()));
        jcall!(self.pressedPoints).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(point.clone()));
        jcall!(self.touchPoints).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(point.clone()));
    }
    

    // throws Exception
    pub fn moveTouch(&mut self, mut id: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut ended: bool) {
        self.controlInput(id.clone(), point.clone(), false, ended.clone());
        jcall!(self.swipe).r#move(id.clone(), point.clone(), ended.clone(), self.sceneMillis.clone(), self.frameIndex.clone());
        jcall!(self.objectSwipe).r#move(id.clone(), point.clone(), ended.clone(), self.sceneMillis.clone(), self.frameIndex.clone());
        if jcall!(self.drags).containsKey(crate::java_into_object(id.clone())) {
            let mut drag: Option<Rc<RefCell<Drag>>> = { let java_object = (jcall!(self.drags).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Drag>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(({ let java_field = jcall!(drag).layer.clone(); java_field }))) }; java_value }) && { let java_arguments = (({ let java_field = jcall!(drag).layer.clone(); java_field }).clone(), ({ let java_field = jcall!(drag).behavior.clone(); java_field }).clone(),); self.enabled(java_arguments.0, java_arguments.1) } {
                let mut previous: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(self.touchPoints).getOrDefault(id.clone(), point.clone());
                if ({ let java_value = !ended || ({ let java_value = jcall!(previous).getX(); java_value }) != jcall!(point).getX(); java_value }) || ({ let java_value = jcall!(previous).getY(); java_value }) != jcall!(point).getY() {
                    { let java_arguments = ({ let java_argument = ({ let java_arguments = (({ let java_field = jcall!(drag).layer.clone(); java_field }).clone(), { let java_argument = jcall!(point).getX(); java_argument }, true,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) }) - ({ let java_field = jcall!(drag).offsetX.clone(); java_field }); java_argument }, { let java_argument = ({ let java_arguments = (({ let java_field = jcall!(drag).layer.clone(); java_field }).clone(), { let java_argument = jcall!(point).getY(); java_argument }, false,); self.groupCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) }) - ({ let java_field = jcall!(drag).offsetY.clone(); java_field }); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(({ let java_field = jcall!(drag).layer.clone(); java_field }))) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(({ let java_field = jcall!(drag).layer.clone(); java_field })), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(({ let java_field = jcall!(drag).layer.clone(); java_field })).updateGDObject(0_i64.clone());
                }
                if ended {
                    jcall!(self.dropped).add(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(drag).layer.clone(); java_field }).clone()));
                }
            } else {
                jcall!(self.drags).remove(crate::java_into_object(id.clone()));
            }
            if ended {
                jcall!(self.drags).remove(crate::java_into_object(id.clone()));
            }
        }
        jcall!(self.relativePointer).moved(id.clone(), point.clone(), ended.clone());
        if ended {
            jcall!(self.touchEnds).add(crate::java_into_object(id.clone()));
            if jcall!(self.pressedPoints).containsKey(crate::java_into_object(id.clone())) {
                { let java_receiver = self.clickStarts.clone(); let java_arguments = (jcall!(self.pressedPoints).remove(crate::java_into_object(id.clone())),); jcall!(java_receiver).add(java_arguments.0); };
                jcall!(self.clickEnds).add(crate::java::lang::JavaSelf::java_box_reference(point.clone()));
            }
            jcall!(self.touchPoints).remove(crate::java_into_object(id.clone()));
        } else if jcall!(self.touchPoints).containsKey(crate::java_into_object(id.clone())) {
            jcall!(self.touchPoints).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(point.clone()));
        }
    }
    

    // throws Exception
    pub fn updateButton(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut r#type: String, mut asset: String, mut idle: String, mut focused: String, mut pressed: String, mut easeIn: String, mut easeOut: String, mut fadeIn: i64, mut fadeOut: i64, mut thickness: i32, mut outline: String, mut x: i32, mut y: i32) {
        if !({ let java_field = jcall!(layer).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
            return;
        }
        if ({ let java_value = ({ let java_value = !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }), &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).width() > 0; java_value }) && jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).height() > 0; java_value }) && (({ let java_value = ({ let java_value = ({ let java_value = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).width(); java_value }) || ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).height(); java_value }) || ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getWidth(jcall!(layer)) }; java_value }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).width(); java_value }) || ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getHeight(jcall!(layer)) }; java_value }) != jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).height()) {
            { let java_receiver = layer.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).width(); java_argument }, jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field })).height(),); jcall!(java_receiver).setTextGeometry(java_arguments.0, java_arguments.1); };
        }
        let mut down: bool = self.pressing(layer.clone());
        let mut over: bool = ({ let java_value = !self.pressedOutside(layer.clone()); java_value }) && self.hovered(layer.clone(), x.clone(), y.clone());
        let mut active: bool = down || over;
        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }), &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut effect: String = (if down { pressed.clone() } else { (if over { focused.clone() } else { idle.clone() }) });
            if r#type.ends_with(&String::from("ButtonObjectEffects")) {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }).clone(); let java_arguments = ((if effect.is_empty() { 0 } else { thickness.clone() }), outline.clone(),); jcall!(java_receiver).buttonOutline(java_arguments.0, java_arguments.1); };
            } else if r#type.ends_with(&String::from("ButtonColorTintTween")) && !effect.is_empty() {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().bitmapText.clone(); java_field }).clone(); let java_arguments = (GDRichText::rgb(effect.clone()),); jcall!(java_receiver).setTint(java_arguments.0); };
            }
            return;
        }
        if match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().buttonEffect.clone(); java_field }), &crate::org::allbinary::game::layer::GDButtonEffect::GDButtonEffect_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(layer).as_GDGameLayer_mut().buttonEffect = GDButtonEffect::new4(r#type.clone(), asset.clone(), thickness.clone(), outline.clone());
        }
        { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().buttonEffect.clone(); java_field }).clone(); let java_arguments = (layer.clone(), (if down { String::from("Pressed") } else { (if over { String::from("Focused") } else { String::from("Idle") }) }), (if down { pressed.clone() } else { (if over { focused.clone() } else { idle.clone() }) }), self.sceneTime(), (if active { easeIn.clone() } else { easeOut.clone() }), (if active { fadeIn.clone() } else { fadeOut.clone() }),); jcall!(java_receiver).update(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
    }
    

    pub fn spawner(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<GDObjectSpawner>>> {
        if !jcall!(self.spawners).containsKey(layer.clone()) {
            jcall!(self.spawners).put(layer.clone(), GDObjectSpawner::new());
        }
        return jcall!(self.spawners).get(layer.clone());
    }
    

    // throws Exception
    pub fn stepLinkedPaths(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behavior: String, mut elapsed: i64, mut acceleration: f64, mut maximum: f64, mut rotate: bool, mut rotationSpeed: f64, mut offset: f64) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut actor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(actor)) } {
                jcall!(self.linkMotion).remove(actor.clone());
            } else if ({ let java_value = jcall!(self.linkMotion).containsKey(actor.clone()); java_value }) && self.enabled(actor.clone(), behavior.clone()) {
                jcall!({ let receiver = jcall!(self.linkMotion).get(actor.clone()); receiver }).step(actor.clone(), { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(actor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(), elapsed.clone(),); self.layerDelta(java_arguments.0, java_arguments.1) }, acceleration.clone(), maximum.clone(), rotate.clone(), rotationSpeed.clone(), offset.clone());
            }
        }
    }
    

    // throws Exception
    pub fn stepTurrets(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut name: String, mut elapsed: i64) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) && self.enabled(layer.clone(), name.clone()) {
                jcall!(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).turret(name.clone())).step(layer.clone(), { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(), elapsed.clone(),); self.layerDelta(java_arguments.0, java_arguments.1) });
            }
        }
    }
    

    // throws Exception
    pub fn updateAbilities(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = (self.sceneTime(),); jcall!(java_receiver).begin(java_arguments.0); };
        if ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }) || !({ let java_field = jcall!(layer).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }); java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        if jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field })).keys() {
            for index in (0..{ let java_bound = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field })).count(); java_bound }) {
                let mut key: String = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field })).key(index.clone());
                if !key.is_empty() {
                    { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = (index.clone(), { let java_argument = self.held(key.clone()); java_argument }, self.justPressed(key.clone()),); jcall!(java_receiver).input(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            }
        }
        for index in (0..{ let java_bound = jcall!(self.clickStarts).size(); java_bound }) {
            let mut down: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickStarts).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            let mut up: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickEnds).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().abilities.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ({ let java_value = jcall!(down).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = ({ let java_value = jcall!(down).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, { let java_argument = ({ let java_value = jcall!(up).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, ({ let java_value = jcall!(up).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) },); jcall!(java_receiver).click(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        }
    }
    

    // throws Exception
    pub fn updateScroll(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !({ let java_field = jcall!(layer).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().scrollView.clone(); java_field })).end();
            return;
        }
        let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) };
        let mut y: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
        {
            let java_iterable = (jcall!(self.pressedPoints).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut id: i32 = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            let mut start: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.pressedPoints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            if jcall!(self.touchPoints).containsKey(crate::java_into_object(id.clone())) {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().scrollView.clone(); java_field }).clone(); let java_arguments = (id.clone(), { let java_argument = jcall!(start).getX() - x; java_argument }, { let java_argument = jcall!(start).getY() - y; java_argument }, jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object(id.clone())))).getY() - y, false,); jcall!(java_receiver).drag(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
            }
            }
        }
        for i in (0..{ let java_bound = jcall!(self.clickStarts).size(); java_bound }) {
            let mut start: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.clickStarts).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().scrollView.clone(); java_field }).clone(); let java_arguments = (0, { let java_argument = jcall!(start).getX() - x; java_argument }, { let java_argument = jcall!(start).getY() - y; java_argument }, jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.clickEnds).get(i.clone()))).getY() - y, true,); jcall!(java_receiver).drag(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
        }
        if jcall!(self.pressedPoints).isEmpty() {
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().scrollView.clone(); java_field })).end();
        }
    }
    

    pub fn pinching(&mut self) -> bool {
        return jcall!(self.touchPoints).size() == 2;
    }
    

    pub fn pinchCenter(&mut self, mut horizontal: bool, mut layer: String) -> f64 {
        if !self.pinching() {
            return 0.0;
        }
        let mut sum: f64 = 0.0;
        {
            let java_iterable = (jcall!(self.touchPoints).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            sum += (((if horizontal { jcall!(point).getX() } else { jcall!(point).getY() })) as f64);
            }
        }
        return sum / 2.0 + ((((if horizontal { self.cameraLeft(layer.clone()) } else { self.cameraTop(layer.clone()) }))) as f64);
    }
    

    pub fn startedTouches(&mut self) -> i32 {
        return jcall!(self.touchStarts).size();
    }
    

    pub fn hasPointer(&mut self, mut id: i32) -> bool {
        return jcall!(self.touchPoints).containsKey(crate::java_into_object(id.clone()));
    }
    

    pub fn startedId(&mut self, mut index: i32) -> i32 {
        if index < 0 || index >= jcall!(self.touchStarts).size() {
            return -1;
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.touchStarts).get(index.clone()));
    }
    

    pub fn hasTouchEnded(&mut self) -> bool {
        return !jcall!(self.touchEnds).isEmpty();
    }
    

    pub fn ended(&mut self, mut id: i32) -> bool {
        return jcall!(self.touchEnds).contains(crate::java_into_object(id.clone()));
    }
    

    pub fn touchCoordinate(&mut self, mut id: i32, mut horizontal: bool) -> i32 {
        if !jcall!(self.touchPoints).containsKey(crate::java_into_object(id.clone())) {
            return 0;
        }
        let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.touchPoints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
        return (if horizontal { jcall!(point).getX() } else { jcall!(point).getY() });
    }
    

    pub fn draggingControl(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.controlPointers).containsValue(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
    }
    

    pub fn hasViewControl(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.viewControls).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
    }
    

    pub fn addViewControl(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !jcall!(self.viewControls).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
            jcall!(self.viewControls).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
        }
    }
    

    // throws Exception
    pub fn controlInput(&mut self, mut id: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut press: bool, mut ended: bool) {
        if press {
            jcall!(self.controlPointers).remove(crate::java_into_object(id.clone()));
            {
                let java_list = (self.viewControls).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if ({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(control)) }; java_value }) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(control)) }; java_value }) && { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(control).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) }; java_value }) && ({ let java_value = { let java_receiver = ({ let java_field = jcall!(control).as_GDGameLayer_mut().viewControl.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ({ let java_value = jcall!(point).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(control)) }; java_argument }, ({ let java_value = jcall!(point).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(control)) },); let java_result = jcall!(java_receiver).contains(java_arguments.0, java_arguments.1); java_result }; java_value }) {
                    jcall!(self.controlPointers).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(control.clone()));
                    break;
                }
                }
            }
        }
        if jcall!(self.controlPointers).containsKey(crate::java_into_object(id.clone())) {
            let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.controlPointers).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            { let java_receiver = ({ let java_field = jcall!(control).as_GDGameLayer_mut().viewControl.clone(); java_field }).clone(); let java_arguments = (({ let java_value = jcall!(point).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(control)) }, press.clone(),); jcall!(java_receiver).input(java_arguments.0, java_arguments.1); };
            { let java_receiver = self.sliderValues.clone(); let java_arguments = (control.clone(), jcall!(({ let java_field = jcall!(control).as_GDGameLayer_mut().viewControl.clone(); java_field })).value(),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            if ended {
                jcall!(self.controlPointers).remove(crate::java_into_object(id.clone()));
            }
        }
    }
    

    pub fn addStrokeSurface(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: i32, mut height: i32, mut background: i32, mut color: i32) {
        if width <= 0 || height <= 0 {
            return;
        }
        jcall!(layer).as_GDGameLayer_mut().strokeSurface = GDStrokeSurface::new(width.clone(), height.clone());
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).setColor(color.clone());
        self.strokeBackground = 0xff000000_u32 as i32 | background;
        if !jcall!(self.strokeLayers).contains(crate::java::lang::JavaSelf::java_box_reference(layer.clone())) {
            jcall!(self.strokeLayers).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
        }
    }
    

    // throws Exception
    pub fn renderStroke(&mut self, mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        if jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).width() == 0 || match (&source, &target) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return false;
        }
        let mut copy: Option<Rc<RefCell<GDStrokeSurface>>> = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).snapshot();
        jcall!(target).as_GDGameLayer_mut().strokeSurface = copy.clone();
        { let java_receiver = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(source)) }; java_value }) + jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).left(),); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
        { let java_receiver = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(source)) }; java_value }) + jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().strokeSurface.clone(); java_field })).top(),); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
        { let java_receiver = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(copy).width(); java_argument }, jcall!(copy).height(),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
        jcall!(target).updateSize();
        jcall!(target).updatePosition();
        jcall!(self.strokeLayers).remove(crate::java_into_object(crate::java::lang::JavaSelf::java_box_reference(target.clone())));
        jcall!(self.strokeLayers).add(crate::java::lang::JavaSelf::java_box_reference(target.clone()));
        return true;
    }
    

    pub fn forgetStroke(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }), &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.strokeLayers).remove(crate::java_into_object(crate::java::lang::JavaSelf::java_box_reference(layer.clone())));
        }
    }
    

    // throws Exception
    pub fn strokePixel(&mut self, mut x: i32, mut y: i32) -> i32 {
        let mut color: i32 = self.strokeBackground.clone();
        let mut depth: i32 = i32::MIN.clone();
        for i in (0..={ let java_bound = jcall!(self.strokeLayers).size() - 1; java_bound }).rev() {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.strokeLayers).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }) || match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }), &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.strokeLayers).removeIndex(i);
                continue;
            }
            if ({ let java_value = ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) }; java_value }) || !{ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) }; java_value }) || ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }) <= depth {
                continue;
            }
            let mut sample: i32 = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().strokeSurface.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = x - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, y - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) },); let java_result = jcall!(java_receiver).pixel(java_arguments.0, java_arguments.1); java_result };
            if (((((sample) as u32) >> (24)) as i32)) != 0 {
                color = sample.clone();
                depth = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }).clone(); java_value };
            }
        }
        return color.clone();
    }
    

    // throws Exception
    pub fn channel(&mut self, mut function: String, mut x: i32, mut y: i32) -> i32 {
        if !jcall!(self.strokeLayers).isEmpty() {
            let mut component: i32 = (if function.ends_with(&String::from("Alpha")) { 24 } else { (if function.ends_with(&String::from("Red")) { 16 } else { (if function.ends_with(&String::from("Green")) { 8 } else { 0 }) }) });
            return (((((self.strokePixel(x.clone(), y.clone())) as u32) >> (component)) as i32)) & 255;
        }
        if self.displayImageUnavailable {
            return 0;
        }
        if !self.sampled || self.sampledX != x || self.sampledY != y {
            let mut frame: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = None;
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut device: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(jcall!({ let receiver = jcall!(&*Box::leak((String::from("org.microemu.device.DeviceFactory")).clone().into_boxed_str())).getMethod(String::from("getDevice")); receiver }).invoke(None));
                let mut display: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(jcall!({ let receiver = jcall!(std::any::type_name_of_val(&device)).getMethod(String::from("getDeviceDisplay")); receiver }).invoke(device.clone()));
                frame = crate::java_into_object({ let java_value = (jcall!({ let receiver = jcall!(std::any::type_name_of_val(&display)).getMethod(String::from("getDisplayImage")); receiver }).invoke(display.clone())).clone(); java_value });
            })) {
                Ok(_) => {}
                Err(unavailable) => {
            let unavailable: String = crate::java::lang::Exception::java_panic_message(&unavailable);

                self.displayImageUnavailable = true;
                return 0;
                }
            }
            let mut image: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object({ let java_field: crate::JavaObject = panic!("{:?}", String::from("NoSuchFieldException: Java reflection (Class.getField) is not available in the Rust conversion")); java_field });
            let mut data: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(jcall!({ let receiver = jcall!(std::any::type_name_of_val(&image)).getMethod(String::from("getImageData")); receiver }).invoke(image.clone()));
            let mut r#type: &'static str = std::any::type_name_of_val(&data);
            if ({ let java_value = x < 0 || y < 0 || x >= jcall!(crate::java::lang::reflect::Field::java_class_get_field(r#type, String::from("width"))).getInt(data.clone()); java_value }) || y >= jcall!(crate::java::lang::reflect::Field::java_class_get_field(r#type, String::from("height"))).getInt(data.clone()) {
                return 0;
            }
            let mut pixel: i32 = (jcall!({ let receiver = jcall!(r#type).getMethod(String::from("getPixel"), "int", "int"); receiver }).invoke(data.clone(), x.clone(), y.clone())).clone() /* as Integer */;
            let mut palette: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object({ let java_field: crate::JavaObject = panic!("{:?}", String::from("NoSuchFieldException: Java reflection (Class.getField) is not available in the Rust conversion")); java_field });
            let mut rgb: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java_into_object(jcall!({ let receiver = jcall!(std::any::type_name_of_val(&palette)).getMethod(String::from("getRGB"), "int"); receiver }).invoke(palette.clone(), pixel.clone()));
            let mut alpha: i32 = (jcall!({ let receiver = jcall!(r#type).getMethod(String::from("getAlpha"), "int", "int"); receiver }).invoke(data.clone(), x.clone(), y.clone())).clone() /* as Integer */;
            self.sampledColor = { let java_value = ((alpha << 24) | (jcall!({ let receiver = jcall!(std::any::type_name_of_val(&rgb)).getField(String::from("red")); receiver }).getInt(rgb.clone()) << 16) | (jcall!({ let receiver = jcall!(std::any::type_name_of_val(&rgb)).getField(String::from("green")); receiver }).getInt(rgb.clone()) << 8) | jcall!({ let receiver = jcall!(std::any::type_name_of_val(&rgb)).getField(String::from("blue")); receiver }).getInt(rgb.clone())).clone(); java_value };
            self.sampledX = x.clone();
            self.sampledY = y.clone();
            self.sampled = true;
        }
        let mut shift: i32 = (if function.ends_with(&String::from("Alpha")) { 24 } else { (if function.ends_with(&String::from("Red")) { 16 } else { (if function.ends_with(&String::from("Green")) { 8 } else { 0 }) }) });
        return (((((self.sampledColor) as u32) >> (shift)) as i32)) & 255;
    }
    

    pub fn addFieldPath(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut minimumLength: f64) {
        jcall!(self.fieldPaths).put(layer.clone(), GDFieldPath::new(width.clone(), height.clone(), minimumLength.clone()));
    }
    

    pub fn noise2d(&mut self, mut generator: String, mut x: f64, mut y: f64) -> f64 {
        let mut frequency: f64 = jcall!(self.noiseFrequencies).getOrDefault(generator.clone(), 1.0);
        let mut persistence: f64 = jcall!(self.noisePersistence).getOrDefault(generator.clone(), 0.5);
        let mut lacunarity: f64 = jcall!(self.noiseLacunarity).getOrDefault(generator.clone(), 2.0);
        let mut octaves: i32 = jcall!(self.noiseOctaves).getOrDefault(generator.clone(), 1);
        let mut amplitude: f64 = 1.0;
        let mut weights: f64 = 0.0;
        let mut total: f64 = 0.0;
        for i in (0..octaves) {
            total += amplitude * jcall!(self.noise).value(x * frequency, y * frequency);
            weights += (amplitude.clone()).abs();
            amplitude *= persistence.clone();
            frequency *= lacunarity.clone();
        }
        return (if weights == 0.0 { ((0) as f64) } else { total / weights });
    }
    

    pub fn setViewRay(&mut self, mut x: f64, mut y: f64, mut z: f64, mut dx: f64, mut dy: f64, mut dz: f64) {
        let mut length: f64 = ((dx * dx + dy * dy + dz * dz) as f64).sqrt();
        if !(length > 0.0) || !(length.clone()).is_finite() {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid view direction"))));
        }
        self.rayX = x.clone();
        self.rayY = y.clone();
        self.rayZ = z.clone();
        self.rayDX = dx / length;
        self.rayDY = dy / length;
        self.rayDZ = dz / length;
        self.hasViewRay = true;
    }
    

    pub fn listenForOrientation(&mut self, mut enabled: bool) {
        self.orientationListening = enabled.clone();
        if !enabled {
            self.orientationAvailable = false;
            self.orientationFromDevice = false;
            self.alpha = 0.0;
            self.beta = 0.0;
            self.gamma = 0.0;
        }
    }
    

    pub fn orientationActive(&mut self) -> bool {
        return self.orientationListening && self.orientationAvailable;
    }
    

    pub fn orientationSample(&mut self, mut heading: f64, mut pitch: f64, mut roll: f64) {
        if ({ let java_value = ({ let java_value = !self.orientationListening || !(heading.clone()).is_finite(); java_value }) || !(pitch.clone()).is_finite(); java_value }) || !(roll.clone()).is_finite() {
            return;
        }
        self.orientationFromDevice = true;
        self.alpha = ((heading % 360.0) + 360.0) % 360.0;
        self.beta = pitch.clone();
        self.gamma = roll.clone();
        self.orientationAvailable = true;
    }
    

    pub fn keyboardOrientation(&mut self, mut elapsed: i64) {
        if !self.orientationListening || self.orientationFromDevice {
            return;
        }
        let mut spin: i32 = ({ let java_value = ((if self.held(String::from("E")) { 1 } else { 0 })); java_value }) - ((if self.held(String::from("Q")) { 1 } else { 0 }));
        let mut roll: i32 = ({ let java_value = ((if self.held(String::from("Right")) { 1 } else { 0 })); java_value }) - ((if self.held(String::from("Left")) { 1 } else { 0 }));
        let mut pitch: i32 = ({ let java_value = ((if self.held(String::from("Down")) { 1 } else { 0 })); java_value }) - ((if self.held(String::from("Up")) { 1 } else { 0 }));
        if spin != 0 || roll != 0 || pitch != 0 {
            self.orientationAvailable = true;
        }
        self.alpha = { let java_value = ((self.alpha + 360.0 + ((((spin) as i64) * ((100_i64) as i64).min((elapsed) as i64)) as f64) * 0.12) % 360.0).clone(); java_value };
        self.beta = ((20 * pitch) as f64);
        self.gamma = ((20 * roll) as f64);
    }
    

    pub fn orientationAlpha(&mut self) -> f64 {
        return self.alpha.clone();
    }
    

    pub fn orientationBeta(&mut self) -> f64 {
        return self.beta.clone();
    }
    

    pub fn orientationGamma(&mut self) -> f64 {
        return self.gamma.clone();
    }
    

    pub fn objectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> Option<Rc<RefCell<ObjectTimer>>> {
        if !jcall!(self.objectTimers).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!(self.objectTimers).put(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), HashMap::new());
        }
        let mut clocks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = jcall!(self.objectTimers).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone());
        if !jcall!(clocks).containsKey(crate::java_into_object(name.clone())) {
            jcall!(clocks).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(ObjectTimer::new(self.sceneMillis.clone())));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<ObjectTimer>>>>(jcall!(clocks).get(crate::java_into_object(name.clone())));
    }
    

    pub fn resetObjectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) {
        let mut clock: Option<Rc<RefCell<ObjectTimer>>> = self.objectTimer(layer.clone(), name.clone());
        jcall!(clock).start = self.sceneMillis.clone();
        if ({ let java_field = jcall!(clock).pausedAt.clone(); java_field }) >= 0_i64 {
            jcall!(clock).pausedAt = { let assigned = ({ let java_field = jcall!(clock).start.clone(); java_field }).clone(); assigned };
        }
    }
    

    pub fn pauseObjectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut paused: bool) {
        let mut clock: Option<Rc<RefCell<ObjectTimer>>> = self.objectTimer(layer.clone(), name.clone());
        if paused && ({ let java_field = jcall!(clock).pausedAt.clone(); java_field }) < 0_i64 {
            jcall!(clock).pausedAt = self.sceneMillis.clone();
        } else if !paused && ({ let java_field = jcall!(clock).pausedAt.clone(); java_field }) >= 0_i64 {
            jcall!(clock).start += self.sceneMillis - ({ let java_field = jcall!(clock).pausedAt.clone(); java_field });
            jcall!(clock).pausedAt = ((-1) as i64);
        }
    }
    

    pub fn hasObjectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> bool {
        return jcall!(self.objectTimers).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) && jcall!({ let receiver = jcall!(self.objectTimers).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).containsKey(name.clone());
    }
    

    pub fn objectTimerPaused(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> bool {
        return ({ let java_value = self.hasObjectTimer(layer.clone(), name.clone()); java_value }) && ({ let java_field = jcall!(jcall!({ let receiver = jcall!(self.objectTimers).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).get(name.clone())).pausedAt.clone(); java_field }) >= 0;
    }
    

    pub fn objectTimerReached(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut seconds: f64) -> bool {
        if !self.hasObjectTimer(layer.clone(), name.clone()) {
            self.resetObjectTimer(layer.clone(), name.clone());
            return false;
        }
        return self.objectSeconds(layer.clone(), name.clone()) >= seconds;
    }
    

    pub fn readObjectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> f64 {
        return (if self.hasObjectTimer(layer.clone(), name.clone()) { self.objectSeconds(layer.clone(), name.clone()) } else { ((0) as f64) });
    }
    

    pub fn removeObjectTimer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) {
        if jcall!(self.objectTimers).containsKey(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()) {
            jcall!({ let receiver = jcall!(self.objectTimers).get(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()); receiver }).remove(name.clone());
        }
    }
    

    pub fn objectSeconds(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> f64 {
        return ({ let java_value = ((jcall!(self.objectTimer(layer.clone(), name.clone())).elapsed(self.sceneMillis.clone())) as f64); java_value }) * 0.001;
    }
    

    pub fn sceneTime(&mut self) -> i64 {
        return self.sceneMillis.clone();
    }
    

    pub fn cursorMoving(&mut self, mut x: i32, mut y: i32) -> bool {
        if self.cursorSampleFrame != self.frameIndex {
            self.cursorSampleFrame = self.frameIndex.clone();
            self.movedCursor = self.cursorX != x || self.cursorY != y;
            self.cursorX = x.clone();
            self.cursorY = y.clone();
            if self.movedCursor {
                self.lastCursorMotion = self.sceneMillis.clone();
            }
        }
        return self.movedCursor.clone();
    }
    

    pub fn cursorStill(&mut self, mut x: i32, mut y: i32, mut seconds: f64) -> bool {
        return !self.cursorMoving(x.clone(), y.clone()) && ((self.sceneMillis - self.lastCursorMotion) as f64) >= seconds * 1000.0;
    }
    

    // synchronized
    pub fn afterSeconds(&mut self, mut seconds: f64, mut action: Option<Rc<RefCell<dyn Runnable>>>) {
        { let java_receiver = self.deferred.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(DeferredCall::new({ let java_argument = self.sceneMillis + ((0_i64) as i64).max((((seconds * 1000.0) as f64).round() as i64) as i64); java_argument }, action.clone())),); jcall!(java_receiver).add(java_arguments.0); };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn afterSeconds_double_GDNode(&mut self, mut seconds: f64, mut action: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) {
        self.afterSeconds(seconds.clone(), GDInstructionStateAnonymous2::new(self as *const Self as *mut Self, None, action.clone()).map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>));
    }
    

    pub fn resumeDueCalls(&mut self) {
        let mut ready: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = None;
        { // synchronized (self)
            if jcall!(self.deferred).isEmpty() {
                return;
            }
            ready = ArrayList::new();
            {
                let mut i: i32 = 0;
                while i < jcall!(self.deferred).size() {
                if ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<DeferredCall>>>>(jcall!(self.deferred).get(i.clone()))).due.clone(); java_field }) <= self.sceneMillis {
                    { let java_receiver = ready.clone(); let java_arguments = (jcall!(self.deferred).removeIndex(i),); jcall!(java_receiver).add(java_arguments.0); };
                } else {
                    i += 1;
                }
                }
            }
        }
        {
            let java_list = (ready).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut call: Option<Rc<RefCell<DeferredCall>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(({ let java_field = jcall!(call).action.clone(); java_field })).run();
            }
        }
    }
    

    pub fn removeTimer(&mut self, mut timer: String) {
        jcall!(self.timerStarts).remove(crate::java_into_object(timer.clone()));
        jcall!(self.pausedTimers).remove(crate::java_into_object(timer.clone()));
    }
    

    pub fn timerPaused(&mut self, mut timer: String) -> bool {
        return jcall!(self.pausedTimers).containsKey(crate::java_into_object(timer.clone()));
    }
    

    pub fn pauseTimer(&mut self, mut timer: String, mut paused: bool) {
        if paused {
            jcall!(self.pausedTimers).putIfAbsent(timer.clone(), self.sceneMillis.clone());
        } else if jcall!(self.pausedTimers).containsKey(crate::java_into_object(timer.clone())) {
            let mut duration: i64 = self.sceneMillis - jcall!(self.pausedTimers).remove(crate::java_into_object(timer.clone()));
            { let java_receiver = self.timerStarts.clone(); let java_arguments = (crate::java_into_object(timer.clone()), crate::java_into_object(jcall!(self.timerStarts).getOrDefault(timer.clone(), 0_i64) + duration),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn resetTimer(&mut self, mut timer: String) {
        jcall!(self.pausedTimers).remove(crate::java_into_object(timer.clone()));
        jcall!(self.timerStarts).put(crate::java_into_object(timer.clone()), crate::java::lang::JavaSelf::java_box_reference(self.sceneMillis.clone()));
    }
    

    pub fn repeatEvery(&mut self, mut timer: String, mut interval: f64) -> bool {
        jcall!(self.timerStarts).putIfAbsent(timer.clone(), self.sceneMillis.clone());
        if self.timerSeconds(timer.clone()) < interval {
            return false;
        }
        self.resetTimer(timer.clone());
        return true;
    }
    

    pub fn timerSeconds(&mut self, mut timer: String) -> f64 {
        return (jcall!(self.pausedTimers).getOrDefault(timer.clone(), self.sceneMillis.clone()) - jcall!(self.timerStarts).getOrDefault(timer.clone(), 0_i64)) * 0.001;
    }
    

    pub fn recordFrame(&mut self, mut now: i64) {
        if ({ let java_value = !jcall!(self.frameTimes).isEmpty(); java_value }) && now < (jcall!(self.frameTimes).getLast()).unwrap() {
            jcall!(self.frameTimes).clear();
        }
        let mut duration: i64 = (if jcall!(self.frameTimes).isEmpty() { 0 } else { now - (jcall!(self.frameTimes).getFirst()).unwrap() });
        if duration > 0_i64 {
            self.framesPerSecond = { let java_value = (((jcall!(self.frameTimes).size()) as f64) * 1000.0 / ((duration) as f64)).clone(); java_value };
        }
        while ({ let java_value = !jcall!(self.frameTimes).isEmpty(); java_value }) && (jcall!(self.frameTimes).getFirst()).unwrap() < now - 1000_i64 {
            jcall!(self.frameTimes).removeFirst();
        }
        jcall!(self.frameTimes).addLast(now.clone());
    }
    

    pub fn frameRate(&mut self) -> f64 {
        return self.framesPerSecond.clone();
    }
    

    // throws Exception
    pub fn showFrameRate(&mut self, mut labels: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut prefix: String, mut decimals: i32) {
        let mut factor: f64 = ((10) as f64).powf((((0) as i32).max((decimals) as i32)) as f64);
        let mut rounded: f64 = ((((self.framesPerSecond * factor) as f64).round() as i64) as f64) / factor;
        let mut value: String = (if decimals <= 0 { (((rounded) as i64)).to_string() } else { (rounded.clone()).to_string() });
        if decimals > 0 && value.find('.').map(|index| index as i32).unwrap_or(-1) >= 0 {
            while ({ let java_value = (value.chars().count() as i32); java_value }) - value.find('.').map(|index| index as i32).unwrap_or(-1) - 1 < decimals {
                value += &String::from("0");
            }
        }
        let mut text: String = format!("{}{}", prefix, value);
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(labels)) }; java_bound }) {
            let mut label: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(labels), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if !(text == jcall!(label).Text()) {
                jcall!(label).as_GDGameLayer_mut().setText_String(text.clone());
            }
        }
    }
    

    pub fn frameIndex(&mut self) -> i64 {
        return self.frameIndex.clone();
    }
    

    pub fn beginFrame(&mut self, mut elapsed: i64) -> i64 {
        return self.beginFrame2(elapsed.clone(), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn beginFrame2(&mut self, mut elapsed: i64, mut minimumFPS: i32) -> i64 {
        self.frameIndex += 1;
        self.dialogueDelta = { let java_value = (((((0) as i64).max((((elapsed) as i64).min((100) as i64)) as i64)) as f64) / 1000.0).clone(); java_value };
        {
            let java_list = (self.viewControls).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(({ let java_field = jcall!(control).as_GDGameLayer_mut().viewControl.clone(); java_field })).beginFrame();
            }
        }
        self.sampled = false;
        jcall!(self.layerDeltas).clear();
        let mut bounded: f64 = (if minimumFPS > 0 { ((elapsed) as f64).min((1000.0 / ((minimumFPS) as f64)) as f64) } else { ((elapsed.clone()) as f64) });
        let mut scaled: f64 = bounded * self.timeScale + self.sceneRemainder;
        let mut delta: i64 = ((scaled) as i64);
        self.sceneRemainder = scaled - ((delta) as f64);
        self.sceneMillis += delta.clone();
        jcall!(self.vibration).advance(elapsed.clone());
        jcall!(unsafe { GDInstructionState_orientationSource.clone() }).update(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstructionState::GDInstructionState>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.orientationListening.clone());
        self.keyboardOrientation(elapsed.clone());
        return delta.clone();
    }
    

    pub fn layerDelta(&mut self, mut layer: String, mut elapsed: i64) -> i64 {
        if !jcall!(self.layerTimeScale).containsKey(crate::java_into_object(layer.clone())) {
            return elapsed.clone();
        }
        if !jcall!(self.layerDeltas).containsKey(crate::java_into_object(layer.clone())) {
            let mut scaled: f64 = elapsed * crate::java::lang::JavaSelf::java_for_each_value::<f64>(jcall!(self.layerTimeScale).get(crate::java_into_object(layer.clone()))) + jcall!(self.layerRemainders).getOrDefault(layer.clone(), 0.0);
            let mut delta: i64 = ((scaled) as i64);
            jcall!(self.layerRemainders).put(crate::java_into_object(layer.clone()), crate::java_into_object(scaled - ((delta) as f64)));
            jcall!(self.layerDeltas).put(crate::java_into_object(layer.clone()), crate::java::lang::JavaSelf::java_box_reference(delta.clone()));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<i64>(jcall!(self.layerDeltas).get(crate::java_into_object(layer.clone())));
    }
    

    pub fn open(&mut self) {
        jcall!(GDPointer::getInstance()).watchButtons();
        self.sceneStarted = !self.opened;
        self.resumed = self.opened.clone();
        self.opened = true;
    }
    

    pub fn flash(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut kind: String, mut period: f64) -> Option<Rc<RefCell<GDFlash>>> {
        if !jcall!(self.flashes).containsKey(layer.clone()) {
            jcall!(self.flashes).put(layer.clone(), HashMap::new());
        }
        let mut group: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = jcall!(self.flashes).get(layer.clone());
        if !jcall!(group).containsKey(crate::java_into_object(behavior.clone())) {
            jcall!(group).put(crate::java_into_object(behavior.clone()), crate::java::lang::JavaSelf::java_box_reference(GDFlash::new(kind.clone(), period.clone())));
        }
        return jcall!(group).get(crate::java_into_object(behavior.clone()));
    }
    

    // throws Exception
    pub fn updateFlash(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut kind: String, mut period: f64, mut delta: i64) {
        jcall!(self.flash(layer.clone(), behavior.clone(), kind.clone(), period.clone())).step(layer.clone(), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDInstructionState::GDInstructionState>(crate::java::lang::JavaSelf::java_self_address(&*self)), delta.clone());
    }
    

    // throws Exception
    pub fn childKeys(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut path: String) -> Vec<String> {
        return jcall!(self.variables).childKeys(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), path.clone());
    }
    

    // throws Exception
    pub fn bindNestedChild(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut path: String, mut key: String, mut keyVariable: String, mut valueVariable: String) -> bool {
        return { let java_arguments = (scene.clone(), { let java_argument = crate::java_into_object(jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), path.clone())); java_argument }, key.clone(), keyVariable.clone(), valueVariable.clone(),); self.bindChild(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
    }
    

    // throws Exception
    pub fn structureKeys(&mut self, mut structure: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut declared: Vec<String>) -> Vec<String> {
        return jcall!(self.variables).structureKeys(structure.clone(), declared.clone());
    }
    

    // throws Exception
    pub fn childCount(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut name: String) -> i32 {
        return jcall!(self.variables).count(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), name.clone());
    }
    

    // throws Exception
    pub fn bindArrayChild(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut name: String, mut index: i32, mut keyVariable: String, mut valueVariable: String) -> bool {
        let mut children: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(self.variables).get(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), name.clone());
        let mut key: String = (index.clone()).to_string();
        if !jcall!(self.variables).has(children.clone(), key.clone()) {
            return false;
        }
        if !keyVariable.is_empty() {
            jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), keyVariable.clone(), crate::java_into_object(index.clone()));
        }
        if !valueVariable.is_empty() {
            { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(scene.clone()), valueVariable.clone(), { let java_argument = crate::java_into_object(jcall!(self.variables).get(children.clone(), key.clone())); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
        return true;
    }
    

    // throws Exception
    pub fn bindChild(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut structure: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut key: String, mut keyVariable: String, mut valueVariable: String) -> bool {
        if !jcall!(self.variables).has(structure.clone(), key.clone()) {
            return false;
        }
        jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), keyVariable.clone(), crate::java_into_object(key.clone()));
        { let java_receiver = self.variables.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(scene.clone()), valueVariable.clone(), { let java_argument = crate::java_into_object(jcall!(self.variables).get(structure.clone(), key.clone())); java_argument },); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
        return true;
    }
    

    pub fn hasPhysics(&mut self) -> bool {
        return !jcall!(self.worlds).isEmpty();
    }
    

    pub fn jointConnector(&mut self, mut marker: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<GDJointConnector>>> {
        if !jcall!(self.jointConnectors).containsKey(marker.clone()) {
            jcall!(self.jointConnectors).put(marker.clone(), GDJointConnector::new());
        }
        return jcall!(self.jointConnectors).get(marker.clone());
    }
    

    // throws Exception
    pub fn placeExternalLayout(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut layout: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut x: String, mut y: String) {
        let mut priorX: i32 = self.externalX.clone();
        let mut priorY: i32 = self.externalY.clone();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.externalX = { let java_value = (((((self.readDecimal(scene.clone(), game.clone(), x.clone())) as f64).round() as i64) as i32)).clone(); java_value };
            self.externalY = { let java_value = (((((self.readDecimal(scene.clone(), game.clone(), y.clone())) as f64).round() as i64) as i32)).clone(); java_value };
            jcall!(layout).process();
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            self.externalX = priorX.clone();
            self.externalY = priorY.clone();
        }
    }
    

    pub fn offsetExternalObject(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        { let java_receiver = anyType.clone(); let java_arguments = (jcall!(anyType).X() + self.externalX,); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
        { let java_receiver = anyType.clone(); let java_arguments = (jcall!(anyType).Y() + self.externalY,); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
    }
    

    pub fn physics(&mut self) -> Option<Rc<RefCell<GDPhysicsWorld>>> {
        if jcall!(self.worlds).isEmpty() {
            jcall!(self.worlds).add(crate::java::lang::JavaSelf::java_box_reference(GDPhysicsWorld::new()));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDPhysicsWorld>>>>(jcall!(self.worlds).get(0));
    }
    

    pub fn physicsCoordinate(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut horizontal: bool) -> f64 {
        let mut pixel: i32 = (if horizontal { jcall!(point).getX() } else { jcall!(point).getY() });
        let mut origin: i32 = (if horizontal { ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewOriginX.clone(); java_field }).clone() } else { ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewOriginY.clone(); java_field }).clone() });
        if ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewZoom.clone(); java_field }) == 1.0 {
            return ((origin + pixel) as f64);
        }
        let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
        let mut center: f64 = ((((if horizontal { jcall!(util).SceneWindowWidth() } else { jcall!(util).SceneWindowHeight() }))) as f64) * 0.5;
        return ((origin) as f64) + center + (((pixel) as f64) - center) / ({ let java_field = jcall!(layer).as_GDGameLayer_mut().viewZoom.clone(); java_field });
    }
    

    pub fn physicsPress(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i32 {
        {
            let java_list = (self.touchStarts).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut id: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !jcall!(self.touchPoints).containsKey(crate::java_into_object((id.clone()).expect("NullPointerException"))) {
                continue;
            }
            let mut start: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = { let java_object = (jcall!(self.pressedPoints).get(crate::java_into_object((id.clone()).expect("NullPointerException")))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>().cloned().expect("ClassCastException")) };
            let mut x: i32 = ((((self.physicsCoordinate(layer.clone(), start.clone(), true)) as f64).round() as i64) as i32);
            let mut y: i32 = ((((self.physicsCoordinate(layer.clone(), start.clone(), false)) as f64).round() as i64) as i32);
            if self.inside3(layer.clone(), x.clone(), y.clone()) {
                return id.clone();
            }
            }
        }
        return GDInstructionState_NO_PHYSICS_POINTER.with(Clone::clone).clone();
    }
    

    pub fn physicsHeld(&mut self, mut id: i32) -> bool {
        return jcall!(self.touchPoints).containsKey(crate::java_into_object(id.clone()));
    }
    

    pub fn physicsPointer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut id: i32, mut start: bool, mut horizontal: bool) -> f64 {
        return { let java_arguments = (layer.clone(), (if start { crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object(id.clone()))) } else { crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object(id.clone()))) }), horizontal.clone(),); self.physicsCoordinate(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn pointerReleased(&mut self, mut button: String) -> bool {
        let mut code: i32 = (if String::from("Right").eq_ignore_ascii_case(&button.clone()) { 3 } else { (if String::from("Middle").eq_ignore_ascii_case(&button.clone()) { 2 } else { 1 }) });
        return self.hasTouchEnded() && self.pressedButton == code;
    }
    

    pub fn followAxis(mut current: f64, mut desired: f64, mut rate: f64, mut elapsed: i64) -> f64 {
        let mut speed: f64 = ((0) as f64).max((((1) as f64).min((rate) as f64)) as f64);
        return desired + (current - desired) * ((1.0 - speed) as f64).powf((((elapsed) as f64) * 0.001) as f64);
    }
    

    // throws Exception
    pub fn worldImage(&mut self, mut resource: String) -> Vec<Option<Rc<RefCell<GDWorldImage>>>> {
        if !jcall!(self.worldImages).containsKey(crate::java_into_object(resource.clone())) {
            jcall!(self.worldImages).put(crate::java_into_object(resource.clone()), crate::java_into_object(vec![GDWorldImage::new1(resource.clone())]));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Vec<Option<Rc<RefCell<GDWorldImage>>>>>(jcall!(self.worldImages).get(crate::java_into_object(resource.clone())));
    }
    

    // throws Exception
    pub fn spriteEffect(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String, mut name: String, mut r#type: String, mut size: f64, mut color: String) {
        let mut base: Vec<Option<Rc<RefCell<GDWorldImage>>>> = self.worldImage(resource.clone());
        if !{ let java_argument = jcall!(self.effects(layer.clone())).getOrDefault(name.clone(), String::from("false")); java_argument }.eq_ignore_ascii_case("true") {
            jcall!(layer).as_GDGameLayer_mut().worldImage = base.clone();
            return;
        }
        let mut key: String = format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", resource, String::from("/")), r#type), String::from("/")), size), String::from("/")), color);
        if !jcall!(self.worldImages).containsKey(crate::java_into_object(key.clone())) {
            { let java_receiver = self.worldImages.clone(); let java_arguments = (crate::java_into_object(key.clone()), crate::java_into_object(vec![{ let java_receiver = base[(0) as usize].clone(); let java_arguments = (r#type.clone(), { let java_argument = ((((size.clone()) as f64).round() as i64) as i32); java_argument }, GDInstruction::GDInstruction::tintColor(color.clone()),); let java_result = jcall!(java_receiver).filter(java_arguments.0, java_arguments.1, java_arguments.2); java_result }]),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        jcall!(layer).as_GDGameLayer_mut().worldImage = crate::java::lang::JavaSelf::java_for_each_value::<Vec<Option<Rc<RefCell<GDWorldImage>>>>>(jcall!(self.worldImages).get(crate::java_into_object(key.clone())));
    }
    

    pub fn limitFollow(&mut self, mut layer: String, mut left: i32, mut top: i32, mut right: i32, mut bottom: i32, mut width: i32, mut height: i32) {
        if !jcall!(self.followLimits).containsKey(crate::java_into_object(layer.clone())) {
            jcall!(self.followLimits).put(crate::java_into_object(layer.clone()), crate::java_into_object(vec![0; (7) as usize]));
        }
        let mut limits: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.followLimits).get(crate::java_into_object(layer.clone())));
        limits[(0) as usize] = left.clone();
        limits[(1) as usize] = top.clone();
        limits[(2) as usize] = right.clone();
        limits[(3) as usize] = bottom.clone();
        limits[(4) as usize] = width.clone();
        limits[(5) as usize] = height.clone();
        limits[(6) as usize] = ((self.frameIndex) as i32);
    }
    

    pub fn projectedOrigin(&mut self, mut layer: String, mut horizontal: bool) -> i32 {
        if !jcall!(self.followedViews).containsKey(crate::java_into_object(layer.clone())) {
            return 0;
        }
        return (if horizontal { self.cameraLeft(layer.clone()) } else { self.cameraTop(layer.clone()) });
    }
    

    // throws Exception
    pub fn follow(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut halfWidth: i32, mut halfHeight: i32, mut elapsed: i64, mut horizontal: bool, mut vertical: bool, mut offsetX: f64, mut offsetY: f64, mut left: f64, mut right: f64, mut up: f64, mut down: f64) {
        if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }) == 0 {
            return;
        }
        let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        let mut name: String = ({ let java_field = jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
        let mut x: f64 = (if horizontal { ((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()) as f64) + offsetX - ((halfWidth) as f64) } else { ((0) as f64) });
        let mut y: f64 = (if vertical { ((jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()) as f64) + offsetY - ((halfHeight) as f64) } else { ((0) as f64) });
        if !jcall!(self.followedViews).containsKey(crate::java_into_object(name.clone())) {
            jcall!(self.followedViews).put(crate::java_into_object(name.clone()), crate::java_into_object(vec![x.clone(), y.clone()]));
        }
        let mut view: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(self.followedViews).get(crate::java_into_object(name.clone())));
        view[(0) as usize] = GDInstructionState::followAxis(view[(0) as usize].clone(), x.clone(), (if view[(0) as usize] > x { left.clone() } else { right.clone() }), elapsed.clone());
        view[(1) as usize] = GDInstructionState::followAxis(view[(1) as usize].clone(), y.clone(), (if view[(1) as usize] > y { up.clone() } else { down.clone() }), elapsed.clone());
        if jcall!(self.followLimits).containsKey(crate::java_into_object(name.clone())) && crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.followLimits).get(crate::java_into_object(name.clone())))[(6) as usize] == ((self.frameIndex) as i32) {
            let mut limits: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.followLimits).get(crate::java_into_object(name.clone())));
            view[(0) as usize] = ((GDInstruction::GDInstruction::clamp(((((view[(0) as usize].clone()) as f64).round() as i64) as i32), limits[(0) as usize].clone(), limits[(2) as usize].clone(), limits[(4) as usize].clone())) as f64);
            view[(1) as usize] = ((GDInstruction::GDInstruction::clamp(((((view[(1) as usize].clone()) as f64).round() as i64) as i32), limits[(1) as usize].clone(), limits[(3) as usize].clone(), limits[(5) as usize].clone())) as f64);
        }
        { let java_arguments = (name.clone(), { let java_argument = ((((view[(0) as usize].clone()) as f64).round() as i64) as i32); java_argument }, ((((view[(1) as usize].clone()) as f64).round() as i64) as i32),); self.projectView(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn easeView(&mut self, mut name: String, mut left: f64, mut top: f64, mut targetZoom: f64, mut ratio: f64) {
        self.groupCamera = true;
        if !jcall!(self.followedViews).containsKey(crate::java_into_object(name.clone())) {
            { let java_receiver = self.followedViews.clone(); let java_arguments = (crate::java_into_object(name.clone()), crate::java_into_object(vec![((self.cameraLeft(name.clone())) as f64), ((self.cameraTop(name.clone())) as f64)]),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        let mut view: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(self.followedViews).get(crate::java_into_object(name.clone())));
        view[(0) as usize] += (left - view[(0) as usize]) * ratio;
        view[(1) as usize] += (top - view[(1) as usize]) * ratio;
        { let java_arguments = (name.clone(), { let java_argument = ((((view[(0) as usize].clone()) as f64).round() as i64) as i32); java_argument }, ((((view[(1) as usize].clone()) as f64).round() as i64) as i32),); self.projectView(java_arguments.0, java_arguments.1, java_arguments.2) };
        let mut zoom: f64 = self.cameraZoom(name.clone());
        self.setCameraZoom(name.clone(), zoom + (targetZoom - zoom) * ratio);
    }
    

    pub fn centerWorldView(&mut self, mut name: String, mut x: i32, mut y: i32) {
        if !jcall!(self.followedViews).containsKey(crate::java_into_object(name.clone())) {
            jcall!(self.followedViews).put(crate::java_into_object(name.clone()), crate::java_into_object(vec![0.0; (2) as usize]));
        }
        let mut view: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(self.followedViews).get(crate::java_into_object(name.clone())));
        view[(0) as usize] = ((x) as f64).clone();
        view[(1) as usize] = ((y) as f64).clone();
        self.projectView(name.clone(), x.clone(), y.clone());
    }
    

    pub fn projectView(&mut self, mut name: String, mut originX: i32, mut originY: i32) {
        jcall!(self.cameraX).put(crate::java_into_object(name.clone()), crate::java_into_object(originX.clone()));
        jcall!(self.cameraY).put(crate::java_into_object(name.clone()), crate::java_into_object(originY.clone()));
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::getSize(jcall!(self.layerManager)) }; java_bound }) {
            if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn, _>(&(jcall!(self.layerManager).getLayerAt(index.clone()))).is_some() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = (jcall!(self.layerManager).getLayerAt(index.clone())).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if (name == ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone()) {
                    jcall!(item).as_GDGameLayer_mut().viewOriginX = originX.clone();
                    jcall!(item).as_GDGameLayer_mut().viewOriginY = originY.clone();
                    if jcall!(self.dungeonLayers).contains(crate::java_into_object(name.clone())) {
                        jcall!(item).as_GDGameLayer_mut().viewZoom = self.cameraZoom(name.clone());
                    }
                }
            }
        }
    }
    

    pub fn reset(&mut self) {
        self.frameIndex += 1;
        jcall!(self.touchSticks).clear();
        self.initialDepthChecked = false;
        self.initialDepthPending = false;
        self.selectorStart = ((-1) as i64);
        jcall!(self.quests).reset();
        jcall!(self.orbits).clear();
        jcall!(self.sceneFractions).clear();
        jcall!(self.attachments).clear();
        jcall!(self.oscillations).clear();
        jcall!(self.objectSwipe).enabled = false;
        jcall!(self.objectSwipe).active = false;
        jcall!(self.objectSwipe).endFrame = ((-1) as i64);
        jcall!(self.attracted).clear();
        jcall!(self.swipe).enabled = false;
        jcall!(self.swipe).active = false;
        jcall!(self.swipe).endFrame = ((-1) as i64);
        jcall!(self.swipe).start = 0_i64;
        jcall!(self.swipe).end = 0_i64;
        jcall!(self.swipe).lastX = 0;
        jcall!(self.swipe).x = (jcall!(self.swipe).lastX).clone();
        jcall!(self.swipe).lastY = 0;
        jcall!(self.swipe).y = (jcall!(self.swipe).lastY).clone();
        jcall!(self.swipe).layer = String::from("");
        self.groupCamera = false;
        jcall!(self.followedViews).clear();
        jcall!(self.followLimits).clear();
        jcall!(self.worldImages).clear();
        jcall!(self.noise).setSeed(0);
        jcall!(self.noiseFrequencies).clear();
        jcall!(self.noiseOctaves).clear();
        jcall!(self.fieldPaths).clear();
        jcall!(self.strokeLayers).clear();
        jcall!(self.noisePersistence).clear();
        jcall!(self.noiseLacunarity).clear();
        self.cameraPitch = 0.0;
        self.cameraYaw = 0.0;
        self.hasViewRay = false;
        jcall!(self.switches).clear();
        jcall!(self.previousSwitches).clear();
        self.selectedTool = String::from("None");
        jcall!(self.shadows).clear();
        jcall!(self.panelControls).reset();
        jcall!(self.joystickPads).clear();
        jcall!(self.stickAngles).clear();
        jcall!(self.eventForces).reset();
        jcall!(self.sliderValues).clear();
        jcall!(self.sliderMaximum).clear();
        jcall!(self.controlPointers).clear();
        jcall!(self.viewControls).clear();
        self.sampled = false;
        jcall!(self.disabledBehaviors).clear();
        jcall!(self.lights).reset();
        jcall!(self.topDown).reset();
        jcall!(self.roomCamera).reset();
        jcall!(self.unitSelection).reset();
        jcall!(self.sliderNumbers).clear();
        jcall!(self.paths).clear();
        jcall!(self.navigation).clear();
        jcall!(self.spritePoints).clear();
        jcall!(self.reflections).clear();
        jcall!(self.releasedGroups).clear();
        jcall!(self.stacks).clear();
        jcall!(self.dialogs).clear();
        jcall!(self.bombCandidates).clear();
        jcall!(self.flipNames).clear();
        jcall!(self.flashes).clear();
        jcall!(self.platforms).reset();
        jcall!(self.hedgehog).reset();
        jcall!(self.worlds).clear();
        self.generation += 1;
        self.opened = false;
        self.resumed = false;
        self.touchStarted = false;
        jcall!(self.touchStarts).clear();
        jcall!(self.touchEnds).clear();
        jcall!(self.dropped).clear();
        jcall!(self.eventNumbers).clear();
        jcall!(self.clickStarts).clear();
        jcall!(self.clickEnds).clear();
        self.clickedObject = String::from("");
        self.timeScale = 1.0;
        jcall!(self.drags).clear();
        jcall!(self.dragOrigins).clear();
        jcall!(self.dragReturns).clear();
        jcall!(self.cancelledDrags).clear();
        jcall!(self.touchPoints).clear();
        jcall!(self.relativePointer).reset();
        jcall!(self.down).clear();
        jcall!(self.heldEvents).clear();
        jcall!(self.pressed).clear();
        jcall!(self.released).clear();
        jcall!(self.releasedControllers).clear();
        jcall!(self.controllerPresses).clear();
        jcall!(self.controllerReleases).clear();
        jcall!(self.heldButtons).clear();
        jcall!(self.controllerDown).clear();
        self.sceneStarted = false;
        {
            let java_iterable = (jcall!(self.originalColors).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor = jcall!(self.originalColors).get(layer.clone());
            { let java_receiver = layer.clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().basicColor.clone(); java_field }).clone(),); jcall!(java_receiver).setBasicColor(java_arguments.0); };
            }
        }
        jcall!(self.originalColors).clear();
        jcall!(self.effects).clear();
        jcall!(self.cameraZooms).clear();
        jcall!(self.dungeonLayers).clear();
        jcall!(self.layersVisible).clear();
        jcall!(self.spawners).clear();
        jcall!(self.linkMotion).clear();
        jcall!(self.cameraAngles).clear();
        jcall!(self.cameraX).clear();
        jcall!(self.cameraY).clear();
        jcall!(self.tweens).clear();
        jcall!(self.layerTimeScale).clear();
        jcall!(self.layerDeltas).clear();
        jcall!(self.layerRemainders).clear();
        self.sceneRemainder = 0.0;
        self.listenForOrientation(false);
        jcall!(self.saves).clear();
        jcall!(self.flock).clear();
        jcall!(self.titleClicks).clear();
        jcall!(self.vibration).stop();
        self.sceneMillis = 0_i64;
        jcall!(self.jointConnectors).clear();
        self.cursorSampleFrame = ((-1) as i64);
        self.lastCursorMotion = 0_i64;
        self.cursorX = 0;
        self.cursorY = 0;
        jcall!(self.frameTimes).clear();
        self.framesPerSecond = 0.0;
        { // synchronized (self)
            jcall!(self.deferred).clear();
        }
        jcall!(self.timerStarts).clear();
        jcall!(self.pausedTimers).clear();
        jcall!(self.pressedPoints).clear();
        jcall!(self.objectTimers).clear();
        jcall!(self.storage).clear();
        jcall!(self.fades).clear();
        jcall!(self.responses).clear();
        jcall!(self.variables).reset();
    }
    

    pub fn polledLetterMask(&mut self) -> i32 {
        return self.polledLetters.clone();
    }
    

    pub fn lastPressedKey(&mut self) -> String {
        self.polledLetters = (1 << 26) - 1;
        if !self.keySeen {
            return String::from("");
        }
        if self.lastPressedCode == crate::javax::microedition::lcdui::Canvas::Canvas_UP.with(Clone::clone) {
            return String::from("Up");
        }
        if self.lastPressedCode == crate::javax::microedition::lcdui::Canvas::Canvas_DOWN.with(Clone::clone) {
            return String::from("Down");
        }
        if self.lastPressedCode == crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.with(Clone::clone) {
            return String::from("Left");
        }
        if self.lastPressedCode == crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.with(Clone::clone) {
            return String::from("Right");
        }
        if self.lastPressedCode == 32 {
            return String::from("Space");
        }
        if !crate::java::lang::JavaSelf::java_is_null(&(({ let java_field = jcall!(ABToGBUtil::ABToGBUtil::getInstance()).abCanvas.clone(); java_field }))) {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                return Some(jcall!(({ let java_field = jcall!(ABToGBUtil::ABToGBUtil::getInstance()).abCanvas.clone(); java_field })).getKeyName(self.lastPressedCode.clone()));
            })) {
                Ok(java_return) => java_return,
                Err(unmapped) => {
            let unmapped: String = crate::java::lang::Exception::java_panic_message(&unmapped);

                None
                }
            };
        if let Some(java_return) = java_try_result { return java_return; }
        }
        return (char::from_u32((self.lastPressedCode) as u32).unwrap_or('\0')).to_string();
    }
    

    pub fn gamepadButtonState(&mut self, mut player: i32, mut controller: String, mut layout: String, mut button: String, mut id: i32, mut held: bool) {
        if held {
            self.gamepadButton5(player.clone(), controller.clone(), layout.clone(), button.clone(), id.clone());
        } else if jcall!(self.controllerDown).containsKey(crate::java_into_object(player.clone())) && jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerDown).get(crate::java_into_object(player.clone())))).remove(crate::java_into_object(id.clone())) {
            jcall!(self.releasedControllers).add(crate::java_into_object(player.clone()));
            jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.heldButtons).get(crate::java_into_object(player.clone())))).remove(crate::java_into_object(button.clone()));
            if !jcall!(self.controllerReleases).containsKey(crate::java_into_object(player.clone())) {
                jcall!(self.controllerReleases).put(crate::java_into_object(player.clone()), crate::java::lang::JavaSelf::java_box_reference(HashSet::new()));
            }
            jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerReleases).get(crate::java_into_object(player.clone())))).add(crate::java_into_object(button.clone()));
        }
    }
    

    pub fn gamepadCount(&mut self) -> i32 {
        return jcall!(self.controllerNames).size();
    }
    

    pub fn buttonHeld(&mut self, mut player: i32, mut button: String) -> bool {
        return jcall!(self.heldButtons).containsKey(crate::java_into_object(player.clone())) && ((if button.is_empty() { !jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.heldButtons).get(crate::java_into_object(player.clone())))).isEmpty() } else { jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.heldButtons).get(crate::java_into_object(player.clone())))).contains(crate::java_into_object(button.clone())) }));
    }
    

    pub fn buttonReleased(&mut self, mut player: i32, mut button: String) -> bool {
        return jcall!(self.controllerReleases).containsKey(crate::java_into_object(player.clone())) && jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerReleases).get(crate::java_into_object(player.clone())))).contains(crate::java_into_object(button.clone()));
    }
    

    pub fn stick3(&mut self, mut player: i32, mut name: String, mut angle: bool) -> f64 {
        let mut x: f64 = ((self.axisValue(player.clone(), name.clone(), String::from("Horizontal"))) as f64);
        let mut y: f64 = ((self.axisValue(player.clone(), name.clone(), String::from("Vertical"))) as f64);
        return (if angle { ((((y) as f64).atan2((x) as f64)) as f64).to_degrees() } else { ((1) as f64).min((((x * x + y * y) as f64).sqrt()) as f64) });
    }
    

    pub fn anyGamepadButtonReleased(&mut self, mut player: i32) -> bool {
        return jcall!(self.releasedControllers).contains(crate::java_into_object(player.clone()));
    }
    

    pub fn gamepadJustPressed(&mut self, mut player: i32, mut button: String) -> bool {
        return jcall!(self.controllerPresses).containsKey(crate::java_into_object(player.clone())) && jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerPresses).get(crate::java_into_object(player.clone())))).contains(crate::java_into_object(button.clone()));
    }
    

    pub fn gamepadButton5(&mut self, mut player: i32, mut controller: String, mut layout: String, mut button: String, mut id: i32) {
        self.gamepadButton(player.clone(), controller.clone(), layout.clone(), button.clone());
        jcall!(self.lastButtonIds).put(crate::java_into_object(player.clone()), crate::java_into_object(id.clone()));
        if !jcall!(self.controllerDown).containsKey(crate::java_into_object(player.clone())) {
            jcall!(self.controllerDown).put(crate::java_into_object(player.clone()), crate::java::lang::JavaSelf::java_box_reference(HashSet::new()));
        }
        if jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerDown).get(crate::java_into_object(player.clone())))).add(crate::java_into_object(id.clone())) {
            if !jcall!(self.heldButtons).containsKey(crate::java_into_object(player.clone())) {
                jcall!(self.heldButtons).put(crate::java_into_object(player.clone()), crate::java::lang::JavaSelf::java_box_reference(HashSet::new()));
            }
            jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.heldButtons).get(crate::java_into_object(player.clone())))).add(crate::java_into_object(button.clone()));
            if !jcall!(self.controllerPresses).containsKey(crate::java_into_object(player.clone())) {
                jcall!(self.controllerPresses).put(crate::java_into_object(player.clone()), crate::java::lang::JavaSelf::java_box_reference(HashSet::new()));
            }
            jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashSet<crate::JavaObject>>>>>(jcall!(self.controllerPresses).get(crate::java_into_object(player.clone())))).add(crate::java_into_object(button.clone()));
        }
    }
    

    pub fn lastButtonId(&mut self, mut player: i32) -> i32 {
        return jcall!(self.lastButtonIds).getOrDefault(player.clone(), -1);
    }
    

    pub fn gamepadStick(&mut self, mut player: i32, mut controller: String, mut right: bool, mut x: f32, mut y: f32) {
        jcall!(self.controllerNames).put(crate::java_into_object(player.clone()), crate::java_into_object(controller.clone()));
        if !jcall!(self.stickPositions).containsKey(crate::java_into_object(player.clone())) {
            jcall!(self.stickPositions).put(crate::java_into_object(player.clone()), crate::java_into_object(vec![0.0_f32; (4) as usize]));
        }
        let mut axes: Vec<f32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f32>>(jcall!(self.stickPositions).get(crate::java_into_object(player.clone())));
        let mut index: i32 = (if right { 2 } else { 0 });
        axes[(index) as usize] = ((-1) as f32).max((((1) as f32).min((x) as f32)) as f32);
        axes[(index + 1) as usize] = ((-1) as f32).max((((1) as f32).min((y) as f32)) as f32);
    }
    

    pub fn axisValue(&mut self, mut player: i32, mut stick: String, mut direction: String) -> f32 {
        if !jcall!(self.stickPositions).containsKey(crate::java_into_object(player.clone())) {
            return 0.0_f32;
        }
        let mut axes: Vec<f32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f32>>(jcall!(self.stickPositions).get(crate::java_into_object(player.clone())));
        let mut index: i32 = (if String::from("right").eq_ignore_ascii_case(&stick.clone()) { 2 } else { 0 });
        if String::from("horizontal").eq_ignore_ascii_case(&direction.clone()) {
            return axes[(index) as usize].clone();
        }
        if String::from("vertical").eq_ignore_ascii_case(&direction.clone()) {
            return axes[(index + 1) as usize].clone();
        }
        if String::from("left").eq_ignore_ascii_case(&direction.clone()) {
            return ((0) as f32).max((-axes[(index) as usize]) as f32);
        }
        if String::from("right").eq_ignore_ascii_case(&direction.clone()) {
            return ((0) as f32).max((axes[(index) as usize]) as f32);
        }
        if String::from("up").eq_ignore_ascii_case(&direction.clone()) {
            return ((0) as f32).max((-axes[(index + 1) as usize]) as f32);
        }
        if String::from("down").eq_ignore_ascii_case(&direction.clone()) {
            return ((0) as f32).max((axes[(index + 1) as usize]) as f32);
        }
        return 0.0_f32;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn gamepadButton(&mut self, mut player: i32, mut controller: String, mut layout: String, mut button: String) {
        jcall!(self.controllerNames).put(crate::java_into_object(player.clone()), crate::java_into_object(controller.clone()));
        if !jcall!(self.controllerButtons).containsKey(crate::java_into_object(player.clone())) {
            jcall!(self.controllerButtons).put(crate::java_into_object(player.clone()), crate::java::lang::JavaSelf::java_box_reference(HashMap::new()));
        }
        jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>(jcall!(self.controllerButtons).get(crate::java_into_object(player.clone())))).put(crate::java_into_object(layout.clone()), crate::java_into_object(button.clone()));
    }
    

    pub fn disconnectGamepad(&mut self, mut player: i32) {
        jcall!(self.lastButtonIds).remove(crate::java_into_object(player.clone()));
        jcall!(self.controllerDown).remove(crate::java_into_object(player.clone()));
        jcall!(self.controllerPresses).remove(crate::java_into_object(player.clone()));
        jcall!(self.controllerReleases).remove(crate::java_into_object(player.clone()));
        jcall!(self.heldButtons).remove(crate::java_into_object(player.clone()));
        jcall!(self.releasedControllers).remove(crate::java_into_object(player.clone()));
        jcall!(self.stickPositions).remove(crate::java_into_object(player.clone()));
        jcall!(self.controllerNames).remove(crate::java_into_object(player.clone()));
        jcall!(self.controllerButtons).remove(crate::java_into_object(player.clone()));
    }
    

    pub fn gamepadType(&mut self, mut player: i32) -> String {
        return jcall!(self.controllerNames).getOrDefault(player.clone(), String::from(""));
    }
    

    pub fn lastGamepadButton(&mut self, mut player: i32, mut layout: String) -> String {
        if !jcall!(self.controllerButtons).containsKey(crate::java_into_object(player.clone())) {
            return String::from("");
        }
        return jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>>(jcall!(self.controllerButtons).get(crate::java_into_object(player.clone())))).getOrDefault(layout.clone(), String::from(""));
    }
    

    pub fn updateTextEntries(&mut self, mut entries: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(entries)) }; java_bound }) {
            let mut entry: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(entries), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if !({ let java_field = jcall!(entry).as_GDGameLayer_mut().textEntryActive.clone(); java_field }) {
                jcall!(entry).as_GDGameLayer_mut().textEntryActive = true;
                jcall!(entry).as_GDGameLayer_mut().textEntryValue = String::from("");
                continue;
            }
            for mut code in (self.pressed).clone() {
                if code == 8 && !({ let java_field = jcall!(entry).as_GDGameLayer_mut().textEntryValue.clone(); java_field }).is_empty() {
                    jcall!(entry).as_GDGameLayer_mut().textEntryValue = { let assigned = ({ let java_field = jcall!(entry).as_GDGameLayer_mut().textEntryValue.clone(); java_field })[(0) as usize..((({ let java_field = jcall!(entry).as_GDGameLayer_mut().textEntryValue.clone(); java_field }).chars().count() as i32) - 1) as usize].to_string(); assigned };
                } else if code >= 32 && code <= 126 {
                    jcall!(entry).as_GDGameLayer_mut().textEntryValue += &char::from_u32((code) as u32).unwrap_or('\0');
                }
            }
        }
    }
    

    pub fn key(&mut self, mut code: i32, mut held: bool) {
        if held {
            if jcall!(self.down).add(crate::java_into_object(code.clone())) {
                jcall!(self.pressed).add(crate::java_into_object(code.clone()));
                self.lastPressedCode = code.clone();
                self.keySeen = true;
            }
        } else {
            if jcall!(self.down).remove(crate::java_into_object(code.clone())) {
                jcall!(self.released).add(crate::java_into_object(code.clone()));
            }
        }
    }
    

    pub fn justPressed(&mut self, mut name: String) -> bool {
        return { let java_arguments = (self.pressed.clone(), name.clone(),); self.hasKey(java_arguments.0, java_arguments.1) };
    }
    

    pub fn held(&mut self, mut name: String) -> bool {
        return { let java_arguments = (self.down.clone(), name.clone(),); self.hasKey(java_arguments.0, java_arguments.1) };
    }
    

    pub fn anyKeyPressed(&mut self) -> bool {
        return !jcall!(self.down).isEmpty();
    }
    

    pub fn anyKeyReleased(&mut self) -> bool {
        return !jcall!(self.released).isEmpty();
    }
    

    pub fn justReleased(&mut self, mut name: String) -> bool {
        return { let java_arguments = (self.released.clone(), name.clone(),); self.hasKey(java_arguments.0, java_arguments.1) };
    }
    

    pub fn pollsPhysicalKey(&mut self, mut code: i32) -> bool {
        return (code == 32 && self.pollsSpace) || (code == 17 && self.pollsControl);
    }
    

    pub fn hasKey(&mut self, mut keys: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>, mut name: String) -> bool {
        if (name.chars().count() as i32) == 1 {
            let mut letter: char = (name.chars().nth((0) as usize).unwrap()).to_ascii_uppercase();
            if letter >= 'A' && letter <= 'Z' {
                self.polledLetters |= 1 << (((letter) as i32) - (('A') as i32));
            }
        }
        if String::from("Add").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(107)) || jcall!(keys).contains(crate::java_into_object(43));
        }
        if String::from("Subtract").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(109)) || jcall!(keys).contains(crate::java_into_object(45));
        }
        if String::from("LShift").eq_ignore_ascii_case(&name.clone()) || String::from("RShift").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(16));
        }
        if String::from("LControl").eq_ignore_ascii_case(&name.clone()) {
            self.pollsControl = true;
            return jcall!(keys).contains(crate::java_into_object(17));
        }
        if String::from("Back").eq_ignore_ascii_case(&name.clone()) || String::from("Backspace").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(8));
        }
        if ({ let java_value = ({ let java_value = (name.chars().count() as i32) == 4; java_value }) && name.starts_with(&String::from("Num")); java_value }) && (name.chars().nth((3) as usize).unwrap()).is_ascii_digit() {
            return { let java_receiver = keys.clone(); let java_arguments = (crate::java_into_object(((name.chars().nth((3) as usize).unwrap()) as i32)),); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result };
        }
        if ({ let java_value = ({ let java_value = (name.chars().count() as i32) == 7; java_value }) && name.starts_with(&String::from("Numpad")); java_value }) && (name.chars().nth((6) as usize).unwrap()).is_ascii_digit() {
            return { let java_receiver = keys.clone(); let java_arguments = (crate::java_into_object(((name.chars().nth((6) as usize).unwrap()) as i32)),); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result };
        }
        if String::from("Escape").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(27));
        }
        if String::from("Delete").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(127));
        }
        if String::from("Space").eq_ignore_ascii_case(&name.clone()) {
            self.pollsSpace = true;
            return jcall!(keys).contains(crate::java_into_object(32));
        }
        if String::from("Up").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(crate::javax::microedition::lcdui::Canvas::Canvas_UP.with(Clone::clone).clone()));
        }
        if String::from("Down").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(crate::javax::microedition::lcdui::Canvas::Canvas_DOWN.with(Clone::clone).clone()));
        }
        if String::from("Left").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(crate::javax::microedition::lcdui::Canvas::Canvas_LEFT.with(Clone::clone).clone()));
        }
        if String::from("Right").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(crate::javax::microedition::lcdui::Canvas::Canvas_RIGHT.with(Clone::clone).clone()));
        }
        if ({ let java_value = String::from("Return").eq_ignore_ascii_case(&name.clone()) || String::from("NumpadReturn").eq_ignore_ascii_case(&name.clone()); java_value }) || String::from("Fire").eq_ignore_ascii_case(&name.clone()) {
            return jcall!(keys).contains(crate::java_into_object(crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.with(Clone::clone).clone()));
        }
        {
            let java_iterable = (keys).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut code: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_value = (name.chars().count() as i32) == 1; java_value }) && (char::from_u32((((code).unwrap() as i32)) as u32).unwrap_or('\0')).to_ascii_lowercase() == (name.chars().nth((0) as usize).unwrap()).to_ascii_lowercase() {
                return true;
            }
            if (name.chars().count() as i32) == 1 && (code).unwrap() >= 32 && (code).unwrap() <= 126 {
                continue;
            }
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_value = !crate::java::lang::JavaSelf::java_is_null(&(({ let java_field = jcall!(ABToGBUtil::ABToGBUtil::getInstance()).abCanvas.clone(); java_field }))); java_value }) && name.eq_ignore_ascii_case(&{ let java_argument = jcall!(({ let java_field = jcall!(ABToGBUtil::ABToGBUtil::getInstance()).abCanvas.clone(); java_field })).getKeyName(code.clone()); java_argument }) {
                    return Some(true);
                }
            None
            })) {
                Ok(java_return) => java_return,
                Err(unmapped) => {
            let unmapped: String = crate::java::lang::Exception::java_panic_message(&unmapped);

                None
                }
            };
        if let Some(java_return) = java_try_result { return java_return; }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn beginLinkedPress(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut sourceName: String, mut targetName: String, mut pointerId: i32, mut slots: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut sourceSlot: i32, mut targetSlot: i32) -> bool {
        if ({ let java_value = !jcall!(self.pressedPoints).containsKey(crate::java_into_object(pointerId.clone())); java_value }) || !jcall!(self.touchPoints).containsKey(crate::java_into_object(pointerId.clone())) {
            return false;
        }
        let mut sources: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), sourceName.clone(), sources.clone());
        let mut targets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), targetName.clone(), targets.clone());
        for index in (0..={ let java_bound = jcall!(sources).size() - 1; java_bound }).rev() {
            let mut source: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(sources).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(source)) }; java_value }) || !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(source)) } || !({ let java_field = jcall!(source).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }); java_value }) || !{ let java_arguments = (source.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.pressedPoints).get(crate::java_into_object(pointerId.clone()))),); self.inside(java_arguments.0, java_arguments.1) }; java_value }) || !{ let java_arguments = (source.clone(), crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>>(jcall!(self.touchPoints).get(crate::java_into_object(pointerId.clone()))),); self.inside(java_arguments.0, java_arguments.1) } {
                continue;
            }
            {
                let java_list = (targets).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) }; java_value }) || !(({ let java_value = jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(target.clone())); java_value }) || jcall!(({ let java_field = jcall!(target).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(source.clone()))) {
                    continue;
                }
                jcall!(self.linkedPresses).push(LinkedPress::new(slots.clone(), sourceSlot.clone(), targetSlot.clone(), self.releasedGroups.clone()));
                jcall!(self.releasedGroups).put(crate::java_into_object(sourceName.clone()), crate::java::lang::JavaSelf::java_box_reference(source.clone()));
                jcall!(self.releasedGroups).put(crate::java_into_object(targetName.clone()), crate::java::lang::JavaSelf::java_box_reference(target.clone()));
                slots[(sourceSlot) as usize] = source.clone();
                slots[(targetSlot) as usize] = target.clone();
                return true;
                }
            }
            return false;
        }
        return false;
    }
    

    pub fn endLinkedPress(&mut self) {
        let mut saved: Option<Rc<RefCell<LinkedPress>>> = jcall!(self.linkedPresses).pop();
        jcall!(saved).slots[(({ let java_field = jcall!(saved).sourceSlot.clone(); java_field })) as usize] = { let java_value = (({ let java_field = jcall!(saved).previousSource.clone(); java_field })).clone(); java_value }.clone();
        jcall!(saved).slots[(({ let java_field = jcall!(saved).targetSlot.clone(); java_field })) as usize] = { let java_value = (({ let java_field = jcall!(saved).previousTarget.clone(); java_field })).clone(); java_value }.clone();
        jcall!(self.releasedGroups).clear();
        jcall!(self.releasedGroups).putAll(({ let java_field = jcall!(saved).previousPicks.clone(); java_field }).clone());
    }
    

    // throws Exception
    pub fn pickPressedGroup(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut group: String, mut button: String) -> bool {
        if !self.pointerDown1(button.clone()) {
            return false;
        }
        {
            let java_iterable = (jcall!(self.pressedPoints).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut start: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_arguments = (scene.clone(), game.clone(), group.clone(), { let java_argument = jcall!(start).getX(); java_argument }, { let java_argument = jcall!(start).getY(); java_argument },); self.pickGroupAt(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) } {
                return true;
            }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn pickGroupAt(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut group: String, mut x: i32, mut y: i32) -> bool {
        let mut objects: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), group.clone(), objects.clone());
        if jcall!(objects).isEmpty() {
            jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(game.clone()), group.clone(), objects.clone());
        }
        let mut rectangles: Option<Rc<RefCell<RectangleCollisionUtil>>> = RectangleCollisionUtil::getInstance();
        for index in (0..={ let java_bound = jcall!(objects).size() - 1; java_bound }).rev() {
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(objects).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = ({ let java_value = ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(anyType)) }; java_value }) && { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(anyType).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) }; java_value }) && ({ let java_value = { let java_receiver = rectangles.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(anyType)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(anyType)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(anyType)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(anyType)) }; java_argument }, { let java_argument = self.groupCoordinate(anyType.clone(), x.clone(), true); java_argument }, self.groupCoordinate(anyType.clone(), y.clone(), false),); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result }; java_value }); java_value }) && (({ let java_value = !jcall!(self.releasedGroups).containsKey(crate::java_into_object(group.clone())); java_value }) || ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.releasedGroups).get(crate::java_into_object(group.clone()))))) }; java_value }) < { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(anyType)) }) {
                jcall!(self.releasedGroups).put(crate::java_into_object(group.clone()), crate::java::lang::JavaSelf::java_box_reference(anyType.clone()));
            }
        }
        return jcall!(self.releasedGroups).containsKey(crate::java_into_object(group.clone()));
    }
    

    pub fn groupPick(&mut self, mut group: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>(jcall!(self.releasedGroups).get(crate::java_into_object(group.clone())));
    }
    

    pub fn endGroupPick(&mut self, mut group: String) {
        jcall!(self.releasedGroups).remove(crate::java_into_object(group.clone()));
    }
    

    // throws Exception
    pub fn deleteGroupPick(&mut self, mut group: String) -> bool {
        if !jcall!(self.releasedGroups).containsKey(crate::java_into_object(group.clone())) {
            return false;
        }
        let mut picked: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.releasedGroups).get(crate::java_into_object(group.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
        if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(picked)) } {
            jcall!(picked).setDestroyed(true);
        }
        return true;
    }
    

    // throws Exception
    pub fn pickAt(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut x: i32, mut y: i32) -> i32 {
        let mut rectangles: Option<Rc<RefCell<RectangleCollisionUtil>>> = RectangleCollisionUtil::getInstance();
        let mut selected: i32 = -1;
        let mut top: i32 = i32::MIN.clone();
        for i in (0..={ let java_bound = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }) - 1; java_bound }).rev() {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); self.layerVisible(java_arguments.0) }; java_value }) && (selected < 0 || ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }) > top); java_value }) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) && ({ let java_value = { let java_receiver = rectangles.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = jcall!(layer).hitTop(); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }; java_argument }, { let java_argument = jcall!(layer).hitBottom(); java_argument }, { let java_argument = self.groupCoordinate(layer.clone(), x.clone(), true); java_argument }, self.groupCoordinate(layer.clone(), y.clone(), false),); let java_result = jcall!(java_receiver).isInside(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); java_result }; java_value }) {
                selected = i.clone();
                top = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }).clone(); java_value };
            }
        }
        return selected.clone();
    }
    

    // throws Exception
    pub fn selectedLayers(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut name: String, mut node: i32) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>> {
        let mut layers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), name.clone(), layers.clone());
        jcall!(self.picks(node.clone())).restrict(layers.clone());
        return jcall!(layers).toArray(vec![None; (0) as usize]);
    }
    

    pub fn picks(&mut self, mut node: i32) -> Option<Rc<RefCell<GDInstanceSelection>>> {
        if !jcall!(self.instancePicks).containsKey(crate::java_into_object(node.clone())) {
            jcall!(self.instancePicks).put(crate::java_into_object(node.clone()), crate::java::lang::JavaSelf::java_box_reference(GDInstanceSelection::new()));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDInstanceSelection>>>>(jcall!(self.instancePicks).get(crate::java_into_object(node.clone())));
    }
    

    pub fn isPicked(&mut self, mut node: i32, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.picks(node.clone())).includes(layer.clone());
    }
    

    // throws Exception
    pub fn pickedLayer(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut name: String, mut node: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        let mut candidates: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        jcall!(self.variables).collect(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), name.clone(), candidates.clone());
        {
            let java_list = (candidates).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if self.isPicked(node.clone(), layer.clone()) {
                return layer.clone();
            }
            }
        }
        panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("No selected instance of "), name))));
    }
    

    pub fn finishFrame(&mut self) {
        jcall!(self.cancelledDrags).clear();
        jcall!(self.relativePointer).finishFrame();
        jcall!(self.nearestByNode).clear();
        {
            let java_iterable = (jcall!(self.instancePicks).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut selection: Option<Rc<RefCell<GDInstanceSelection>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(selection).reset();
            }
        }
        self.touchStarted = false;
        jcall!(self.touchStarts).clear();
        jcall!(self.touchEnds).clear();
        jcall!(self.dropped).clear();
        jcall!(self.eventNumbers).clear();
        jcall!(self.clickStarts).clear();
        jcall!(self.clickEnds).clear();
        self.clickedObject = String::from("");
        self.resumed = false;
        jcall!(self.pressed).clear();
        jcall!(self.released).clear();
        jcall!(self.releasedControllers).clear();
        jcall!(self.controllerPresses).clear();
        jcall!(self.controllerReleases).clear();
        self.sceneStarted = false;
    }
    

    pub fn setLoopIndex(&mut self, mut key: String, mut index: i32) {
        jcall!(self.eventNumbers).put(crate::java_into_object(key.clone()), crate::java_into_object(((index) as f64)));
    }
    

    pub fn eventNumber(&mut self, mut key: String) -> i32 {
        return (({ let receiver = jcall!(self.eventNumbers).getOrDefault(key.clone(), 0.0); receiver }).unwrap() as i32);
    }
    

    pub fn structureNumber(&mut self, mut array: String, mut index: String, mut key: String) -> i32 {
        let mut path: String = format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", array, String::from("[")), self.eventNumber(index.clone())), String::from("].")), key);
        return (({ let java_argument = jcall!(self.structureStrings).getOrDefault(path.clone(), String::from("0")); java_argument }.parse::<f64>().unwrap()) as i32);
    }
    

    // throws Exception
    pub fn readText(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: String) -> String {
        return jcall!(GDInstructionOperands::new(scene.clone(), game.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>)).text(expression.clone());
    }
    

    // throws Exception
    pub fn readColor(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: String) -> i32 {
        return 0xff000000_u32 as i32 | ({ let java_value = GDRichText::rgb(self.readText(scene.clone(), game.clone(), expression.clone())); java_value });
    }
    

    // throws Exception
    pub fn readNumber(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: String) -> i32 {
        return ((self.readDecimal(scene.clone(), game.clone(), expression.clone())) as i32);
    }
    

    // throws Exception
    pub fn readDecimal(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: String) -> f64 {
        return jcall!(GDInstructionOperands::new(scene.clone(), game.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>)).number(expression.clone());
    }
    

    // throws Exception
    pub fn repeatExtensionCount(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut argument: String) -> i32 {
        let mut operands: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>> = GDInstructionOperands::new(scene.clone(), game.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>);
        let mut args: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = (if argument.is_empty() { vec![None; (1) as usize] } else { vec![crate::java_into_object(String::from("")), crate::java_into_object(jcall!(operands).number(argument.clone()))] });
        jcall!(expression).processExtensionParams(args.clone(), vec![0; ((args.len() as i32)) as usize], vec![0_i64; ((args.len() as i32)) as usize], vec![0.0_f32; ((args.len() as i32)) as usize]);
        return crate::java::lang::Number::java_number_int(&(((jcall!(expression).getReturnValue()).clone() /* as Number */)));
    }
    

    // throws Exception
    pub fn repeatCount(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut expression: String) -> i32 {
        return ((jcall!(GDInstructionOperands::new(scene.clone(), game.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDInstructionOperands::GDInstructionOperandsDyn>>)).number(expression.clone())) as i32);
    }
    

    // throws Exception
    pub fn sineMotion(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behavior: String, mut x: f64, mut y: f64, mut horizontal: f64, mut vertical: f64, mut speedX: f64, mut speedY: f64, mut phaseX: f64, mut phaseY: f64, mut elapsed: i64) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) || !self.enabled(layer.clone(), behavior.clone()) {
                continue;
            }
            if !jcall!(self.oscillations).containsKey(layer.clone()) {
                let mut initial: bool = x == 0.0 && y == 0.0;
                { let java_receiver = self.oscillations.clone(); let java_arguments = (layer.clone(), vec![(if initial { ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as f64) } else { x.clone() }), (if initial { ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as f64) } else { y.clone() }), phaseX.clone(), phaseY.clone()],); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            }
            let mut location: Vec<f64> = jcall!(self.oscillations).get(layer.clone());
            let mut left: i32 = (if horizontal == 0.0 { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() } else { ((((location[(0) as usize] + ((((location[(2) as usize].clone()) as f64).to_radians()) as f64).cos() * horizontal) as f64).round() as i64) as i32) });
            let mut top: i32 = (if vertical == 0.0 { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() } else { ((((location[(1) as usize] + ((((location[(3) as usize].clone()) as f64).to_radians()) as f64).sin() * vertical) as f64).round() as i64) as i32) });
            { let java_arguments = (left.clone(), top.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(layer).updateGDObject(0_i64.clone());
            location[(2) as usize] = (location[(2) as usize] + speedX * ((elapsed) as f64) * 0.001) % 360.0;
            location[(3) as usize] = (location[(3) as usize] + speedY * ((elapsed) as f64) * 0.001) % 360.0;
        }
    }
    

    // throws Exception
    pub fn attached(&mut self, mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = jcall!(self.attachments).containsKey(child.clone()) && match (&({ let java_field = jcall!(jcall!(self.attachments).get(child.clone())).base.clone(); java_field }), &base) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(base)) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn stick(&mut self, mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !match (&child, &base) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.attachments).put(child.clone(), Attachment::new(child.clone(), base.clone()));
        }
    }
    

    pub fn unstick(&mut self, mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.attachments).remove(child.clone());
    }
    

    // throws Exception
    pub fn updateAttachments(&mut self) {
        if !jcall!(self.attachments).isEmpty() {
            {
                let java_iterable = (jcall!(self.attachments).keySet()).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                let mut attachment: Option<Rc<RefCell<Attachment>>> = jcall!(self.attachments).get(child.clone());
                if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(child)) }; java_value }) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(({ let java_field = jcall!(attachment).base.clone(); java_field }))) } {
                    jcall!(attachment).apply(child.clone());
                }
                }
            }
        }
    }
    

    pub fn registerPlacementDepth(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut logicalDepth: i32, mut zeroDefault: bool) {
        let mut layer: String = ({ let java_field = jcall!(anyType).as_GDObject_mut().gdLayerName.clone(); java_field }).clone();
        let mut offset: i32 = ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) - logicalDepth;
        jcall!(anyType).as_GDObject_mut().placementDepthBase = offset.clone();
        jcall!(self.depthOffsets).put(crate::java_into_object(layer.clone()), crate::java_into_object(offset.clone()));
        let mut next: i32 = (if zeroDefault { offset.clone() } else { (if (({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) == i32::MAX) { i32::MAX.clone() } else { ({ let java_field = jcall!(anyType).as_GDObject_mut().zOrder.clone(); java_field }) + 1 }) });
        if ({ let java_value = !jcall!(self.creationDepths).containsKey(crate::java_into_object(layer.clone())); java_value }) || next > crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.creationDepths).get(crate::java_into_object(layer.clone()))) {
            jcall!(self.creationDepths).put(crate::java_into_object(layer.clone()), crate::java_into_object(next.clone()));
        }
    }
    

    pub fn layerDepthOffset(&mut self, mut layer: String) -> i32 {
        return { let java_receiver = self.depthOffsets.clone(); let java_arguments = (layer.clone(), (if layer.is_empty() { 200 } else { 0 }),); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result };
    }
    

    pub fn creationDepth(&mut self, mut layer: String) -> i32 {
        return { let java_receiver = self.creationDepths.clone(); let java_arguments = (layer.clone(), self.layerDepthOffset(layer.clone()),); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result };
    }
    

    // throws Exception
    pub fn sortByY(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut depth: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().placementDepthBase.clone(); java_field }) + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
        if depth != { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) } {
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = depth.clone();
            { let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, depth.clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            self.updateDepth(layer.clone());
        }
    }
    

    // throws Exception
    pub fn updateDepth(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !self.initialDepthChecked {
            self.initialDepthPending = true;
        }
        { let java_arguments = (layer.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::update(jcall!(self.layerManager), java_arguments.0) };
    }
    

    // throws Exception
    pub fn initializeDepthOrder(&mut self) {
        let mut count: i32 = { let java_arguments = (); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::getSize(jcall!(self.layerManager)) };
        if count == 0 {
            return;
        }
        let mut previous: i32 = i32::MAX.clone();
        for i in (0..count) {
            if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn, _>(&(jcall!(self.layerManager).getLayerAt(i.clone()))).is_some() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>> = (jcall!(self.layerManager).getLayerAt(i.clone())).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(item)) }) > previous {
                    { let java_arguments = (item.clone(),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::update(jcall!(self.layerManager), java_arguments.0) };
                } else {
                    previous = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(item)) }).clone(); java_value };
                }
            }
        }
        self.initialDepthChecked = true;
        self.initialDepthPending = false;
    }
    

    // throws Exception
    pub fn update(&mut self, mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>) {
        if !jcall!(self.shadows).isEmpty() {
            let mut trails: Option<Rc<RefCell<dyn crate::java::util::Iterator::Iterator>>> = jcall!(jcall!(self.shadows).values()).iterator();
            while jcall!(trails).hasNext() {
                if jcall!(jcall!(trails).next()).expired() {
                    jcall!(trails).remove();
                }
            }
        }
        if self.initialDepthPending {
            self.initializeDepthOrder();
        }
        self.resumeDueCalls();
        jcall!(self.tweens).update(self.sceneMillis.clone());
        self.finishDragReturns();
        let mut now: i64 = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64);
        for i in (0..={ let java_bound = jcall!(self.fades).size() - 1; java_bound }).rev() {
            if jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Fade>>>>(jcall!(self.fades).get(i.clone()))).step(now.clone()) {
                jcall!(self.fades).removeIndex(i);
            }
        }
        let mut response: Option<Rc<RefCell<Response>>> = None;
        while !crate::java::lang::JavaSelf::java_is_null(&(({ response = { let java_value = (jcall!(self.responses).poll()).clone(); java_value }; response.clone() }))) {
            if ({ let java_field = jcall!(response).generation.clone(); java_field }) == self.generation {
                jcall!(self.variables).set(crate::java::lang::JavaSelf::java_box_reference(scene.clone()), ({ let java_field = jcall!(response).destination.clone(); java_field }).clone(), crate::java_into_object(({ let java_field = jcall!(response).body.clone(); java_field }).clone()));
                {
                    let java_iterable = (({ let java_field = jcall!(response).continuation.clone(); java_field })).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut action: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    jcall!(action).process();
                    }
                }
            }
        }
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn channel5(&mut self, mut game: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>>>, mut index: i32, mut action: String, mut volume: i32, mut seconds: f64) {
        if (String::from("FadeMusicVolume") == action.clone()) || (String::from("FadeSoundVolume") == action.clone()) {
            let mut channels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> = (if (String::from("FadeSoundVolume") == action.clone()) { ({ let java_field = jcall!(game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone() } else { ({ let java_field = jcall!(game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone() });
            if !jcall!(channels).containsKey(crate::java_into_object(index.clone())) {
                return;
            }
            for j in (0..={ let java_bound = jcall!(self.fades).size() - 1; java_bound }).rev() {
                let mut current: Option<Rc<RefCell<Fade>>> = { let java_object = (jcall!(self.fades).get(j.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Fade>>>>().cloned().expect("ClassCastException")) };
                if match (&({ let java_field = jcall!(current).channels.clone(); java_field }), &channels) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && ({ let java_field = jcall!(current).index.clone(); java_field }) == index {
                    jcall!(self.fades).removeIndex(j);
                }
            }
            let mut fade: Option<Rc<RefCell<Fade>>> = Fade::new(channels.clone(), index.clone(), volume.clone(), (((seconds * 1000.0)) as i64));
            if !{ let java_receiver = fade.clone(); let java_arguments = ((std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64),); let java_result = jcall!(java_receiver).step(java_arguments.0); java_result } {
                jcall!(self.fades).add(crate::java::lang::JavaSelf::java_box_reference(fade.clone()));
            }
            return;
        }
        let mut music: bool = (String::from("PauseMusicChannel") == action.clone()) || (String::from("ResumeMusicChannel") == action.clone());
        let mut sound: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>> = jcall!(((if music { ({ let java_field = jcall!(game).as_GDGlobals_mut().musicChannels.clone(); java_field }).clone() } else { ({ let java_field = jcall!(game).as_GDGlobals_mut().soundChannels.clone(); java_field }).clone() }))).get(index.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(sound)) {
            return;
        }
        if (String::from("PauseSoundCanal") == action.clone()) || (String::from("PauseMusicChannel") == action.clone()) {
            if !({ let java_field = jcall!(sound).paused.clone(); java_field }) {
                jcall!(({ let java_field = jcall!(sound).player.clone(); java_field })).stop();
                jcall!(sound).paused = true;
            }
        } else if ({ let java_field = jcall!(sound).paused.clone(); java_field }) {
            let mut pausedAt: i64 = jcall!(({ let java_field = jcall!(sound).player.clone(); java_field })).getMediaTime();
            if pausedAt > 0_i64 {
                jcall!(({ let java_field = jcall!(sound).player.clone(); java_field })).setMediaTime(pausedAt.clone());
                jcall!({ let receiver = jcall!(({ let java_field = jcall!(sound).player.clone(); java_field })).getPlayerP(); receiver }).start();
            } else {
                jcall!(({ let java_field = jcall!(sound).player.clone(); java_field })).start();
            }
            jcall!(sound).paused = false;
        }
    }
    

    pub fn effects(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>> {
        if !jcall!(self.effects).containsKey(layer.clone()) {
            jcall!(self.effects).put(layer.clone(), HashMap::new());
        }
        return jcall!(self.effects).get(layer.clone());
    }
    

    // throws Exception
    pub fn deleteStorage(&mut self, mut name: String, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) {
        let mut storageFile: Option<Rc<RefCell<JSONPersistance>>> = JSONPersistance::new(name.clone());
        jcall!(storageFile).loadAll(client.clone());
        jcall!(storageFile).deleteAll(client.clone());
        self.unloadStorage(name.clone());
    }
    

    pub fn unloadStorage(&mut self, mut name: String) {
        jcall!(self.storage).remove(crate::java_into_object(name.clone()));
    }
    

    // throws Exception
    pub fn storeValue(&mut self, mut name: String, mut record: Option<Rc<RefCell<JSONObject>>>, mut path: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) {
        let mut parent: Option<Rc<RefCell<JSONObject>>> = record.clone();
        let mut begin: i32 = 0;
        let mut slash: i32 = path.find('/').map(|index| index as i32).unwrap_or(-1);
        while slash >= 0 {
            let mut key: String = path[(begin) as usize..(slash) as usize].to_string();
            if !jcall!(parent).has(key.clone()) {
                jcall!(parent).put_String_Any(key.clone(), crate::java::lang::JavaSelf::java_box_reference(JSONObject::new()));
            }
            parent = { let java_value = (jcall!(parent).getJSONObject(key.clone())).clone(); java_value };
            begin = slash + 1;
            slash = { let java_value = ({ let java_from = (begin).max(0) as usize; path.get(java_from..).and_then(|java_rest| java_rest.find('/')).map(|index| (index + java_from) as i32).unwrap_or(-1) }).clone(); java_value };
        }
        let mut key: String = path[(begin.clone()) as usize..].to_string();
        if ({ let java_value = jcall!(parent).has(key.clone()); java_value }) && !((jcall!(parent).get(key.clone())).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::json::me::JSONObject::JSONObject>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::json::me::JSONObject::JSONObject>>>>().is_some_and(Option::is_some))) {
            jcall!(parent).put_String_Any(key.clone(), value.clone());
        } else {
            if !jcall!(parent).has(key.clone()) {
                jcall!(parent).put_String_Any(key.clone(), crate::java::lang::JavaSelf::java_box_reference(JSONObject::new()));
            }
            jcall!({ let receiver = jcall!(parent).getJSONObject(key.clone()); receiver }).put_String_Any(String::from("value"), value.clone());
        }
        jcall!(JSONPersistance::new(name.clone())).save(client.clone(), jcall!(record).toString());
        self.refreshStorage(name.clone(), record.clone());
    }
    

    pub fn refreshStorage(&mut self, mut name: String, mut record: Option<Rc<RefCell<JSONObject>>>) {
        if jcall!(self.storage).containsKey(crate::java_into_object(name.clone())) {
            jcall!(self.storage).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(record.clone()));
        }
    }
    

    // throws Exception
    pub fn load(&mut self, mut name: String, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut cache: bool) -> Option<Rc<RefCell<JSONObject>>> {
        if !cache && jcall!(self.storage).containsKey(crate::java_into_object(name.clone())) {
            return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<JSONObject>>>>(jcall!(self.storage).get(crate::java_into_object(name.clone())));
        }
        let mut persistence: Option<Rc<RefCell<JSONPersistance>>> = JSONPersistance::new(name.clone());
        jcall!(persistence).loadAll(client.clone());
        let mut json: String = jcall!(persistence).getJSONAsString();
        let mut result: Option<Rc<RefCell<JSONObject>>> = (if json.is_empty() { JSONObject::new() } else { { let java_object = (jcall!(JSONTokener::new(json.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::json::me::JSONTokener::JSONTokenerDyn>>)).nextValue()).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<JSONObject>>>>().expect("ClassCastException").clone() }) } });
        if cache {
            jcall!(self.storage).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(result.clone()));
        }
        return result.clone();
    }
    

    pub fn request(&mut self, mut url: String, mut body: String, mut method: String, mut contentType: String, mut result: String, mut error: String, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>) {
        let mut token: i32 = self.generation.clone();
        let mut worker: Option<Rc<RefCell<Thread>>> = Thread::new2(GDInstructionStateAnonymous1::new(self as *const Self as *mut Self, None, url.clone(), method.clone(), contentType.clone(), body.clone(), token.clone(), result.clone(), continuation.clone(), error.clone()), String::from("GD request"));
        jcall!(worker).setDaemon(true);
        jcall!(worker).start();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDInstructionState ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            dialogue: None,
            layerManager: None,
            variables: None,
            quests: None,
            layerTimeScale: None,
            cameraZooms: None,
            dungeonLayers: None,
            cameraAngles: None,
            cameraX: None,
            cameraY: None,
            originalColors: None,
            effects: None,
            storage: None,
            down: None,
            pressed: None,
            released: None,
            releasedControllers: None,
            voiceRecognition: None,
            controllerPresses: None,
            controllerReleases: None,
            heldButtons: None,
            controllerDown: None,
            sceneStarted: false,
            fades: None,
            responses: None,
            heldEvents: None,
            opened: false,
            resumed: false,
            touchStarted: false,
            attracted: None,
            curves: None,
            swipe: None,
            objectSwipe: None,
            touchStarts: None,
            touchEnds: None,
            layerListMap: None,
            touchPoints: None,
            structureStrings: None,
            clickedObject: String::new(),
            pressedPoints: None,
            clickStarts: None,
            clickEnds: None,
            layersVisible: None,
            disabledBehaviors: None,
            bombCandidates: None,
            stacks: None,
            flipNames: None,
            spritePoints: None,
            reflections: None,
            pressedButton: 0,
            pressNumber: 0_i64,
            randomIndex: 0,
            selectorStart: 0_i64,
            switches: None,
            previousSwitches: None,
            selectedTool: String::new(),
            shadows: None,
            panelControls: None,
            eventForces: None,
            joystickPads: None,
            stickAngles: None,
            touchSticks: None,
            idlePoint: None,
            dialogs: None,
            titleClicks: None,
            orbits: None,
            sceneFractions: None,
            eventNumbers: None,
            groupCamera: false,
            drags: None,
            dropped: None,
            dragOrigins: None,
            dragReturns: None,
            cancelledDrags: None,
            spawners: None,
            linkMotion: None,
            sliderValues: None,
            sliderMaximum: None,
            viewControls: None,
            controlPointers: None,
            sampledX: 0,
            sampledY: 0,
            sampledColor: 0,
            sampled: false,
            strokeLayers: None,
            strokeBackground: 0,
            displayImageUnavailable: false,
            noise: None,
            fieldPaths: None,
            noiseFrequencies: None,
            noiseOctaves: None,
            noisePersistence: None,
            noiseLacunarity: None,
            rayX: 0.0,
            rayY: 0.0,
            rayZ: 0.0,
            rayDX: 0.0,
            rayDY: 0.0,
            rayDZ: 0.0,
            intersectionX: 0.0,
            intersectionY: 0.0,
            hasViewRay: false,
            cameraPitch: 0.0,
            cameraYaw: 0.0,
            relativePointer: None,
            timeScale: 0.0,
            dialogueDelta: 0.0,
            orientationListening: false,
            orientationAvailable: false,
            orientationFromDevice: false,
            alpha: 0.0,
            beta: 0.0,
            gamma: 0.0,
            saves: None,
            flock: None,
            vibration: None,
            sceneMillis: 0_i64,
            objectTimers: None,
            tweens: None,
            cursorSampleFrame: 0_i64,
            lastCursorMotion: 0_i64,
            cursorX: 0,
            cursorY: 0,
            movedCursor: false,
            deferred: None,
            timerStarts: None,
            pausedTimers: None,
            sceneRemainder: 0.0,
            layerRemainders: None,
            layerDeltas: None,
            frameTimes: None,
            framesPerSecond: 0.0,
            frameIndex: 0_i64,
            generation: 0,
            lights: None,
            topDown: None,
            roomCamera: None,
            unitSelection: None,
            sliderNumbers: None,
            paths: None,
            navigation: None,
            flashes: None,
            platforms: None,
            hedgehog: None,
            worlds: None,
            jointConnectors: None,
            externalX: 0,
            externalY: 0,
            worldImages: None,
            followedViews: None,
            followLimits: None,
            lastPressedCode: 0,
            keySeen: false,
            polledLetters: 0,
            controllerNames: None,
            controllerButtons: None,
            lastButtonIds: None,
            stickPositions: None,
            pollsSpace: false,
            pollsControl: false,
            releasedGroups: None,
            linkedPresses: None,
            nearestByNode: None,
            instanceRandom: None,
            instancePicks: None,
            oscillations: None,
            attachments: None,
            depthOffsets: None,
            creationDepths: None,
            initialDepthPending: false,
            initialDepthChecked: false,
        }
    }
}

// The SwipeGesture extension tracks a single left button or touch in scene time.
pub struct Swipe {
    pub enabled: bool,
    pub active: bool,
    pub pointer: i32,
    pub start: i64,
    pub end: i64,
    pub endFrame: i64,
    pub x: i32,
    pub y: i32,
    pub lastX: i32,
    pub lastY: i32,
    pub layer: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Swipe
impl crate::java::lang::JavaCycles::JavaTrace for Swipe {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Swipe {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            enabled: false,
            active: false,
            pointer: 0,
            start: 0_i64,
            end: 0_i64,
            endFrame: 0_i64,
            x: 0,
            y: 0,
            lastX: 0,
            lastY: 0,
            layer: String::new(),
        };
        this.endFrame = ((-1) as i64);
        this.layer = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn begin(&mut self, mut pointer: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut now: i64) {
            if !self.enabled || self.active {
                return;
            }
            self.active = true;
            self.pointer = pointer.clone();
            self.start = now.clone();
            self.x = { let java_value = (jcall!(point).getX()).clone(); java_value };
            self.y = { let java_value = (jcall!(point).getY()).clone(); java_value };
            self.lastX = self.x.clone();
            self.lastY = self.y.clone();
        }
        

        pub fn r#move(&mut self, mut pointer: i32, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>, mut ended: bool, mut now: i64, mut frame: i64) {
            if !self.active || pointer != self.pointer {
                return;
            }
            self.lastX = { let java_value = (jcall!(point).getX()).clone(); java_value };
            self.lastY = { let java_value = (jcall!(point).getY()).clone(); java_value };
            if ended {
                self.active = false;
                self.end = now.clone();
                self.endFrame = frame.clone();
            }
        }
        

        pub fn measure(&mut self, mut expression: String) -> f64 {
            let mut dx: i32 = self.lastX - self.x;
            let mut dy: i32 = self.lastY - self.y;
            let mut length: f64 = ((((dx) as f64).hypot((dy) as f64)) as f64).ceil();
            match expression[(expression.rfind(':').map(|index| index as i32).unwrap_or(-1) + 1) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string()).replace(&(String::from("()")).to_string(), &(String::from("")).to_string()) {
                switch_value if switch_value == String::from("StartPointX") => {
                    return ((self.x) as f64).clone();
                }
                switch_value if switch_value == String::from("StartPointY") => {
                    return ((self.y) as f64).clone();
                }
                switch_value if switch_value == String::from("EndPointX") => {
                    return ((self.lastX) as f64).clone();
                }
                switch_value if switch_value == String::from("EndPointY") => {
                    return ((self.lastY) as f64).clone();
                }
                switch_value if switch_value == String::from("DirectionX") => {
                    return ((dx) as f64).clone();
                }
                switch_value if switch_value == String::from("DirectionY") => {
                    return ((dy) as f64).clone();
                }
                switch_value if switch_value == String::from("DirectionNormX") => {
                    return (if length == 0.0 { ((0) as f64) } else { ((dx) as f64) / length });
                }
                switch_value if switch_value == String::from("DirectionNormY") => {
                    return (if length == 0.0 { ((0) as f64) } else { ((dy) as f64) / length });
                }
                switch_value if switch_value == String::from("Length") => {
                    return length.clone();
                }
                switch_value if switch_value == String::from("Angle") => {
                    return ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
                }
                _ => {
                    panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (expression.clone())));
                }
            }
        }
        

        pub fn average(&mut self, mut diagonal: bool) -> String {
            let mut index: i32 = { let x = (((((self.measure(String::from("Angle")) / ((((if diagonal { 45 } else { 90 }))) as f64) + 0.5) as f64).floor()) as i32)) as i32; let y = ((if diagonal { 8 } else { 4 })) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
            return (if diagonal { vec![String::from("RIGHT"), String::from("DOWN-RIGHT"), String::from("DOWN"), String::from("DOWN-LEFT"), String::from("LEFT"), String::from("UP-LEFT"), String::from("UP"), String::from("UP-RIGHT")][(index) as usize].clone() } else { vec![String::from("RIGHT"), String::from("DOWN"), String::from("LEFT"), String::from("UP")][(index) as usize].clone() });
        }
        

        pub fn value(&mut self, mut function: String, mut now: i64) -> f64 {
            let mut dx: i32 = self.lastX - self.x;
            let mut dy: i32 = self.lastY - self.y;
            match function[(function.rfind(':').map(|index| index as i32).unwrap_or(-1) + 1) as usize..].to_string().replace(&(String::from("this.gdUtil.")).to_string(), &(String::from("")).to_string()) {
                switch_value if switch_value == String::from("StartX") => {
                    return ((self.x) as f64).clone();
                }
                switch_value if switch_value == String::from("StartY") => {
                    return ((self.y) as f64).clone();
                }
                switch_value if switch_value == String::from("EndX") => {
                    return (((if self.active { 0 } else { self.lastX.clone() })) as f64);
                }
                switch_value if switch_value == String::from("EndY") => {
                    return (((if self.active { 0 } else { self.lastY.clone() })) as f64);
                }
                switch_value if switch_value == String::from("DistanceX") => {
                    return (((dx.clone()).abs()) as f64);
                }
                switch_value if switch_value == String::from("DistanceY") => {
                    return (((dy.clone()).abs()) as f64);
                }
                switch_value if switch_value == String::from("Distance") => {
                    return ((((dx) as f64) * ((dx) as f64) + ((dy) as f64) * ((dy) as f64)) as f64).sqrt();
                }
                switch_value if switch_value == String::from("Angle") => {
                    return ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
                }
                switch_value if switch_value == String::from("Duration") => {
                    return (((((if self.active { now.clone() } else { self.end.clone() })) - self.start)) as f64) * 0.001;
                }
                _ => {
                    panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (function.clone())));
                }
            }
        }
        

        pub fn direction(&mut self, mut expected: String) -> bool {
            let mut dx: i32 = self.lastX - self.x;
            let mut dy: i32 = self.lastY - self.y;
            return (expected == (if ({ let java_value = (dx.clone()).abs(); java_value }) > (dy.clone()).abs() { ((if dx < 0 { String::from("Left") } else { String::from("Right") })) } else { ((if dy < 0 { String::from("Up") } else { String::from("Down") })) }));
        }
}

pub struct Orbit {
    pub quantity: f64,
    pub speed: f64,
    pub radiusX: f64,
    pub radiusY: f64,
    pub spin: f64,
    pub angle: f64,
    pub depth: i32,
    pub fillGap: bool,
    pub offsets: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<f64>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Orbit
impl crate::java::lang::JavaCycles::JavaTrace for Orbit {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.offsets, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.offsets);
    }
}


impl Orbit {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            quantity: 0.0,
            speed: 0.0,
            radiusX: 0.0,
            radiusY: 0.0,
            spin: 0.0,
            angle: 0.0,
            depth: 0,
            fillGap: false,
            offsets: None,
        };
        this.offsets = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        // throws Exception
        pub fn animate(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut center: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut seconds: f64) {
            let mut children: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field }))) }; java_bound }) {
                let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(factory).instances.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                if ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(child)) }; java_value }) && jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(child.clone())) {
                    jcall!(children).add(crate::java::lang::JavaSelf::java_box_reference(child.clone()));
                }
            }
            let mut count: i32 = ((0) as i32).max((((self.quantity) as i32)) as i32);
            let mut changed: bool = count != jcall!(children).size();
            while jcall!(children).size() > count {
                let mut removed: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(children).removeIndex(jcall!(children).size() - 1)).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(removed.clone()));
                jcall!(({ let java_field = jcall!(removed).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })).remove(crate::java::lang::JavaSelf::java_box_reference(center.clone()));
                jcall!(self.offsets).remove(removed.clone());
                jcall!(removed).setDestroyed(true);
            }
            while jcall!(children).size() < count {
                let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_receiver = factory.clone(); let java_arguments = (state.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(center)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(center)) }; java_argument }, ({ let java_field = jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(child.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(center.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
                jcall!(children).add(crate::java::lang::JavaSelf::java_box_reference(child.clone()));
            }
            self.angle = (self.angle + self.speed * seconds) % 360.0;
            for index in (0..count) {
                let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(children).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
                if !jcall!(self.offsets).containsKey(child.clone()) || (changed && self.fillGap) {
                    jcall!(self.offsets).put(child.clone(), 360.0 * (((index + 1)) as f64) / ((count) as f64));
                }
                let mut radians: f64 = ((self.angle + jcall!(self.offsets).get(child.clone())) as f64).to_radians();
                let mut x: i32 = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(center)) }; java_value }) + (((((((({ let java_field = jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) - ({ let java_field = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }))) as f64) * 0.5 + self.radiusX * ((radians.clone()) as f64).cos()) as f64).round() as i64) as i32);
                let mut y: i32 = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(center)) }; java_value }) + (((((((({ let java_field = jcall!(({ let java_field = jcall!(center).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) - ({ let java_field = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }))) as f64) * 0.5 + self.radiusY * ((radians.clone()) as f64).sin()) as f64).round() as i64) as i32);
                let mut z: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(center)) }) + self.depth;
                let mut reorder: bool = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(child)) }) != z;
                { let java_arguments = (x.clone(), y.clone(), z.clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(child), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = z.clone();
                jcall!(child).updateGDObject(0_i64.clone());
                if reorder {
                    jcall!(state).updateDepth(child.clone());
                }
                if self.spin != 0.0 {
                    jcall!(({ let java_field = jcall!(state).eventForces.clone(); java_field })).rotate(child.clone(), self.spin * seconds);
                }
            }
        }
}

pub struct Drag {
    pub layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub behavior: String,
    pub offsetX: i32,
    pub offsetY: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Drag
impl crate::java::lang::JavaCycles::JavaTrace for Drag {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layer, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layer);
    }
}


impl Drag {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut x: i32, mut y: i32) -> Self {
            let mut this = Self {
            layer: None,
            behavior: String::new(),
            offsetX: 0,
            offsetY: 0,
            };
            this.layer = layer.clone();
            this.behavior = behavior.clone();
            this.offsetX = { let java_value = (x - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }).clone(); java_value };
            this.offsetY = { let java_value = (y - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }).clone(); java_value };
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String, mut x: i32, mut y: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, behavior, x, y))))
        }
}

pub struct DragOrigin {
    pub anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>,
    pub behavior: String,
    pub x: i32,
    pub y: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of DragOrigin
impl crate::java::lang::JavaCycles::JavaTrace for DragOrigin {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.anyType, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.anyType);
    }
}


impl DragOrigin {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> Self {
            let mut this = Self {
            anyType: None,
            behavior: String::new(),
            x: 0,
            y: 0,
            };
            this.anyType = { let java_value = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).clone(); java_value }.clone();
            this.behavior = behavior.clone();
            this.x = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }).clone(); java_value };
            this.y = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }).clone(); java_value };
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut behavior: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, behavior))))
        }
}

pub struct OrientationSource {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of OrientationSource
impl crate::java::lang::JavaCycles::JavaTrace for OrientationSource {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl OrientationSource {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn update(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut listening: bool) {
        }
}

pub struct ObjectTimer {
    pub start: i64,
    pub pausedAt: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of ObjectTimer
impl crate::java::lang::JavaCycles::JavaTrace for ObjectTimer {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl ObjectTimer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut now: i64) -> Self {
            let mut this = Self {
            start: 0_i64,
            pausedAt: 0_i64,
            };
        this.pausedAt = ((-1) as i64);
            this.start = now.clone();
            this
        }

        pub fn new(mut now: i64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(now))))
        }
        

        pub fn elapsed(&mut self, mut now: i64) -> i64 {
            return ((if self.pausedAt < 0_i64 { now.clone() } else { self.pausedAt.clone() })) - self.start;
        }
}

pub struct DeferredCall {
    pub due: i64,
    pub action: Option<Rc<RefCell<dyn Runnable>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of DeferredCall
impl crate::java::lang::JavaCycles::JavaTrace for DeferredCall {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.action, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.action);
    }
}


impl DeferredCall {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut due: i64, mut action: Option<Rc<RefCell<dyn Runnable>>>) -> Self {
            let mut this = Self {
            due: 0_i64,
            action: None,
            };
            this.due = due.clone();
            this.action = action.clone();
            this
        }

        pub fn new(mut due: i64, mut action: Option<Rc<RefCell<dyn Runnable>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(due, action))))
        }
}

pub struct LinkedPress {
    pub slots: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>,
    pub sourceSlot: i32,
    pub targetSlot: i32,
    pub previousSource: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub previousTarget: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub previousPicks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of LinkedPress
impl crate::java::lang::JavaCycles::JavaTrace for LinkedPress {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.slots, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.previousSource, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.previousTarget, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.previousPicks, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.slots);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.previousSource);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.previousTarget);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.previousPicks);
    }
}


impl LinkedPress {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut slots: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut sourceSlot: i32, mut targetSlot: i32, mut picks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>) -> Self {
            let mut this = Self {
            slots: Vec::new(),
            sourceSlot: 0,
            targetSlot: 0,
            previousSource: None,
            previousTarget: None,
            previousPicks: None,
            };
            this.slots = slots.clone();
            this.sourceSlot = sourceSlot.clone();
            this.targetSlot = targetSlot.clone();
            this.previousSource = { let java_value = (slots[(sourceSlot) as usize]).clone(); java_value }.clone();
            this.previousTarget = { let java_value = (slots[(targetSlot) as usize]).clone(); java_value }.clone();
            this.previousPicks = HashMap::new1(picks.clone());
            this
        }

        pub fn new(mut slots: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>, mut sourceSlot: i32, mut targetSlot: i32, mut picks: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(slots, sourceSlot, targetSlot, picks))))
        }
}

pub struct Attachment {
    pub base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub dx: i32,
    pub dy: i32,
    pub start: i32,
    pub offset: i32,
    pub baseX: f32,
    pub baseY: f32,
    pub lastX: f32,
    pub lastY: f32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Attachment
impl crate::java::lang::JavaCycles::JavaTrace for Attachment {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
    }
}


impl Attachment {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Self {
            let mut this = Self {
            base: None,
            dx: 0,
            dy: 0,
            start: 0,
            offset: 0,
            baseX: 0.0_f32,
            baseY: 0.0_f32,
            lastX: 0.0_f32,
            lastY: 0.0_f32,
            };
            this.base = base.clone();
            this.start = { let java_value = (((jcall!(({ let java_field = jcall!(base).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32)).clone(); java_value };
            this.baseX = { let java_value = (((0.0001_f32) as f32).max(((({ let java_field = jcall!(({ let java_field = jcall!(base).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f32)).clone(); java_value };
            this.baseY = { let java_value = (((0.0001_f32) as f32).max(((({ let java_field = jcall!(({ let java_field = jcall!(base).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f32)).clone(); java_value };
            this.lastX = this.baseX.clone();
            this.lastY = this.baseY.clone();
            this.offset = { let java_value = (((jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) - this.start).clone(); java_value };
            this.dx = { let java_value = (({ let java_value = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(base).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX()).clone(); java_value };
            this.dy = { let java_value = (({ let java_value = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(base).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY()).clone(); java_value };
            this
        }

        pub fn new(mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut base: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(child, base))))
        }
        

        // throws Exception
        pub fn apply(&mut self, mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
            let mut angle: i32 = ((jcall!(({ let java_field = jcall!(self.base).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32);
            let mut radians: f64 = ((angle - self.start) as f64).to_radians();
            let mut cos: f64 = ((radians.clone()) as f64).cos();
            let mut sin: f64 = ((radians.clone()) as f64).sin();
            let mut sx: f32 = ((0.0001_f32) as f32).max(((({ let java_field = jcall!(({ let java_field = jcall!(self.base).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f32);
            let mut sy: f32 = ((0.0001_f32) as f32).max(((({ let java_field = jcall!(({ let java_field = jcall!(self.base).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f32);
            let mut dx: f64 = ((((self.dx) as f32) * sx / self.baseX) as f64);
            let mut dy: f64 = ((((self.dy) as f32) * sy / self.baseY) as f64);
            if sx != self.lastX || sy != self.lastY {
                jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX *= sx / self.lastX;
                jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY *= sy / self.lastY;
                jcall!(child).updateSize();
                self.lastX = sx.clone();
                self.lastY = sy.clone();
            }
            { let java_arguments = ({ let java_argument = ({ let java_value = jcall!(({ let java_field = jcall!(self.base).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) + ((((dx * cos - dy * sin) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2; java_argument }, { let java_argument = ({ let java_value = jcall!(({ let java_field = jcall!(self.base).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) + ((((dx * sin + dy * cos) as f64).round() as i64) as i32) - ({ let java_field = jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(child)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(child), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().gdObject.clone(); java_field })).setAngle2((((angle + self.offset)) as i16), child.clone());
            jcall!(child).updateGDObject(0_i64.clone());
        }
}

pub struct Fade {
    pub channels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub index: i32,
    pub channel: Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>>,
    pub initial: i32,
    pub target: i32,
    pub start: i64,
    pub duration: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Fade
impl crate::java::lang::JavaCycles::JavaTrace for Fade {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.channels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.channel, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.channels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.channel);
    }
}


impl Fade {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut channels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut index: i32, mut target: i32, mut duration: i64) -> Self {
            let mut this = Self {
            channels: None,
            index: 0,
            channel: None,
            initial: 0,
            target: 0,
            start: 0_i64,
            duration: 0_i64,
            };
        this.start = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64);
            this.channels = channels.clone();
            this.index = index.clone();
            this.channel = { let java_value = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>>>(jcall!(channels).get(crate::java_into_object(index.clone())))).clone(); java_value };
            this.initial = { let java_value = (({ let java_field = jcall!(this.channel).volume.clone(); java_field })).clone(); java_value }.clone();
            this.target = { let java_value = (((0) as i32).max((((100) as i32).min((target) as i32)) as i32)).clone(); java_value };
            this.duration = duration.clone();
            this
        }

        pub fn new(mut channels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut index: i32, mut target: i32, mut duration: i64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(channels, index, target, duration))))
        }
        

        pub fn step(&mut self, mut now: i64) -> bool {
            if !match (&crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<crate::org::allbinary::game::canvas::GDGlobals::Channel>>>>(jcall!(self.channels).get(crate::java_into_object(self.index.clone()))), &self.channel) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return true;
            }
            let mut ratio: f64 = (if self.duration <= 0_i64 { ((1) as f64) } else { ((1) as f64).min((((((0) as i64).max((now - self.start) as i64)) as f64) / ((self.duration) as f64)) as f64) });
            let mut volume: i32 = ((((((self.initial) as f64) + (((self.target - self.initial)) as f64) * ratio) as f64).round() as i64) as i32);
            jcall!(self.channel).setVolume(volume.clone());
            jcall!(self.channel).volumeFraction = 0.0;
            return ratio >= 1.0;
        }
}

pub struct Response {
    pub generation: i32,
    pub destination: String,
    pub body: String,
    pub continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Response
impl crate::java::lang::JavaCycles::JavaTrace for Response {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.continuation, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.continuation);
    }
}


impl Response {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut generation: i32, mut destination: String, mut body: String, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>) -> Self {
            let mut this = Self {
            generation: 0,
            destination: String::new(),
            body: String::new(),
            continuation: Vec::new(),
            };
            this.continuation = continuation.clone();
            this.generation = generation.clone();
            this.destination = destination.clone();
            this.body = body.clone();
            this
        }

        pub fn new(mut generation: i32, mut destination: String, mut body: String, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(generation, destination, body, continuation))))
        }
}

pub struct GDInstructionStateAnonymous1 {
    pub url: String,
    pub method: String,
    pub contentType: String,
    pub body: String,
    pub token: i32,
    pub result: String,
    pub continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>,
    pub error: String,
    pub jouter: *mut GDInstructionState,
    pub jouter_rc: Option<Rc<RefCell<GDInstructionState>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionStateAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionStateAnonymous1 {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.continuation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.continuation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}

impl Runnable for GDInstructionStateAnonymous1 {
    fn run(&mut self) { Self::run(self) }
}

impl GDInstructionStateAnonymous1 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(jouter: *mut GDInstructionState, jouter_rc: Option<Rc<RefCell<GDInstructionState>>>, mut url: String, mut method: String, mut contentType: String, mut body: String, mut token: i32, mut result: String, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>, mut error: String) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            url: String::new(),
            method: String::new(),
            contentType: String::new(),
            body: String::new(),
            token: 0,
            result: String::new(),
            continuation: Vec::new(),
            error: String::new(),
            };
            this.url = url.clone();
            this.method = method.clone();
            this.contentType = contentType.clone();
            this.body = body.clone();
            this.token = token.clone();
            this.result = result.clone();
            this.continuation = continuation.clone();
            this.error = error.clone();
            this
        }

        pub fn new(jouter: *mut GDInstructionState, jouter_rc: Option<Rc<RefCell<GDInstructionState>>>, mut url: String, mut method: String, mut contentType: String, mut body: String, mut token: i32, mut result: String, mut continuation: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>, mut error: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), url, method, contentType, body, token, result, continuation, error))))
        }
        

        pub fn run(&mut self) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let mut connection: Option<Rc<RefCell<HttpURLConnection>>> = (jcall!(URL::new(self.url.clone())).openConnection()).clone();
                match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    jcall!(connection).setConnectTimeout(10000);
                    jcall!(connection).setReadTimeout(15000);
                    { let java_receiver = connection.clone(); let java_arguments = ((if (self.method.chars().count() as i32) == 0 { String::from("GET") } else { self.method.clone() }),); jcall!(java_receiver).setRequestMethod(java_arguments.0); };
                    { let java_receiver = connection.clone(); let java_arguments = (String::from("Content-Type"), (if (self.contentType.chars().count() as i32) == 0 { String::from("application/x-www-form-urlencoded") } else { self.contentType.clone() }),); jcall!(java_receiver).setRequestProperty(java_arguments.0, java_arguments.1); };
                    if ({ let java_value = (self.body.chars().count() as i32) != 0; java_value }) && !String::from("GET").eq_ignore_ascii_case(&{ let java_argument = jcall!(connection).getRequestMethod(); java_argument }) {
                        jcall!(connection).setDoOutput(true);
                        let mut output: Option<Rc<RefCell<dyn crate::java::io::OutputStream::OutputStreamDyn>>> = jcall!(connection).getOutputStream();
                        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                            { let java_receiver = output.clone(); let java_arguments = ({ let java_argument = self.body.bytes().map(|value| value as i8).collect::<Vec<i8>>(); java_argument },); jcall!(java_receiver).as_OutputStream_mut().write_byteArray(java_arguments.0); };
                        })) {
                            Ok(_) => {}
                            Err(error) => std::panic::resume_unwind(error),
                        }
                        { // finally
                            jcall!(output).as_OutputStream_mut().close();
                        }
                    }
                    let mut input: Option<Rc<RefCell<dyn crate::java::io::InputStream::InputStreamDyn>>> = jcall!(connection).getInputStream();
                    match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                        let mut data: Option<Rc<RefCell<crate::java::io::OutputStream::OutputStream>>> = crate::java::io::OutputStream::OutputStream::new();
                        let mut buffer: Vec<i8> = vec![0; (4096) as usize];
                        let mut length: i32 = 0;
                        while ({ length = { let java_value = (jcall!(input).as_InputStream_mut().read1(buffer.clone())).clone(); java_value }; length.clone() }) != -1 {
                            jcall!(data).write3(buffer.clone(), 0, length.clone());
                        }
                        { let java_receiver = (unsafe { &mut *self.jouter }).responses.clone(); let java_arguments = (Response::new(self.token.clone(), self.result.clone(), { let java_argument = jcall!(data).toString(String::from("UTF-8")); java_argument }, self.continuation.clone()),); jcall!(java_receiver).add(java_arguments.0); };
                    })) {
                        Ok(_) => {}
                        Err(error) => std::panic::resume_unwind(error),
                    }
                    { // finally
                        jcall!(input).as_InputStream_mut().close();
                    }
                })) {
                    Ok(_) => {}
                    Err(error) => std::panic::resume_unwind(error),
                }
                { // finally
                    jcall!(connection).disconnect();
                }
            })) {
                Ok(_) => {}
                Err(problem) => {
            let problem: String = crate::java::lang::Exception::java_panic_message(&problem);

                { let java_receiver = (unsafe { &mut *self.jouter }).responses.clone(); let java_arguments = (Response::new(self.token.clone(), self.error.clone(), { let java_argument = jcall!(problem).toString(); java_argument }, self.continuation.clone()),); jcall!(java_receiver).add(java_arguments.0); };
                }
            }
        }
}

pub struct GDInstructionStateAnonymous2 {
    pub action: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>,
    pub jouter: *mut GDInstructionState,
    pub jouter_rc: Option<Rc<RefCell<GDInstructionState>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstructionStateAnonymous2
impl crate::java::lang::JavaCycles::JavaTrace for GDInstructionStateAnonymous2 {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.action, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.action);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}

impl Runnable for GDInstructionStateAnonymous2 {
    fn run(&mut self) { Self::run(self) }
}

impl GDInstructionStateAnonymous2 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(jouter: *mut GDInstructionState, jouter_rc: Option<Rc<RefCell<GDInstructionState>>>, mut action: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            action: None,
            };
            this.action = action.clone();
            this
        }

        pub fn new(jouter: *mut GDInstructionState, jouter_rc: Option<Rc<RefCell<GDInstructionState>>>, mut action: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), action))))
        }
        

        pub fn run(&mut self) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                jcall!(self.action).process();
            })) {
                Ok(_) => {}
                Err(failure) => {
            let failure: String = crate::java::lang::Exception::java_panic_message(&failure);

                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (failure.clone())));
                }
            }
        }
}

