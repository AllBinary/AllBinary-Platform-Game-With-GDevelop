// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayer;
use crate::org::allbinary::game::layer::PathFindingLayerInterface::PathFindingLayerInterface;
use crate::org::allbinary::game::layer::SteeringVisitor::SteeringVisitor;
use crate::org::allbinary::game::layer::WaypointPathRunnable::WaypointPathRunnable;
use crate::org::allbinary::game::layer::WaypointPathRunnableBase::WaypointPathRunnableBase;
use crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer;
use crate::org::allbinary::game::layer::unit::UnitWaypointStrings::UnitWaypointStrings;
use crate::org::allbinary::game::tracking::TrackingEventHandler::TrackingEventHandler;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::math::LayerDistanceUtil::LayerDistanceUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::org::allbinary::thread::PathFindingThreadPool::PathFindingThreadPool;
use crate::org::allbinary::thread::ThreadPool::ThreadPool;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::util::BasicArrayListUtil::BasicArrayListUtil;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDWaypointBehavior::GDWaypointBehavior;
use super::WaypointBase::WaypointBase;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDWaypointBehavior2 {
    pub base: GDWaypointBehavior,
    pub unitWaypointStrings: Option<Rc<RefCell<UnitWaypointStrings>>>,
    pub layerDistanceUtil: Option<Rc<RefCell<LayerDistanceUtil>>>,
    pub pathFindingThreadPool: Option<Rc<RefCell<dyn crate::org::allbinary::thread::ThreadPool::ThreadPoolDyn>>>,
    pub targetWithoutSensors: bool,
    pub sensorRange: i32,
    pub closeRange: i32,
    pub progressTimeDelayHelper: Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>>,
    pub nextUnvisitedPathGeographicMapCellPositionP: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>,
    pub afterNextUnvisitedPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>,
    pub wanderPathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub waypointPathRunnable: Option<Rc<RefCell<WaypointPathRunnableBase>>>,
    pub waitingOnTargetPath: bool,
    pub waitingOnWaypointPath: bool,
    pub targetWithoutCachedPathLayerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>,
    pub buildingSteeringVisitor: Option<Rc<RefCell<BuildingSteeringVisitor>>>,
}

pub static GDWaypointBehavior2_TARGET_DISTANCE: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Target Distance"));
pub static GDWaypointBehavior2_TARGET_LAYER: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Target Layer"));
pub static GDWaypointBehavior2_runningWaypointPathList: crate::JavaStatic<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>> = crate::JavaStatic::new(|| BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>));

impl GDWaypointBehavior2 {
    

    pub fn new_struct(mut ownerAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(ownerAdvancedRTSGameLayer, fakeWaypoint);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut ownerAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) {
        let this: &mut Self = self;
    this.base.init_struct(ownerAdvancedRTSGameLayer.clone(), fakeWaypoint.clone());
        this.unitWaypointStrings = UnitWaypointStrings::getInstance();
        this.layerDistanceUtil = LayerDistanceUtil::getInstance();
        this.pathFindingThreadPool = PathFindingThreadPool::getInstance();
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        this.nextUnvisitedPathGeographicMapCellPositionP = crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        this.afterNextUnvisitedPathGeographicMapCellPosition = crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer::getNullInstance();
        this.buildingSteeringVisitor = BuildingSteeringVisitor::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*this)));
        // super(...) is in the struct literal above
        this.progressTimeDelayHelper = TimeDelayHelper::new(5000).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>);
        this.wanderPathsList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.waypointPathRunnable = WaypointPathRunnable::new();
    }

    pub fn new(mut ownerAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this
    }
    

    pub fn initRange(&mut self, mut weaponRange: i32) {
        { let java_arguments = (weaponRange.clone(),); self.base.initRange(java_arguments.0) };
        self.closeRange = weaponRange.clone();
        self.sensorRange = weaponRange * 4;
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).initRange(self.associatedAdvancedRTSGameLayer.clone(), self.closeRange.clone(), self.sensorRange.clone());
    }
    

    pub fn isRunning(&mut self) -> bool {
        if jcall!(self.waypointPathRunnable).isRunning() {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn processTick(&mut self, mut allBinaryLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>) {
        if match (&self.waypointPathsListP, &crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehavior_DEFAULT.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        if ({ let java_value = !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) && ({ let java_value = jcall!(self.getCurrentGeographicMapCellHistory()).getTotalVisited(); java_value }) > ({ let java_value = jcall!(self.getCurrentGeographicMapCellHistory()).getTotalNotVisited(); java_value }) {
            { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings).VISITED_MOST_OF_THE_PATH.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
        }
        if jcall!(self.waypointPathRunnable).isRunning() {
            if !match (&self.waypointPathsListP, &GDWaypointBehavior2_runningWaypointPathList.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.waypointPathRunnable).setRunning(false);
                if self.waitingOnTargetPath {
                    self.setTargetPath();
                } else if self.waitingOnWaypointPath {
                    { let java_arguments = ({ let java_argument = jcall!(self.waypointPathRunnable).getTargetLayer(); java_argument },); self.setWaypointPath(java_arguments.0) };
                } else {
                    { eprintln!("java.lang.Exception: {}", String::from("Should not happen")); return; }
                }
            } else {
                { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings).RETURNING_AS_WAYPOINT_PATH_LIST.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
                return;
            }
        }
        self.processTargetList();
        if !jcall!(self.waypointPathRunnable).isRunning() {
            self.processWaypoint();
        } else {
            return;
        }
        if !jcall!(self.waypointPathRunnable).isRunning() {
            self.processTargeting();
        } else {
            return;
        }
        if !jcall!(self.waypointPathRunnable).isRunning() {
            self.teleportIfNoProgress();
        } else {
            return;
        }
    }
    

    // throws Exception
    pub fn onEnemyMovement(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        let mut anotherTargetDistance: i32 = jcall!(self.layerDistanceUtil).getDistance((self.associatedAdvancedRTSGameLayer).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>), (layerInterface).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
        if match (&layerInterface, &self.currentTargetLayerInterfaceP) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.setCurrentTargetDistance(anotherTargetDistance.clone());
        } else {
            self.processPossibleTarget(layerInterface.clone(), anotherTargetDistance.clone());
        }
    }
    

    // throws Exception
    pub fn processPossibleTarget(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut anotherTargetDistance: i32) {
        let mut isShorterThanCurrentTargetDistance: bool = self.getCurrentTargetDistance() > anotherTargetDistance;
        let mut isCurrentTargetDestroyed: bool = ({ let java_value = !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) && { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(self.currentTargetLayerInterfaceP)) };
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processPossibleTarget(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), layerInterface.clone(), anotherTargetDistance.clone(), isShorterThanCurrentTargetDistance.clone(), isCurrentTargetDestroyed.clone());
        if ({ let java_value = self.isWaypointListEmptyOrOnlyTargets(); java_value }) && self.isInSensorRange((layerInterface).clone(), anotherTargetDistance.clone()) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processSetTarget(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), layerInterface.clone(), anotherTargetDistance.clone());
            self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
        } else if self.isCloseRange((layerInterface).clone(), anotherTargetDistance.clone()) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processPossibleTargetCloser(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), layerInterface.clone(), anotherTargetDistance.clone());
            self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
        }
    }
    

    // throws Exception
    pub fn teleportIfNoProgress(&mut self) {
        if self.isTrackingWaypoint() {
            if jcall!(self.progressTimeDelayHelper).isTimeTNT() && !match (&self.nextUnvisitedPathGeographicMapCellPositionP, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.associatedAdvancedRTSGameLayer).teleportTo(self.nextUnvisitedPathGeographicMapCellPositionP.clone());
            }
            if jcall!(self.getCompleteTimeDelayHelper()).isTimeTNT() {
                let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = { let erased = ({ let java_arguments = (jcall!(self.currentGeographicMapCellHistoryP).getSize() - 1,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!({ let receiver = jcall!(self.currentGeographicMapCellHistoryP).getTracked(); receiver }), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>) }) };
                jcall!(self.associatedAdvancedRTSGameLayer).teleportTo(geographicMapCellPosition.clone());
            }
        }
    }
    

    // throws Exception
    pub fn updatePathOnTargetMove(&mut self, mut reason: String) {
        let mut currentTargetLayerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>> = self.currentTargetLayerInterfaceP.clone();
        if !match (&currentTargetLayerInterface, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!(((currentTargetLayerInterface).clone() /* as PathFindingLayerInterface */)).getCurrentGeographicMapCellPosition();
            if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return;
            }
            if !match (&self.currentTargetGeographicMapCellPosition, &geographicMapCellPosition) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).targetMovedSoRetarget(self.associatedAdvancedRTSGameLayer.clone());
                { let java_arguments = (crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehavior_DEFAULT.with(Clone::clone).clone(),); self.setWaypointPathsList(java_arguments.0) };
                self.setTarget((currentTargetLayerInterface).clone() /* as PathFindingLayerInterface */);
            } else {
            }
        } else {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
    }
    

    // throws Exception
    pub fn setTarget(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        let mut anotherTargetDistance: i32 = jcall!(self.layerDistanceUtil).getDistance((self.associatedAdvancedRTSGameLayer).clone(), (layerInterface).clone());
        self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
    }
    

    // throws Exception
    pub fn setTargetWithDistance(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut anotherTargetDistance: i32) {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).setTarget(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), layerInterface.clone(), anotherTargetDistance.clone());
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).TARGET.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
        jcall!(self.associatedAdvancedRTSGameLayer).setLoad(0);
        self.setCurrentTargetDistance(anotherTargetDistance.clone());
        self.setCurrentTargetLayerInterface((layerInterface).clone());
        self.setTrackingWaypoint(false);
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.targetListP)) };
        if ({ let java_value = !self.isCloseRange((layerInterface).clone(), anotherTargetDistance.clone()); java_value }) && { let java_arguments = (0, self.currentTargetLayerInterfaceP.clone(),); self.canInsertWaypoint(java_arguments.0, java_arguments.1) } {
            let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition();
            if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return;
            }
            let mut pathFindingLayerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = ((self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */);
            let mut waypoint: Option<Rc<RefCell<WaypointBase>>> = jcall!({ let receiver = jcall!(pathFindingLayerInterface).getWaypointBehavior(); receiver }).getWaypoint();
            let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = jcall!(waypoint).getPathsListFromCacheOnly(geographicMapCellPosition.clone());
            self.setWaypointPathsList(list.clone());
            if match (&self.waypointPathsListP, &jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                self.targetWithoutCachedPathLayerInterface = { let java_value = (self.currentTargetLayerInterfaceP).clone(); java_value }.clone();
            } else if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.waypointPathsListP)) } != 0 {
                self.setTargetPath();
            }
        }
    }
    

    // throws Exception
    pub fn setTargetPath(&mut self) {
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(self.currentTargetLayerInterfaceP)) } {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).setTargetPath(self.associatedAdvancedRTSGameLayer.clone());
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).KILL.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).ORANGE.clone(); java_field }).clone());
                self.clearTarget();
                return;
            }
            if match (&self.currentTargetLayerInterfaceP, &jcall!(self.waypointPathRunnable).getTargetLayer()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))));
                { let java_arguments = (0, self.currentTargetLayerInterfaceP.clone(),); self.insertWaypoint(java_arguments.0, java_arguments.1) };
                { let java_arguments = (self.waypointPathsListP.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
            }
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(&mut self, mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        { let java_arguments = (crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone(),); self.setCurrentPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone(),); self.setNextUnvisitedPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (geographicMapCellPositionBasicArrayList.clone(),); self.base.setGeographicMapCellHistoryPath(java_arguments.0) };
    }
    

    // throws Exception
    pub fn processWaypoint(&mut self) {
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.targetListP)) };
        if size > 0 {
            let mut targetLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.targetListP), java_arguments.0) }).clone() /* as PathFindingLayerInterface */;
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processWaypoint(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), targetLayer.clone(), size.clone());
            if jcall!(targetLayer).isDestroyed() {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).WAYPOINT_DESTROYED_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
                { let java_arguments = (targetLayer.clone(), ({ let java_field = jcall!(self.unitWaypointStrings).WAYPOINT_DESTROYED.clone(); java_field }).clone(),); self.removeWaypoint(java_arguments.0, java_arguments.1) };
            } else {
                let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition();
                if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    return;
                }
                if self.isTrackingWaypoint() {
                    jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processWaypointTracked(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))));
                    if self.visitIfAtMidPoint(geographicMapCellPosition.clone()) {
                        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer.clone(), geographicMapCellPosition.clone());
                    }
                    if ({ let java_value = jcall!(self.currentGeographicMapCellHistoryP).isAllVisited2(); java_value }) && !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        let mut oldWaypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */;
                        jcall!({ let receiver = jcall!({ let receiver = jcall!(oldWaypointLayer).getWaypointBehavior(); receiver }).getWaypoint(); receiver }).visit(self.associatedAdvancedRTSGameLayer.clone());
                        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).ALL_VISITED_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
                        { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings)._ALL_VISITED_SHORT.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
                    }
                } else if match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || self.waypointOverridesAttacking {
                    let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = jcall!({ let receiver = jcall!({ let receiver = jcall!(targetLayer).getWaypointBehavior(); receiver }).getWaypoint(); receiver }).getPathsListFromCacheOnly(geographicMapCellPosition.clone());
                    self.setWaypointPathsList(list.clone());
                    if match (&self.waypointPathsListP, &jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        self.waitingOnWaypointPath = true;
                        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).THINKING.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
                        self.runWaypointPathTask(targetLayer.clone());
                        return;
                    }
                    self.setWaypointPath(targetLayer.clone());
                }
            }
        }
    }
    

    // throws Exception
    pub fn wander(&mut self) {
        if jcall!(self.currentGeographicMapCellHistoryP).isAllVisited2() {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).wander(self.associatedAdvancedRTSGameLayer.clone());
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).WANDERING.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone());
            { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.wanderPathsList)) };
            { let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(self.associatedAdvancedRTSGameLayer).getSurroundingGeographicMapCellPositionList()); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.wanderPathsList), java_arguments.0) };
            { let java_arguments = (self.wanderPathsList.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
        }
        { let java_arguments = ({ let java_argument = self.getCurrentPathGeographicMapCellPosition(); java_argument },); self.visitIfAtMidPoint(java_arguments.0) };
        self.updateCurrentPathGeographicMapCellPosition();
        jcall!(self.associatedAdvancedRTSGameLayer).trackTo(({ let java_field = jcall!(self.unitWaypointStrings).NEXT_PATH_NODE.clone(); java_field }).clone());
    }
    

    pub fn visitIfAtMidPoint(&mut self, mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) -> bool {
        let mut unitLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>> = (self.associatedAdvancedRTSGameLayer).clone();
        if !match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && match (&self.nextUnvisitedPathGeographicMapCellPositionP, &geographicMapCellPosition) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(geographicMapCellPosition).getMidPoint();
            let mut afterNextPoint: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getMidPoint();
            let mut beyondMidPoint: bool = true;
            if ({ let java_value = jcall!(geographicMapCellPosition).getColumn(); java_value }) == jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getColumn() {
            } else if ({ let java_value = jcall!(point).getX(); java_value }) < jcall!(afterNextPoint).getX() {
                if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(unitLayer)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(jcall!(unitLayer)) }; java_value }) < jcall!(point).getX() {
                    beyondMidPoint = false;
                }
            } else {
                if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(unitLayer)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(jcall!(unitLayer)) }; java_value }) > jcall!(point).getX() {
                    beyondMidPoint = false;
                }
            }
            if ({ let java_value = jcall!(geographicMapCellPosition).getRow(); java_value }) == jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getRow() {
            } else if ({ let java_value = jcall!(point).getY(); java_value }) < jcall!(afterNextPoint).getY() {
                if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(unitLayer)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(unitLayer)) }; java_value }) < jcall!(point).getY() {
                    beyondMidPoint = false;
                }
            } else {
                if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(unitLayer)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(unitLayer)) }; java_value }) > jcall!(point).getY() {
                    beyondMidPoint = false;
                }
            }
            if beyondMidPoint {
                return jcall!(self.currentGeographicMapCellHistoryP).visit(geographicMapCellPosition.clone());
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn processTargetList(&mut self) {
        for index in (0..={ let java_bound = ({ let java_value = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.getPossibleTargetList())) }; java_value }) - 1; java_bound }).rev() {
            let mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.getPossibleTargetList()), java_arguments.0) }).clone() /* as PathFindingLayerInterface */;
            if jcall!(layerInterface).isDestroyed() {
                jcall!(self.getPossibleTargetList()).remove(crate::java_into_object(layerInterface.clone()));
            } else {
                self.onEnemyMovement(layerInterface.clone());
            }
        }
        if !match (&self.targetWithoutCachedPathLayerInterface, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.waitingOnTargetPath = true;
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).THINKING_ABOUT_TARGET.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
            { let java_arguments = ((self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */,); self.runWaypointPathTask(java_arguments.0) };
            self.targetWithoutCachedPathLayerInterface = { let java_value = (CollidableDestroyableDamageableLayer::getNullInstance()).clone(); java_value };
        }
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.getPossibleTargetList())) };
    }
    

    // throws Exception
    pub fn processTargeting(&mut self) {
        if ({ let java_value = !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) && (({ let java_value = { let java_arguments = (self.currentTargetLayerInterfaceP.clone(), { let java_argument = self.getCurrentTargetDistance(); java_argument },); self.isInSensorRange(java_arguments.0, java_arguments.1) }; java_value }) || self.isTrackingWaypoint() || self.targetWithoutSensors) {
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(self.currentTargetLayerInterfaceP)) } {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).targetDestroyed(self.associatedAdvancedRTSGameLayer.clone());
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).KILL.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).ORANGE.clone(); java_field }).clone());
                self.clearTarget();
                return;
            }
            let mut dx: i32 = 0;
            let mut dy: i32 = 0;
            let mut associatedAdvancedRTSGameLayer2: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>> = (self.associatedAdvancedRTSGameLayer).clone();
            if self.isTrackingWaypoint() {
                self.updateCurrentPathGeographicMapCellPosition();
                let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(self.nextUnvisitedPathGeographicMapCellPositionP).getMidPoint();
                let mut geographicMapCompositeInterface: Option<Rc<RefCell<dyn GeographicMapCompositeInterface>>> = { let reference = (({ let java_field = jcall!(associatedAdvancedRTSGameLayer2).as_CollidableDestroyableDamageableLayer_mut().allBinaryGameLayerManagerP.clone(); java_field })).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn GeographicMapCompositeInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) };
                let mut geographicMapInterface: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMapDyn>>> = jcall!(geographicMapCompositeInterface).getGeographicMapInterface()[(0) as usize].clone();
                let mut tiledLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryTiledLayer::AllBinaryTiledLayerDyn>>> = { let java_arguments = (); crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMap::SimpleGeographicMapDyn::getAllBinaryTiledLayer(jcall!(geographicMapInterface)) };
                dx = { let java_value = (({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) - jcall!(point).getX(); java_value }) + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(tiledLayer)) }).clone(); java_value };
                dy = { let java_value = (({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) - jcall!(point).getY(); java_value }) + { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(tiledLayer)) }).clone(); java_value };
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processTargeting(self.associatedAdvancedRTSGameLayer.clone(), dx.clone(), dy.clone());
            } else {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer.clone(), dx.clone(), dy.clone());
                dx = { let java_value = (({ let java_value = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(jcall!(associatedAdvancedRTSGameLayer2)) }); java_value }) - (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(self.currentTargetLayerInterfaceP)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(jcall!(self.currentTargetLayerInterfaceP)) })).clone(); java_value };
                dy = { let java_value = (({ let java_value = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(associatedAdvancedRTSGameLayer2)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(associatedAdvancedRTSGameLayer2)) }); java_value }) - (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(self.currentTargetLayerInterfaceP)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(self.currentTargetLayerInterfaceP)) })).clone(); java_value };
            }
            jcall!(self.associatedAdvancedRTSGameLayer).trackToDXY(dx.clone(), dy.clone());
        } else {
            if jcall!(self.associatedAdvancedRTSGameLayer).isShowMoreCaptionStates() {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).STOP.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
            }
            jcall!(self.associatedAdvancedRTSGameLayer).allStop();
        }
    }
    

    // throws Exception
    pub fn updateCurrentPathGeographicMapCellPosition(&mut self) {
        { let java_arguments = ({ let java_argument = self.getCurrentPathGeographicMapCellPosition(); java_argument },); self.setLastPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = ({ let java_argument = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition(); java_argument },); self.setCurrentPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = ({ let java_argument = jcall!(self.currentGeographicMapCellHistoryP).getFirstUnvisited(); java_argument },); self.setNextUnvisitedPathGeographicMapCellPosition(java_arguments.0) };
        self.afterNextUnvisitedPathGeographicMapCellPosition = { let java_value = (jcall!(self.currentGeographicMapCellHistoryP).getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPositionP.clone())).clone(); java_value };
        if !match (&self.getCurrentPathGeographicMapCellPosition(), &self.nextUnvisitedPathGeographicMapCellPositionP) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.progressTimeDelayHelper).setStartTimeTNT();
        }
    }
    

    // throws Exception
    pub fn setWaypointPath(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.waypointPathsListP)) } != 0 {
            self.setCurrentTargetLayerInterface((waypointLayer).clone());
            { let java_arguments = (i32::MAX.clone(),); self.setCurrentTargetDistance(java_arguments.0) };
            { let java_arguments = (self.waypointPathsListP.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
        } else {
            jcall!({ let receiver = jcall!({ let receiver = jcall!(waypointLayer).getWaypointBehavior(); receiver }).getWaypoint(); receiver }).visit(self.associatedAdvancedRTSGameLayer.clone());
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).ALREADY_THERE_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
            { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings)._ALREADY_THERE_SHORT.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
        }
    }
    

    // throws Exception
    pub fn runWaypointPathTask(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        { let java_arguments = (GDWaypointBehavior2_runningWaypointPathList.with(Clone::clone).clone(),); self.setWaypointPathsList(java_arguments.0) };
        if jcall!(self.waypointPathRunnable).isRunning() {
            { eprintln!("java.lang.Exception: {}", String::from("Should never be running here")); return; }
        }
        jcall!(self.waypointPathRunnable).setRunning(true);
        jcall!(self.waypointPathRunnable).setUnitLayer(self.associatedAdvancedRTSGameLayer.clone());
        jcall!(self.waypointPathRunnable).setTargetLayer(waypointLayer.clone());
        { let pool = (self.pathFindingThreadPool).clone(); let task = self.waypointPathRunnable.clone(); let standard = { let value = pool.as_ref().expect("null thread pool").borrow(); (&*value as &dyn std::any::Any).is::<crate::org::allbinary::thread::ThreadPool::ThreadPool>() }; if standard { crate::org::allbinary::thread::ThreadPool::ThreadPool::runTaskWithPriorityOnReference(pool.clone(), task) } else { let result = jcall!(pool).runTaskWithPriority(task); result } };
    }
    

    // throws Exception
    pub fn removeWaypoint(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut reason: String) {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).removeWaypoint(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), waypointLayer.clone(), reason.clone());
        jcall!(self.targetListP).remove(crate::java_into_object(waypointLayer.clone()));
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).removeWaypointList(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior2::GDWaypointBehavior2>(crate::java::lang::JavaSelf::java_self_address(&*self))), self.targetListP.clone());
        if match (&self.currentTargetLayerInterfaceP, &waypointLayer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).removeWaypointClear(self.associatedAdvancedRTSGameLayer.clone());
            self.clearTarget();
        }
    }
    

    // throws Exception
    pub fn clearTarget(&mut self) {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).clearTarget(self.associatedAdvancedRTSGameLayer.clone());
        { let java_arguments = ({ let java_argument = CollidableDestroyableDamageableLayer::getNullInstance(); java_argument },); self.setCurrentTargetLayerInterface(java_arguments.0) };
        self.setTrackingWaypoint(false);
        { let java_arguments = (i32::MAX.clone(),); self.setCurrentTargetDistance(java_arguments.0) };
        { let java_arguments = ({ let java_argument = jcall!(self.associatedAdvancedRTSGameLayer).getTrackingEvent(); java_argument },); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::fireEvent(jcall!(TrackingEventHandler::getInstance()), java_arguments.0) };
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(&mut self) -> bool {
        let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = self.targetListP.clone();
        if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) } == 0 {
            return true;
        }
        for index in (0..={ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) } - 1; java_bound }).rev() {
            let mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).clone() /* as PathFindingLayerInterface */;
            if jcall!(layerInterface).isWaypointListEmptyOrOnlyTargets() {
                return false;
            }
        }
        return true;
    }
    

    pub fn isCloseRange(&mut self, mut layerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>, mut targetDistance: i32) -> bool {
        return targetDistance < self.closeRange + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(layerInterface)) };
    }
    

    pub fn isInSensorRange(&mut self, mut layerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>, mut targetDistance: i32) -> bool {
        return targetDistance < self.sensorRange + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(layerInterface)) };
    }
    

    pub fn getCurrentTargetingStateString(&mut self) -> String {
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(stringBuffer).append(GDWaypointBehavior2_TARGET_LAYER.with(Clone::clone).clone());
            { let java_receiver = stringBuffer.clone(); let java_arguments = (({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone(),); jcall!(java_receiver).append(java_arguments.0); };
            { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getName(jcall!(self.currentTargetLayerInterfaceP)) }; java_argument },); jcall!(java_receiver).append(java_arguments.0); };
            jcall!(stringBuffer).append(String::from(" with"));
            { let java_receiver = stringBuffer.clone(); let java_arguments = (({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone(),); jcall!(java_receiver).append(java_arguments.0); };
            jcall!(stringBuffer).append(GDWaypointBehavior2_TARGET_DISTANCE.with(Clone::clone).clone());
            { let java_receiver = stringBuffer.clone(); let java_arguments = (({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone(),); jcall!(java_receiver).append(java_arguments.0); };
            { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_argument = self.getCurrentTargetDistance(); java_argument },); jcall!(java_receiver).appendint(java_arguments.0); };
        }
        return jcall!(stringBuffer).toString();
    }
    

    // throws Exception
    pub fn addWaypointFromUser(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        if jcall!(advancedRTSGameLayer).isDestroyed() {
            panic!("{:?}", format!("{}: {:?}", "Exception", (format!("{}{}", String::from("Trying to add a dead: "), advancedRTSGameLayer))));
        }
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper(); receiver }).addWaypointFromUser(self.associatedAdvancedRTSGameLayer.clone(), advancedRTSGameLayer.clone());
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.targetListP)) };
        { let java_arguments = (crate::java_into_object(advancedRTSGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.targetListP), java_arguments.0) };
        self.clearTarget();
    }
    

    // throws Exception
    pub fn addBuildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
        if !jcall!({ let receiver = jcall!(self.buildingSteeringVisitor).getList(); receiver }).contains(allbinaryLayer.clone()) {
            jcall!({ let receiver = jcall!(self.buildingSteeringVisitor).getList(); receiver }).add(allbinaryLayer.clone());
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(cellPosition.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!({ let receiver = jcall!(self.buildingSteeringVisitor).getPositionList(); receiver }), java_arguments.0) };
        }
        if !jcall!(self.getSteeringVisitorList()).contains(self.buildingSteeringVisitor.clone()) {
            jcall!(self.getSteeringVisitorList()).add(self.buildingSteeringVisitor.clone());
        }
    }
    

    // throws Exception
    pub fn buildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) -> bool {
        return jcall!(self.associatedAdvancedRTSGameLayer).buildingChase(allbinaryLayer.clone(), cellPosition.clone());
    }
    

    pub fn getNextUnvisitedPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        return self.nextUnvisitedPathGeographicMapCellPositionP.clone();
    }
    

    pub fn setNextUnvisitedPathGeographicMapCellPosition(&mut self, mut nextUnvisitedPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).setNextUnvisitedPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer.clone(), self.nextUnvisitedPathGeographicMapCellPositionP.clone(), nextUnvisitedPathGeographicMapCellPosition.clone());
        self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDWaypointBehavior2 GDWaypointBehavior WaypointBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDWaypointBehavior2 GDWaypointBehavior WaypointBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDWaypointBehavior::default_struct(),
            unitWaypointStrings: None,
            layerDistanceUtil: None,
            pathFindingThreadPool: None,
            targetWithoutSensors: false,
            sensorRange: 0,
            closeRange: 0,
            progressTimeDelayHelper: None,
            nextUnvisitedPathGeographicMapCellPositionP: None,
            afterNextUnvisitedPathGeographicMapCellPosition: None,
            wanderPathsList: None,
            waypointPathRunnable: None,
            waitingOnTargetPath: false,
            waitingOnWaypointPath: false,
            targetWithoutCachedPathLayerInterface: None,
            buildingSteeringVisitor: None,
        }
    }
}
impl std::ops::Deref for GDWaypointBehavior2 {
    type Target = GDWaypointBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDWaypointBehavior2 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn for GDWaypointBehavior2 {
    fn as_GDWaypointBehavior(&self) -> &crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehavior { &self.base }
    fn as_GDWaypointBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehavior { &mut self.base }
    fn initRange(&mut self, mut weaponRange: i32) { Self::initRange(self, weaponRange) }
    fn addWaypointFromUser(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) { Self::addWaypointFromUser(self, advancedRTSGameLayer) }
    fn isWaypointListEmptyOrOnlyTargets(&mut self) -> bool { Self::isWaypointListEmptyOrOnlyTargets(self) }
    fn setGeographicMapCellHistoryPath(&mut self, mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { Self::setGeographicMapCellHistoryPath(self, geographicMapCellPositionBasicArrayList) }
    fn addBuildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) { Self::addBuildingChase(self, allbinaryLayer, cellPosition) }
}


pub struct BuildingSteeringVisitor {
    pub base: SteeringVisitor,
    pub positionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub jouter: *mut GDWaypointBehavior2,
    pub jouter_rc: Option<Rc<RefCell<GDWaypointBehavior2>>>,
}


impl BuildingSteeringVisitor {

    pub fn new_struct(jouter: *mut GDWaypointBehavior2, jouter_rc: Option<Rc<RefCell<GDWaypointBehavior2>>>) -> Self {
        let mut this = Self {
            base: SteeringVisitor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            positionList: None,
        };
        this.positionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this
    }

    pub fn new(jouter: *mut GDWaypointBehavior2, jouter_rc: Option<Rc<RefCell<GDWaypointBehavior2>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn visit(&mut self, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_value = jcall!(self.getList()).size(); java_value }) > 0 {
                    let mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>> = (jcall!(self.getList()).get(0)).clone();
                    let mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.getPositionList()), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>) }) };
                    let mut clear: bool = (unsafe { &mut *self.jouter }).buildingChase(allbinaryLayer.clone(), cellPosition.clone());
                    if clear {
                        jcall!(self.getList()).clear();
                        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.positionList)) };
                        return Some(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
                    }
                    return Some(crate::java_into_object(false));
                }
                return Some(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
            })) {
                Ok(java_return) => java_return,
                Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

                let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
                let mut logUtil: Option<Rc<RefCell<LogUtil>>> = LogUtil::getInstance();
                jcall!(logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("visit"), crate::java_into_object(e.clone()));
                return ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone();
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
        }
        

        pub fn getPositionList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
            return self.positionList.clone();
        }
}
impl std::ops::Deref for BuildingSteeringVisitor {
    type Target = SteeringVisitor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for BuildingSteeringVisitor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



