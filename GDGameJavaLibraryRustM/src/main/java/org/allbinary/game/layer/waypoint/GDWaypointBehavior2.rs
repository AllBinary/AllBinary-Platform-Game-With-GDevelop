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
    pub pathFindingThreadPool: Option<Rc<RefCell<ThreadPool>>>,
    pub targetWithoutSensors: bool,
    pub sensorRange: i32,
    pub closeRange: i32,
    pub progressTimeDelayHelper: Option<Rc<RefCell<TimeDelayHelper>>>,
    pub nextUnvisitedPathGeographicMapCellPositionP: Option<Rc<RefCell<GeographicMapCellPosition>>>,
    pub afterNextUnvisitedPathGeographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>>,
    pub wanderPathsList: Option<Rc<RefCell<BasicArrayList>>>,
    pub waypointPathRunnable: Option<Rc<RefCell<WaypointPathRunnableBase>>>,
    pub waitingOnTargetPath: bool,
    pub waitingOnWaypointPath: bool,
    pub targetWithoutCachedPathLayerInterface: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>>,
    pub buildingSteeringVisitor: Option<Rc<RefCell<BuildingSteeringVisitor>>>,
}

pub static GDWaypointBehavior2_TARGET_DISTANCE: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Target Distance"));
pub static GDWaypointBehavior2_TARGET_LAYER: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Target Layer"));
pub static GDWaypointBehavior2_runningWaypointPathList: crate::JavaStatic<Option<Rc<RefCell<BasicArrayList>>>> = crate::JavaStatic::new(|| BasicArrayListD::new());

impl GDWaypointBehavior2 {
    

    pub fn new_struct(mut ownerAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>>) -> Self {
        let mut this = Self {
            base: GDWaypointBehavior::new_struct(ownerAdvancedRTSGameLayer.clone(), fakeWaypoint.clone()),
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
        };
        this.unitWaypointStrings = UnitWaypointStrings::getInstance();
        this.layerDistanceUtil = LayerDistanceUtil::getInstance();
        this.pathFindingThreadPool = PathFindingThreadPool::getInstance();
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        this.nextUnvisitedPathGeographicMapCellPositionP = unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }.clone();
        this.afterNextUnvisitedPathGeographicMapCellPosition = unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }.clone();
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer::getNullInstance();
        // super(...) is in the struct literal above
        this.progressTimeDelayHelper = TimeDelayHelper::new(5000);
        this.wanderPathsList = BasicArrayListD::new();
        this.waypointPathRunnable = WaypointPathRunnable::new();
        this
    }

    pub fn new(mut ownerAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(ownerAdvancedRTSGameLayer.clone(), fakeWaypoint.clone()))));
        jcall!(this).buildingSteeringVisitor = BuildingSteeringVisitor::new(Option::as_ref(&this).expect("outer object").as_ptr(), this.clone());
        this
    }
    

    pub fn initRange(&mut self, mut weaponRange: i32) {
        { let java_arguments = (weaponRange.clone(),); self.base.initRange(java_arguments.0) };
        self.closeRange = weaponRange.clone();
        self.sensorRange = weaponRange * 4;
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).initRange(self.associatedAdvancedRTSGameLayer.clone(), self.closeRange.clone(), self.sensorRange.clone());
    }
    

    pub fn isRunning(&mut self) -> bool {
        if jcall!(self.waypointPathRunnable).isRunning() {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn processTick(&mut self, mut allBinaryLayerManager: Option<Rc<RefCell<AllBinaryLayerManager>>>) {
        if match (&self.waypointPathsListP, &crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehavior_DEFAULT.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && ({ let java_value = jcall!(self.getCurrentGeographicMapCellHistory()).getTotalVisited(); java_value }) > ({ let java_value = jcall!(self.getCurrentGeographicMapCellHistory()).getTotalNotVisited(); java_value }) {
            { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings).VISITED_MOST_OF_THE_PATH.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
        }
        if jcall!(self.waypointPathRunnable).isRunning() {
            if !match (&self.waypointPathsListP, &GDWaypointBehavior2_runningWaypointPathList.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.waypointPathRunnable).setRunning(false);
                if self.waitingOnTargetPath {
                    self.setTargetPath();
                } else if self.waitingOnWaypointPath {
                    { let java_arguments = (jcall!(self.waypointPathRunnable).getTargetLayer(),); self.setWaypointPath(java_arguments.0) };
                } else {
                    panic!("{:?}", format!("{}: {:?}", "Exception", (String::from("Should not happen"))));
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
        let mut anotherTargetDistance: i32 = jcall!(self.layerDistanceUtil).getDistance((self.associatedAdvancedRTSGameLayer).clone() /* as CollidableDestroyableDamageableLayer */, (layerInterface).clone() /* as CollidableDestroyableDamageableLayer */);
        if match (&layerInterface, &self.currentTargetLayerInterfaceP) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.setCurrentTargetDistance(anotherTargetDistance.clone());
        } else {
            self.processPossibleTarget(layerInterface.clone(), anotherTargetDistance.clone());
        }
    }
    

    // throws Exception
    pub fn processPossibleTarget(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut anotherTargetDistance: i32) {
        let mut isShorterThanCurrentTargetDistance: bool = self.getCurrentTargetDistance() > anotherTargetDistance;
        let mut isCurrentTargetDestroyed: bool = !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.currentTargetLayerInterfaceP).isDestroyed();
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processPossibleTarget(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, layerInterface.clone(), anotherTargetDistance.clone(), isShorterThanCurrentTargetDistance.clone(), isCurrentTargetDestroyed.clone());
        if self.isWaypointListEmptyOrOnlyTargets() && self.isInSensorRange((layerInterface).clone() /* as CollidableDestroyableDamageableLayer */, anotherTargetDistance.clone()) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processSetTarget(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, layerInterface.clone(), anotherTargetDistance.clone());
            self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
        } else if self.isCloseRange((layerInterface).clone() /* as CollidableDestroyableDamageableLayer */, anotherTargetDistance.clone()) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processPossibleTargetCloser(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, layerInterface.clone(), anotherTargetDistance.clone());
            self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
        }
    }
    

    // throws Exception
    pub fn teleportIfNoProgress(&mut self) {
        if self.isTrackingWaypoint() {
            if jcall!(self.progressTimeDelayHelper).isTimeTNT() && !match (&self.nextUnvisitedPathGeographicMapCellPositionP, &unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.associatedAdvancedRTSGameLayer).teleportTo(self.nextUnvisitedPathGeographicMapCellPositionP.clone());
            }
            if jcall!(self.getCompleteTimeDelayHelper()).isTimeTNT() {
                let mut geographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>> = (jcall!(jcall!(self.currentGeographicMapCellHistoryP).getTracked()).get(jcall!(self.currentGeographicMapCellHistoryP).getSize() - 1)).clone() /* as GeographicMapCellPosition */;
                jcall!(self.associatedAdvancedRTSGameLayer).teleportTo(geographicMapCellPosition.clone());
            }
        }
    }
    

    // throws Exception
    pub fn updatePathOnTargetMove(&mut self, mut reason: String) {
        let mut currentTargetLayerInterface: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>> = self.currentTargetLayerInterfaceP.clone();
        if !match (&currentTargetLayerInterface, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut geographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>> = jcall!(((currentTargetLayerInterface).clone() /* as PathFindingLayerInterface */)).getCurrentGeographicMapCellPosition();
            if match (&geographicMapCellPosition, &unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return;
            }
            if !match (&self.currentTargetGeographicMapCellPosition, &geographicMapCellPosition) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).targetMovedSoRetarget(self.associatedAdvancedRTSGameLayer.clone());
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
        let mut anotherTargetDistance: i32 = jcall!(self.layerDistanceUtil).getDistance((self.associatedAdvancedRTSGameLayer).clone() /* as AllBinaryLayer */, (layerInterface).clone() /* as AllBinaryLayer */);
        self.setTargetWithDistance(layerInterface.clone(), anotherTargetDistance.clone());
    }
    

    // throws Exception
    pub fn setTargetWithDistance(&mut self, mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut anotherTargetDistance: i32) {
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).setTarget(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, layerInterface.clone(), anotherTargetDistance.clone());
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).TARGET.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
        jcall!(self.associatedAdvancedRTSGameLayer).setLoad(0);
        self.setCurrentTargetDistance(anotherTargetDistance.clone());
        self.setCurrentTargetLayerInterface((layerInterface).clone() /* as CollidableDestroyableDamageableLayer */);
        self.setTrackingWaypoint(false);
        jcall!(self.targetListP).clear();
        if !self.isCloseRange((layerInterface).clone() /* as CollidableDestroyableDamageableLayer */, anotherTargetDistance.clone()) && { let java_arguments = (0, self.currentTargetLayerInterfaceP.clone(),); self.canInsertWaypoint(java_arguments.0, java_arguments.1) } {
            let mut geographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>> = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition();
            if match (&geographicMapCellPosition, &unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                return;
            }
            let mut pathFindingLayerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = ((self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */);
            let mut waypoint: Option<Rc<RefCell<WaypointBase>>> = jcall!(jcall!(pathFindingLayerInterface).getWaypointBehavior()).getWaypoint();
            let mut list: Option<Rc<RefCell<BasicArrayList>>> = jcall!(waypoint).getPathsListFromCacheOnly(geographicMapCellPosition.clone());
            self.setWaypointPathsList(list.clone());
            if match (&self.waypointPathsListP, &jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                self.targetWithoutCachedPathLayerInterface = { let java_value = (self.currentTargetLayerInterfaceP).clone(); java_value }.clone();
            } else if jcall!(self.waypointPathsListP).size() != 0 {
                self.setTargetPath();
            }
        }
    }
    

    // throws Exception
    pub fn setTargetPath(&mut self) {
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            if jcall!(self.currentTargetLayerInterfaceP).isDestroyed() {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).setTargetPath(self.associatedAdvancedRTSGameLayer.clone());
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).KILL.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).ORANGE.clone(); java_field }).clone());
                self.clearTarget();
                return;
            }
            if match (&self.currentTargetLayerInterfaceP, &jcall!(self.waypointPathRunnable).getTargetLayer()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */);
                { let java_arguments = (0, self.currentTargetLayerInterfaceP.clone(),); self.insertWaypoint(java_arguments.0, java_arguments.1) };
                { let java_arguments = (self.waypointPathsListP.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
            }
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(&mut self, mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<BasicArrayList>>>) {
        { let java_arguments = (unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }.clone(),); self.setCurrentPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }.clone(),); self.setNextUnvisitedPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (geographicMapCellPositionBasicArrayList.clone(),); self.base.setGeographicMapCellHistoryPath(java_arguments.0) };
    }
    

    // throws Exception
    pub fn processWaypoint(&mut self) {
        let mut size: i32 = jcall!(self.targetListP).size();
        if size > 0 {
            let mut targetLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (jcall!(self.targetListP).get(0)).clone() /* as PathFindingLayerInterface */;
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processWaypoint(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, targetLayer.clone(), size.clone());
            if jcall!(targetLayer).isDestroyed() {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).WAYPOINT_DESTROYED_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
                { let java_arguments = (targetLayer.clone(), ({ let java_field = jcall!(self.unitWaypointStrings).WAYPOINT_DESTROYED.clone(); java_field }).clone(),); self.removeWaypoint(java_arguments.0, java_arguments.1) };
            } else {
                let mut geographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>> = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition();
                if match (&geographicMapCellPosition, &unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    return;
                }
                if self.isTrackingWaypoint() {
                    jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processWaypointTracked(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */);
                    if self.visitIfAtMidPoint(geographicMapCellPosition.clone()) {
                        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer.clone(), geographicMapCellPosition.clone());
                    }
                    if jcall!(self.currentGeographicMapCellHistoryP).isAllVisited2() && !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        let mut oldWaypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */;
                        jcall!(jcall!(jcall!(oldWaypointLayer).getWaypointBehavior()).getWaypoint()).visit(self.associatedAdvancedRTSGameLayer.clone());
                        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).ALL_VISITED_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
                        { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings)._ALL_VISITED_SHORT.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
                    }
                } else if match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || self.waypointOverridesAttacking {
                    let mut list: Option<Rc<RefCell<BasicArrayList>>> = jcall!(jcall!(jcall!(targetLayer).getWaypointBehavior()).getWaypoint()).getPathsListFromCacheOnly(geographicMapCellPosition.clone());
                    self.setWaypointPathsList(list.clone());
                    if match (&self.waypointPathsListP, &jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        self.waitingOnWaypointPath = true;
                        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).THINKING.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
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
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).wander(self.associatedAdvancedRTSGameLayer.clone());
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).WANDERING.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone());
            jcall!(self.wanderPathsList).clear();
            { let java_receiver = self.wanderPathsList.clone(); let java_arguments = (jcall!(self.associatedAdvancedRTSGameLayer).getSurroundingGeographicMapCellPositionList(),); jcall!(java_receiver).add(java_arguments.0); };
            { let java_arguments = (self.wanderPathsList.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
        }
        { let java_arguments = (self.getCurrentPathGeographicMapCellPosition(),); self.visitIfAtMidPoint(java_arguments.0) };
        self.updateCurrentPathGeographicMapCellPosition();
        jcall!(self.associatedAdvancedRTSGameLayer).trackTo(({ let java_field = jcall!(self.unitWaypointStrings).NEXT_PATH_NODE.clone(); java_field }).clone());
    }
    

    pub fn visitIfAtMidPoint(&mut self, mut geographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>>) -> bool {
        let mut unitLayer: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>> = (self.associatedAdvancedRTSGameLayer).clone() /* as CollidableDestroyableDamageableLayer */;
        if !match (&geographicMapCellPosition, &unsafe { crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && match (&self.nextUnvisitedPathGeographicMapCellPositionP, &geographicMapCellPosition) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut point: Option<Rc<RefCell<GPoint>>> = jcall!(geographicMapCellPosition).getMidPoint();
            let mut afterNextPoint: Option<Rc<RefCell<GPoint>>> = jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getMidPoint();
            let mut beyondMidPoint: bool = true;
            if match (&jcall!(geographicMapCellPosition).getColumn(), &jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getColumn()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            } else if jcall!(point).getX() < jcall!(afterNextPoint).getX() {
                if jcall!(unitLayer).getXP() + jcall!(unitLayer).getHalfWidth() < jcall!(point).getX() {
                    beyondMidPoint = false;
                }
            } else {
                if jcall!(unitLayer).getXP() + jcall!(unitLayer).getHalfWidth() > jcall!(point).getX() {
                    beyondMidPoint = false;
                }
            }
            if match (&jcall!(geographicMapCellPosition).getRow(), &jcall!(self.afterNextUnvisitedPathGeographicMapCellPosition).getRow()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            } else if jcall!(point).getY() < jcall!(afterNextPoint).getY() {
                if jcall!(unitLayer).getYP() + jcall!(unitLayer).getHalfHeight() < jcall!(point).getY() {
                    beyondMidPoint = false;
                }
            } else {
                if jcall!(unitLayer).getYP() + jcall!(unitLayer).getHalfHeight() > jcall!(point).getY() {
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
        for index in (0..={ let java_bound = ({ let java_value = jcall!(self.getPossibleTargetList()).size(); java_value }) - 1; java_bound }).rev() {
            let mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (jcall!(self.getPossibleTargetList()).get(index.clone())).clone() /* as PathFindingLayerInterface */;
            if jcall!(layerInterface).isDestroyed() {
                jcall!(self.getPossibleTargetList()).remove(layerInterface.clone());
            } else {
                self.onEnemyMovement(layerInterface.clone());
            }
        }
        if !match (&self.targetWithoutCachedPathLayerInterface, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.waitingOnTargetPath = true;
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).THINKING_ABOUT_TARGET.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
            { let java_arguments = ((self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */,); self.runWaypointPathTask(java_arguments.0) };
            self.targetWithoutCachedPathLayerInterface = { let java_value = (CollidableDestroyableDamageableLayer::getNullInstance()).clone(); java_value };
        }
        jcall!(self.getPossibleTargetList()).clear();
    }
    

    // throws Exception
    pub fn processTargeting(&mut self) {
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && ({ let java_arguments = (self.currentTargetLayerInterfaceP.clone(), self.getCurrentTargetDistance(),); self.isInSensorRange(java_arguments.0, java_arguments.1) } || self.isTrackingWaypoint() || self.targetWithoutSensors) {
            if jcall!(self.currentTargetLayerInterfaceP).isDestroyed() {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).targetDestroyed(self.associatedAdvancedRTSGameLayer.clone());
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).KILL.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).ORANGE.clone(); java_field }).clone());
                self.clearTarget();
                return;
            }
            let mut dx: i32 = 0;
            let mut dy: i32 = 0;
            let mut associatedAdvancedRTSGameLayer2: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>> = (self.associatedAdvancedRTSGameLayer).clone() /* as CollidableDestroyableDamageableLayer */;
            if self.isTrackingWaypoint() {
                self.updateCurrentPathGeographicMapCellPosition();
                let mut point: Option<Rc<RefCell<GPoint>>> = jcall!(self.nextUnvisitedPathGeographicMapCellPositionP).getMidPoint();
                let mut geographicMapCompositeInterface: Option<Rc<RefCell<dyn GeographicMapCompositeInterface>>> = (({ let java_field = jcall!(associatedAdvancedRTSGameLayer2).allBinaryGameLayerManagerP.clone(); java_field })).clone() /* as GeographicMapCompositeInterface */;
                let mut geographicMapInterface: Option<Rc<RefCell<BasicGeographicMap>>> = jcall!(geographicMapCompositeInterface).getGeographicMapInterface()[(0) as usize].clone();
                let mut tiledLayer: Option<Rc<RefCell<AllBinaryTiledLayer>>> = jcall!(geographicMapInterface).getAllBinaryTiledLayer();
                dx = { let java_value = (jcall!(associatedAdvancedRTSGameLayer2).getXP() + jcall!(associatedAdvancedRTSGameLayer2).getHalfWidth() - jcall!(point).getX() + jcall!(tiledLayer).getXP()).clone(); java_value };
                dy = { let java_value = (jcall!(associatedAdvancedRTSGameLayer2).getYP() + jcall!(associatedAdvancedRTSGameLayer2).getHalfHeight() - jcall!(point).getY() + jcall!(tiledLayer).getYP()).clone(); java_value };
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processTargeting(self.associatedAdvancedRTSGameLayer.clone(), dx.clone(), dy.clone());
            } else {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer.clone(), dx.clone(), dy.clone());
                dx = { let java_value = ((jcall!(associatedAdvancedRTSGameLayer2).getXP() + jcall!(associatedAdvancedRTSGameLayer2).getHalfWidth()) - (jcall!(self.currentTargetLayerInterfaceP).getXP() + jcall!(self.currentTargetLayerInterfaceP).getHalfWidth())).clone(); java_value };
                dy = { let java_value = ((jcall!(associatedAdvancedRTSGameLayer2).getYP() + jcall!(associatedAdvancedRTSGameLayer2).getHalfHeight()) - (jcall!(self.currentTargetLayerInterfaceP).getYP() + jcall!(self.currentTargetLayerInterfaceP).getHalfHeight())).clone(); java_value };
            }
            jcall!(self.associatedAdvancedRTSGameLayer).trackToDXY(dx.clone(), dy.clone());
        } else {
            if jcall!(self.associatedAdvancedRTSGameLayer).isShowMoreCaptionStates() {
                jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).STOP.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
            }
            jcall!(self.associatedAdvancedRTSGameLayer).allStop();
        }
    }
    

    // throws Exception
    pub fn updateCurrentPathGeographicMapCellPosition(&mut self) {
        { let java_arguments = (self.getCurrentPathGeographicMapCellPosition(),); self.setLastPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition(),); self.setCurrentPathGeographicMapCellPosition(java_arguments.0) };
        { let java_arguments = (jcall!(self.currentGeographicMapCellHistoryP).getFirstUnvisited(),); self.setNextUnvisitedPathGeographicMapCellPosition(java_arguments.0) };
        self.afterNextUnvisitedPathGeographicMapCellPosition = { let java_value = (jcall!(self.currentGeographicMapCellHistoryP).getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPositionP.clone())).clone(); java_value };
        if !match (&self.getCurrentPathGeographicMapCellPosition(), &self.nextUnvisitedPathGeographicMapCellPositionP) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.progressTimeDelayHelper).setStartTimeTNT();
        }
    }
    

    // throws Exception
    pub fn setWaypointPath(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        if jcall!(self.waypointPathsListP).size() != 0 {
            self.setCurrentTargetLayerInterface((waypointLayer).clone() /* as CollidableDestroyableDamageableLayer */);
            { let java_arguments = (i32::MAX.clone(),); self.setCurrentTargetDistance(java_arguments.0) };
            { let java_arguments = (self.waypointPathsListP.clone(),); self.setRandomGeographicMapCellHistory(java_arguments.0) };
        } else {
            jcall!(jcall!(jcall!(waypointLayer).getWaypointBehavior()).getWaypoint()).visit(self.associatedAdvancedRTSGameLayer.clone());
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper()).update(({ let java_field = jcall!(self.unitWaypointStrings).ALREADY_THERE_SHORT.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).YELLOW.clone(); java_field }).clone());
            { let java_arguments = (({ let java_field = jcall!(self.unitWaypointStrings)._ALREADY_THERE_SHORT.clone(); java_field }).clone(),); self.updatePathOnTargetMove(java_arguments.0) };
        }
    }
    

    // throws Exception
    pub fn runWaypointPathTask(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        { let java_arguments = (GDWaypointBehavior2_runningWaypointPathList.with(Clone::clone).clone(),); self.setWaypointPathsList(java_arguments.0) };
        if jcall!(self.waypointPathRunnable).isRunning() {
            panic!("{:?}", format!("{}: {:?}", "Exception", (String::from("Should never be running here"))));
        }
        jcall!(self.waypointPathRunnable).setRunning(true);
        jcall!(self.waypointPathRunnable).setUnitLayer(self.associatedAdvancedRTSGameLayer.clone());
        jcall!(self.waypointPathRunnable).setTargetLayer(waypointLayer.clone());
        jcall!(self.pathFindingThreadPool).runTaskWithPriority(self.waypointPathRunnable.clone());
    }
    

    // throws Exception
    pub fn removeWaypoint(&mut self, mut waypointLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut reason: String) {
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).removeWaypoint(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, waypointLayer.clone(), reason.clone());
        jcall!(self.targetListP).remove(waypointLayer.clone());
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).removeWaypointList(self.associatedAdvancedRTSGameLayer.clone(), None /* Java this: a &mut self method has no Rc of itself */, self.targetListP.clone());
        if match (&self.currentTargetLayerInterfaceP, &waypointLayer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).removeWaypointClear(self.associatedAdvancedRTSGameLayer.clone());
            self.clearTarget();
        }
    }
    

    // throws Exception
    pub fn clearTarget(&mut self) {
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).clearTarget(self.associatedAdvancedRTSGameLayer.clone());
        { let java_arguments = (CollidableDestroyableDamageableLayer::getNullInstance(),); self.setCurrentTargetLayerInterface(java_arguments.0) };
        self.setTrackingWaypoint(false);
        { let java_arguments = (i32::MAX.clone(),); self.setCurrentTargetDistance(java_arguments.0) };
        jcall!(TrackingEventHandler::getInstance()).fireEvent(jcall!(self.associatedAdvancedRTSGameLayer).getTrackingEvent());
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(&mut self) -> bool {
        let mut list: Option<Rc<RefCell<BasicArrayList>>> = self.targetListP.clone();
        if jcall!(list).size() == 0 {
            return true;
        }
        for index in (0..={ let java_bound = jcall!(list).size() - 1; java_bound }).rev() {
            let mut layerInterface: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (jcall!(list).get(index.clone())).clone() /* as PathFindingLayerInterface */;
            if jcall!(layerInterface).isWaypointListEmptyOrOnlyTargets() {
                return false;
            }
        }
        return true;
    }
    

    pub fn isCloseRange(&mut self, mut layerInterface: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>>, mut targetDistance: i32) -> bool {
        return targetDistance < self.closeRange + jcall!(layerInterface).getHalfHeight();
    }
    

    pub fn isInSensorRange(&mut self, mut layerInterface: Option<Rc<RefCell<CollidableDestroyableDamageableLayer>>>, mut targetDistance: i32) -> bool {
        return targetDistance < self.sensorRange + jcall!(layerInterface).getHalfHeight();
    }
    

    pub fn getCurrentTargetingStateString(&mut self) -> String {
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(stringBuffer).append(GDWaypointBehavior2_TARGET_LAYER.with(Clone::clone).clone());
            jcall!(stringBuffer).append(({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone());
            jcall!(stringBuffer).append(jcall!(self.currentTargetLayerInterfaceP).getName());
            jcall!(stringBuffer).append(String::from(" with"));
            jcall!(stringBuffer).append(({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone());
            jcall!(stringBuffer).append(GDWaypointBehavior2_TARGET_DISTANCE.with(Clone::clone).clone());
            jcall!(stringBuffer).append(({ let java_field = jcall!(CommonSeps::getInstance()).SPACE.clone(); java_field }).clone());
            jcall!(stringBuffer).appendint(self.getCurrentTargetDistance());
        }
        return jcall!(stringBuffer).toString();
    }
    

    // throws Exception
    pub fn addWaypointFromUser(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        if jcall!(advancedRTSGameLayer).isDestroyed() {
            panic!("{:?}", format!("{}: {:?}", "Exception", (format!("{}{}", String::from("Trying to add a dead: "), advancedRTSGameLayer))));
        }
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypoint2LogHelper()).addWaypointFromUser(self.associatedAdvancedRTSGameLayer.clone(), advancedRTSGameLayer.clone());
        jcall!(self.targetListP).clear();
        jcall!(self.targetListP).add(advancedRTSGameLayer.clone());
        self.clearTarget();
    }
    

    // throws Exception
    pub fn addBuildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<AllBinaryLayer>>>, mut cellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>>) {
        if !jcall!(jcall!(self.buildingSteeringVisitor).getList()).contains(allbinaryLayer.clone()) {
            jcall!(jcall!(self.buildingSteeringVisitor).getList()).add(allbinaryLayer.clone());
            jcall!(jcall!(self.buildingSteeringVisitor).getPositionList()).add(cellPosition.clone());
        }
        if !jcall!(self.getSteeringVisitorList()).contains(self.buildingSteeringVisitor.clone()) {
            jcall!(self.getSteeringVisitorList()).add(self.buildingSteeringVisitor.clone());
        }
    }
    

    // throws Exception
    pub fn buildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<AllBinaryLayer>>>, mut cellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>>) -> bool {
        return jcall!(self.associatedAdvancedRTSGameLayer).buildingChase(allbinaryLayer.clone(), cellPosition.clone());
    }
    

    pub fn getNextUnvisitedPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<GeographicMapCellPosition>>> {
        return self.nextUnvisitedPathGeographicMapCellPositionP.clone();
    }
    

    pub fn setNextUnvisitedPathGeographicMapCellPosition(&mut self, mut nextUnvisitedPathGeographicMapCellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>>) {
        jcall!(jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper()).setNextUnvisitedPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer.clone(), self.nextUnvisitedPathGeographicMapCellPositionP.clone(), nextUnvisitedPathGeographicMapCellPosition.clone());
        self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition.clone();
    }
}
impl std::ops::Deref for GDWaypointBehavior2 {
    type Target = GDWaypointBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDWaypointBehavior2 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



pub struct BuildingSteeringVisitor {
    pub base: SteeringVisitor,
    pub positionList: Option<Rc<RefCell<BasicArrayList>>>,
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
        this.positionList = BasicArrayListD::new();
        this
    }

    pub fn new(jouter: *mut GDWaypointBehavior2, jouter_rc: Option<Rc<RefCell<GDWaypointBehavior2>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn visit(&mut self, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if ({ let java_value = jcall!(self.getList()).size(); java_value }) > 0 {
                    let mut allbinaryLayer: Option<Rc<RefCell<AllBinaryLayer>>> = (jcall!(self.getList()).get(0)).clone() /* as AllBinaryLayer */;
                    let mut cellPosition: Option<Rc<RefCell<GeographicMapCellPosition>>> = (jcall!(self.getPositionList()).get(0)).clone() /* as GeographicMapCellPosition */;
                    let mut clear: bool = (unsafe { &mut *self.jouter }).buildingChase(allbinaryLayer.clone(), cellPosition.clone());
                    if clear {
                        jcall!(self.getList()).clear();
                        jcall!(self.positionList).clear();
                        return Some(crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));
                    }
                    return Some(crate::java_into_object(false));
                }
                return Some(crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));
            })) {
                Ok(java_return) => java_return,
                Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

                let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
                let mut logUtil: Option<Rc<RefCell<LogUtil>>> = LogUtil::getInstance();
                jcall!(logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("visit"), e.clone());
                return crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
        }
        

        pub fn getPositionList(&mut self) -> Option<Rc<RefCell<BasicArrayList>>> {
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



