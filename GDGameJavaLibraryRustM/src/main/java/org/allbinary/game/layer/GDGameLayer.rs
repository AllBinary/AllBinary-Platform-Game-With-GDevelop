//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
//
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
//
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
//
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::khronos::opengles::GL::GL;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::canvas::GDPathMotion::GDPathMotion;
use crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu;
use crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker;
use crate::org::allbinary::game::canvas::GDGamepadTester::GDGamepadTester;
use crate::org::allbinary::game::canvas::GDWeaponHud::GDWeaponHud;
use crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector;
use crate::org::allbinary::game::canvas::GDQuestUI::GDQuestUI;
use crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog;
use crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox;
use crate::org::allbinary::game::canvas::GDFlashTransition::GDFlashTransition;
use crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer;
use crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog;
use crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog;
use crate::javax::microedition::lcdui::NullGraphics::NullGraphics;
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::animation::IndexedAnimationBehavior::IndexedAnimationBehavior;
use crate::org::allbinary::animation::NullIndexedAnimationFactory::NullIndexedAnimationFactory;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::RotationAnimation::RotationAnimation;
use crate::org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory::CustomTextBoxIndexedAnimationFactory;
use crate::org::allbinary::animation::text::TextChangeListener::TextChangeListener;
use crate::org::allbinary::canvas::Processor::Processor;
use crate::org::allbinary::game::combat::CombatBaseBehavior::CombatBaseBehavior;
use crate::org::allbinary::game::combat::damage::DamageableBaseBehavior::DamageableBaseBehavior;
use crate::org::allbinary::game::combat::destroy::GDDestroyableSimpleBehavior::GDDestroyableSimpleBehavior;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDVideoTimeline::GDVideoTimeline;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer;
use crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::game::physics::velocity::DragVelocityBehavior::DragVelocityBehavior;
use crate::org::allbinary::game::physics::velocity::VelocityBehaviorBase::VelocityBehaviorBase;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::math::ScaleFactorFactory::ScaleFactorFactory;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::math::FrameUtil::FrameUtil;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::view::ViewPosition::ViewPosition;
use crate::org::allbinary::view::ViewPositionBase::ViewPositionBase;
use crate::org::allbinary::animation::text::TextInterface::TextInterface;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::ResetAnimationBehavior::ResetAnimationBehavior;
use super::GDTwodBehavior::GDTwodBehavior;
use super::GDBitmapText::GDBitmapText;
use super::GDRectanglePath::GDRectanglePath;
use super::GDStrokeSurface::GDStrokeSurface;
use super::GDPrimitiveDrawing::GDPrimitiveDrawing;
use super::GDAbilityBar::GDAbilityBar;
use super::GDViewControl::GDViewControl;
use super::GDMarchingField::GDMarchingField;
use super::GDScrollView::GDScrollView;
use super::GDButtonEffect::GDButtonEffect;
use super::GDRichText::GDRichText;
use super::GDWorldImage::GDWorldImage;
use super::GDParticleEmitter::GDParticleEmitter;
use super::GDSkeletalSprite::GDSkeletalSprite;
use super::GDTiledScene::GDTiledScene;
use super::GDMutableGrid::GDMutableGrid;
use super::GDRenderView::GDRenderView;
use super::GDLightMap::GDLightMap;
use super::GDLevelSelector::GDLevelSelector;
use super::GDMinimap::GDMinimap;
use super::GDChatBubble::GDChatBubble;
use crate::org::allbinary::game::canvas::GDQuestUI::Panel;
use super::ScalableBaseProcessor::ScalableBaseProcessor;
use super::GDCameraProjection::GDCameraProjection;
use super::GDThreedBehavior::GDThreedBehavior;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameLayer {
    pub base: MultiPlayerGameLayer,
    pub stringUtil: Option<Rc<RefCell<StringUtil>>>,
    pub frameUtil: Option<Rc<RefCell<FrameUtil>>>,
    pub scaleFactorFactory: Option<Rc<RefCell<ScaleFactorFactory>>>,
    pub SCALE_FACTOR: i32,
    pub SCALE_FACTOR2: i32,
    pub quarterWidth: i32,
    pub quarterHeight: i32,
    pub combatBaseBehaviorP: Option<Rc<RefCell<CombatBaseBehavior>>>,
    pub initIndexedAnimationInterfaceArrayP: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>,
    pub indexedAnimationInterfaceArrayP: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>,
    pub resetAnimationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>>>,
    pub velocityInterface: Option<Rc<RefCell<VelocityProperties>>>,
    pub realX: i64,
    pub realY: i64,
    pub dimensionalBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>>,
    pub gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>,
    pub linkedGDGameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub tileSurfaces: Vec<i32>,
    pub spriteMask: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
    pub maskSource: bool,
    pub assignment: i32,
    pub maskAssignment: i32,
    pub bitmapText: Option<Rc<RefCell<GDBitmapText>>>,
    pub rectanglePath: Option<Rc<RefCell<GDRectanglePath>>>,
    pub strokeSurface: Option<Rc<RefCell<GDStrokeSurface>>>,
    pub abilities: Option<Rc<RefCell<GDAbilityBar>>>,
    pub score: f64,
    pub viewControl: Option<Rc<RefCell<GDViewControl>>>,
    pub field: Option<Rc<RefCell<GDMarchingField>>>,
    pub fieldMask: Option<Rc<RefCell<GDMarchingField>>>,
    pub barMaximum: i32,
    pub barValue: f64,
    pub scrollView: Option<Rc<RefCell<GDScrollView>>>,
    pub buttonEffect: Option<Rc<RefCell<GDButtonEffect>>>,
    pub styledText: Option<Rc<RefCell<GDRichText>>>,
    pub pathOverlay: Option<Rc<RefCell<GDPathMotion>>>,
    pub emitters: Vec<Option<Rc<RefCell<GDParticleEmitter>>>>,
    pub tiledImage: bool,
    pub mirrored: bool,
    pub unitWidth: i32,
    pub fullWidth: i32,
    pub panelMargins: Vec<i32>,
    pub panelTiled: bool,
    pub textureOffsetX: f64,
    pub textureOffsetY: f64,
    pub worldImage: Vec<Option<Rc<RefCell<GDWorldImage>>>>,
    pub recolorizer: Option<Rc<RefCell<GDRecolorizer>>>,
    pub skeleton: Option<Rc<RefCell<GDSkeletalSprite>>>,
    pub tiledScene: Option<Rc<RefCell<GDTiledScene>>>,
    pub grid: Option<Rc<RefCell<GDMutableGrid>>>,
    pub pathFrame: bool,
    pub pathOriginX: f64,
    pub pathOriginY: f64,
    pub hasPathBox: bool,
    pub pathLeft: f64,
    pub pathTop: f64,
    pub pathRight: f64,
    pub pathBottom: f64,
    pub sliderAngle: i32,
    pub viewOriginX: i32,
    pub renderView: Option<Rc<RefCell<GDRenderView>>>,
    pub lightMap: Option<Rc<RefCell<GDLightMap>>>,
    pub selector: Option<Rc<RefCell<GDLevelSelector>>>,
    pub minimap: Option<Rc<RefCell<GDMinimap>>>,
    pub chatBubble: Option<Rc<RefCell<GDChatBubble>>>,
    pub viewOriginY: i32,
    pub viewZoom: f64,
    pub spriteRasterWidth: i32,
    pub spriteRasterHeight: i32,
    pub projectWidth: bool,
    pub titleMenu: Option<Rc<RefCell<GDTitleMenu>>>,
    pub upgradePicker: Option<Rc<RefCell<GDUpgradePicker>>>,
    pub gamepadTester: Vec<Option<Rc<RefCell<GDGamepadTester>>>>,
    pub weaponHud: Option<Rc<RefCell<GDWeaponHud>>>,
    pub characterSelector: Option<Rc<RefCell<GDCharacterSelector>>>,
    pub questPanel: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn>>>,
    pub gameOverDialog: Option<Rc<RefCell<GDGameOverDialog>>>,
    pub dialogueBox: Option<Rc<RefCell<GDDialogueBox>>>,
    pub transition: Vec<Option<Rc<RefCell<GDFlashTransition>>>>,
    pub dialog: Option<Rc<RefCell<GDSettingsDialog>>>,
    pub shop: Option<Rc<RefCell<GDShopDialog>>>,
    pub floatingLabel: String,
    pub sceneLayerVisible: bool,
    pub gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>,
    pub primitiveDrawing: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>,
    pub scalableProcessor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>>>,
    pub moveProcessor: Option<Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>>,
    pub processor: Option<Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>>,
    pub velocityBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::physics::velocity::VelocityBehaviorBase::VelocityBehaviorBaseDyn>>>,
    pub centeredTextBox: bool,
    pub textChangeListener: Option<Rc<RefCell<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>>>,
    pub placementX: i32,
    pub placementY: i32,
    pub hasPlacement: bool,
    pub timedAnimation: i32,
    pub animationPaused: bool,
    pub pausedFrame: i32,
    pub singleFrameElapsed: i64,
    pub singleFrameDuration: i32,
    pub textEntryActive: bool,
    pub textEntryValue: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGameLayer
impl crate::java::lang::JavaCycles::JavaTrace for GDGameLayer {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.stringUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.frameUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.scaleFactorFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.combatBaseBehaviorP, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.initIndexedAnimationInterfaceArrayP, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.indexedAnimationInterfaceArrayP, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.resetAnimationBehavior, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.velocityInterface, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dimensionalBehavior, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameLayerList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameLayerDestroyedList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.behaviorList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rectangleArrayOfArrays, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.linkedGDGameLayerList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.spriteMask, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bitmapText, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rectanglePath, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.strokeSurface, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.abilities, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.viewControl, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.field, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fieldMask, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.scrollView, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.buttonEffect, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.styledText, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pathOverlay, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.emitters, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.worldImage, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.recolorizer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.skeleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.tiledScene, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.grid, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.renderView, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lightMap, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.selector, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.minimap, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.chatBubble, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.titleMenu, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.upgradePicker, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gamepadTester, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.weaponHud, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.characterSelector, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.questPanel, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameOverDialog, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dialogueBox, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.transition, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.dialog, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.shop, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gdObject, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.primitiveDrawing, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.scalableProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.moveProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.processor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.velocityBehavior, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.textChangeListener, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.stringUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.frameUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.scaleFactorFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.combatBaseBehaviorP);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.initIndexedAnimationInterfaceArrayP);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.indexedAnimationInterfaceArrayP);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.resetAnimationBehavior);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.velocityInterface);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dimensionalBehavior);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameLayerList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameLayerDestroyedList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.behaviorList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rectangleArrayOfArrays);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.linkedGDGameLayerList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.spriteMask);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bitmapText);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rectanglePath);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.strokeSurface);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.abilities);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.viewControl);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.field);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fieldMask);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.scrollView);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.buttonEffect);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.styledText);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pathOverlay);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.emitters);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.worldImage);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.recolorizer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.skeleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.tiledScene);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.grid);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.renderView);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lightMap);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.selector);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.minimap);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.chatBubble);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.titleMenu);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.upgradePicker);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gamepadTester);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.weaponHud);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.characterSelector);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.questPanel);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameOverDialog);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dialogueBox);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.transition);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.dialog);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.shop);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gdObject);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.primitiveDrawing);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.scalableProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.moveProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.processor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.velocityBehavior);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.textChangeListener);
    }
}

pub static GDGameLayer_HACK_ANIMATION_NAME: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("ttack"));
pub static GDGameLayer_NO_TILE_SURFACES: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![0; (0) as usize]);
pub static GDGameLayer_NO_WORLD_IMAGE: crate::JavaStatic<Vec<Option<Rc<RefCell<GDWorldImage>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDGameLayer_SHARED_FRAME_FACTORY: crate::JavaStatic<Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>> = crate::JavaStatic::new(|| vec![NullRotationAnimationFactory::getFactoryInstance().map(|reference| reference as Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>)]);
pub static GDGameLayer_NO_EMITTERS: crate::JavaStatic<Vec<Option<Rc<RefCell<GDParticleEmitter>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDGameLayer_MAX_ANDROID_SPRITE_EDGE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 2048);
impl crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface for GDGameLayer {
    fn getGroupInterface(&mut self) -> Vec<Option<Rc<RefCell<crate::org::allbinary::game::identification::Group::Group>>>> { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getGroupInterface(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
}
impl crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface for GDGameLayer {
    fn up(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::up(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn down(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::down(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn right(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::right(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn left(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::left(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn strafeLeft(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::strafeLeft(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn strafeRight(&mut self) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::strafeRight(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn fire(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::fire(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special1(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special1(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special2(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special2(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special3(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special3(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special4(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special4(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
    fn special5(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, p2: Option<Rc<RefCell<crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::special5(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1, p2) }
}
impl crate::org::allbinary::layer::LayerInterface::LayerInterface for GDGameLayer {
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHalfHeight(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHalfHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHalfWidth(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHalfWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getXP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getXP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getYP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getYP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getX2(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getX2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getY2(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getY2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZ2(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZ2(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn isVisible(&mut self) -> bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::isVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn moveDXYZ(&mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::moveDXYZ(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1, p2, p3) }
    fn setVisible(&mut self, p1: bool) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::setVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1) }
    fn implmentsTickableInterface(&mut self) -> bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsTickableInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn implmentsCollidableInterface(&mut self) -> bool { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::implmentsCollidableInterface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
    fn implmentsGameInputInterface(&mut self) -> bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsGameInputInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn implmentsArtificialIntelligenceCompositeInterface(&mut self) -> bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::implmentsArtificialIntelligenceCompositeInterface(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getType(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getType(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
}
impl crate::org::allbinary::layer::NamedInterface::NamedInterface for GDGameLayer {
    fn getName(&mut self) -> String { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getName(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
}
impl crate::org::allbinary::layer::PositionInterface::PositionInterface for GDGameLayer {
    fn setPosition(&mut self, mut x: i32, mut y: i32, mut z: i32) { Self::setPosition(self, x, y, z) }
}
impl crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface for GDGameLayer {
    fn damage(&mut self, mut damage: i32, mut damageType: i32) { Self::damage(self, damage, damageType) }
    fn getDamage(&mut self, mut damageType: i32) -> i32 { Self::getDamage(self, damageType) }
}
impl crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface for GDGameLayer {
    fn isDestroyed(&mut self) -> bool { Self::isDestroyed(self) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDGameLayer {
    fn onEvent(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface for GDGameLayer {
    fn onChangeEvent(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::view::event::ViewPositionEvent::ViewPositionEvent>>>) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onChangeEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDGameLayer {
    fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paint(self, graphics) }
    fn paintThreed(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paintThreed(self, graphics) }
}

impl GDGameLayer {
    

    pub fn clipToSprite(&mut self, mut source: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut anchorX: f64, mut anchorY: f64) {
        if match &(source) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } {
            return;
        }
        self.spriteMask = source.clone();
        self.maskAssignment = { let java_value = (({ let java_field = jcall!(source).as_GDGameLayer_mut().assignment.clone(); java_field })).clone(); java_value }.clone();
        jcall!(source).as_GDGameLayer_mut().maskSource = true;
        jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().maskAnchorX = anchorX.clone();
        jcall!(({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().maskAnchorY = anchorY.clone();
    }
    

    pub fn initPathDrawing(&mut self, mut absolute: bool, mut fill: i32, mut outline: i32, mut thickness: i32) {
        self.initPathDrawing5(absolute.clone(), fill.clone(), outline.clone(), thickness.clone(), true);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn initPathDrawing5(&mut self, mut absolute: bool, mut fill: i32, mut outline: i32, mut thickness: i32, mut clearBetweenFrames: bool) {
        let mut drawing: Option<Rc<RefCell<GDPrimitiveDrawing>>> = GDPrimitiveDrawing::new();
        jcall!(drawing).clearBetweenFrames = clearBetweenFrames.clone();
        jcall!(drawing).absolute = absolute.clone();
        jcall!(drawing).color(true, fill.clone());
        jcall!(drawing).color(false, outline.clone());
        jcall!(drawing).outlineSize = thickness.clone();
        self.primitiveDrawing = drawing.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>);
    }
    

    pub fn initRectanglePath(&mut self, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) {
        self.rectanglePath = GDRectanglePath::new8(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), width.clone(), height.clone(), horizontal.clone(), vertical.clone(), clockwise.clone(), corner.clone(), easing.clone());
    }
    

    // throws Exception
    pub fn rectangleCoordinate(mut owners: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut property: String) -> i32 {
        if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(owners)) }) == 0 {
            return 0;
        }
        let mut owner: Option<Rc<RefCell<dyn GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(owners), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn GDGameLayerDyn>>) }) };
        return ((((jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().rectanglePath.clone(); java_field })).value(property.clone())) as f64).round() as i64) as i32);
    }
    

    // throws Exception
    pub fn initAbilityBar(&mut self, mut atlas: String, mut names: String, mut width: i32, mut height: i32, mut x: i32, mut y: i32, mut size: i32, mut spacing: i32, mut vertical: bool, mut keys: bool) {
        self.abilities = GDAbilityBar::new10(atlas.clone(), names.clone(), width.clone(), height.clone(), x.clone(), y.clone(), size.clone(), spacing.clone(), vertical.clone(), keys.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        { let java_arguments = (width.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (height.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn control(&mut self) -> Option<Rc<RefCell<GDViewControl>>> {
        if match (&self.viewControl, &crate::org::allbinary::game::layer::GDViewControl::GDViewControl_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.viewControl = GDViewControl::new();
        }
        return self.viewControl.clone();
    }
    

    pub fn initField(&mut self, mut width: i32, mut height: i32, mut cellWidth: i32, mut cellHeight: i32) {
        self.field = GDMarchingField::new(width.clone(), height.clone(), cellWidth.clone(), cellHeight.clone());
    }
    

    // throws Exception
    pub fn initResourceBar(&mut self, mut maximum: i32, mut value: f64) {
        self.barMaximum = maximum.clone();
        { let java_arguments = (value.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setBarValue(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn barValue(&mut self) -> f64 {
        return self.barValue.clone();
    }
    

    // throws Exception
    pub fn setBarValue(&mut self, mut value: f64) {
        self.barValue = { let java_value = (((0) as f64).max((((value) as f64).min((self.barMaximum) as f64)) as f64)).clone(); java_value };
        let mut frame: i32 = ((((self.barValue.clone()) as f64).round() as i64) as i32);
        if jcall!(self.gdObject).setAnimationByIndex(frame.clone()) {
            { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::resetAnimation(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        }
    }
    

    pub fn score(&mut self) -> f64 {
        return self.score.clone();
    }
    

    pub fn setScore(&mut self, mut value: f64) {
        self.score = value.clone();
        { let java_receiver = self.bitmapText.clone(); let java_arguments = (format!("{}{}", String::from("@"), ((if value == ((((value) as i64)) as f64) { (((value) as i64)).to_string() } else { (value.clone()).to_string() }))),); jcall!(java_receiver).setText(java_arguments.0); };
    }
    

    // throws Exception
    pub fn initScore(&mut self, mut asset: String, mut metrics: String, mut width: i32, mut height: i32, mut rgb: i32, mut value: f64) {
        { let java_arguments = (asset.clone(), metrics.clone(), 1.0, 0, 0xffffff, String::from(""),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::initBitmapText(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
        jcall!(self.bitmapText).colorGlyphs(String::from("0123456789-."), rgb.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        { let java_arguments = (width.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (height.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (value.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setScore(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn initScrollView(&mut self, mut asset: String, mut width: i32, mut height: i32, mut track: i32, mut thumb: i32) {
        self.scrollView = GDScrollView::new5(asset.clone(), width.clone(), height.clone(), track.clone(), thumb.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        { let java_arguments = (width.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (height.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn textStyle(&mut self) -> Option<Rc<RefCell<GDRichText>>> {
        if match (&self.styledText, &crate::org::allbinary::game::layer::GDRichText::GDRichText_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.styledText = GDRichText::new();
        }
        return self.styledText.clone();
    }
    

    pub fn setTextGeometry(&mut self, mut width: i32, mut height: i32) {
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        { let java_arguments = (width.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (height.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn initBitmapText(&mut self, mut image: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) {
        if match (&self.bitmapText, &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.bitmapText = GDBitmapText::new6(image.clone(), metrics.clone(), scale.clone(), wrap.clone(), tint.clone(), initial.clone());
        }
    }
    

    // throws Exception
    pub fn reflect(&mut self, mut source: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut x: i32, mut y: i32, mut opacity: i32) {
        self.mirrored = true;
        let mut original: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        jcall!(self.gdObject).as_GDObject_mut().zOrder = ({ let java_field = jcall!(original).as_GDObject_mut().zOrder.clone(); java_field }) - 1;
        { let java_arguments = (x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(self.gdObject).as_GDObject_mut().opacity = (((0).max((255).min(opacity))) as f32);
        jcall!(self.gdObject).as_GDObject_mut().scaleX = ({ let java_field = jcall!(original).as_GDObject_mut().scaleX.clone(); java_field }).clone();
        if ({ let java_field = jcall!(original).as_GDObject_mut().animation.clone(); java_field }) < (self.initIndexedAnimationInterfaceArrayP.len() as i32) {
            jcall!(self.gdObject).as_GDObject_mut().animation = ({ let java_field = jcall!(original).as_GDObject_mut().animation.clone(); java_field }).clone();
            { let java_arguments = ({ let java_argument = jcall!(jcall!(source).as_GDGameLayer_mut().initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(original).as_GDObject_mut().animation.clone(); java_field })) as usize]).getFrame(); java_argument },); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(original).as_GDObject_mut().animation.clone(); java_field })) as usize]), java_arguments.0) };
        }
        { let java_receiver = self.gdObject.clone(); let java_arguments = (((-jcall!(original).Angle()) as i16), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
        { let java_arguments = (0_i64.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateGDObject(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn configureUnits(&mut self, mut unitWidth: i32, mut width: i32, mut height: i32) {
        if self.unitWidth == 0 {
            self.unitWidth = unitWidth.clone();
            self.fullWidth = width.clone();
            jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        }
    }
    

    pub fn setUnits(&mut self, mut value: f64) {
        if self.unitWidth > 0 {
            { let java_receiver = self.gdObject.clone(); let java_arguments = (((((0) as f64).max((((self.fullWidth) as f64).min((value * ((self.unitWidth) as f64)) as f64)) as f64)) as i32), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn configurePanel(&mut self, mut left: i32, mut top: i32, mut right: i32, mut bottom: i32, mut tiled: bool) {
        if (self.panelMargins.len() as i32) == 0 {
            self.panelMargins = vec![left.clone(), top.clone(), right.clone(), bottom.clone()];
            self.panelTiled = tiled.clone();
        }
    }
    

    // throws Exception
    pub fn initGrid(&mut self, mut image: String, mut atlas: String, mut columns: i32, mut rows: i32, mut size: i32, mut cells: String, mut solid: String) {
        self.worldImage = vec![GDWorldImage::new1(image.clone())];
        self.grid = GDMutableGrid::new7(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), atlas.clone(), columns.clone(), rows.clone(), size.clone(), cells.clone(), solid.clone());
    }
    

    // throws Exception
    pub fn initTiledScene(&mut self, mut image: String, mut map: String, mut mode: String, mut index: i32, mut fps: f64, mut speed: f64) {
        self.worldImage = vec![GDWorldImage::new1(image.clone())];
        self.tiledScene = GDTiledScene::new5(map.clone(), mode.clone(), index.clone(), fps.clone(), speed.clone());
    }
    

    pub fn pathBox(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32) {
        let mut sx: f64 = (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64);
        let mut sy: f64 = (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64);
        self.pathLeft = { let java_value = (((((x1).min(x2)) as f64) - self.pathOriginX) * sx).clone(); java_value };
        self.pathTop = { let java_value = (((((y1).min(y2)) as f64) - self.pathOriginY) * sy).clone(); java_value };
        self.pathRight = { let java_value = (((((x1).max(x2)) as f64) - self.pathOriginX) * sx).clone(); java_value };
        self.pathBottom = { let java_value = (((((y1).max(y2)) as f64) - self.pathOriginY) * sy).clone(); java_value };
        self.hasPathBox = true;
    }
    

    pub fn hasPathBox(&mut self) -> bool {
        return self.hasPathBox && ((jcall!(self.gdObject).Angle()) as i32) == 0;
    }
    

    pub fn pathContact(&mut self, mut other: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathRight; java_value }) >= (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(other)) }) as f64) + ({ let java_field = jcall!(other).as_GDGameLayer_mut().pathLeft.clone(); java_field }); java_value }) && ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(other)) }) as f64) + ({ let java_field = jcall!(other).as_GDGameLayer_mut().pathRight.clone(); java_field }); java_value }) >= (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathLeft; java_value }) && ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathBottom; java_value }) >= (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(other)) }) as f64) + ({ let java_field = jcall!(other).as_GDGameLayer_mut().pathTop.clone(); java_field }); java_value }) && ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(other)) }) as f64) + ({ let java_field = jcall!(other).as_GDGameLayer_mut().pathBottom.clone(); java_field }); java_value }) >= (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathTop;
    }
    

    pub fn hasPathOrigin(&mut self) -> bool {
        return self.pathFrame && (self.pathOriginX != 0.0 || self.pathOriginY != 0.0);
    }
    

    pub fn spriteOriginX(&mut self) -> i32 {
        return ((((self.pathOriginX * (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32);
    }
    

    pub fn spriteOriginY(&mut self) -> i32 {
        return ((((self.pathOriginY * (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32);
    }
    

    pub fn pathContains(&mut self, mut x: i32, mut y: i32) -> bool {
        let mut sx: f64 = (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64);
        let mut sy: f64 = (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64);
        let mut dx: f64 = ((x - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathOriginX * sx;
        let mut dy: f64 = ((y - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64) + self.pathOriginY * sy;
        return dx >= 0.0 && dx < ((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field })) as f64) * sx && dy >= 0.0 && dy < ((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field })) as f64) * sy;
    }
    

    pub fn pathFrame(&mut self, mut frame: Vec<Option<Rc<RefCell<GDWorldImage>>>>, mut originX: f64, mut originY: f64) {
        self.hasPathBox = false;
        self.worldImage = frame.clone();
        self.pathFrame = true;
        self.pathOriginX = originX.clone();
        self.pathOriginY = originY.clone();
    }
    

    pub fn setSliderAngle(&mut self, mut angle: i32) {
        self.sliderAngle = { let java_value = ((if jcall!(GDCameraProjection::getInstance()).supportsSliderRotation() { angle.clone() } else { 0 })).clone(); java_value };
    }
    

    pub fn sliderCoordinate(&mut self, mut x: i32, mut y: i32, mut horizontal: bool) -> i32 {
        if self.sliderAngle == 0 {
            return (if horizontal { x.clone() } else { y.clone() });
        }
        let mut centerX: f64 = (((({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) as f64) * 0.5;
        let mut centerY: f64 = (((({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) + { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) as f64) * 0.5;
        let mut angle: f64 = ((self.sliderAngle.clone()) as f64).to_radians();
        let mut dx: f64 = ((x) as f64) - centerX;
        let mut dy: f64 = ((y) as f64) - centerY;
        return (((((if horizontal { ({ let java_value = centerX + dx * ((angle.clone()) as f64).cos(); java_value }) + dy * ((angle.clone()) as f64).sin() } else { ({ let java_value = centerY - dx * ((angle.clone()) as f64).sin(); java_value }) + dy * ((angle.clone()) as f64).cos() })) as f64).round() as i64) as i32);
    }
    

    // throws Exception
    pub fn initSelector(&mut self, mut resource: String, mut total: i32, mut unlocked: i32, mut showStars: bool, mut positions: Vec<i32>) {
        if match (&self.selector, &crate::org::allbinary::game::layer::GDLevelSelector::GDLevelSelector_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.selector = GDLevelSelector::new5(resource.clone(), total.clone(), unlocked.clone(), showStars.clone(), positions.clone());
        }
    }
    

    pub fn beginMap(&mut self, mut follow: bool, mut round: bool, mut rotate: bool, mut padding: f64, mut range: f64, mut speed: f64, mut left: f64, mut top: f64, mut areaWidth: f64, mut areaHeight: f64, mut shiftX: i32, mut shiftY: i32, mut elapsed: i64) {
        if match (&self.minimap, &crate::org::allbinary::game::layer::GDMinimap::GDMinimap_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.minimap = GDMinimap::new();
        }
        jcall!(self.minimap).begin(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), follow.clone(), round.clone(), rotate.clone(), padding.clone(), range.clone(), speed.clone(), left.clone(), top.clone(), areaWidth.clone(), areaHeight.clone(), shiftX.clone(), shiftY.clone(), elapsed.clone());
    }
    

    pub fn configureCharacterSelector(&mut self, mut labels: Vec<String>, mut bounds: Vec<i32>, mut animations: Vec<Vec<String>>) {
        jcall!(self.gdObject).updateSize(bounds[(0) as usize].clone(), bounds[(1) as usize].clone());
        { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateSize(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        self.characterSelector = GDCharacterSelector::new(labels.clone(), bounds.clone(), animations.clone());
    }
    

    pub fn configureWeaponHud(&mut self, mut width: i32, mut height: i32, mut hotkeys: bool) {
        jcall!(self.gdObject).as_GDObject_mut().width = width.clone();
        jcall!(self.gdObject).as_GDObject_mut().height = height.clone();
        self.weaponHud = GDWeaponHud::new(width.clone(), height.clone(), hotkeys.clone());
    }
    

    pub fn configureUpgradePicker(&mut self, mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) {
        self.upgradePicker = GDUpgradePicker::new(title.clone(), subtitle.clone(), rerollText.clone(), rerolls.clone(), spacing.clone(), pause.clone(), darken.clone(), escape.clone());
    }
    

    pub fn configureCenteredText(&mut self, mut width: i32, mut height: i32) {
        self.centeredTextBox = true;
        jcall!(self.gdObject).as_GDObject_mut().width = width.clone();
        jcall!(self.gdObject).as_GDObject_mut().height = height.clone();
        { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateSize(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn hitTop(&mut self) -> i32 {
        return ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) - ((if self.centeredTextBox { ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }) / 2 } else { 0 }));
    }
    

    pub fn hitBottom(&mut self) -> i32 {
        return ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) - ((if self.centeredTextBox { ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }) / 2 } else { 0 }));
    }
    

    // throws Exception
    pub fn configureTextBackdrop(&mut self, mut resource: String) {
        jcall!(GDCameraProjection::getInstance()).textBackdrop(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), resource.clone());
    }
    

    pub fn new_struct(mut primitiveDrawing: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut velocityInterface: Option<Rc<RefCell<VelocityProperties>>>, mut remoteInfo: Option<Rc<RefCell<RemoteInfo>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPosition::ViewPositionDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAdjustment: bool) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut primitiveDrawing: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut velocityInterface: Option<Rc<RefCell<VelocityProperties>>>, mut remoteInfo: Option<Rc<RefCell<RemoteInfo>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPosition::ViewPositionDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAdjustment: bool) {
        let this: &mut Self = self;
    this.base.init_struct(remoteInfo.clone(), groupInterface.clone(), gdName.clone(), layerInfo.clone(), viewPosition.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>));
        this.stringUtil = StringUtil::getInstance();
        this.frameUtil = FrameUtil::getInstance();
        this.scaleFactorFactory = ScaleFactorFactory::getInstance();
        this.SCALE_FACTOR = ({ let java_field = jcall!(this.scaleFactorFactory).DEFAULT_SCALE_FACTOR.clone(); java_field }).clone();
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = (({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this)) }) >> 1) - 1;
        this.quarterHeight = (({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getHalfHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this)) }) >> 1) - 1;
        this.indexedAnimationInterfaceArrayP = crate::org::allbinary::animation::NullIndexedAnimationFactory::NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY.with(Clone::clone).clone();
        this.linkedGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.tileSurfaces = GDGameLayer_NO_TILE_SURFACES.with(Clone::clone).clone();
        this.spriteMask = this;
        this.bitmapText = crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone).clone();
        this.rectanglePath = crate::org::allbinary::game::layer::GDRectanglePath::GDRectanglePath_EMPTY.with(Clone::clone).clone();
        this.strokeSurface = crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone).clone();
        this.abilities = crate::org::allbinary::game::layer::GDAbilityBar::GDAbilityBar_EMPTY.with(Clone::clone).clone();
        this.viewControl = crate::org::allbinary::game::layer::GDViewControl::GDViewControl_EMPTY.with(Clone::clone).clone();
        this.field = crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone).clone();
        this.fieldMask = crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone).clone();
        this.scrollView = crate::org::allbinary::game::layer::GDScrollView::GDScrollView_EMPTY.with(Clone::clone).clone();
        this.buttonEffect = crate::org::allbinary::game::layer::GDButtonEffect::GDButtonEffect_EMPTY.with(Clone::clone).clone();
        this.styledText = crate::org::allbinary::game::layer::GDRichText::GDRichText_NONE.with(Clone::clone).clone();
        this.pathOverlay = crate::org::allbinary::game::canvas::GDPathMotion::GDPathMotion_EMPTY.with(Clone::clone).clone();
        this.emitters = GDGameLayer_NO_EMITTERS.with(Clone::clone).clone();
        this.panelMargins = vec![0; (0) as usize];
        this.worldImage = GDGameLayer_NO_WORLD_IMAGE.with(Clone::clone).clone();
        this.recolorizer = crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone).clone();
        this.skeleton = crate::org::allbinary::game::layer::GDSkeletalSprite::GDSkeletalSprite_EMPTY.with(Clone::clone).clone();
        this.tiledScene = crate::org::allbinary::game::layer::GDTiledScene::GDTiledScene_EMPTY.with(Clone::clone).clone();
        this.grid = crate::org::allbinary::game::layer::GDMutableGrid::GDMutableGrid_EMPTY.with(Clone::clone).clone();
        this.renderView = crate::org::allbinary::game::layer::GDRenderView::GDRenderView_EMPTY.with(Clone::clone).clone();
        this.lightMap = crate::org::allbinary::game::layer::GDLightMap::GDLightMap_NONE.with(Clone::clone).clone();
        this.selector = crate::org::allbinary::game::layer::GDLevelSelector::GDLevelSelector_NONE.with(Clone::clone).clone();
        this.minimap = crate::org::allbinary::game::layer::GDMinimap::GDMinimap_NONE.with(Clone::clone).clone();
        this.chatBubble = crate::org::allbinary::game::layer::GDChatBubble::GDChatBubble_NONE.with(Clone::clone).clone();
        this.viewZoom = 1.0;
        this.titleMenu = crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu_EMPTY.with(Clone::clone).clone();
        this.upgradePicker = crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone).clone();
        this.gamepadTester = crate::org::allbinary::game::canvas::GDGamepadTester::GDGamepadTester_NONE.with(Clone::clone).clone();
        this.weaponHud = crate::org::allbinary::game::canvas::GDWeaponHud::GDWeaponHud_EMPTY.with(Clone::clone).clone();
        this.characterSelector = crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector_EMPTY.with(Clone::clone).clone();
        this.questPanel = crate::org::allbinary::game::canvas::GDQuestUI::Panel_EMPTY.with(Clone::clone).clone();
        this.gameOverDialog = crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone).clone();
        this.dialogueBox = crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone).clone();
        this.transition = crate::org::allbinary::game::canvas::GDFlashTransition::GDFlashTransition_NONE.with(Clone::clone).clone();
        this.dialog = crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog_EMPTY.with(Clone::clone).clone();
        this.shop = crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone).clone();
        this.floatingLabel = String::from("");
        this.sceneLayerVisible = true;
        this.scalableProcessor = ScalableBaseProcessor::getInstance();
        this.moveProcessor = MoveProcessor::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this)), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this))).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>);
        this.processor = this.moveProcessor.clone();
        this.velocityBehavior = crate::org::allbinary::game::physics::velocity::DragVelocityBehavior::DragVelocityBehavior_instance.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::physics::velocity::VelocityBehaviorBase::VelocityBehaviorBaseDyn>>);
        this.textChangeListener = GDTextChangeListener::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this)), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this))).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>>);
        this.timedAnimation = -1;
        this.textEntryValue = String::from("");
        // super(...) is in the struct literal above
        this.primitiveDrawing = primitiveDrawing.clone();
        this.gameLayerList = gameLayerList.clone();
        this.gameLayerDestroyedList = gameLayerDestroyedList.clone();
        this.behaviorList = behaviorList.clone();
        this.gdObject = gdObject.clone();
        this.animationPaused = false;
        this.projectWidth = false;
        this.velocityInterface = velocityInterface.clone();
        { let java_arguments = (({ let java_field = jcall!(this.gdObject).as_GDObject_mut().xP.clone(); java_field }).clone(), ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().yP.clone(); java_field }).clone(), ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::initPositionXYZ(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this), java_arguments.0, java_arguments.1, java_arguments.2) };
        { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::initPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this)) };
        this.worldImage = { let java_value = (({ let java_field = jcall!(gdObject).as_GDObject_mut().sharedFrame.clone(); java_field })).clone(); java_value }.clone();
        let mut factories: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>> = (if (this.worldImage.len() as i32) == 0 { animationInterfaceFactoryInterfaceArray.clone() } else { GDGameLayer_SHARED_FRAME_FACTORY.with(Clone::clone).clone() });
        let mut size: i32 = (factories.len() as i32).clone();
        let mut spriteProjection: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>> = GDCameraProjection::getInstance();
        let mut rasterLimit: i32 = (if AndroidUtil::isAndroid() { GDGameLayer_MAX_ANDROID_SPRITE_EDGE.with(Clone::clone).clone() } else { i32::MAX.clone() });
        let mut targetWidth: i32 = jcall!(this.gdObject).Width(crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.with(Clone::clone).clone());
        let mut targetHeight: i32 = jcall!(this.gdObject).Height(crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.with(Clone::clone).clone());
        let mut longestSide: i32 = (targetWidth).max(targetHeight);
        if longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0 {
            this.spriteRasterWidth = { let java_value = ((1).max((((((targetWidth) as i64) * ((rasterLimit) as i64) / ((longestSide) as i64))) as i32))).clone(); java_value };
            this.spriteRasterHeight = { let java_value = ((1).max((((((targetHeight) as i64) * ((rasterLimit) as i64) / ((longestSide) as i64))) as i32))).clone(); java_value };
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for index in (0..size) {
            let mut animationName: String = jcall!(this.gdObject).getAnimationFromIndex(index.clone());
            let mut scaleProperties: Option<Rc<RefCell<ScaleProperties>>> = ScaleProperties::new();
            jcall!(scaleProperties).scaleX = ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().initScaleX.clone(); java_field }) * ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().customScale.clone(); java_field });
            jcall!(scaleProperties).scaleY = ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().initScaleY.clone(); java_field }) * ({ let java_field = jcall!(this.gdObject).as_GDObject_mut().customScale.clone(); java_field });
            jcall!(scaleProperties).scaleWidth = (if this.spriteRasterWidth > 0 { this.spriteRasterWidth.clone() } else { targetWidth.clone() });
            jcall!(scaleProperties).scaleHeight = (if this.spriteRasterHeight > 0 { this.spriteRasterHeight.clone() } else { targetHeight.clone() });
            if ({ let java_value = this.spriteRasterWidth == 0 && animationName != ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }); java_value }) && animationName.find(&GDGameLayer_HACK_ANIMATION_NAME.with(Clone::clone).clone()).map(|index| index as i32).unwrap_or(-1) >= 0 {
                jcall!(scaleProperties).shouldScale = true;
            }
            if !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory::CustomTextBoxIndexedAnimationFactory, _>(&(factories[(index) as usize])).is_some()) {
                jcall!(factories[(index) as usize]).setInitialScale(scaleProperties.clone());
            }
        }
        this.initIndexedAnimationInterfaceArrayP = { let java_value = ({ let java_arguments = (this.gdObject.clone(), factories.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::init(jcall!(animationBehavior), java_arguments.0, java_arguments.1) }).clone(); java_value };
        for mut animation in (this.initIndexedAnimationInterfaceArrayP).clone() {
            jcall!(spriteProjection).prepareSprite(animation.clone());
        }
        { let java_arguments = (this.initIndexedAnimationInterfaceArrayP.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setIndexedAnimationInterfaceArray(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this), java_arguments.0) };
        if ({ let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getSize(jcall!(this.initIndexedAnimationInterfaceArrayP[(0) as usize])) }) >= 90 && rotationAdjustment {
            this.resetAnimationBehavior = { let java_value = (ResetRotationAnimationBehavior::ResetRotationAnimationBehavior::getInstance()).clone(); java_value }.map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>>);
        } else {
            this.resetAnimationBehavior = { let java_value = (ResetAnimationBehavior::getInstance()).clone(); java_value };
        }
        { let java_arguments = (crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this)),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::add(jcall!(animationBehavior), java_arguments.0) };
        let mut dimensionalBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>> = None;
        if (this.initIndexedAnimationInterfaceArrayP.len() as i32) > 0 && jcall!(this.initIndexedAnimationInterfaceArrayP[(0) as usize]).isThreed() {
            dimensionalBehavior = GDThreedBehavior::new(animationBehavior.clone(), this.initIndexedAnimationInterfaceArrayP).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>);
        } else {
            dimensionalBehavior = GDTwodBehavior::new(animationBehavior.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>);
        }
        this.dimensionalBehavior = dimensionalBehavior.clone();
        this.combatBaseBehaviorP = { let java_value = (CombatBaseBehavior::new({ let java_argument = DamageableBaseBehavior::getInstance(); java_argument }, GDDestroyableSimpleBehavior::new(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this))).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>>))).clone(); java_value };
        jcall!(this.dimensionalBehavior).reset(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*this)), gdObject.clone());
        this.rectangleArrayOfArrays = rectangleArrayOfArrays.clone();
    }

    pub fn new(mut primitiveDrawing: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut velocityInterface: Option<Rc<RefCell<VelocityProperties>>>, mut remoteInfo: Option<Rc<RefCell<RemoteInfo>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPosition::ViewPositionDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAdjustment: bool) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
        this
    }
    

    pub fn hasCollisionMask(&mut self) -> bool {
        if !self.rectangleArrayOfArrays.is_empty() && (self.rectangleArrayOfArrays.len() as i32) > 0 && (self.rectangleArrayOfArrays[(0) as usize].len() as i32) > 0 {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn setGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        self.assignment += 1;
        self.gamepadTester = { let java_value = (crate::org::allbinary::game::canvas::GDGamepadTester::GDGamepadTester_NONE.with(Clone::clone)).clone(); java_value }.clone();
        self.strokeSurface = { let java_value = (crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
        if !match (&self.skeleton, &crate::org::allbinary::game::layer::GDSkeletalSprite::GDSkeletalSprite_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.skeleton = { let java_value = (crate::org::allbinary::game::layer::GDSkeletalSprite::GDSkeletalSprite_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
            self.worldImage = { let java_value = (GDGameLayer_NO_WORLD_IMAGE.with(Clone::clone)).clone(); java_value }.clone();
        }
        self.spriteMask = None /* Java this: a &mut self method has no Rc of itself */;
        self.maskSource = false;
        let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
        for index in (0..size) {
            { let java_arguments = (self.initIndexedAnimationInterfaceArrayP[(index) as usize].clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::resetFrameTime(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            { let java_arguments = ({ let java_argument = jcall!(self.frameUtil).getFrameForAngle(((0) as i16), 1); java_argument },); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]), java_arguments.0) };
        }
        jcall!(gdObject).as_GDObject_mut().angleP = ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().angleP.clone(); java_field }).clone();
        jcall!({ let receiver = jcall!(self.dimensionalBehavior).getAnimationBehavior(); receiver }).setAnimationArray(self.initIndexedAnimationInterfaceArrayP.clone());
        { let java_arguments = (self.initIndexedAnimationInterfaceArrayP.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setIndexedAnimationInterfaceArray(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        jcall!(self.dimensionalBehavior).reset(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), gdObject.clone());
        self.gdObject = gdObject.clone();
        self.animationPaused = false;
        self.projectWidth = false;
        self.recolorizer = { let java_value = (crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
        self.mirrored = false;
        self.emitters = { let java_value = (GDGameLayer_NO_EMITTERS.with(Clone::clone)).clone(); java_value }.clone();
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().xP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().yP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::initPositionXYZ(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2) };
        { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::initPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        { let java_arguments = (false,); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setDestroyed(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn set(&mut self, mut gl: Option<Rc<RefCell<dyn GL>>>) {
        let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
        let mut openGLSurfaceChangedInterface: Option<Rc<RefCell<dyn OpenGLSurfaceChangedInterface>>> = None;
        for index in (0..size) {
            openGLSurfaceChangedInterface = { let reference = (self.initIndexedAnimationInterfaceArrayP[(index) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn OpenGLSurfaceChangedInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) };
            jcall!(openGLSurfaceChangedInterface).set(gl.clone());
        }
    }
    

    pub fn getVelocityProperties(&mut self) -> Option<Rc<RefCell<VelocityProperties>>> {
        return self.velocityInterface.clone();
    }
    

    pub fn setRotation(&mut self, mut angleAdjustment: i16) {
        jcall!({ let receiver = jcall!(self.dimensionalBehavior).getAnimationBehavior(); receiver }).setRotation(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), angleAdjustment.clone());
    }
    

    pub fn getInitIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> {
        return self.initIndexedAnimationInterfaceArrayP.clone();
    }
    

    pub fn setIndexedAnimationInterfaceArray(&mut self, mut animationInterface: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) {
        self.indexedAnimationInterfaceArrayP = animationInterface.clone();
    }
    

    pub fn getIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> {
        return self.indexedAnimationInterfaceArrayP.clone();
    }
    

    pub fn getIndexedAnimationInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>> {
        return self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone();
    }
    

    pub fn getCombatBaseBehavior(&mut self) -> Option<Rc<RefCell<CombatBaseBehavior>>> {
        return self.combatBaseBehaviorP.clone();
    }
    

    // throws Exception
    pub fn damage(&mut self, mut damage: i32, mut damageType: i32) {
        jcall!({ let receiver = jcall!(self.combatBaseBehaviorP).getDamageableBaseBehavior(); receiver }).damage(damage.clone(), damageType.clone());
    }
    

    // throws Exception
    pub fn getDamage(&mut self, mut damageType: i32) -> i32 {
        return jcall!({ let receiver = jcall!(self.combatBaseBehaviorP).getDamageableBaseBehavior(); receiver }).getDamage(damageType.clone());
    }
    

    // throws Exception
    pub fn isDestroyed(&mut self) -> bool {
        return { let java_arguments = (); crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn::isDestroyed(jcall!({ let receiver = jcall!(self.combatBaseBehaviorP).getDestroyableBaseBehavior(); receiver })) };
    }
    

    // throws Exception
    pub fn setDestroyed(&mut self, mut destroyed: bool) {
        jcall!(self.gameLayerList).remove(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))));
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.gameLayerDestroyedList), java_arguments.0) };
        jcall!({ let receiver = jcall!(self.combatBaseBehaviorP).getDestroyableBaseBehavior(); receiver }).setDestroyed(destroyed.clone());
    }
    

    pub fn r#move(&mut self) {
        let mut velocityX: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!(self.velocityInterface)) }).getUnscaled();
        let mut velocityY: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!(self.velocityInterface)) }).getUnscaled();
        self.realX = self.realX + velocityX;
        self.realY = self.realY + velocityY;
        let mut scaleFactorValue: i32 = ({ let java_field = jcall!(self.scaleFactorFactory).DEFAULT_SCALE_VALUE.clone(); java_field }).clone();
        let mut x: i32 = (((self.realX / ((scaleFactorValue) as i64))) as i32);
        let mut y: i32 = (((self.realY / ((scaleFactorValue) as i64))) as i32);
        { let java_arguments = (x.clone(), y.clone(), self.z.clone(),); self.base.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn isMovingX(&mut self) -> i32 {
        return (jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!(self.velocityInterface)) }).getScaled() / self.SCALE_FACTOR);
    }
    

    pub fn isMovingY(&mut self) -> i32 {
        return (jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!(self.velocityInterface)) }).getScaled() / self.SCALE_FACTOR);
    }
    

    pub fn setPosition(&mut self, mut x: i32, mut y: i32, mut z: i32) {
        { let java_arguments = (x.clone(), y.clone(), z.clone(),); self.base.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
        let mut scaleFactorValue: i32 = ({ let java_field = jcall!(ScaleFactorFactory::getInstance()).DEFAULT_SCALE_VALUE.clone(); java_field }).clone();
        self.realX = ((x * scaleFactorValue) as i64);
        self.realY = ((y * scaleFactorValue) as i64);
    }
    

    pub fn AddForceUsingPolarCoordinates(&mut self, mut angle: f64, mut length: f64, mut clearing: f64) {
        self.AddForceUsingPolarCoordinates_float_float_float(((angle) as f32), ((length) as f32), ((clearing) as f32));
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn AddForceUsingPolarCoordinates_float_float_float(&mut self, mut angle: f32, mut length: f32, mut clearing: f32) {
        let mut adjustedAngle: i16 = ((angle) as i16);
        while ((adjustedAngle) as i32) > 359 {
            adjustedAngle = ((((adjustedAngle) as i32) - 360) as i16);
        }
        while ((adjustedAngle) as i32) < 0 {
            adjustedAngle = ((((adjustedAngle) as i32) + 360) as i16);
        }
        jcall!(self.gdObject).as_GDObject_mut().forceAngle = ((adjustedAngle) as i32);
        jcall!(self.velocityInterface).setVelocityi(((length) as i64) * ((self.SCALE_FACTOR2) as i64), ((adjustedAngle) as i32), 0);
        if clearing == 1.0_f32 {
            if match (&self.processor, &self.moveProcessor) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                self.processor = MoveAndUpdateProcessor::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>);
            }
        }
    }
    

    pub fn linearVelocityAngle(&mut self) -> i32 {
        let mut vx: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) }).getUnscaled();
        let mut vy: i64 = jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getVelocityProperties(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) }).getUnscaled();
        return ((((((((vy) as f64).atan2((vx) as f64)) as f64).to_degrees()) as f64).round() as i64) as i32);
    }
    

    pub fn StopForce(&mut self) {
        jcall!(self.velocityInterface).setVelocityi(0_i64.clone(), 0, 0);
    }
    

    pub fn AddForce(&mut self, mut x: f64, mut y: f64) {
        { let java_arguments = ({ let java_argument = ((((x.clone()) as f64).round() as i64) as i32); java_argument }, ((((y.clone()) as f64).round() as i64) as i32),); self.AddForce_int_int(java_arguments.0, java_arguments.1) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn AddForce_int_int(&mut self, mut x: i32, mut y: i32) {
        jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityXBasicDecimalP(jcall!(self.velocityInterface)) }).setint(x * self.SCALE_FACTOR2);
        jcall!({ let java_arguments = (); crate::org::allbinary::game::physics::velocity::BasicVelocityInterface::BasicVelocityInterface::getVelocityYBasicDecimalP(jcall!(self.velocityInterface)) }).setint(y * self.SCALE_FACTOR2);
    }
    

    pub fn rememberPlacement(&mut self) {
        self.placementX = { let java_value = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().xP.clone(); java_field })).clone(); java_value }.clone();
        self.placementY = { let java_value = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().yP.clone(); java_field })).clone(); java_value }.clone();
        self.hasPlacement = true;
    }
    

    pub fn restorePlacement(&mut self) {
        if !match (&self.titleMenu, &crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.titleMenu).reset(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)));
        }
        if !match (&self.upgradePicker, &crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.upgradePicker).reset();
        }
        if !match (&self.characterSelector, &crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.characterSelector).reset();
        }
        if !match (&self.gameOverDialog, &crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.gameOverDialog).reset();
        }
        if !match (&self.dialogueBox, &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.dialogueBox).reset();
        }
        self.transition = { let java_value = (crate::org::allbinary::game::canvas::GDFlashTransition::GDFlashTransition_NONE.with(Clone::clone)).clone(); java_value }.clone();
        self.textEntryActive = false;
        self.textEntryValue = String::from("");
        if !match (&self.dialog, &crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.dialog).reset(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)));
        }
        if !match (&self.shop, &crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.shop).reset(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)));
        }
        self.floatingLabel = String::from("");
        if self.hasPlacement {
            jcall!(self.gdObject).as_GDObject_mut().setX_int(self.placementX.clone());
            jcall!(self.gdObject).as_GDObject_mut().setY_int(self.placementY.clone());
            { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updatePosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        }
    }
    

    pub fn updatePosition(&mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().xP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().yP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().zOrder.clone(); java_field }).clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn updateSize(&mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setWidth(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::setHeight(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    // throws Exception
    pub fn process(&mut self, mut timeDelta: i64) {
        jcall!(self.processor).processt(timeDelta.clone());
    }
    

    pub fn updateGDObject(&mut self, mut timeDelta: i64) {
        jcall!(self.gdObject).as_GDObject_mut().setX_int(self.x.clone());
        jcall!(self.gdObject).as_GDObject_mut().setY_int(self.y.clone());
        { let java_arguments = (timeDelta.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateRotation(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        let mut opacity: i32 = ((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field })) as i32);
        if opacity < 0 {
            opacity = 0;
        }
        let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
        for index in (0..size) {
            jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).setAlpha(opacity.clone());
            jcall!(self.scalableProcessor).process(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), self.initIndexedAnimationInterfaceArrayP[(index) as usize].clone());
            if !match (&({ let java_field = jcall!(self.gdObject).as_GDObject_mut().basicColor.clone(); java_field }), &({ let java_field = jcall!(BasicColorFactory::getInstance()).NULL_COLOR.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).changeBasicColor(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().basicColor.clone(); java_field }).clone());
            }
        }
    }
    

    // throws Exception
    pub fn hasAnimationEnded(&mut self) -> bool {
        let mut current: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>> = self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone();
        return GDIndividualAnimationBehavior::GDIndividualAnimationBehavior::hasAnimationEnded(current.clone());
    }
    

    pub fn resetFrameTime(&mut self, mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) {
        if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::animation::IndexedAnimationBehavior::IndexedAnimationBehavior, _>(&(jcall!(animation).getAnimationBehavior())).is_some() {
            let mut behavior: Option<Rc<RefCell<IndexedAnimationBehavior>>> = (jcall!(animation).getAnimationBehavior()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<IndexedAnimationBehavior>() }, "ClassCastException: not a IndexedAnimationBehavior"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<IndexedAnimationBehavior>) } });
            jcall!(behavior).elapsedTime = 0_i64;
        }
    }
    

    pub fn pauseAnimation(&mut self) {
        self.pausedFrame = { let java_value = ({ let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getIndexedAnimationInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) }).clone(); java_value };
        self.animationPaused = true;
    }
    

    pub fn changeFrame(&mut self, mut frame: i32) {
        { let java_arguments = (frame.clone(),); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getIndexedAnimationInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }), java_arguments.0) };
        self.pausedFrame = frame.clone();
    }
    

    pub fn advanceSingleFrame(&mut self, mut delta: i64, mut duration: i32) {
        if self.timedAnimation != ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field }) {
            self.timedAnimation = { let java_value = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })).clone(); java_value }.clone();
            self.singleFrameElapsed = 0_i64;
        }
        self.singleFrameDuration = duration.clone();
        if !self.animationPaused && duration >= 0 && self.singleFrameElapsed < ((duration) as i64) {
            self.singleFrameElapsed += ((((delta) as f64) * (((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().timeScale.clone(); java_field })) as f64)).abs()) as f64).round() as i64;
        }
    }
    

    // throws Exception
    pub fn singleFrameEnded(&mut self) -> bool {
        if self.timedAnimation != ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field }) {
            return false;
        }
        return self.singleFrameDuration >= 0 && self.singleFrameElapsed >= ((self.singleFrameDuration) as i64);
    }
    

    pub fn resetAnimation(&mut self) {
        self.pausedFrame = 0;
        self.timedAnimation = -1;
        { let java_arguments = (self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::resetFrameTime(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        jcall!(self.resetAnimationBehavior).resetAnimation(self.indexedAnimationInterfaceArrayP.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field }).clone());
    }
    

    // throws Exception
    pub fn animate(&mut self, mut timeDelta: i64) {
        jcall!(self.velocityBehavior).reduce(self.velocityInterface.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::physics::velocity::BasicVelocityProperties::BasicVelocityPropertiesDyn>>), 30, 100);
        if !match (&({ let java_field = jcall!(self.gdObject).as_GDObject_mut().video.clone(); java_field }), &crate::org::allbinary::game::layout::GDVideoTimeline::GDVideoTimeline_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut clip: Option<Rc<RefCell<GDVideoTimeline>>> = ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().video.clone(); java_field }).clone();
            jcall!(clip).advance(timeDelta.clone());
            jcall!(self.gdObject).as_GDObject_mut().animation = jcall!(clip).strip();
            { let java_arguments = (jcall!(clip).offset(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::changeFrame(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        } else if self.animationPaused {
            let mut current: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>> = { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getIndexedAnimationInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
            if ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!(current)) }) != self.pausedFrame && self.pausedFrame >= 0; java_value }) && self.pausedFrame < { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getSize(jcall!(current)) } {
                { let java_arguments = (self.pausedFrame.clone(),); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(current), java_arguments.0) };
            }
        } else {
            jcall!({ let receiver = jcall!(self.dimensionalBehavior).getAnimationBehavior(); receiver }).animate(self.gdObject.clone(), self.initIndexedAnimationInterfaceArrayP.clone(), timeDelta.clone());
        }
        { let java_arguments = (); crate::org::allbinary::animation::Animation::AnimationDyn::nextFrame(jcall!(self.primitiveDrawing)) };
    }
    

    pub fn updateRotation(&mut self, mut timeDelta: i64) {
        jcall!(self.dimensionalBehavior).updateRotation(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), timeDelta.clone());
    }
    

    pub fn setScaleWidth(&mut self, mut value: f32) {
        jcall!(self.gdObject).as_GDObject_mut().scaleX = value.clone();
        self.projectWidth = { let java_value = (({ let java_value = jcall!(GDCameraProjection::getInstance()).supportsWidthScale(); java_value }) && match (&self.scalableProcessor, &ScalableBaseProcessor::getInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }).clone(); java_value };
        if !self.projectWidth {
            { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::setScalable(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
            { let java_arguments = (0_i64.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateGDObject(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        }
        { let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::updateSize(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn setScalable(&mut self) {
        self.projectWidth = false;
        if match (&self.scalableProcessor, &ScalableBaseProcessor::getInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
            for index in (0..size) {
                jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).setMaxScale(5.0_f32, 5.0_f32);
            }
        }
        self.scalableProcessor = { let java_value = (ScalableProcessor::ScalableProcessor::getInstance()).clone(); java_value }.map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>>);
    }
    

    // throws Exception
    pub fn isDestination(&mut self, mut gdGameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> bool {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn AnimationFrameCount(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getSize(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getIndexedAnimationInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) };
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        { let java_arguments = (graphics.clone(), self.viewOriginX.clone(), self.viewOriginY.clone(), false,); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::paintView(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    pub fn paintView(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut originX: i32, mut originY: i32, mut captured: bool) {
        if self.maskSource {
            return;
        }
        let mut source: Option<Rc<RefCell<dyn GDGameLayerDyn>>> = self.spriteMask.clone();
        if match &(source) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } || !({ let java_field = jcall!(source).as_GDGameLayer_mut().maskSource.clone(); java_field }) || ({ let java_field = jcall!(source).as_GDGameLayer_mut().assignment.clone(); java_field }) != self.maskAssignment {
            { let java_arguments = (graphics.clone(), originX.clone(), originY.clone(), captured.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::paintContents(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
            return;
        }
        let mut mask: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(source).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut width: i32 = ((((({ let java_field = jcall!(mask).as_GDObject_mut().width.clone(); java_field })) as f32) * (({ let java_field = jcall!(mask).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f32).round() as i32;
        let mut height: i32 = ((((({ let java_field = jcall!(mask).as_GDObject_mut().height.clone(); java_field })) as f32) * (({ let java_field = jcall!(mask).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f32).round() as i32;
        if width <= 0 || height <= 0 {
            return;
        }
        let mut x: i32 = ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(source)) }) - ((if captured { originX.clone() } else { ({ let java_field = jcall!(source).as_GDGameLayer_mut().viewOriginX.clone(); java_field }).clone() })); java_value }) - ((((((width) as f64) * ({ let java_field = jcall!(mask).as_GDObject_mut().maskAnchorX.clone(); java_field })) as f64).round() as i64) as i32);
        let mut y: i32 = ({ let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(source)) }) - ((if captured { originY.clone() } else { ({ let java_field = jcall!(source).as_GDGameLayer_mut().viewOriginY.clone(); java_field }).clone() })); java_value }) - ((((((height) as f64) * ({ let java_field = jcall!(mask).as_GDObject_mut().maskAnchorY.clone(); java_field })) as f64).round() as i64) as i32);
        let mut clipX: i32 = jcall!(graphics).getClipX();
        let mut clipY: i32 = jcall!(graphics).getClipY();
        let mut clipWidth: i32 = jcall!(graphics).getClipWidth();
        let mut clipHeight: i32 = jcall!(graphics).getClipHeight();
        let mut projection: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>> = GDCameraProjection::getInstance();
        let mut saved: i32 = jcall!(projection).clipViewport(graphics.clone(), x.clone(), y.clone(), width.clone(), height.clone());
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_arguments = (graphics.clone(), originX.clone(), originY.clone(), captured.clone(),); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::paintContents(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(projection).restoreViewport(graphics.clone(), saved.clone(), clipX.clone(), clipY.clone(), clipWidth.clone(), clipHeight.clone());
        }
    }
    

    pub fn paintContents(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut originX: i32, mut originY: i32, mut captured: bool) {
        if !self.sceneLayerVisible {
            return;
        }
        if (self.transition.len() as i32) != 0 {
            jcall!(self.transition[(0) as usize]).paint(graphics.clone());
            return;
        }
        if !match (&self.lightMap, &crate::org::allbinary::game::layer::GDLightMap::GDLightMap_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.lightMap).paint(graphics.clone());
            return;
        }
        if !match (&self.chatBubble, &crate::org::allbinary::game::layer::GDChatBubble::GDChatBubble_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.chatBubble).paint(graphics.clone(), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)));
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_arguments = (graphics.clone(),); self.base.paintFirst(java_arguments.0) };
            let mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>> = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getViewPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
            let mut x: i32 = jcall!(viewPosition).getX() - originX;
            let mut y: i32 = jcall!(viewPosition).getY() - originY;
            if !match (&self.strokeSurface, &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.strokeSurface).paint(graphics.clone(), x.clone(), y.clone());
                return;
            }
            if !captured && !match (&self.renderView, &crate::org::allbinary::game::layer::GDRenderView::GDRenderView_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.renderView).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone()) {
                return;
            }
            let mut zoom: f64 = (if captured { 1.0 } else { self.viewZoom.clone() });
            let mut projection: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>> = GDCameraProjection::getInstance();
            let mut widthScale: f32 = (if self.projectWidth { (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs() } else { 1.0_f32 });
            if widthScale == 0.0_f32 {
                return;
            }
            let mut spriteGraphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> = (if widthScale == 1.0_f32 { graphics.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>) } else { (jcall!(projection).scaleWidth(graphics.clone(), widthScale.clone(), x.clone())).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>) });
            if self.mirrored {
                jcall!(projection).reflect(graphics.clone(), zoom.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone());
            } else if zoom != 1.0 {
                jcall!(projection).transform(graphics.clone(), zoom.clone());
            }
            if self.sliderAngle != 0 {
                { let java_receiver = projection.clone(); let java_arguments = (graphics.clone(), zoom.clone(), self.sliderAngle.clone(), { let java_argument = x + (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) / 2; java_argument }, y + (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }; java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) / 2,); jcall!(java_receiver).rotateSlider(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4); };
            }
            let mut palette: Option<Rc<RefCell<GDRecolorizer>>> = self.recolorizer.clone();
            let mut fade: bool = ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field }) < 255.0_f32 && ((if match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { (self.worldImage.len() as i32) == 0 } else { self.tiledImage || (self.panelMargins.len() as i32) > 0 }));
            let mut previousAlpha: f32 = (if fade { { let java_receiver = projection.clone(); let java_arguments = (graphics.clone(), (0.0_f32).max(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field }) / 255.0_f32),); let java_result = jcall!(java_receiver).beginOpacity(java_arguments.0, java_arguments.1); java_result } } else { 1.0_f32 });
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if !match (&self.field, &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.field).paintFill(graphics.clone());
                }
                if !match (&self.fieldMask, &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (self.worldImage.len() as i32) > 0 {
                    jcall!(self.fieldMask).paint(spriteGraphics.clone(), self.worldImage[(0) as usize].clone(), x.clone(), y.clone());
                    return;
                }
                if (self.emitters.len() as i32) != 0 {
                    jcall!(self.emitters[(0) as usize]).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.pathOverlay, &crate::org::allbinary::game::canvas::GDPathMotion::GDPathMotion_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.pathOverlay).paint(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), graphics.clone(), x.clone(), y.clone());
                }
                if !match (&self.viewControl, &crate::org::allbinary::game::layer::GDViewControl::GDViewControl_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.viewControl).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.dialogueBox, &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.dialogueBox).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone());
                    return;
                }
                if !match (&self.gameOverDialog, &crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.gameOverDialog).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone());
                    return;
                }
                if !match (&self.questPanel, &crate::org::allbinary::game::canvas::GDQuestUI::Panel_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    { let java_arguments = (graphics.clone(), x.clone(), y.clone(),); crate::org::allbinary::game::canvas::GDQuestUI::PanelDyn::paint(jcall!(self.questPanel), java_arguments.0, java_arguments.1, java_arguments.2) };
                    return;
                }
                if !match (&self.characterSelector, &crate::org::allbinary::game::canvas::GDCharacterSelector::GDCharacterSelector_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.characterSelector).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.weaponHud, &crate::org::allbinary::game::canvas::GDWeaponHud::GDWeaponHud_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    { let java_receiver = self.weaponHud.clone(); let java_arguments = (graphics.clone(), x.clone(), y.clone(), (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64),); jcall!(java_receiver).paint(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                    return;
                }
                if (self.gamepadTester.len() as i32) > 0 {
                    jcall!(self.gamepadTester[(0) as usize]).paint(graphics.clone(), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), x.clone(), y.clone());
                    return;
                }
                if !match (&self.upgradePicker, &crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.upgradePicker).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone());
                    return;
                }
                if !match (&self.abilities, &crate::org::allbinary::game::layer::GDAbilityBar::GDAbilityBar_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.abilities).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.buttonEffect, &crate::org::allbinary::game::layer::GDButtonEffect::GDButtonEffect_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.buttonEffect).paint(graphics.clone(), x.clone(), y.clone()) {
                    return;
                }
                if !match (&self.scrollView, &crate::org::allbinary::game::layer::GDScrollView::GDScrollView_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.scrollView).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.styledText, &crate::org::allbinary::game::layer::GDRichText::GDRichText_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.styledText).paint(graphics.clone(), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), x.clone(), y.clone()) {
                    { let java_arguments = (graphics.clone(), x.clone(), y.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.primitiveDrawing), java_arguments.0, java_arguments.1, java_arguments.2) };
                } else if (self.worldImage.len() as i32) > 0 || !match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    let mut image: Option<Rc<RefCell<GDWorldImage>>> = (if match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { self.worldImage[(0) as usize].clone() } else { { let java_receiver = palette.clone(); let java_arguments = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getFrame(jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn::getIndexedAnimationInterface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) })) }; java_argument },); let java_result = jcall!(java_receiver).frame(java_arguments.0, java_arguments.1); java_result } });
                    if self.pathFrame {
                        let mut sx: f32 = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs();
                        let mut sy: f32 = (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs();
                        { let java_receiver = image.clone(); let java_arguments = (graphics.clone(), { let java_argument = x - ((((self.pathOriginX * ((sx) as f64)) as f64).round() as i64) as i32); java_argument }, { let java_argument = y - ((((self.pathOriginY * ((sy) as f64)) as f64).round() as i64) as i32); java_argument }, { let java_argument = ((jcall!(self.gdObject).Angle()) as i32); java_argument }, { let java_argument = ((((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field })) as f32) * sx) as f32).round() as i32; java_argument }, ((((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field })) as f32) * sy) as f32).round() as i32,); jcall!(java_receiver).draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
                    } else if (self.panelMargins.len() as i32) > 0 {
                        jcall!(image).panel(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(), self.panelMargins.clone(), self.panelTiled.clone());
                    } else if self.tiledImage {
                        { let java_receiver = image.clone(); let java_arguments = (graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(), { let java_argument = ((((self.textureOffsetX.clone()) as f64).floor()) as i32); java_argument }, ((((self.textureOffsetY.clone()) as f64).floor()) as i32), ((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field })) as i32),); jcall!(java_receiver).tile(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
                    } else {
                        let mut rgb: i32 = (if match (&({ let java_field = jcall!(self.gdObject).as_GDObject_mut().basicColor.clone(); java_field }), &({ let java_field = jcall!(BasicColorFactory::getInstance()).NULL_COLOR.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { 0xffffff } else { jcall!(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().basicColor.clone(); java_field })).intValue() & 0xffffff });
                        let mut opacity: i32 = (0).max((255).min(((({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field })) as i32)));
                        if ({ let java_value = ({ let java_value = crate::java::lang::Object::java_array_same(&self.worldImage, &({ let java_field = jcall!(self.gdObject).as_GDObject_mut().sharedFrame.clone(); java_field })) && (self.worldImage.len() as i32) > 0 && match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && rgb == 0xffffff && opacity == 255 && ((jcall!(self.gdObject).Angle()) as i32) == 0; java_value }) && ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }) == { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!({ let receiver = jcall!(image).getSource(); receiver })) }; java_value }) && ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }) == { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!({ let receiver = jcall!(image).getSource(); receiver })) } {
                            { let java_receiver = graphics.clone(); let java_arguments = ({ let java_argument = jcall!(image).getSource(); java_argument }, x.clone(), y.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone),); jcall!(java_receiver).drawImage(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                        } else {
                            { let java_receiver = image.clone(); let java_arguments = (graphics.clone(), { let java_argument = x - jcall!(self.skeleton).offsetX(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone()); java_argument }, { let java_argument = y - jcall!(self.skeleton).offsetY(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone()); java_argument }, ((jcall!(self.gdObject).Angle()) as i32), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone(), opacity << 24 | rgb,); jcall!(java_receiver).draw7(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
                        }
                    }
                } else if match (&self.bitmapText, &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    if self.centeredTextBox {
                        let mut text: Option<Rc<RefCell<dyn TextInterface>>> = { let reference = (self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn TextInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) };
                        let mut textX: i32 = x + (({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }) - jcall!(text).getWidth()) / 2;
                        let mut textY: i32 = y - jcall!(text).getFontHeight() / 2;
                        { let java_arguments = (spriteGraphics.clone(), textX.clone(), textY.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize]), java_arguments.0, java_arguments.1, java_arguments.2) };
                    } else if self.spriteRasterWidth > 0 {
                        let mut width: i32 = ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().width.clone(); java_field }).clone();
                        let mut height: i32 = ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().height.clone(); java_field }).clone();
                        let mut left: i32 = jcall!(spriteGraphics).getClipX();
                        let mut top: i32 = jcall!(spriteGraphics).getClipY();
                        let mut clipWidth: i32 = jcall!(spriteGraphics).getClipWidth();
                        let mut clipHeight: i32 = jcall!(spriteGraphics).getClipHeight();
                        let mut saved: i32 = jcall!(projection).clipViewport(spriteGraphics.clone(), x.clone(), y.clone(), width.clone(), height.clone());
                        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                            let mut transformed: bool = jcall!(projection).viewport(spriteGraphics.clone(), x.clone(), y.clone(), ((width) as f32) / ((self.spriteRasterWidth) as f32), ((height) as f32) / ((self.spriteRasterHeight) as f32));
                            { let java_arguments = (spriteGraphics.clone(), (if transformed { 0 } else { x.clone() }), (if transformed { 0 } else { y.clone() }),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize]), java_arguments.0, java_arguments.1, java_arguments.2) };
                        })) {
                            Ok(_) => {}
                            Err(error) => std::panic::resume_unwind(error),
                        }
                        { // finally
                            jcall!(projection).restoreViewport(spriteGraphics.clone(), saved.clone(), left.clone(), top.clone(), clipWidth.clone(), clipHeight.clone());
                        }
                    } else {
                        { let java_arguments = (spriteGraphics.clone(), x.clone(), y.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize]), java_arguments.0, java_arguments.1, java_arguments.2) };
                    }
                    { let java_arguments = (graphics.clone(), x.clone(), y.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.primitiveDrawing), java_arguments.0, java_arguments.1, java_arguments.2) };
                } else if ({ let java_field = jcall!(self.gdObject).as_GDObject_mut().opacity.clone(); java_field }) > 0.0_f32 {
                    jcall!(self.bitmapText).paint(graphics.clone(), x.clone(), y.clone());
                }
            })) {
                Ok(_) => {}
                Err(error) => std::panic::resume_unwind(error),
            }
            { // finally
                if fade {
                    jcall!(projection).endOpacity(graphics.clone(), previousAlpha.clone());
                }
                if self.sliderAngle != 0 || self.mirrored || zoom != 1.0 {
                    jcall!(projection).transform(graphics.clone(), 1.0);
                }
            }
            if !match (&self.titleMenu, &crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.titleMenu).paint(graphics.clone(), x.clone(), y.clone());
            }
            if !match (&self.dialog, &crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.dialog).paint(graphics.clone(), x.clone(), y.clone());
            }
            if !match (&self.shop, &crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.shop).paint(graphics.clone(), x.clone(), y.clone());
            }
            if !self.floatingLabel.is_empty() {
                GDShopDialog::paintNotice(graphics.clone(), x.clone(), y.clone(), self.floatingLabel.clone());
            }
            if !match (&self.selector, &crate::org::allbinary::game::layer::GDLevelSelector::GDLevelSelector_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.selector).paint(graphics.clone(), x.clone(), y.clone());
            }
            if !match (&self.minimap, &crate::org::allbinary::game::layer::GDMinimap::GDMinimap_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.minimap).paint(graphics.clone(), x.clone(), y.clone());
            }
            if !captured && !AndroidUtil::isAndroid() && match (&self.bitmapText, &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && (self.worldImage.len() as i32) == 0 {
                { let java_arguments = (graphics.clone(),); crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::paintDebug(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            }
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("paint"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn paintThreed(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        if !self.sceneLayerVisible {
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut viewPosition: Option<Rc<RefCell<dyn crate::org::allbinary::view::ViewPositionBase::ViewPositionBaseDyn>>> = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getViewPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
            let mut x: i32 = jcall!(viewPosition).getX() - self.viewOriginX;
            let mut y: i32 = jcall!(viewPosition).getY() - self.viewOriginY;
            let mut z: i32 = jcall!(viewPosition).getZ();
            { let java_arguments = (graphics.clone(), x.clone(), y.clone(), z.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintThreedXYZ(jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize]), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
            { let java_arguments = (graphics.clone(), x.clone(), y.clone(), z.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintThreedXYZ(jcall!(self.primitiveDrawing), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("paintThreed"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn paintPoints(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
    }
    

    pub fn paintAngle(&mut self, mut angle: i16, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        let mut adjustedAngle: i32 = ((angle) as i32).clone();
    }
    

    pub fn paintDebug(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        if !self.sceneLayerVisible {
            return;
        }
        { let java_arguments = (graphics.clone(),); self.base.paintDebug(java_arguments.0) };
        jcall!({ let java_arguments = (); <dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>::getCollidableInferface(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }).paint(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self)), graphics.clone());
    }
    

    pub fn setBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) {
        { let java_arguments = (basicColor.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::setBasicColorP(jcall!(self.initIndexedAnimationInterfaceArrayP[(0) as usize]), java_arguments.0) };
    }
    

    pub fn setBackgroundBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) {
        jcall!(self.initIndexedAnimationInterfaceArrayP[(0) as usize]).setBackgroundBasicColorP(basicColor.clone());
    }
    

    pub fn setText(&mut self, mut value: i32) {
        { let java_arguments = ((value.clone()).to_string(),); self.setText_String(java_arguments.0) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn setText_String(&mut self, mut text: String) {
        let mut textInterface: Option<Rc<RefCell<dyn TextInterface>>> = ({ let reference = (self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn TextInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) });
        if crate::java::lang::JavaSelf::java_is_null(&(text)) {
            jcall!(textInterface).setTextWithOnMeasure(({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone(), self.textChangeListener.clone());
        } else {
            jcall!(textInterface).setTextWithOnMeasure(text.clone(), self.textChangeListener.clone());
        }
    }
    

    pub fn onMeasure(&mut self) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn Text(&mut self) -> String {
        if self.textEntryActive {
            return self.textEntryValue.clone();
        }
        let mut textInterface: Option<Rc<RefCell<dyn TextInterface>>> = ({ let reference = (self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn TextInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) });
        return jcall!(textInterface).getText();
    }
    

    pub fn getDimensionalBehavior(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>> {
        return self.dimensionalBehavior.clone();
    }
    

    pub fn setValue(&mut self, mut value: i32) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn Value(&mut self) -> i32 {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn toStringAppend(&mut self, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) {
        { let java_arguments = (stringBuffer.clone(),); self.base.toStringAppend(java_arguments.0) };
        if !crate::java::lang::JavaSelf::java_is_null(&(self.dimensionalBehavior)) {
            jcall!({ let receiver = jcall!(self.dimensionalBehavior).getAnimationBehavior(); receiver }).toString(self.gdObject.clone(), stringBuffer.clone());
        }
        { let java_receiver = stringBuffer.clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::toString(jcall!(self.gdObject)) }; java_argument },); jcall!(java_receiver).append(java_arguments.0); };
    }
    

    pub fn toString(&mut self) -> String {
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        { let java_arguments = (stringBuffer.clone(),); crate::org::allbinary::layer::Layer::LayerDyn::toStringAppend(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        return jcall!(stringBuffer).toString();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::identification::GroupInterfaceCompositeInterface::GroupInterfaceCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::SpecialGameInputInterface::SpecialGameInputInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::LayerInterface::LayerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::LayerInterface::LayerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::PositionInterface::PositionInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::PositionInterface::PositionInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::damage::DamageableInterface::DamageableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::view::event::ViewPositionEventListenerInterface::ViewPositionEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayer MultiPlayerGameLayer CollidableDestroyableDamageableLayer CollidableCompositeLayer AllBinaryGameLayer AllBinaryLayer Layer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::Layer::LayerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::Layer::LayerDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: MultiPlayerGameLayer::default_struct(),
            stringUtil: None,
            frameUtil: None,
            scaleFactorFactory: None,
            SCALE_FACTOR: 0,
            SCALE_FACTOR2: 0,
            quarterWidth: 0,
            quarterHeight: 0,
            combatBaseBehaviorP: None,
            initIndexedAnimationInterfaceArrayP: Vec::new(),
            indexedAnimationInterfaceArrayP: Vec::new(),
            resetAnimationBehavior: None,
            velocityInterface: None,
            realX: 0_i64,
            realY: 0_i64,
            dimensionalBehavior: None,
            gameLayerList: None,
            gameLayerDestroyedList: None,
            behaviorList: None,
            rectangleArrayOfArrays: Vec::new(),
            linkedGDGameLayerList: None,
            tileSurfaces: Vec::new(),
            spriteMask: None,
            maskSource: false,
            assignment: 0,
            maskAssignment: 0,
            bitmapText: None,
            rectanglePath: None,
            strokeSurface: None,
            abilities: None,
            score: 0.0,
            viewControl: None,
            field: None,
            fieldMask: None,
            barMaximum: 0,
            barValue: 0.0,
            scrollView: None,
            buttonEffect: None,
            styledText: None,
            pathOverlay: None,
            emitters: Vec::new(),
            tiledImage: false,
            mirrored: false,
            unitWidth: 0,
            fullWidth: 0,
            panelMargins: Vec::new(),
            panelTiled: false,
            textureOffsetX: 0.0,
            textureOffsetY: 0.0,
            worldImage: Vec::new(),
            recolorizer: None,
            skeleton: None,
            tiledScene: None,
            grid: None,
            pathFrame: false,
            pathOriginX: 0.0,
            pathOriginY: 0.0,
            hasPathBox: false,
            pathLeft: 0.0,
            pathTop: 0.0,
            pathRight: 0.0,
            pathBottom: 0.0,
            sliderAngle: 0,
            viewOriginX: 0,
            renderView: None,
            lightMap: None,
            selector: None,
            minimap: None,
            chatBubble: None,
            viewOriginY: 0,
            viewZoom: 0.0,
            spriteRasterWidth: 0,
            spriteRasterHeight: 0,
            projectWidth: false,
            titleMenu: None,
            upgradePicker: None,
            gamepadTester: Vec::new(),
            weaponHud: None,
            characterSelector: None,
            questPanel: None,
            gameOverDialog: None,
            dialogueBox: None,
            transition: Vec::new(),
            dialog: None,
            shop: None,
            floatingLabel: String::new(),
            sceneLayerVisible: false,
            gdObject: None,
            primitiveDrawing: None,
            scalableProcessor: None,
            moveProcessor: None,
            processor: None,
            velocityBehavior: None,
            centeredTextBox: false,
            textChangeListener: None,
            placementX: 0,
            placementY: 0,
            hasPlacement: false,
            timedAnimation: 0,
            animationPaused: false,
            pausedFrame: 0,
            singleFrameElapsed: 0_i64,
            singleFrameDuration: 0,
            textEntryActive: false,
            textEntryValue: String::new(),
        }
    }
}
impl std::ops::Deref for GDGameLayer {
    type Target = MultiPlayerGameLayer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameLayer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

pub trait GDGameLayerDyn: crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn {
    fn as_GDGameLayer(&self) -> &GDGameLayer;
    fn as_GDGameLayer_mut(&mut self) -> &mut GDGameLayer;
    fn clipToSprite(&mut self, mut source: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut anchorX: f64, mut anchorY: f64) { GDGameLayer::clipToSprite(self.as_GDGameLayer_mut(), source, anchorX, anchorY) }
    fn initPathDrawing(&mut self, mut absolute: bool, mut fill: i32, mut outline: i32, mut thickness: i32) { GDGameLayer::initPathDrawing(self.as_GDGameLayer_mut(), absolute, fill, outline, thickness) }
    fn initPathDrawing5(&mut self, mut absolute: bool, mut fill: i32, mut outline: i32, mut thickness: i32, mut clearBetweenFrames: bool) { GDGameLayer::initPathDrawing5(self.as_GDGameLayer_mut(), absolute, fill, outline, thickness, clearBetweenFrames) }
    fn initRectanglePath(&mut self, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) { GDGameLayer::initRectanglePath(self.as_GDGameLayer_mut(), width, height, horizontal, vertical, clockwise, corner, easing) }
    fn initAbilityBar(&mut self, mut atlas: String, mut names: String, mut width: i32, mut height: i32, mut x: i32, mut y: i32, mut size: i32, mut spacing: i32, mut vertical: bool, mut keys: bool) { GDGameLayer::initAbilityBar(self.as_GDGameLayer_mut(), atlas, names, width, height, x, y, size, spacing, vertical, keys) }
    fn control(&mut self) -> Option<Rc<RefCell<GDViewControl>>> { GDGameLayer::control(self.as_GDGameLayer_mut()) }
    fn initField(&mut self, mut width: i32, mut height: i32, mut cellWidth: i32, mut cellHeight: i32) { GDGameLayer::initField(self.as_GDGameLayer_mut(), width, height, cellWidth, cellHeight) }
    fn initResourceBar(&mut self, mut maximum: i32, mut value: f64) { GDGameLayer::initResourceBar(self.as_GDGameLayer_mut(), maximum, value) }
    fn barValue(&mut self) -> f64 { GDGameLayer::barValue(self.as_GDGameLayer_mut()) }
    fn setBarValue(&mut self, mut value: f64) { GDGameLayer::setBarValue(self.as_GDGameLayer_mut(), value) }
    fn score(&mut self) -> f64 { GDGameLayer::score(self.as_GDGameLayer_mut()) }
    fn setScore(&mut self, mut value: f64) { GDGameLayer::setScore(self.as_GDGameLayer_mut(), value) }
    fn initScore(&mut self, mut asset: String, mut metrics: String, mut width: i32, mut height: i32, mut rgb: i32, mut value: f64) { GDGameLayer::initScore(self.as_GDGameLayer_mut(), asset, metrics, width, height, rgb, value) }
    fn initScrollView(&mut self, mut asset: String, mut width: i32, mut height: i32, mut track: i32, mut thumb: i32) { GDGameLayer::initScrollView(self.as_GDGameLayer_mut(), asset, width, height, track, thumb) }
    fn textStyle(&mut self) -> Option<Rc<RefCell<GDRichText>>> { GDGameLayer::textStyle(self.as_GDGameLayer_mut()) }
    fn setTextGeometry(&mut self, mut width: i32, mut height: i32) { GDGameLayer::setTextGeometry(self.as_GDGameLayer_mut(), width, height) }
    fn initBitmapText(&mut self, mut image: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) { GDGameLayer::initBitmapText(self.as_GDGameLayer_mut(), image, metrics, scale, wrap, tint, initial) }
    fn reflect(&mut self, mut source: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut x: i32, mut y: i32, mut opacity: i32) { GDGameLayer::reflect(self.as_GDGameLayer_mut(), source, x, y, opacity) }
    fn configureUnits(&mut self, mut unitWidth: i32, mut width: i32, mut height: i32) { GDGameLayer::configureUnits(self.as_GDGameLayer_mut(), unitWidth, width, height) }
    fn setUnits(&mut self, mut value: f64) { GDGameLayer::setUnits(self.as_GDGameLayer_mut(), value) }
    fn configurePanel(&mut self, mut left: i32, mut top: i32, mut right: i32, mut bottom: i32, mut tiled: bool) { GDGameLayer::configurePanel(self.as_GDGameLayer_mut(), left, top, right, bottom, tiled) }
    fn initGrid(&mut self, mut image: String, mut atlas: String, mut columns: i32, mut rows: i32, mut size: i32, mut cells: String, mut solid: String) { GDGameLayer::initGrid(self.as_GDGameLayer_mut(), image, atlas, columns, rows, size, cells, solid) }
    fn initTiledScene(&mut self, mut image: String, mut map: String, mut mode: String, mut index: i32, mut fps: f64, mut speed: f64) { GDGameLayer::initTiledScene(self.as_GDGameLayer_mut(), image, map, mode, index, fps, speed) }
    fn pathBox(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32) { GDGameLayer::pathBox(self.as_GDGameLayer_mut(), x1, y1, x2, y2) }
    fn hasPathBox(&mut self) -> bool { GDGameLayer::hasPathBox(self.as_GDGameLayer_mut()) }
    fn pathContact(&mut self, mut other: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> bool { GDGameLayer::pathContact(self.as_GDGameLayer_mut(), other) }
    fn hasPathOrigin(&mut self) -> bool { GDGameLayer::hasPathOrigin(self.as_GDGameLayer_mut()) }
    fn spriteOriginX(&mut self) -> i32 { GDGameLayer::spriteOriginX(self.as_GDGameLayer_mut()) }
    fn spriteOriginY(&mut self) -> i32 { GDGameLayer::spriteOriginY(self.as_GDGameLayer_mut()) }
    fn pathContains(&mut self, mut x: i32, mut y: i32) -> bool { GDGameLayer::pathContains(self.as_GDGameLayer_mut(), x, y) }
    fn pathFrame(&mut self, mut frame: Vec<Option<Rc<RefCell<GDWorldImage>>>>, mut originX: f64, mut originY: f64) { GDGameLayer::pathFrame(self.as_GDGameLayer_mut(), frame, originX, originY) }
    fn setSliderAngle(&mut self, mut angle: i32) { GDGameLayer::setSliderAngle(self.as_GDGameLayer_mut(), angle) }
    fn sliderCoordinate(&mut self, mut x: i32, mut y: i32, mut horizontal: bool) -> i32 { GDGameLayer::sliderCoordinate(self.as_GDGameLayer_mut(), x, y, horizontal) }
    fn initSelector(&mut self, mut resource: String, mut total: i32, mut unlocked: i32, mut showStars: bool, mut positions: Vec<i32>) { GDGameLayer::initSelector(self.as_GDGameLayer_mut(), resource, total, unlocked, showStars, positions) }
    fn beginMap(&mut self, mut follow: bool, mut round: bool, mut rotate: bool, mut padding: f64, mut range: f64, mut speed: f64, mut left: f64, mut top: f64, mut areaWidth: f64, mut areaHeight: f64, mut shiftX: i32, mut shiftY: i32, mut elapsed: i64) { GDGameLayer::beginMap(self.as_GDGameLayer_mut(), follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) }
    fn configureCharacterSelector(&mut self, mut labels: Vec<String>, mut bounds: Vec<i32>, mut animations: Vec<Vec<String>>) { GDGameLayer::configureCharacterSelector(self.as_GDGameLayer_mut(), labels, bounds, animations) }
    fn configureWeaponHud(&mut self, mut width: i32, mut height: i32, mut hotkeys: bool) { GDGameLayer::configureWeaponHud(self.as_GDGameLayer_mut(), width, height, hotkeys) }
    fn configureUpgradePicker(&mut self, mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) { GDGameLayer::configureUpgradePicker(self.as_GDGameLayer_mut(), title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) }
    fn configureCenteredText(&mut self, mut width: i32, mut height: i32) { GDGameLayer::configureCenteredText(self.as_GDGameLayer_mut(), width, height) }
    fn hitTop(&mut self) -> i32 { GDGameLayer::hitTop(self.as_GDGameLayer_mut()) }
    fn hitBottom(&mut self) -> i32 { GDGameLayer::hitBottom(self.as_GDGameLayer_mut()) }
    fn configureTextBackdrop(&mut self, mut resource: String) { GDGameLayer::configureTextBackdrop(self.as_GDGameLayer_mut(), resource) }
    fn hasCollisionMask(&mut self) -> bool { GDGameLayer::hasCollisionMask(self.as_GDGameLayer_mut()) }
    fn setGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { GDGameLayer::setGDObject(self.as_GDGameLayer_mut(), gdObject) }
    fn getVelocityProperties(&mut self) -> Option<Rc<RefCell<VelocityProperties>>> { GDGameLayer::getVelocityProperties(self.as_GDGameLayer_mut()) }
    fn setRotation(&mut self, mut angleAdjustment: i16) { GDGameLayer::setRotation(self.as_GDGameLayer_mut(), angleAdjustment) }
    fn getInitIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> { GDGameLayer::getInitIndexedAnimationInterfaceArray(self.as_GDGameLayer_mut()) }
    fn setIndexedAnimationInterfaceArray(&mut self, mut animationInterface: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) { GDGameLayer::setIndexedAnimationInterfaceArray(self.as_GDGameLayer_mut(), animationInterface) }
    fn getIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> { GDGameLayer::getIndexedAnimationInterfaceArray(self.as_GDGameLayer_mut()) }
    fn getIndexedAnimationInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>> { GDGameLayer::getIndexedAnimationInterface(self.as_GDGameLayer_mut()) }
    fn getCombatBaseBehavior(&mut self) -> Option<Rc<RefCell<CombatBaseBehavior>>> { GDGameLayer::getCombatBaseBehavior(self.as_GDGameLayer_mut()) }
    fn setDestroyed(&mut self, mut destroyed: bool) { GDGameLayer::setDestroyed(self.as_GDGameLayer_mut(), destroyed) }
    fn isMovingX(&mut self) -> i32 { GDGameLayer::isMovingX(self.as_GDGameLayer_mut()) }
    fn isMovingY(&mut self) -> i32 { GDGameLayer::isMovingY(self.as_GDGameLayer_mut()) }
    fn linearVelocityAngle(&mut self) -> i32 { GDGameLayer::linearVelocityAngle(self.as_GDGameLayer_mut()) }
    fn StopForce(&mut self) { GDGameLayer::StopForce(self.as_GDGameLayer_mut()) }
    fn rememberPlacement(&mut self) { GDGameLayer::rememberPlacement(self.as_GDGameLayer_mut()) }
    fn restorePlacement(&mut self) { GDGameLayer::restorePlacement(self.as_GDGameLayer_mut()) }
    fn updatePosition(&mut self) { GDGameLayer::updatePosition(self.as_GDGameLayer_mut()) }
    fn updateSize(&mut self) { GDGameLayer::updateSize(self.as_GDGameLayer_mut()) }
    fn process(&mut self, mut timeDelta: i64) { GDGameLayer::process(self.as_GDGameLayer_mut(), timeDelta) }
    fn updateGDObject(&mut self, mut timeDelta: i64) { GDGameLayer::updateGDObject(self.as_GDGameLayer_mut(), timeDelta) }
    fn hasAnimationEnded(&mut self) -> bool { GDGameLayer::hasAnimationEnded(self.as_GDGameLayer_mut()) }
    fn resetFrameTime(&mut self, mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) { GDGameLayer::resetFrameTime(self.as_GDGameLayer_mut(), animation) }
    fn pauseAnimation(&mut self) { GDGameLayer::pauseAnimation(self.as_GDGameLayer_mut()) }
    fn changeFrame(&mut self, mut frame: i32) { GDGameLayer::changeFrame(self.as_GDGameLayer_mut(), frame) }
    fn advanceSingleFrame(&mut self, mut delta: i64, mut duration: i32) { GDGameLayer::advanceSingleFrame(self.as_GDGameLayer_mut(), delta, duration) }
    fn singleFrameEnded(&mut self) -> bool { GDGameLayer::singleFrameEnded(self.as_GDGameLayer_mut()) }
    fn resetAnimation(&mut self) { GDGameLayer::resetAnimation(self.as_GDGameLayer_mut()) }
    fn animate(&mut self, mut timeDelta: i64) { GDGameLayer::animate(self.as_GDGameLayer_mut(), timeDelta) }
    fn updateRotation(&mut self, mut timeDelta: i64) { GDGameLayer::updateRotation(self.as_GDGameLayer_mut(), timeDelta) }
    fn setScaleWidth(&mut self, mut value: f32) { GDGameLayer::setScaleWidth(self.as_GDGameLayer_mut(), value) }
    fn setScalable(&mut self) { GDGameLayer::setScalable(self.as_GDGameLayer_mut()) }
    fn isDestination(&mut self, mut gdGameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> bool { GDGameLayer::isDestination(self.as_GDGameLayer_mut(), gdGameLayer) }
    fn AnimationFrameCount(&mut self) -> i32 { GDGameLayer::AnimationFrameCount(self.as_GDGameLayer_mut()) }
    fn paintView(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut originX: i32, mut originY: i32, mut captured: bool) { GDGameLayer::paintView(self.as_GDGameLayer_mut(), graphics, originX, originY, captured) }
    fn paintContents(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut originX: i32, mut originY: i32, mut captured: bool) { GDGameLayer::paintContents(self.as_GDGameLayer_mut(), graphics, originX, originY, captured) }
    fn paintPoints(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { GDGameLayer::paintPoints(self.as_GDGameLayer_mut(), graphics) }
    fn paintAngle(&mut self, mut angle: i16, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { GDGameLayer::paintAngle(self.as_GDGameLayer_mut(), angle, graphics) }
    fn setBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) { GDGameLayer::setBasicColor(self.as_GDGameLayer_mut(), basicColor) }
    fn setBackgroundBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) { GDGameLayer::setBackgroundBasicColor(self.as_GDGameLayer_mut(), basicColor) }
    fn onMeasure(&mut self) { GDGameLayer::onMeasure(self.as_GDGameLayer_mut()) }
    fn Text(&mut self) -> String { GDGameLayer::Text(self.as_GDGameLayer_mut()) }
    fn getDimensionalBehavior(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>> { GDGameLayer::getDimensionalBehavior(self.as_GDGameLayer_mut()) }
    fn setValue(&mut self, mut value: i32) { GDGameLayer::setValue(self.as_GDGameLayer_mut(), value) }
    fn Value(&mut self) -> i32 { GDGameLayer::Value(self.as_GDGameLayer_mut()) }
}
impl GDGameLayerDyn for GDGameLayer {
    fn as_GDGameLayer(&self) -> &GDGameLayer { self }
    fn as_GDGameLayer_mut(&mut self) -> &mut GDGameLayer { self }
}

impl crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn for GDGameLayer {
    fn as_CollidableCompositeLayer(&self) -> &crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer { &self.base.base.base }
    fn as_CollidableCompositeLayer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer { &mut self.base.base.base }
}
impl crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn for GDGameLayer {
    fn as_AllBinaryGameLayer(&self) -> &crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer { &self.base.base.base.base }
    fn as_AllBinaryGameLayer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer { &mut self.base.base.base.base }
    fn r#move(&mut self) { Self::r#move(self) }
    fn paintDebug(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paintDebug(self, graphics) }
}
impl crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn for GDGameLayer {
    fn as_CollidableDestroyableDamageableLayer(&self) -> &crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer { &self.base.base }
    fn as_CollidableDestroyableDamageableLayer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer { &mut self.base.base }
    fn damage(&mut self, mut damage: i32, mut damageType: i32) { Self::damage(self, damage, damageType) }
    fn getDamage(&mut self, mut damageType: i32) -> i32 { Self::getDamage(self, damageType) }
    fn isDestroyed(&mut self) -> bool { Self::isDestroyed(self) }
}
impl crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn for GDGameLayer {
    fn as_AllBinaryLayer(&self) -> &crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer { &self.base.base.base.base.base }
    fn as_AllBinaryLayer_mut(&mut self) -> &mut crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer { &mut self.base.base.base.base.base }
    fn onChangeEvent(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::view::event::ViewPositionEvent::ViewPositionEvent>>>) { crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayer::onChangeEvent(crate::org::allbinary::game::layer::AllBinaryGameLayer::AllBinaryGameLayerDyn::as_AllBinaryGameLayer_mut(self), p1) }
    fn paintThreed(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paintThreed(self, graphics) }
    fn getGroupInterface(&mut self) -> Vec<Option<Rc<RefCell<crate::org::allbinary::game::identification::Group::Group>>>> { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getGroupInterface(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn implmentsCollidableInterface(&mut self) -> bool { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::implmentsCollidableInterface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
    fn toString(&mut self) -> String { Self::toString(self) }
}
impl crate::org::allbinary::layer::Layer::LayerDyn for GDGameLayer {
    fn as_Layer(&self) -> &crate::org::allbinary::layer::Layer::Layer { &self.base.base.base.base.base.base }
    fn as_Layer_mut(&mut self) -> &mut crate::org::allbinary::layer::Layer::Layer { &mut self.base.base.base.base.base.base }
    fn setPosition(&mut self, mut x: i32, mut y: i32, mut z: i32) { Self::setPosition(self, x, y, z) }
    fn moveDXYZ(&mut self, p1: i32, p2: i32, p3: i32) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::moveDXYZ(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1, p2, p3) }
    fn getXP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getXP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getYP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getYP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getZP(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getZP(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getWidth(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::getHeight(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn setVisible(&mut self, p1: bool) { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::setVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self), p1) }
    fn isVisible(&mut self) -> bool { crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer::isVisible(crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::as_AllBinaryLayer_mut(self)) }
    fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::paint(self, graphics) }
    fn toStringAppend(&mut self, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) { Self::toStringAppend(self, stringBuffer) }
}
impl crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn for GDGameLayer {
    fn as_MultiPlayerGameLayer(&self) -> &crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer { &self.base }
    fn as_MultiPlayerGameLayer_mut(&mut self) -> &mut crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer { &mut self.base }
}
impl crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface::MultiPlayerGameLayerInterface for GDGameLayer {
    fn getMultiplayerBehavior(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::multiplayer::layer::MultiplayerBehavior::MultiplayerBehaviorDyn>>> { crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayer::getMultiplayerBehavior(crate::org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::MultiPlayerGameLayerDyn::as_MultiPlayerGameLayer_mut(self)) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GDGameLayer {
    fn set(&mut self, mut gl: Option<Rc<RefCell<dyn GL>>>) { Self::set(self, gl) }
}
impl crate::org::allbinary::game::layer::pickup::PickupCompositeInterface::PickupCompositeInterface for GDGameLayer {
    fn getPickupBehavior(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::game::layer::pickup::PickupBehavior::PickupBehavior>>> { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::getPickupBehavior(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self)) }
    fn setPickupBehavior(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::game::layer::pickup::PickupBehavior::PickupBehavior>>>) { crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer::setPickupBehavior(crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::as_CollidableDestroyableDamageableLayer_mut(self), p1) }
}
impl crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface for GDGameLayer {
    fn getCollidableInferface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehaviorDyn>>> { crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer::getCollidableInferface(crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn::as_CollidableCompositeLayer_mut(self)) }
}


pub struct MoveProcessor {
    pub base: Processor,
    pub gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of MoveProcessor
impl crate::java::lang::JavaCycles::JavaTrace for MoveProcessor {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameLayer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameLayer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}


impl MoveProcessor {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Self {
            let mut this = Self {
            base: Processor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer)))))
        }
        

        // throws Exception
        pub fn processt(&mut self, mut timeDelta: i64) {
            jcall!(self.gameLayer).r#move();
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " MoveProcessor Processor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " MoveProcessor Processor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for MoveProcessor {
    type Target = Processor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for MoveProcessor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::canvas::Processor::ProcessorDyn for MoveProcessor {
    fn as_Processor(&self) -> &crate::org::allbinary::canvas::Processor::Processor { &self.base }
    fn as_Processor_mut(&mut self) -> &mut crate::org::allbinary::canvas::Processor::Processor { &mut self.base }
    fn processt(&mut self, mut timeDelta: i64) { Self::processt(self, timeDelta) }
}


pub struct MoveAndUpdateProcessor {
    pub base: Processor,
    pub gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of MoveAndUpdateProcessor
impl crate::java::lang::JavaCycles::JavaTrace for MoveAndUpdateProcessor {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameLayer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameLayer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}


impl MoveAndUpdateProcessor {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Self {
            let mut this = Self {
            base: Processor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer)))))
        }
        

        // throws Exception
        pub fn processt(&mut self, mut timeDelta: i64) {
            jcall!(self.gameLayer).r#move();
            jcall!(self.gameLayer).updateGDObject(timeDelta.clone());
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " MoveAndUpdateProcessor Processor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " MoveAndUpdateProcessor Processor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::Processor::ProcessorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for MoveAndUpdateProcessor {
    type Target = Processor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for MoveAndUpdateProcessor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::canvas::Processor::ProcessorDyn for MoveAndUpdateProcessor {
    fn as_Processor(&self) -> &crate::org::allbinary::canvas::Processor::Processor { &self.base }
    fn as_Processor_mut(&mut self) -> &mut crate::org::allbinary::canvas::Processor::Processor { &mut self.base }
    fn processt(&mut self, mut timeDelta: i64) { Self::processt(self, timeDelta) }
}


pub struct GDTextChangeListener {
    pub base: TextChangeListener,
    pub gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDTextChangeListener
impl crate::java::lang::JavaCycles::JavaTrace for GDTextChangeListener {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameLayer, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameLayer);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}


impl GDTextChangeListener {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Self {
            let mut this = Self {
            base: TextChangeListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<dyn GDGameLayerDyn>>>, mut gameLayer: Option<Rc<RefCell<dyn GDGameLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer)))))
        }
        

        pub fn onMeasure(&mut self) {
            if !({ let java_field = jcall!(self.gameLayer).as_GDGameLayer_mut().centeredTextBox.clone(); java_field }) {
                jcall!(self.gameLayer).onMeasure();
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDTextChangeListener TextChangeListener ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDTextChangeListener TextChangeListener ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDTextChangeListener {
    type Target = TextChangeListener;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDTextChangeListener {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::animation::text::TextChangeListener::TextChangeListenerDyn for GDTextChangeListener {
    fn as_TextChangeListener(&self) -> &crate::org::allbinary::animation::text::TextChangeListener::TextChangeListener { &self.base }
    fn as_TextChangeListener_mut(&mut self) -> &mut crate::org::allbinary::animation::text::TextChangeListener::TextChangeListener { &mut self.base }
    fn onMeasure(&mut self) { Self::onMeasure(self) }
}


