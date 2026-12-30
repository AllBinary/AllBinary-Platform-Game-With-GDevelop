// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::form::PrimaryWaypointHelper::PrimaryWaypointHelper;
use crate::org::allbinary::game::layer::PathFindingLayerInterface::PathFindingLayerInterface;
use crate::org::allbinary::game::layer::RTSLayerEvent::RTSLayerEvent;
use crate::org::allbinary::game::layer::SensorAction::SensorAction;
use crate::org::allbinary::game::layer::SensorActionFactory::SensorActionFactory;
use crate::org::allbinary::game::layer::WaypointBehaviorBase::WaypointBehaviorBase;
use crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer;
use crate::org::allbinary::game::layer::unit::UnitWaypointStrings::UnitWaypointStrings;
use crate::org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface::WaypointEventListenerInterface;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::communication::log::ForcedLogUtil::ForcedLogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::org::allbinary::logic::util::event::EventStrings::EventStrings;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellHistory::GeographicMapCellHistory;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::util::BasicArrayListUtil::BasicArrayListUtil;
use crate::org::allbinary::util::ImmutableBasicArrayList::ImmutableBasicArrayList;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDWaypointBehavior {
    pub base: WaypointBehaviorBase,
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub unitWaypointStrings: Option<Rc<RefCell<UnitWaypointStrings>>>,
    pub longWeaponRange: i32,
    pub sensorAction: Option<Rc<RefCell<SensorAction>>>,
    pub completeTimeDelayHelper: Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>>,
    pub currentGeographicMapCellHistoryP: Option<Rc<RefCell<GeographicMapCellHistory>>>,
    pub lastPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>,
    pub currentPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>,
    pub FAKE_WAYPOINT_LAYER: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>,
    pub targetListP: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub moving: bool,
    pub movingFromStopped: bool,
    pub waypointPathsListP: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub possibleTargetList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub currentTargetDistance: i32,
    pub currentTargetLayerInterfaceP: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>,
    pub currentTargetGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>,
    pub trackingWaypoint: bool,
    pub associatedAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>,
    pub repeatedToLong: Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>>,
}

pub static GDWaypointBehavior_DEFAULT: crate::JavaStatic<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>> = crate::JavaStatic::new(|| ImmutableBasicArrayList::new(String::from("DefaultAndImmutable"), 0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>));
// impl WaypointEventListenerInterface for GDWaypointBehavior with the methods of the trait

impl GDWaypointBehavior {
    

    pub fn new_struct(mut associatedAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(associatedAdvancedRTSGameLayer, fakeWaypoint);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut associatedAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) {
        let this: &mut Self = self;
    this.base = WaypointBehaviorBase::new_struct();
        this.logUtil = LogUtil::getInstance();
        this.unitWaypointStrings = UnitWaypointStrings::getInstance();
        this.longWeaponRange = 0;
        this.sensorAction = ({ let java_field = jcall!(SensorActionFactory::getInstance()).ATTACK.clone(); java_field }).clone();
        this.lastPathGeographicMapCellPosition = crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        this.currentPathGeographicMapCellPosition = crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        this.moving = false;
        this.movingFromStopped = false;
        this.waypointPathsListP = jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance();
        this.currentTargetDistance = i32::MAX.clone();
        this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer::getNullInstance();
        this.currentTargetGeographicMapCellPosition = crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone).clone();
        this.repeatedToLong = TimeDelayHelper::new(22000).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>);
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer.clone();
        this.completeTimeDelayHelper = TimeDelayHelper::new(30000).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>);
        this.targetListP = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.possibleTargetList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        { let java_arguments = (GDWaypointBehavior_DEFAULT.with(Clone::clone).clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setWaypointPathsList(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this), java_arguments.0) };
        this.currentGeographicMapCellHistoryP = GeographicMapCellHistory::new();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint.clone();
    }

    pub fn new(mut associatedAdvancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>, mut fakeWaypoint: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(associatedAdvancedRTSGameLayer, fakeWaypoint);
        this
    }
    

    pub fn initRange(&mut self, mut weaponRange: i32) {
        self.longWeaponRange = weaponRange / 2;
    }
    

    pub fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) {
        ForcedLogUtil::log(({ let java_field = jcall!(EventStrings::getInstance()).PERFORMANCE_MESSAGE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())));
    }
    

    // throws Exception
    pub fn onWaypointEvent(&mut self, mut event: Option<Rc<RefCell<RTSLayerEvent>>>) {
        let mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>> = (jcall!(event).getRtsLayer()).clone() /* as PathFindingLayerInterface */;
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).onWaypointEvent(self.associatedAdvancedRTSGameLayer.clone(), advancedRTSGameLayer.clone());
        if jcall!(self.associatedAdvancedRTSGameLayer).isSelected() {
            { let java_arguments = (advancedRTSGameLayer.clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::addWaypointFromUser(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        } else if jcall!(advancedRTSGameLayer).shouldAddWaypointFromBuilding() {
            { let java_arguments = (advancedRTSGameLayer.clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::addWaypointFromBuilding(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
    }
    

    // throws Exception
    pub fn addWaypointFromUser(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
    }
    

    // throws Exception
    pub fn addWaypointFromBuilding(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        if ({ let java_value = match (&advancedRTSGameLayer, &jcall!(PrimaryWaypointHelper::getInstance()).getWaypointLayer()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || match (&jcall!(advancedRTSGameLayer).getParentLayer(), &jcall!(self.associatedAdvancedRTSGameLayer).getParentLayer()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            if !jcall!(self.targetListP).contains(crate::java_into_object(advancedRTSGameLayer.clone())) {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).addWaypointFromBuilding(self.associatedAdvancedRTSGameLayer.clone(), advancedRTSGameLayer.clone());
                if jcall!(advancedRTSGameLayer).isDestroyed() {
                    panic!("{:?}", format!("{}: {:?}", "Exception", (format!("{}{}", String::from("Trying to add a dead: "), advancedRTSGameLayer))));
                }
                { let java_arguments = (crate::java_into_object(advancedRTSGameLayer.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.targetListP), java_arguments.0) };
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).addWaypointFromBuildingList(self.associatedAdvancedRTSGameLayer.clone(), advancedRTSGameLayer.clone(), self.targetListP.clone());
            }
        }
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(&mut self) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn insertWaypoint(&mut self, mut index: i32, mut rtsLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> bool {
        if { let java_arguments = (index.clone(), rtsLayer.clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::canInsertWaypoint(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).insertWaypoint(self.associatedAdvancedRTSGameLayer.clone(), index.clone(), rtsLayer.clone(), { let java_argument = self.getName(); java_argument });
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(rtsLayer)) } {
                panic!("{:?}", format!("{}: {:?}", "Exception", (format!("{}{}", String::from("Trying to add a dead: "), { match (rtsLayer).clone() { Some(java_reference) => format!("{:p}", Rc::as_ptr(&java_reference)), None => String::from("null") } }))));
            }
            jcall!(self.targetListP).addAt(index.clone(), crate::java::lang::JavaSelf::java_box_reference(rtsLayer.clone()));
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).insertWaypointList(self.associatedAdvancedRTSGameLayer.clone(), index.clone(), rtsLayer.clone(), { let java_argument = self.getName(); java_argument }, self.targetListP.clone());
            return true;
        }
        return false;
    }
    

    pub fn r#move(&mut self) {
        if { let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::isMoving(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) } {
            { let java_arguments = (false,); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setMovingFromStopped(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        } else {
            { let java_arguments = (true,); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setMovingFromStopped(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
        { let java_arguments = (false,); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setMoving(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn setRandomGeographicMapCellHistory(&mut self, mut pathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        if match (&pathsList, &jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).setRandomGeographicMapCellHistory(self.associatedAdvancedRTSGameLayer.clone());
            return;
        }
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(pathsList)) };
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).setRandomGeographicMapCellHistoryList(self.associatedAdvancedRTSGameLayer.clone(), pathsList.clone());
        if size > 0 {
            let mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = { let erased = (jcall!(BasicArrayListUtil::getInstance()).getRandom(pathsList.clone())).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::util::BasicArrayList::BasicArrayList>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>) }) };
            { let java_arguments = (geographicMapCellPositionBasicArrayList.clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setGeographicMapCellHistoryPath(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(&mut self, mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        self.lastPathGeographicMapCellPosition = { let java_value = (crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)).clone(); java_value }.clone();
        if jcall!(self.associatedAdvancedRTSGameLayer).isShowMoreCaptionStates() {
            jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getCaptionAnimationHelper(); receiver }).update(({ let java_field = jcall!(self.unitWaypointStrings).PATHING.clone(); java_field }).clone(), ({ let java_field = jcall!(BasicColorFactory::getInstance()).GREEN.clone(); java_field }).clone());
        }
        jcall!(self.currentGeographicMapCellHistoryP).init();
        jcall!(self.associatedAdvancedRTSGameLayer).init(self.currentGeographicMapCellHistoryP.clone(), geographicMapCellPositionBasicArrayList.clone());
        { let java_arguments = (true,); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setTrackingWaypoint(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::getCompleteTimeDelayHelper(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }).setStartTimeTNT();
    }
    

    pub fn canInsertWaypoint(&mut self, mut index: i32, mut rtsLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> bool {
        if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.targetListP)) } > 4 {
        } else if jcall!(self.targetListP).contains(crate::java::lang::JavaSelf::java_box_reference(rtsLayer.clone())) {
        } else {
            return true;
        }
        return false;
    }
    

    // throws Exception
    pub fn addBuildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
    }
    

    // throws Exception
    pub fn moveAwayFromBuilding(&mut self, mut buildingLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) {
        let mut geographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> = jcall!(self.associatedAdvancedRTSGameLayer).getCurrentGeographicMapCellPosition();
        if match (&geographicMapCellPosition, &crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = jcall!({ let receiver = jcall!(buildingLayer).getGeographicMapCellPositionArea(); receiver }).getOccupyingGeographicMapCellPositionList();
        if jcall!(list).contains(crate::java::lang::JavaSelf::java_box_reference(geographicMapCellPosition.clone())) {
            if { let java_arguments = (0, self.FAKE_WAYPOINT_LAYER.clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::insertWaypoint(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) } {
                jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).moveAwayFromBuilding(self.associatedAdvancedRTSGameLayer.clone());
                { let java_arguments = ((self.FAKE_WAYPOINT_LAYER).clone(),); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::setCurrentTargetLayerInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
                let mut pathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = jcall!(buildingLayer).getMoveOutOfBuildAreaPath(geographicMapCellPosition.clone());
                jcall!(self.associatedAdvancedRTSGameLayer).setClosestGeographicMapCellHistory(pathsList.clone());
            }
        }
    }
    

    pub fn needToMove(&mut self) -> bool {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).needToMove(self.associatedAdvancedRTSGameLayer.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))));
        if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::isTrackingWaypoint(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) || match (&self.sensorAction, &({ let java_field = jcall!(SensorActionFactory::getInstance()).EVADE.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || (({ let java_value = !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) && ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::getCurrentTargetDistance(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) >= self.longWeaponRange + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(self.currentTargetLayerInterfaceP)) }) {
            jcall!(self.repeatedToLong).setStartTimeTNT();
            return true;
        }
        if jcall!(self.repeatedToLong).isTimeTNT() {
            let mut message: String = format!("{}{}", String::from("Repeating too long: "), { let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::getMovementLogicAsString(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) });
            ForcedLogUtil::log(message.clone(), crate::java_into_object(self.associatedAdvancedRTSGameLayer.clone()));
        }
        return false;
    }
    

    pub fn getMovementLogicAsString(&mut self) -> String {
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        jcall!(stringBuffer).append(String::from("isTrackingWaypoint: "));
        { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::isTrackingWaypoint(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) },); jcall!(java_receiver).appendboolean(java_arguments.0); };
        jcall!(stringBuffer).append(String::from(" sensorAction: "));
        jcall!(stringBuffer).append(({ let java_field = jcall!(self.sensorAction).name.clone(); java_field }).clone());
        jcall!(stringBuffer).append(String::from(" getCurrentTargetLayerInterface: "));
        { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_argument = jcall!(StringUtil::getInstance()).toString(crate::java::lang::JavaSelf::java_box_reference(self.currentTargetLayerInterfaceP.clone())); java_argument },); jcall!(java_receiver).append(java_arguments.0); };
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(stringBuffer).append(String::from(" Target Range: "));
            { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn::getCurrentTargetDistance(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_argument },); jcall!(java_receiver).appendint(java_arguments.0); };
            jcall!(stringBuffer).append(String::from(" >= "));
            { let java_receiver = stringBuffer.clone(); let java_arguments = (self.longWeaponRange + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(jcall!(self.currentTargetLayerInterfaceP)) },); jcall!(java_receiver).appendint(java_arguments.0); };
        }
        return jcall!(stringBuffer).toString();
    }
    

    pub fn isMovingFromStopped(&mut self) -> bool {
        return self.movingFromStopped.clone();
    }
    

    pub fn setMovingFromStopped(&mut self, mut movingFromStopped: bool) {
        self.movingFromStopped = movingFromStopped.clone();
    }
    

    pub fn setWaypointPathsList(&mut self, mut waypointPathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        self.waypointPathsListP = waypointPathsList.clone();
    }
    

    pub fn getWaypointPathsList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        return self.waypointPathsListP.clone();
    }
    

    pub fn isMoving(&mut self) -> bool {
        return self.moving.clone();
    }
    

    pub fn setMoving(&mut self, mut moving: bool) {
        self.moving = moving.clone();
    }
    

    pub fn isTrackingWaypoint(&mut self) -> bool {
        return self.trackingWaypoint.clone();
    }
    

    pub fn getPossibleTargetList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        return self.possibleTargetList.clone();
    }
    

    pub fn setLastPathGeographicMapCellPosition(&mut self, mut lastPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
        self.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition.clone();
    }
    

    pub fn getLastPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        return self.lastPathGeographicMapCellPosition.clone();
    }
    

    pub fn setCurrentPathGeographicMapCellPosition(&mut self, mut currentPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) {
        jcall!({ let receiver = jcall!(self.associatedAdvancedRTSGameLayer).getWaypointLogHelper(); receiver }).setCurrentPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer.clone(), self.currentPathGeographicMapCellPosition.clone(), currentPathGeographicMapCellPosition.clone());
        self.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition.clone();
    }
    

    pub fn getCurrentPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> {
        return self.currentPathGeographicMapCellPosition.clone();
    }
    

    pub fn setSensorAction(&mut self, mut sensorAction: Option<Rc<RefCell<SensorAction>>>) {
        self.sensorAction = sensorAction.clone();
    }
    

    pub fn getSensorAction(&mut self) -> Option<Rc<RefCell<SensorAction>>> {
        return self.sensorAction.clone();
    }
    

    pub fn getTargetList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        return self.targetListP.clone();
    }
    

    // throws Exception
    pub fn setCurrentTargetLayerInterface(&mut self, mut currentTargetLayerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) {
        self.currentTargetLayerInterfaceP = currentTargetLayerInterface.clone();
        if !match (&self.currentTargetLayerInterfaceP, &CollidableDestroyableDamageableLayer::getNullInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.currentTargetGeographicMapCellPosition = { let java_value = (jcall!(((self.currentTargetLayerInterfaceP).clone() /* as PathFindingLayerInterface */)).getCurrentGeographicMapCellPosition()).clone(); java_value };
        } else {
            self.currentTargetGeographicMapCellPosition = { let java_value = (crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION.with(Clone::clone)).clone(); java_value }.clone();
        }
    }
    

    pub fn getCurrentTargetLayerInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>> {
        return self.currentTargetLayerInterfaceP.clone();
    }
    

    pub fn setCurrentTargetDistance(&mut self, mut currentTargetDistance: i32) {
        self.currentTargetDistance = currentTargetDistance.clone();
    }
    

    pub fn getCurrentTargetDistance(&mut self) -> i32 {
        return self.currentTargetDistance.clone();
    }
    

    pub fn getCompleteTimeDelayHelper(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>> {
        return self.completeTimeDelayHelper.clone();
    }
    

    pub fn getCurrentGeographicMapCellHistory(&mut self) -> Option<Rc<RefCell<GeographicMapCellHistory>>> {
        return self.currentGeographicMapCellHistoryP.clone();
    }
    

    pub fn setTrackingWaypoint(&mut self, mut trackingWaypoint: bool) {
        self.trackingWaypoint = trackingWaypoint.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDWaypointBehavior WaypointBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::waypoint::GDWaypointBehavior::GDWaypointBehaviorDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: WaypointBehaviorBase::new_struct(),
            logUtil: None,
            unitWaypointStrings: None,
            longWeaponRange: 0,
            sensorAction: None,
            completeTimeDelayHelper: None,
            currentGeographicMapCellHistoryP: None,
            lastPathGeographicMapCellPosition: None,
            currentPathGeographicMapCellPosition: None,
            FAKE_WAYPOINT_LAYER: None,
            targetListP: None,
            moving: false,
            movingFromStopped: false,
            waypointPathsListP: None,
            possibleTargetList: None,
            currentTargetDistance: 0,
            currentTargetLayerInterfaceP: None,
            currentTargetGeographicMapCellPosition: None,
            trackingWaypoint: false,
            associatedAdvancedRTSGameLayer: None,
            repeatedToLong: None,
        }
    }
}
impl std::ops::Deref for GDWaypointBehavior {
    type Target = WaypointBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDWaypointBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

pub trait GDWaypointBehaviorDyn: std::any::Any {
    fn as_GDWaypointBehavior(&self) -> &GDWaypointBehavior;
    fn as_GDWaypointBehavior_mut(&mut self) -> &mut GDWaypointBehavior;
    fn initRange(&mut self, mut weaponRange: i32) { GDWaypointBehavior::initRange(self.as_GDWaypointBehavior_mut(), weaponRange) }
    fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { GDWaypointBehavior::onEvent(self.as_GDWaypointBehavior_mut(), eventObject) }
    fn onWaypointEvent(&mut self, mut event: Option<Rc<RefCell<RTSLayerEvent>>>) { GDWaypointBehavior::onWaypointEvent(self.as_GDWaypointBehavior_mut(), event) }
    fn addWaypointFromUser(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) { GDWaypointBehavior::addWaypointFromUser(self.as_GDWaypointBehavior_mut(), advancedRTSGameLayer) }
    fn addWaypointFromBuilding(&mut self, mut advancedRTSGameLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) { GDWaypointBehavior::addWaypointFromBuilding(self.as_GDWaypointBehavior_mut(), advancedRTSGameLayer) }
    fn isWaypointListEmptyOrOnlyTargets(&mut self) -> bool { GDWaypointBehavior::isWaypointListEmptyOrOnlyTargets(self.as_GDWaypointBehavior_mut()) }
    fn insertWaypoint(&mut self, mut index: i32, mut rtsLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> bool { GDWaypointBehavior::insertWaypoint(self.as_GDWaypointBehavior_mut(), index, rtsLayer) }
    fn r#move(&mut self) { GDWaypointBehavior::r#move(self.as_GDWaypointBehavior_mut()) }
    fn setRandomGeographicMapCellHistory(&mut self, mut pathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { GDWaypointBehavior::setRandomGeographicMapCellHistory(self.as_GDWaypointBehavior_mut(), pathsList) }
    fn setGeographicMapCellHistoryPath(&mut self, mut geographicMapCellPositionBasicArrayList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { GDWaypointBehavior::setGeographicMapCellHistoryPath(self.as_GDWaypointBehavior_mut(), geographicMapCellPositionBasicArrayList) }
    fn canInsertWaypoint(&mut self, mut index: i32, mut rtsLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) -> bool { GDWaypointBehavior::canInsertWaypoint(self.as_GDWaypointBehavior_mut(), index, rtsLayer) }
    fn addBuildingChase(&mut self, mut allbinaryLayer: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>>, mut cellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) { GDWaypointBehavior::addBuildingChase(self.as_GDWaypointBehavior_mut(), allbinaryLayer, cellPosition) }
    fn moveAwayFromBuilding(&mut self, mut buildingLayer: Option<Rc<RefCell<dyn PathFindingLayerInterface>>>) { GDWaypointBehavior::moveAwayFromBuilding(self.as_GDWaypointBehavior_mut(), buildingLayer) }
    fn needToMove(&mut self) -> bool { GDWaypointBehavior::needToMove(self.as_GDWaypointBehavior_mut()) }
    fn getMovementLogicAsString(&mut self) -> String { GDWaypointBehavior::getMovementLogicAsString(self.as_GDWaypointBehavior_mut()) }
    fn isMovingFromStopped(&mut self) -> bool { GDWaypointBehavior::isMovingFromStopped(self.as_GDWaypointBehavior_mut()) }
    fn setMovingFromStopped(&mut self, mut movingFromStopped: bool) { GDWaypointBehavior::setMovingFromStopped(self.as_GDWaypointBehavior_mut(), movingFromStopped) }
    fn setWaypointPathsList(&mut self, mut waypointPathsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { GDWaypointBehavior::setWaypointPathsList(self.as_GDWaypointBehavior_mut(), waypointPathsList) }
    fn getWaypointPathsList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> { GDWaypointBehavior::getWaypointPathsList(self.as_GDWaypointBehavior_mut()) }
    fn isMoving(&mut self) -> bool { GDWaypointBehavior::isMoving(self.as_GDWaypointBehavior_mut()) }
    fn setMoving(&mut self, mut moving: bool) { GDWaypointBehavior::setMoving(self.as_GDWaypointBehavior_mut(), moving) }
    fn isTrackingWaypoint(&mut self) -> bool { GDWaypointBehavior::isTrackingWaypoint(self.as_GDWaypointBehavior_mut()) }
    fn getPossibleTargetList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> { GDWaypointBehavior::getPossibleTargetList(self.as_GDWaypointBehavior_mut()) }
    fn setLastPathGeographicMapCellPosition(&mut self, mut lastPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) { GDWaypointBehavior::setLastPathGeographicMapCellPosition(self.as_GDWaypointBehavior_mut(), lastPathGeographicMapCellPosition) }
    fn getLastPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { GDWaypointBehavior::getLastPathGeographicMapCellPosition(self.as_GDWaypointBehavior_mut()) }
    fn setCurrentPathGeographicMapCellPosition(&mut self, mut currentPathGeographicMapCellPosition: Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>>) { GDWaypointBehavior::setCurrentPathGeographicMapCellPosition(self.as_GDWaypointBehavior_mut(), currentPathGeographicMapCellPosition) }
    fn getCurrentPathGeographicMapCellPosition(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPositionDyn>>> { GDWaypointBehavior::getCurrentPathGeographicMapCellPosition(self.as_GDWaypointBehavior_mut()) }
    fn setSensorAction(&mut self, mut sensorAction: Option<Rc<RefCell<SensorAction>>>) { GDWaypointBehavior::setSensorAction(self.as_GDWaypointBehavior_mut(), sensorAction) }
    fn getSensorAction(&mut self) -> Option<Rc<RefCell<SensorAction>>> { GDWaypointBehavior::getSensorAction(self.as_GDWaypointBehavior_mut()) }
    fn getTargetList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> { GDWaypointBehavior::getTargetList(self.as_GDWaypointBehavior_mut()) }
    fn setCurrentTargetLayerInterface(&mut self, mut currentTargetLayerInterface: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>>) { GDWaypointBehavior::setCurrentTargetLayerInterface(self.as_GDWaypointBehavior_mut(), currentTargetLayerInterface) }
    fn getCurrentTargetLayerInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>> { GDWaypointBehavior::getCurrentTargetLayerInterface(self.as_GDWaypointBehavior_mut()) }
    fn setCurrentTargetDistance(&mut self, mut currentTargetDistance: i32) { GDWaypointBehavior::setCurrentTargetDistance(self.as_GDWaypointBehavior_mut(), currentTargetDistance) }
    fn getCurrentTargetDistance(&mut self) -> i32 { GDWaypointBehavior::getCurrentTargetDistance(self.as_GDWaypointBehavior_mut()) }
    fn getCompleteTimeDelayHelper(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>> { GDWaypointBehavior::getCompleteTimeDelayHelper(self.as_GDWaypointBehavior_mut()) }
    fn getCurrentGeographicMapCellHistory(&mut self) -> Option<Rc<RefCell<GeographicMapCellHistory>>> { GDWaypointBehavior::getCurrentGeographicMapCellHistory(self.as_GDWaypointBehavior_mut()) }
    fn setTrackingWaypoint(&mut self, mut trackingWaypoint: bool) { GDWaypointBehavior::setTrackingWaypoint(self.as_GDWaypointBehavior_mut(), trackingWaypoint) }
}
impl GDWaypointBehaviorDyn for GDWaypointBehavior {
    fn as_GDWaypointBehavior(&self) -> &GDWaypointBehavior { self }
    fn as_GDWaypointBehavior_mut(&mut self) -> &mut GDWaypointBehavior { self }
}



