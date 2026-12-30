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
// use crate::javax::microedition::khronos::opengles::GL::GL;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
// use crate::javax::microedition::lcdui::NullGraphics::NullGraphics;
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
    pub initIndexedAnimationInterfaceArrayP: Vec<Option<Rc<RefCell<IndexedAnimation>>>>,
    pub indexedAnimationInterfaceArrayP: Vec<Option<Rc<RefCell<IndexedAnimation>>>>,
    pub resetAnimationBehavior: Option<Rc<RefCell<ResetAnimationBehavior>>>,
    pub velocityInterface: Option<Rc<RefCell<VelocityProperties>>>,
    pub realX: i64,
    pub realY: i64,
    pub dimensionalBehavior: Option<Rc<RefCell<GDTwodBehavior>>>,
    pub gameLayerList: Option<Rc<RefCell<BasicArrayList>>>,
    pub gameLayerDestroyedList: Option<Rc<RefCell<BasicArrayList>>>,
    pub behaviorList: Option<Rc<RefCell<BasicArrayList>>>,
    pub rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>,
    pub linkedGDGameLayerList: Option<Rc<RefCell<BasicArrayList>>>,
    pub tileSurfaces: Vec<i32>,
    pub spriteMask: Option<Rc<RefCell<GDGameLayer>>>,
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
    pub gdObject: Option<Rc<RefCell<GDObject>>>,
    pub primitiveDrawing: Option<Rc<RefCell<Animation>>>,
    pub scalableProcessor: Option<Rc<RefCell<ScalableBaseProcessor>>>,
    pub moveProcessor: Option<Rc<RefCell<Processor>>>,
    pub processor: Option<Rc<RefCell<Processor>>>,
    pub velocityBehavior: Option<Rc<RefCell<VelocityBehaviorBase>>>,
    pub centeredTextBox: bool,
    pub textChangeListener: Option<Rc<RefCell<TextChangeListener>>>,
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

pub static GDGameLayer_HACK_ANIMATION_NAME: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("ttack"));
pub static GDGameLayer_NO_TILE_SURFACES: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![0; (0) as usize]);
pub static GDGameLayer_NO_WORLD_IMAGE: crate::JavaStatic<Vec<Option<Rc<RefCell<GDWorldImage>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDGameLayer_SHARED_FRAME_FACTORY: crate::JavaStatic<Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>> = crate::JavaStatic::new(|| vec![NullRotationAnimationFactory::getFactoryInstance()]);
pub static GDGameLayer_NO_EMITTERS: crate::JavaStatic<Vec<Option<Rc<RefCell<GDParticleEmitter>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDGameLayer_MAX_ANDROID_SPRITE_EDGE: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 2048);

impl GDGameLayer {
    

    pub fn clipToSprite(&mut self, mut source: Option<Rc<RefCell<GDGameLayer>>>, mut anchorX: f64, mut anchorY: f64) {
        if match &(source) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        self.spriteMask = source.clone();
        self.maskAssignment = { let java_value = (({ let java_field = jcall!(source).assignment.clone(); java_field })).clone(); java_value }.clone();
        jcall!(source).maskSource = true;
        jcall!(({ let java_field = jcall!(source).gdObject.clone(); java_field })).maskAnchorX = anchorX.clone();
        jcall!(({ let java_field = jcall!(source).gdObject.clone(); java_field })).maskAnchorY = anchorY.clone();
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
        self.primitiveDrawing = drawing.clone();
    }
    

    pub fn initRectanglePath(&mut self, mut width: f64, mut height: f64, mut horizontal: f64, mut vertical: f64, mut clockwise: bool, mut corner: String, mut easing: String) {
        self.rectanglePath = GDRectanglePath::new8(None /* Java this: a &mut self method has no Rc of itself */, width.clone(), height.clone(), horizontal.clone(), vertical.clone(), clockwise.clone(), corner.clone(), easing.clone());
    }
    

    // throws Exception
    pub fn rectangleCoordinate(mut owners: Option<Rc<RefCell<BasicArrayList>>>, mut property: String) -> i32 {
        if jcall!(owners).size() == 0 {
            return 0;
        }
        let mut owner: Option<Rc<RefCell<GDGameLayer>>> = (jcall!(owners).get(0)).clone();
        return ((((jcall!(({ let java_field = jcall!(owner).rectanglePath.clone(); java_field })).value(property.clone())) as f64).round() as i64) as i32);
    }
    

    // throws Exception
    pub fn initAbilityBar(&mut self, mut atlas: String, mut names: String, mut width: i32, mut height: i32, mut x: i32, mut y: i32, mut size: i32, mut spacing: i32, mut vertical: bool, mut keys: bool) {
        self.abilities = GDAbilityBar::new10(atlas.clone(), names.clone(), width.clone(), height.clone(), x.clone(), y.clone(), size.clone(), spacing.clone(), vertical.clone(), keys.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        self.setWidth(width.clone());
        self.setHeight(height.clone());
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
        self.setBarValue(value.clone());
    }
    

    pub fn barValue(&mut self) -> f64 {
        return self.barValue.clone();
    }
    

    // throws Exception
    pub fn setBarValue(&mut self, mut value: f64) {
        self.barValue = { let java_value = ((0).max((value).min(self.barMaximum))).clone(); java_value };
        let mut frame: i32 = ((((self.barValue.clone()) as f64).round() as i64) as i32);
        if jcall!(self.gdObject).setAnimationByIndex(frame.clone()) {
            self.resetAnimation();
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
        self.initBitmapText(asset.clone(), metrics.clone(), 1.0, 0, 0xffffff, String::from(""));
        jcall!(self.bitmapText).colorGlyphs(String::from("0123456789-."), rgb.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        self.setWidth(width.clone());
        self.setHeight(height.clone());
        self.setScore(value.clone());
    }
    

    // throws Exception
    pub fn initScrollView(&mut self, mut asset: String, mut width: i32, mut height: i32, mut track: i32, mut thumb: i32) {
        self.scrollView = GDScrollView::new5(asset.clone(), width.clone(), height.clone(), track.clone(), thumb.clone());
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        self.setWidth(width.clone());
        self.setHeight(height.clone());
    }
    

    pub fn textStyle(&mut self) -> Option<Rc<RefCell<GDRichText>>> {
        if match (&self.styledText, &crate::org::allbinary::game::layer::GDRichText::GDRichText_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.styledText = GDRichText::new();
        }
        return self.styledText.clone();
    }
    

    pub fn setTextGeometry(&mut self, mut width: i32, mut height: i32) {
        jcall!(self.gdObject).updateSize(width.clone(), height.clone());
        self.setWidth(width.clone());
        self.setHeight(height.clone());
    }
    

    // throws Exception
    pub fn initBitmapText(&mut self, mut image: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) {
        if match (&self.bitmapText, &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.bitmapText = GDBitmapText::new6(image.clone(), metrics.clone(), scale.clone(), wrap.clone(), tint.clone(), initial.clone());
        }
    }
    

    // throws Exception
    pub fn reflect(&mut self, mut source: Option<Rc<RefCell<GDGameLayer>>>, mut x: i32, mut y: i32, mut opacity: i32) {
        self.mirrored = true;
        let mut original: Option<Rc<RefCell<GDObject>>> = ({ let java_field = jcall!(source).gdObject.clone(); java_field }).clone();
        jcall!(self.gdObject).zOrder = ({ let java_field = jcall!(original).zOrder.clone(); java_field }) - 1;
        { let java_arguments = (x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).zOrder.clone(); java_field }).clone(),); self.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(self.gdObject).opacity = (((0).max((255).min(opacity))) as f32);
        jcall!(self.gdObject).scaleX = ({ let java_field = jcall!(original).scaleX.clone(); java_field }).clone();
        if ({ let java_field = jcall!(original).animation.clone(); java_field }) < (self.initIndexedAnimationInterfaceArrayP.len() as i32) {
            jcall!(self.gdObject).animation = ({ let java_field = jcall!(original).animation.clone(); java_field }).clone();
            { let java_receiver = self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(original).animation.clone(); java_field })) as usize].clone(); let java_arguments = (jcall!(jcall!(source).initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(original).animation.clone(); java_field })) as usize]).getFrame(),); jcall!(java_receiver).setFrame(java_arguments.0); };
        }
        { let java_receiver = self.gdObject.clone(); let java_arguments = (((-jcall!(original).Angle()) as i16), None /* Java this: a &mut self method has no Rc of itself */,); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
        self.updateGDObject(0_i64.clone());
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
            { let java_receiver = self.gdObject.clone(); let java_arguments = ((((0).max((self.fullWidth).min(value * ((self.unitWidth) as f64)))) as i32), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(),); jcall!(java_receiver).updateSize(java_arguments.0, java_arguments.1); };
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
        self.grid = GDMutableGrid::new7(None /* Java this: a &mut self method has no Rc of itself */, atlas.clone(), columns.clone(), rows.clone(), size.clone(), cells.clone(), solid.clone());
    }
    

    // throws Exception
    pub fn initTiledScene(&mut self, mut image: String, mut map: String, mut mode: String, mut index: i32, mut fps: f64, mut speed: f64) {
        self.worldImage = vec![GDWorldImage::new1(image.clone())];
        self.tiledScene = GDTiledScene::new5(map.clone(), mode.clone(), index.clone(), fps.clone(), speed.clone());
    }
    

    pub fn pathBox(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32) {
        let mut sx: f64 = (((({ let java_field = jcall!(self.gdObject).scaleX.clone(); java_field }).clone()).abs()) as f64);
        let mut sy: f64 = (((({ let java_field = jcall!(self.gdObject).scaleY.clone(); java_field }).clone()).abs()) as f64);
        self.pathLeft = { let java_value = (((((x1).min(x2)) as f64) - self.pathOriginX) * sx).clone(); java_value };
        self.pathTop = { let java_value = (((((y1).min(y2)) as f64) - self.pathOriginY) * sy).clone(); java_value };
        self.pathRight = { let java_value = (((((x1).max(x2)) as f64) - self.pathOriginX) * sx).clone(); java_value };
        self.pathBottom = { let java_value = (((((y1).max(y2)) as f64) - self.pathOriginY) * sy).clone(); java_value };
        self.hasPathBox = true;
    }
    

    pub fn hasPathBox(&mut self) -> bool {
        return self.hasPathBox && ((jcall!(self.gdObject).Angle()) as i32) == 0;
    }
    

    pub fn pathContact(&mut self, mut other: Option<Rc<RefCell<GDGameLayer>>>) -> bool {
        return self.getXP() + self.pathRight >= jcall!(other).getXP() + ({ let java_field = jcall!(other).pathLeft.clone(); java_field }) && jcall!(other).getXP() + ({ let java_field = jcall!(other).pathRight.clone(); java_field }) >= self.getXP() + self.pathLeft && self.getYP() + self.pathBottom >= jcall!(other).getYP() + ({ let java_field = jcall!(other).pathTop.clone(); java_field }) && jcall!(other).getYP() + ({ let java_field = jcall!(other).pathBottom.clone(); java_field }) >= self.getYP() + self.pathTop;
    }
    

    pub fn hasPathOrigin(&mut self) -> bool {
        return self.pathFrame && (self.pathOriginX != 0.0 || self.pathOriginY != 0.0);
    }
    

    pub fn spriteOriginX(&mut self) -> i32 {
        return ((((self.pathOriginX * (((({ let java_field = jcall!(self.gdObject).scaleX.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32);
    }
    

    pub fn spriteOriginY(&mut self) -> i32 {
        return ((((self.pathOriginY * (((({ let java_field = jcall!(self.gdObject).scaleY.clone(); java_field }).clone()).abs()) as f64)) as f64).round() as i64) as i32);
    }
    

    pub fn pathContains(&mut self, mut x: i32, mut y: i32) -> bool {
        let mut sx: f64 = (((({ let java_field = jcall!(self.gdObject).scaleX.clone(); java_field }).clone()).abs()) as f64);
        let mut sy: f64 = (((({ let java_field = jcall!(self.gdObject).scaleY.clone(); java_field }).clone()).abs()) as f64);
        let mut dx: f64 = x - self.getXP() + self.pathOriginX * sx;
        let mut dy: f64 = y - self.getYP() + self.pathOriginY * sy;
        return dx >= 0.0 && dx < ((({ let java_field = jcall!(self.gdObject).width.clone(); java_field })) as f64) * sx && dy >= 0.0 && dy < ((({ let java_field = jcall!(self.gdObject).height.clone(); java_field })) as f64) * sy;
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
        let mut centerX: f64 = (self.getXP() + self.getX2()) * 0.5;
        let mut centerY: f64 = (self.getYP() + self.getY2()) * 0.5;
        let mut angle: f64 = ((self.sliderAngle.clone()) as f64).to_radians();
        let mut dx: f64 = ((x) as f64) - centerX;
        let mut dy: f64 = ((y) as f64) - centerY;
        return (((((if horizontal { centerX + dx * ((angle.clone()) as f64).cos() + dy * ((angle.clone()) as f64).sin() } else { centerY - dx * ((angle.clone()) as f64).sin() + dy * ((angle.clone()) as f64).cos() })) as f64).round() as i64) as i32);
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
        jcall!(self.minimap).begin(None /* Java this: a &mut self method has no Rc of itself */, follow.clone(), round.clone(), rotate.clone(), padding.clone(), range.clone(), speed.clone(), left.clone(), top.clone(), areaWidth.clone(), areaHeight.clone(), shiftX.clone(), shiftY.clone(), elapsed.clone());
    }
    

    pub fn configureCharacterSelector(&mut self, mut labels: Vec<String>, mut bounds: Vec<i32>, mut animations: Vec<Vec<String>>) {
        jcall!(self.gdObject).updateSize(bounds[(0) as usize].clone(), bounds[(1) as usize].clone());
        self.updateSize();
        self.characterSelector = GDCharacterSelector::new(labels.clone(), bounds.clone(), animations.clone());
    }
    

    pub fn configureWeaponHud(&mut self, mut width: i32, mut height: i32, mut hotkeys: bool) {
        jcall!(self.gdObject).width = width.clone();
        jcall!(self.gdObject).height = height.clone();
        self.weaponHud = GDWeaponHud::new(width.clone(), height.clone(), hotkeys.clone());
    }
    

    pub fn configureUpgradePicker(&mut self, mut title: String, mut subtitle: String, mut rerollText: String, mut rerolls: i32, mut spacing: i32, mut pause: bool, mut darken: bool, mut escape: bool) {
        self.upgradePicker = GDUpgradePicker::new(title.clone(), subtitle.clone(), rerollText.clone(), rerolls.clone(), spacing.clone(), pause.clone(), darken.clone(), escape.clone());
    }
    

    pub fn configureCenteredText(&mut self, mut width: i32, mut height: i32) {
        self.centeredTextBox = true;
        jcall!(self.gdObject).width = width.clone();
        jcall!(self.gdObject).height = height.clone();
        self.updateSize();
    }
    

    pub fn hitTop(&mut self) -> i32 {
        return self.getYP() - ((if self.centeredTextBox { ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }) / 2 } else { 0 }));
    }
    

    pub fn hitBottom(&mut self) -> i32 {
        return self.getY2() - ((if self.centeredTextBox { ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }) / 2 } else { 0 }));
    }
    

    // throws Exception
    pub fn configureTextBackdrop(&mut self, mut resource: String) {
        jcall!(GDCameraProjection::getInstance()).textBackdrop(None /* Java this: a &mut self method has no Rc of itself */, resource.clone());
    }
    

    pub fn new_struct(mut primitiveDrawing: Option<Rc<RefCell<Animation>>>, mut gameLayerList: Option<Rc<RefCell<BasicArrayList>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<BasicArrayList>>>, mut behaviorList: Option<Rc<RefCell<BasicArrayList>>>, mut velocityInterface: Option<Rc<RefCell<VelocityProperties>>>, mut remoteInfo: Option<Rc<RefCell<RemoteInfo>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut viewPosition: Option<Rc<RefCell<ViewPosition>>>, mut gdObject: Option<Rc<RefCell<GDObject>>>, mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAdjustment: bool) -> Self {
        let mut this = Self {
            base: MultiPlayerGameLayer::new_struct5(remoteInfo.clone(), groupInterface.clone(), gdName.clone(), layerInfo.clone(), viewPosition.clone()),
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
        };
        this.stringUtil = StringUtil::getInstance();
        this.frameUtil = FrameUtil::getInstance();
        this.scaleFactorFactory = ScaleFactorFactory::getInstance();
        this.SCALE_FACTOR = ({ let java_field = jcall!(this.scaleFactorFactory).DEFAULT_SCALE_FACTOR.clone(); java_field }).clone();
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
        this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
        this.indexedAnimationInterfaceArrayP = unsafe { crate::org::allbinary::animation::NullIndexedAnimationFactory::NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY.clone() }.clone();
        this.linkedGDGameLayerList = BasicArrayListD::new();
        this.tileSurfaces = GDGameLayer_NO_TILE_SURFACES.with(Clone::clone).clone();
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
        this.questPanel = ({ let java_field = jcall!(unsafe { crate::org::allbinary::game::canvas::GDQuestUI::GDQuestUI_Panel.clone() }).EMPTY.clone(); java_field }).clone();
        this.gameOverDialog = crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone).clone();
        this.dialogueBox = crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone).clone();
        this.transition = crate::org::allbinary::game::canvas::GDFlashTransition::GDFlashTransition_NONE.with(Clone::clone).clone();
        this.dialog = crate::org::allbinary::game::canvas::GDSettingsDialog::GDSettingsDialog_EMPTY.with(Clone::clone).clone();
        this.shop = crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone).clone();
        this.floatingLabel = String::from("");
        this.sceneLayerVisible = true;
        this.scalableProcessor = ScalableBaseProcessor::getInstance();
        this.processor = this.moveProcessor.clone();
        this.velocityBehavior = unsafe { crate::org::allbinary::game::physics::velocity::DragVelocityBehavior::DragVelocityBehavior_instance.clone() }.clone();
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
        { let java_arguments = (({ let java_field = jcall!(this.gdObject).xP.clone(); java_field }).clone(), ({ let java_field = jcall!(this.gdObject).yP.clone(); java_field }).clone(), ({ let java_field = jcall!(this.gdObject).zOrder.clone(); java_field }).clone(),); this.initPositionXYZ(java_arguments.0, java_arguments.1, java_arguments.2) };
        this.initPosition();
        this.worldImage = { let java_value = (({ let java_field = jcall!(gdObject).sharedFrame.clone(); java_field })).clone(); java_value }.clone();
        let mut factories: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>> = (if (this.worldImage.len() as i32) == 0 { animationInterfaceFactoryInterfaceArray.clone() } else { GDGameLayer_SHARED_FRAME_FACTORY.with(Clone::clone).clone() });
        let mut size: i32 = (factories.len() as i32).clone();
        let mut spriteProjection: Option<Rc<RefCell<GDCameraProjection>>> = GDCameraProjection::getInstance();
        let mut rasterLimit: i32 = (if AndroidUtil::isAndroid() { GDGameLayer_MAX_ANDROID_SPRITE_EDGE.with(Clone::clone).clone() } else { i32::MAX.clone() });
        let mut targetWidth: i32 = jcall!(this.gdObject).Width(unsafe { crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.clone() }.clone());
        let mut targetHeight: i32 = jcall!(this.gdObject).Height(unsafe { crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.clone() }.clone());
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
            jcall!(scaleProperties).scaleX = ({ let java_field = jcall!(this.gdObject).initScaleX.clone(); java_field }) * ({ let java_field = jcall!(this.gdObject).customScale.clone(); java_field });
            jcall!(scaleProperties).scaleY = ({ let java_field = jcall!(this.gdObject).initScaleY.clone(); java_field }) * ({ let java_field = jcall!(this.gdObject).customScale.clone(); java_field });
            jcall!(scaleProperties).scaleWidth = (if this.spriteRasterWidth > 0 { this.spriteRasterWidth.clone() } else { targetWidth.clone() });
            jcall!(scaleProperties).scaleHeight = (if this.spriteRasterHeight > 0 { this.spriteRasterHeight.clone() } else { targetHeight.clone() });
            if this.spriteRasterWidth == 0 && animationName != ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }) && animationName.find(&GDGameLayer_HACK_ANIMATION_NAME.with(Clone::clone).clone()).map(|index| index as i32).unwrap_or(-1) >= 0 {
                jcall!(scaleProperties).shouldScale = true;
            }
            if !((factories[(index) as usize]).is_some() /* instanceof CustomTextBoxIndexedAnimationFactory */) {
                jcall!(factories[(index) as usize]).setInitialScale(scaleProperties.clone());
            }
        }
        this.initIndexedAnimationInterfaceArrayP = { let java_value = (jcall!(animationBehavior).init(this.gdObject.clone(), factories.clone())).clone(); java_value };
        for mut animation in (this.initIndexedAnimationInterfaceArrayP).clone() {
            jcall!(spriteProjection).prepareSprite(animation.clone());
        }
        { let java_arguments = (this.initIndexedAnimationInterfaceArrayP.clone(),); this.setIndexedAnimationInterfaceArray(java_arguments.0) };
        if jcall!(this.initIndexedAnimationInterfaceArrayP[(0) as usize]).getSize() >= 90 && rotationAdjustment {
            this.resetAnimationBehavior = { let java_value = (ResetRotationAnimationBehavior::ResetRotationAnimationBehavior::getInstance()).clone(); java_value };
        } else {
            this.resetAnimationBehavior = { let java_value = (ResetAnimationBehavior::getInstance()).clone(); java_value };
        }
        this
    }

    pub fn new(mut primitiveDrawing: Option<Rc<RefCell<Animation>>>, mut gameLayerList: Option<Rc<RefCell<BasicArrayList>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<BasicArrayList>>>, mut behaviorList: Option<Rc<RefCell<BasicArrayList>>>, mut velocityInterface: Option<Rc<RefCell<VelocityProperties>>>, mut remoteInfo: Option<Rc<RefCell<RemoteInfo>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut gdName: String, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut viewPosition: Option<Rc<RefCell<ViewPosition>>>, mut gdObject: Option<Rc<RefCell<GDObject>>>, mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAdjustment: bool) -> Option<Rc<RefCell<Self>>> {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(primitiveDrawing.clone(), gameLayerList.clone(), gameLayerDestroyedList.clone(), behaviorList.clone(), velocityInterface.clone(), remoteInfo.clone(), groupInterface.clone(), gdName.clone(), animationInterfaceFactoryInterfaceArray.clone(), proceduralAnimationInterfaceFactoryInterfaceArray.clone(), layerInfo.clone(), rectangleArrayOfArrays.clone(), viewPosition.clone(), gdObject.clone(), animationBehavior.clone(), rotationAdjustment.clone()))));
        jcall!(this).spriteMask = this.clone();
        jcall!(this).moveProcessor = MoveProcessor::new(Option::as_ref(&this).expect("outer object").as_ptr(), this.clone(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).textChangeListener = GDTextChangeListener::new(Option::as_ref(&this).expect("outer object").as_ptr(), this.clone(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            let mut factories: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>> = (if (jcall!(this).worldImage.len() as i32) == 0 { animationInterfaceFactoryInterfaceArray.clone() } else { GDGameLayer_SHARED_FRAME_FACTORY.with(Clone::clone).clone() });
            let mut size: i32 = (factories.len() as i32).clone();
            let mut spriteProjection: Option<Rc<RefCell<GDCameraProjection>>> = GDCameraProjection::getInstance();
            let mut rasterLimit: i32 = (if AndroidUtil::isAndroid() { GDGameLayer_MAX_ANDROID_SPRITE_EDGE.with(Clone::clone).clone() } else { i32::MAX.clone() });
            let mut targetWidth: i32 = jcall!(jcall!(this).gdObject).Width(unsafe { crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.clone() }.clone());
            let mut targetHeight: i32 = jcall!(jcall!(this).gdObject).Height(unsafe { crate::javax::microedition::lcdui::NullGraphics::NullGraphics_NULL_GRAPHICS.clone() }.clone());
            let mut longestSide: i32 = (targetWidth).max(targetHeight);
            jcall!(animationBehavior).add(this.clone());
            let mut dimensionalBehavior: Option<Rc<RefCell<GDTwodBehavior>>> = None;
            if (jcall!(this).initIndexedAnimationInterfaceArrayP.len() as i32) > 0 && jcall!(jcall!(this).initIndexedAnimationInterfaceArrayP[(0) as usize]).isThreed() {
            dimensionalBehavior = GDThreedBehavior::new(animationBehavior.clone(), jcall!(this).initIndexedAnimationInterfaceArrayP).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else {
            dimensionalBehavior = GDTwodBehavior::new(animationBehavior.clone());
        }
            jcall!(this).dimensionalBehavior = dimensionalBehavior.clone();
            jcall!(this).combatBaseBehaviorP = { let java_value = (CombatBaseBehavior::new(DamageableBaseBehavior::getInstance(), GDDestroyableSimpleBehavior::new((|java_value: Option<Rc<RefCell<_>>>| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box<dyn std::any::Any>))))(this.clone())))).clone(); java_value };
            jcall!(jcall!(this).dimensionalBehavior).reset(this.clone(), gdObject.clone());
            jcall!(this).rectangleArrayOfArrays = rectangleArrayOfArrays.clone();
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
    pub fn setGDObject(&mut self, mut gdObject: Option<Rc<RefCell<GDObject>>>) {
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
            { let java_arguments = (self.initIndexedAnimationInterfaceArrayP[(index) as usize].clone(),); self.resetFrameTime(java_arguments.0) };
            { let java_receiver = self.initIndexedAnimationInterfaceArrayP[(index) as usize].clone(); let java_arguments = (jcall!(self.frameUtil).getFrameForAngle(((0) as i16), 1),); jcall!(java_receiver).setFrame(java_arguments.0); };
        }
        jcall!(gdObject).angleP = ({ let java_field = jcall!(self.gdObject).angleP.clone(); java_field }).clone();
        jcall!(jcall!(self.dimensionalBehavior).getAnimationBehavior()).setAnimationArray(self.initIndexedAnimationInterfaceArrayP.clone());
        { let java_arguments = (self.initIndexedAnimationInterfaceArrayP.clone(),); self.setIndexedAnimationInterfaceArray(java_arguments.0) };
        jcall!(self.dimensionalBehavior).reset(None /* Java this: a &mut self method has no Rc of itself */, gdObject.clone());
        self.gdObject = gdObject.clone();
        self.animationPaused = false;
        self.projectWidth = false;
        self.recolorizer = { let java_value = (crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
        self.mirrored = false;
        self.emitters = { let java_value = (GDGameLayer_NO_EMITTERS.with(Clone::clone)).clone(); java_value }.clone();
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).xP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).yP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).zOrder.clone(); java_field }).clone(),); self.initPositionXYZ(java_arguments.0, java_arguments.1, java_arguments.2) };
        self.initPosition();
        self.setDestroyed(false);
    }
    

    // throws Exception
    pub fn set(&mut self, mut gl: Option<Rc<RefCell<GL>>>) {
        let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
        let mut openGLSurfaceChangedInterface: Option<Rc<RefCell<dyn OpenGLSurfaceChangedInterface>>> = None;
        for index in (0..size) {
            openGLSurfaceChangedInterface = (self.initIndexedAnimationInterfaceArrayP[(index) as usize]).clone() /* as OpenGLSurfaceChangedInterface */;
            jcall!(openGLSurfaceChangedInterface).set(gl.clone());
        }
    }
    

    pub fn getVelocityProperties(&mut self) -> Option<Rc<RefCell<VelocityProperties>>> {
        return self.velocityInterface.clone();
    }
    

    pub fn setRotation(&mut self, mut angleAdjustment: i16) {
        jcall!(jcall!(self.dimensionalBehavior).getAnimationBehavior()).setRotation(None /* Java this: a &mut self method has no Rc of itself */, angleAdjustment.clone());
    }
    

    pub fn getInitIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<IndexedAnimation>>>> {
        return self.initIndexedAnimationInterfaceArrayP.clone();
    }
    

    pub fn setIndexedAnimationInterfaceArray(&mut self, mut animationInterface: Vec<Option<Rc<RefCell<IndexedAnimation>>>>) {
        self.indexedAnimationInterfaceArrayP = animationInterface.clone();
    }
    

    pub fn getIndexedAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<IndexedAnimation>>>> {
        return self.indexedAnimationInterfaceArrayP.clone();
    }
    

    pub fn getIndexedAnimationInterface(&mut self) -> Option<Rc<RefCell<IndexedAnimation>>> {
        return self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize].clone();
    }
    

    pub fn getCombatBaseBehavior(&mut self) -> Option<Rc<RefCell<CombatBaseBehavior>>> {
        return self.combatBaseBehaviorP.clone();
    }
    

    // throws Exception
    pub fn damage(&mut self, mut damage: i32, mut damageType: i32) {
        jcall!(jcall!(self.combatBaseBehaviorP).getDamageableBaseBehavior()).damage(damage.clone(), damageType.clone());
    }
    

    // throws Exception
    pub fn getDamage(&mut self, mut damageType: i32) -> i32 {
        return jcall!(jcall!(self.combatBaseBehaviorP).getDamageableBaseBehavior()).getDamage(damageType.clone());
    }
    

    // throws Exception
    pub fn isDestroyed(&mut self) -> bool {
        return jcall!(jcall!(self.combatBaseBehaviorP).getDestroyableBaseBehavior()).isDestroyed();
    }
    

    // throws Exception
    pub fn setDestroyed(&mut self, mut destroyed: bool) {
        jcall!(self.gameLayerList).remove(None /* Java this: a &mut self method has no Rc of itself */);
        jcall!(self.gameLayerDestroyedList).add(None /* Java this: a &mut self method has no Rc of itself */);
        jcall!(jcall!(self.combatBaseBehaviorP).getDestroyableBaseBehavior()).setDestroyed(destroyed.clone());
    }
    

    pub fn r#move(&mut self) {
        let mut velocityX: i64 = jcall!(jcall!(self.velocityInterface).getVelocityXBasicDecimalP()).getUnscaled();
        let mut velocityY: i64 = jcall!(jcall!(self.velocityInterface).getVelocityYBasicDecimalP()).getUnscaled();
        self.realX = self.realX + velocityX;
        self.realY = self.realY + velocityY;
        let mut scaleFactorValue: i32 = ({ let java_field = jcall!(self.scaleFactorFactory).DEFAULT_SCALE_VALUE.clone(); java_field }).clone();
        let mut x: i32 = (((self.realX / ((scaleFactorValue) as i64))) as i32);
        let mut y: i32 = (((self.realY / ((scaleFactorValue) as i64))) as i32);
        { let java_arguments = (x.clone(), y.clone(), self.z.clone(),); self.base.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn isMovingX(&mut self) -> i32 {
        return (((jcall!(jcall!(self.velocityInterface).getVelocityXBasicDecimalP()).getScaled() / self.SCALE_FACTOR)) as i32);
    }
    

    pub fn isMovingY(&mut self) -> i32 {
        return (((jcall!(jcall!(self.velocityInterface).getVelocityYBasicDecimalP()).getScaled() / self.SCALE_FACTOR)) as i32);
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
        jcall!(self.gdObject).forceAngle = ((adjustedAngle) as i32);
        jcall!(self.velocityInterface).setVelocityi(((length) as i64) * ((self.SCALE_FACTOR2) as i64), ((adjustedAngle) as i32), 0);
        if clearing == 1.0_f32 {
            if match (&self.processor, &self.moveProcessor) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                self.processor = MoveAndUpdateProcessor::new(self as *const Self as *mut Self, None, None /* Java this: a &mut self method has no Rc of itself */).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
            }
        }
    }
    

    pub fn linearVelocityAngle(&mut self) -> i32 {
        let mut vx: i64 = jcall!(jcall!(self.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled();
        let mut vy: i64 = jcall!(jcall!(self.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled();
        return ((((((((vy) as f64).atan2((vx) as f64)) as f64).to_degrees()) as f64).round() as i64) as i32);
    }
    

    pub fn StopForce(&mut self) {
        jcall!(self.velocityInterface).setVelocityi(0, 0, 0);
    }
    

    pub fn AddForce(&mut self, mut x: f64, mut y: f64) {
        { let java_arguments = (((((x.clone()) as f64).round() as i64) as i32), ((((y.clone()) as f64).round() as i64) as i32),); self.AddForce_int_int(java_arguments.0, java_arguments.1) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn AddForce_int_int(&mut self, mut x: i32, mut y: i32) {
        jcall!(jcall!(self.velocityInterface).getVelocityXBasicDecimalP()).setint(x * self.SCALE_FACTOR2);
        jcall!(jcall!(self.velocityInterface).getVelocityYBasicDecimalP()).setint(y * self.SCALE_FACTOR2);
    }
    

    pub fn rememberPlacement(&mut self) {
        self.placementX = { let java_value = (({ let java_field = jcall!(self.gdObject).xP.clone(); java_field })).clone(); java_value }.clone();
        self.placementY = { let java_value = (({ let java_field = jcall!(self.gdObject).yP.clone(); java_field })).clone(); java_value }.clone();
        self.hasPlacement = true;
    }
    

    pub fn restorePlacement(&mut self) {
        if !match (&self.titleMenu, &crate::org::allbinary::game::canvas::GDTitleMenu::GDTitleMenu_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.titleMenu).reset(None /* Java this: a &mut self method has no Rc of itself */);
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
            jcall!(self.dialog).reset(None /* Java this: a &mut self method has no Rc of itself */);
        }
        if !match (&self.shop, &crate::org::allbinary::game::canvas::GDShopDialog::GDShopDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(self.shop).reset(None /* Java this: a &mut self method has no Rc of itself */);
        }
        self.floatingLabel = String::from("");
        if self.hasPlacement {
            jcall!(self.gdObject).setX_int(self.placementX.clone());
            jcall!(self.gdObject).setY_int(self.placementY.clone());
            self.updatePosition();
        }
    }
    

    pub fn updatePosition(&mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).xP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).yP.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).zOrder.clone(); java_field }).clone(),); self.setPosition(java_arguments.0, java_arguments.1, java_arguments.2) };
    }
    

    pub fn updateSize(&mut self) {
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(),); self.setWidth(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(),); self.setHeight(java_arguments.0) };
    }
    

    // throws Exception
    pub fn process(&mut self, mut timeDelta: i64) {
        jcall!(self.processor).processt(timeDelta.clone());
    }
    

    pub fn updateGDObject(&mut self, mut timeDelta: i64) {
        jcall!(self.gdObject).setX(self.x.clone());
        jcall!(self.gdObject).setY(self.y.clone());
        self.updateRotation(timeDelta.clone());
        let mut opacity: i32 = ((({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field })) as i32);
        if opacity < 0 {
            opacity = 0;
        }
        let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
        for index in (0..size) {
            jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).setAlpha(opacity.clone());
            jcall!(self.scalableProcessor).process(None /* Java this: a &mut self method has no Rc of itself */, self.initIndexedAnimationInterfaceArrayP[(index) as usize].clone());
            if !match (&({ let java_field = jcall!(self.gdObject).basicColor.clone(); java_field }), &({ let java_field = jcall!(BasicColorFactory::getInstance()).NULL_COLOR.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).changeBasicColor(({ let java_field = jcall!(self.gdObject).basicColor.clone(); java_field }).clone());
            }
        }
    }
    

    // throws Exception
    pub fn hasAnimationEnded(&mut self) -> bool {
        let mut current: Option<Rc<RefCell<IndexedAnimation>>> = self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize].clone();
        return GDIndividualAnimationBehavior::GDIndividualAnimationBehavior::hasAnimationEnded(current.clone());
    }
    

    pub fn resetFrameTime(&mut self, mut animation: Option<Rc<RefCell<IndexedAnimation>>>) {
        if (jcall!(animation).getAnimationBehavior()).is_some() /* instanceof IndexedAnimationBehavior */ {
            let mut behavior: Option<Rc<RefCell<IndexedAnimationBehavior>>> = (jcall!(animation).getAnimationBehavior()).clone() /* as IndexedAnimationBehavior */;
            jcall!(behavior).elapsedTime = 0;
        }
    }
    

    pub fn pauseAnimation(&mut self) {
        self.pausedFrame = { let java_value = (jcall!(self.getIndexedAnimationInterface()).getFrame()).clone(); java_value };
        self.animationPaused = true;
    }
    

    pub fn changeFrame(&mut self, mut frame: i32) {
        jcall!(self.getIndexedAnimationInterface()).setFrame(frame.clone());
        self.pausedFrame = frame.clone();
    }
    

    pub fn advanceSingleFrame(&mut self, mut delta: i64, mut duration: i32) {
        if self.timedAnimation != ({ let java_field = jcall!(self.gdObject).animation.clone(); java_field }) {
            self.timedAnimation = { let java_value = (({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })).clone(); java_value }.clone();
            self.singleFrameElapsed = 0_i64;
        }
        self.singleFrameDuration = duration.clone();
        if !self.animationPaused && duration >= 0 && self.singleFrameElapsed < ((duration) as i64) {
            self.singleFrameElapsed += ((((delta) as f64) * (((({ let java_field = jcall!(self.gdObject).timeScale.clone(); java_field })) as f64)).abs()) as f64).round() as i64;
        }
    }
    

    // throws Exception
    pub fn singleFrameEnded(&mut self) -> bool {
        if self.timedAnimation != ({ let java_field = jcall!(self.gdObject).animation.clone(); java_field }) {
            return false;
        }
        return self.singleFrameDuration >= 0 && self.singleFrameElapsed >= ((self.singleFrameDuration) as i64);
    }
    

    pub fn resetAnimation(&mut self) {
        self.pausedFrame = 0;
        self.timedAnimation = -1;
        { let java_arguments = (self.initIndexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize].clone(),); self.resetFrameTime(java_arguments.0) };
        jcall!(self.resetAnimationBehavior).resetAnimation(self.indexedAnimationInterfaceArrayP.clone(), ({ let java_field = jcall!(self.gdObject).animation.clone(); java_field }).clone());
    }
    

    // throws Exception
    pub fn animate(&mut self, mut timeDelta: i64) {
        jcall!(self.velocityBehavior).reduce(self.velocityInterface.clone(), 30, 100);
        if !match (&({ let java_field = jcall!(self.gdObject).video.clone(); java_field }), &crate::org::allbinary::game::layout::GDVideoTimeline::GDVideoTimeline_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut clip: Option<Rc<RefCell<GDVideoTimeline>>> = ({ let java_field = jcall!(self.gdObject).video.clone(); java_field }).clone();
            jcall!(clip).advance(timeDelta.clone());
            jcall!(self.gdObject).animation = jcall!(clip).strip();
            { let java_arguments = (jcall!(clip).offset(),); self.changeFrame(java_arguments.0) };
        } else if self.animationPaused {
            let mut current: Option<Rc<RefCell<IndexedAnimation>>> = self.getIndexedAnimationInterface();
            if jcall!(current).getFrame() != self.pausedFrame && self.pausedFrame >= 0 && self.pausedFrame < jcall!(current).getSize() {
                jcall!(current).setFrame(self.pausedFrame.clone());
            }
        } else {
            jcall!(jcall!(self.dimensionalBehavior).getAnimationBehavior()).animate(self.gdObject.clone(), self.initIndexedAnimationInterfaceArrayP.clone(), timeDelta.clone());
        }
        jcall!(self.primitiveDrawing).nextFrame();
    }
    

    pub fn updateRotation(&mut self, mut timeDelta: i64) {
        jcall!(self.dimensionalBehavior).updateRotation(None /* Java this: a &mut self method has no Rc of itself */, timeDelta.clone());
    }
    

    pub fn setScaleWidth(&mut self, mut value: f32) {
        jcall!(self.gdObject).scaleX = value.clone();
        self.projectWidth = { let java_value = (jcall!(GDCameraProjection::getInstance()).supportsWidthScale() && match (&self.scalableProcessor, &ScalableBaseProcessor::getInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }).clone(); java_value };
        if !self.projectWidth {
            self.setScalable();
            self.updateGDObject(0_i64.clone());
        }
        self.updateSize();
    }
    

    pub fn setScalable(&mut self) {
        self.projectWidth = false;
        if match (&self.scalableProcessor, &ScalableBaseProcessor::getInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut size: i32 = (self.initIndexedAnimationInterfaceArrayP.len() as i32).clone();
            for index in (0..size) {
                jcall!(self.initIndexedAnimationInterfaceArrayP[(index) as usize]).setMaxScale(5.0_f32, 5.0_f32);
            }
        }
        self.scalableProcessor = { let java_value = (ScalableProcessor::ScalableProcessor::getInstance()).clone(); java_value };
    }
    

    // throws Exception
    pub fn isDestination(&mut self, mut gdGameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> bool {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn AnimationFrameCount(&mut self) -> i32 {
        return jcall!(self.getIndexedAnimationInterface()).getSize();
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>) {
        { let java_arguments = (graphics.clone(), self.viewOriginX.clone(), self.viewOriginY.clone(), false,); self.paintView(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
    }
    

    pub fn paintView(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>, mut originX: i32, mut originY: i32, mut captured: bool) {
        if self.maskSource {
            return;
        }
        let mut source: Option<Rc<RefCell<GDGameLayer>>> = self.spriteMask.clone();
        if match &(source) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } || !({ let java_field = jcall!(source).maskSource.clone(); java_field }) || ({ let java_field = jcall!(source).assignment.clone(); java_field }) != self.maskAssignment {
            self.paintContents(graphics.clone(), originX.clone(), originY.clone(), captured.clone());
            return;
        }
        let mut mask: Option<Rc<RefCell<GDObject>>> = ({ let java_field = jcall!(source).gdObject.clone(); java_field }).clone();
        let mut width: i32 = ((((({ let java_field = jcall!(mask).width.clone(); java_field })) as f32) * (({ let java_field = jcall!(mask).scaleX.clone(); java_field }).clone()).abs()) as f32).round() as i32;
        let mut height: i32 = ((((({ let java_field = jcall!(mask).height.clone(); java_field })) as f32) * (({ let java_field = jcall!(mask).scaleY.clone(); java_field }).clone()).abs()) as f32).round() as i32;
        if width <= 0 || height <= 0 {
            return;
        }
        let mut x: i32 = jcall!(source).getXP() - ((if captured { originX.clone() } else { ({ let java_field = jcall!(source).viewOriginX.clone(); java_field }).clone() })) - ((((((width) as f64) * ({ let java_field = jcall!(mask).maskAnchorX.clone(); java_field })) as f64).round() as i64) as i32);
        let mut y: i32 = jcall!(source).getYP() - ((if captured { originY.clone() } else { ({ let java_field = jcall!(source).viewOriginY.clone(); java_field }).clone() })) - ((((((height) as f64) * ({ let java_field = jcall!(mask).maskAnchorY.clone(); java_field })) as f64).round() as i64) as i32);
        let mut clipX: i32 = jcall!(graphics).getClipX();
        let mut clipY: i32 = jcall!(graphics).getClipY();
        let mut clipWidth: i32 = jcall!(graphics).getClipWidth();
        let mut clipHeight: i32 = jcall!(graphics).getClipHeight();
        let mut projection: Option<Rc<RefCell<GDCameraProjection>>> = GDCameraProjection::getInstance();
        let mut saved: i32 = jcall!(projection).clipViewport(graphics.clone(), x.clone(), y.clone(), width.clone(), height.clone());
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.paintContents(graphics.clone(), originX.clone(), originY.clone(), captured.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(projection).restoreViewport(graphics.clone(), saved.clone(), clipX.clone(), clipY.clone(), clipWidth.clone(), clipHeight.clone());
        }
    }
    

    pub fn paintContents(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>, mut originX: i32, mut originY: i32, mut captured: bool) {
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
            jcall!(self.chatBubble).paint(graphics.clone(), None /* Java this: a &mut self method has no Rc of itself */);
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_arguments = (graphics.clone(),); self.base.paintFirst(java_arguments.0) };
            let mut viewPosition: Option<Rc<RefCell<ViewPositionBase>>> = self.getViewPosition();
            let mut x: i32 = jcall!(viewPosition).getX() - originX;
            let mut y: i32 = jcall!(viewPosition).getY() - originY;
            if !match (&self.strokeSurface, &crate::org::allbinary::game::layer::GDStrokeSurface::GDStrokeSurface_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(self.strokeSurface).paint(graphics.clone(), x.clone(), y.clone());
                return;
            }
            if !captured && !match (&self.renderView, &crate::org::allbinary::game::layer::GDRenderView::GDRenderView_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.renderView).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone()) {
                return;
            }
            let mut zoom: f64 = (if captured { 1.0 } else { self.viewZoom.clone() });
            let mut projection: Option<Rc<RefCell<GDCameraProjection>>> = GDCameraProjection::getInstance();
            let mut widthScale: f32 = (if self.projectWidth { (({ let java_field = jcall!(self.gdObject).scaleX.clone(); java_field }).clone()).abs() } else { 1.0_f32 });
            if widthScale == 0.0_f32 {
                return;
            }
            let mut spriteGraphics: Option<Rc<RefCell<Graphics>>> = (if widthScale == 1.0_f32 { graphics.clone() } else { jcall!(projection).scaleWidth(graphics.clone(), widthScale.clone(), x.clone()) });
            if self.mirrored {
                jcall!(projection).reflect(graphics.clone(), zoom.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone());
            } else if zoom != 1.0 {
                jcall!(projection).transform(graphics.clone(), zoom.clone());
            }
            if self.sliderAngle != 0 {
                jcall!(projection).rotateSlider(graphics.clone(), zoom.clone(), self.sliderAngle.clone(), x + (self.getX2() - self.getXP()) / 2, y + (self.getY2() - self.getYP()) / 2);
            }
            let mut palette: Option<Rc<RefCell<GDRecolorizer>>> = self.recolorizer.clone();
            let mut fade: bool = ({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field }) < 255.0_f32 && ((if match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { (self.worldImage.len() as i32) == 0 } else { self.tiledImage || (self.panelMargins.len() as i32) > 0 }));
            let mut previousAlpha: f32 = (if fade { jcall!(projection).beginOpacity(graphics.clone(), (0.0_f32).max(({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field }) / 255.0_f32)) } else { 1.0_f32 });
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
                    jcall!(self.pathOverlay).paint(None /* Java this: a &mut self method has no Rc of itself */, graphics.clone(), x.clone(), y.clone());
                }
                if !match (&self.viewControl, &crate::org::allbinary::game::layer::GDViewControl::GDViewControl_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.viewControl).paint(graphics.clone(), x.clone(), y.clone());
                    return;
                }
                if !match (&self.dialogueBox, &crate::org::allbinary::game::canvas::GDDialogueBox::GDDialogueBox_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.dialogueBox).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone());
                    return;
                }
                if !match (&self.gameOverDialog, &crate::org::allbinary::game::canvas::GDGameOverDialog::GDGameOverDialog_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.gameOverDialog).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone());
                    return;
                }
                if !match (&self.questPanel, &({ let java_field = jcall!(unsafe { crate::org::allbinary::game::canvas::GDQuestUI::GDQuestUI_Panel.clone() }).EMPTY.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.questPanel).paint(graphics.clone(), x.clone(), y.clone());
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
                    jcall!(self.gamepadTester[(0) as usize]).paint(graphics.clone(), None /* Java this: a &mut self method has no Rc of itself */, x.clone(), y.clone());
                    return;
                }
                if !match (&self.upgradePicker, &crate::org::allbinary::game::canvas::GDUpgradePicker::GDUpgradePicker_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    jcall!(self.upgradePicker).paint(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone());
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
                if !match (&self.styledText, &crate::org::allbinary::game::layer::GDRichText::GDRichText_NONE.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && jcall!(self.styledText).paint(graphics.clone(), None /* Java this: a &mut self method has no Rc of itself */, x.clone(), y.clone()) {
                    jcall!(self.primitiveDrawing).paintXY(graphics.clone(), x.clone(), y.clone());
                } else if (self.worldImage.len() as i32) > 0 || !match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    let mut image: Option<Rc<RefCell<GDWorldImage>>> = (if match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { self.worldImage[(0) as usize].clone() } else { jcall!(palette).frame(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field }).clone(), { let java_argument = jcall!(self.getIndexedAnimationInterface()).getFrame(); java_argument }) });
                    if self.pathFrame {
                        let mut sx: f32 = (({ let java_field = jcall!(self.gdObject).scaleX.clone(); java_field }).clone()).abs();
                        let mut sy: f32 = (({ let java_field = jcall!(self.gdObject).scaleY.clone(); java_field }).clone()).abs();
                        jcall!(image).draw(graphics.clone(), x - ((((self.pathOriginX * ((sx) as f64)) as f64).round() as i64) as i32), y - ((((self.pathOriginY * ((sy) as f64)) as f64).round() as i64) as i32), ((jcall!(self.gdObject).Angle()) as i32), ((((({ let java_field = jcall!(self.gdObject).width.clone(); java_field })) as f32) * sx) as f32).round() as i32, ((((({ let java_field = jcall!(self.gdObject).height.clone(); java_field })) as f32) * sy) as f32).round() as i32);
                    } else if (self.panelMargins.len() as i32) > 0 {
                        jcall!(image).panel(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(), self.panelMargins.clone(), self.panelTiled.clone());
                    } else if self.tiledImage {
                        jcall!(image).tile(graphics.clone(), x.clone(), y.clone(), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(), ((((self.textureOffsetX.clone()) as f64).floor()) as i32), ((((self.textureOffsetY.clone()) as f64).floor()) as i32), ((({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field })) as i32));
                    } else {
                        let mut rgb: i32 = (if match (&({ let java_field = jcall!(self.gdObject).basicColor.clone(); java_field }), &({ let java_field = jcall!(BasicColorFactory::getInstance()).NULL_COLOR.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } { 0xffffff } else { ((({ let java_field = jcall!(self.gdObject).basicColor.clone(); java_field })).unwrap() as i32) & 0xffffff });
                        let mut opacity: i32 = (0).max((255).min(((({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field })) as i32)));
                        if crate::java::lang::Object::java_array_same(&self.worldImage, &({ let java_field = jcall!(self.gdObject).sharedFrame.clone(); java_field })) && (self.worldImage.len() as i32) > 0 && match (&palette, &crate::org::allbinary::game::canvas::GDRecolorizer::GDRecolorizer_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } && rgb == 0xffffff && opacity == 255 && ((jcall!(self.gdObject).Angle()) as i32) == 0 && ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }) == jcall!(jcall!(image).getSource()).getWidth() && ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }) == jcall!(jcall!(image).getSource()).getHeight() {
                            jcall!(graphics).drawImage(jcall!(image).getSource(), x.clone(), y.clone(), unsafe { crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.clone() } | unsafe { crate::javax::microedition::lcdui::Graphics::Graphics_TOP.clone() });
                        } else {
                            jcall!(image).draw7(graphics.clone(), x - jcall!(self.skeleton).offsetX(({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone()), y - jcall!(self.skeleton).offsetY(({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone()), ((jcall!(self.gdObject).Angle()) as i32), ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone(), ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone(), opacity << 24 | rgb);
                        }
                    }
                } else if match (&self.bitmapText, &crate::org::allbinary::game::layer::GDBitmapText::GDBitmapText_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                    if self.centeredTextBox {
                        let mut text: Option<Rc<RefCell<dyn TextInterface>>> = (self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone() /* as TextInterface */;
                        let mut textX: i32 = x + (({ let java_field = jcall!(self.gdObject).width.clone(); java_field }) - jcall!(text).getWidth()) / 2;
                        let mut textY: i32 = y - jcall!(text).getFontHeight() / 2;
                        jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize]).paintXY(spriteGraphics.clone(), textX.clone(), textY.clone());
                    } else if self.spriteRasterWidth > 0 {
                        let mut width: i32 = ({ let java_field = jcall!(self.gdObject).width.clone(); java_field }).clone();
                        let mut height: i32 = ({ let java_field = jcall!(self.gdObject).height.clone(); java_field }).clone();
                        let mut left: i32 = jcall!(spriteGraphics).getClipX();
                        let mut top: i32 = jcall!(spriteGraphics).getClipY();
                        let mut clipWidth: i32 = jcall!(spriteGraphics).getClipWidth();
                        let mut clipHeight: i32 = jcall!(spriteGraphics).getClipHeight();
                        let mut saved: i32 = jcall!(projection).clipViewport(spriteGraphics.clone(), x.clone(), y.clone(), width.clone(), height.clone());
                        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                            let mut transformed: bool = jcall!(projection).viewport(spriteGraphics.clone(), x.clone(), y.clone(), ((width) as f32) / ((self.spriteRasterWidth) as f32), ((height) as f32) / ((self.spriteRasterHeight) as f32));
                            jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize]).paintXY(spriteGraphics.clone(), (if transformed { 0 } else { x.clone() }), (if transformed { 0 } else { y.clone() }));
                        })) {
                            Ok(_) => {}
                            Err(error) => std::panic::resume_unwind(error),
                        }
                        { // finally
                            jcall!(projection).restoreViewport(spriteGraphics.clone(), saved.clone(), left.clone(), top.clone(), clipWidth.clone(), clipHeight.clone());
                        }
                    } else {
                        jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize]).paintXY(spriteGraphics.clone(), x.clone(), y.clone());
                    }
                    jcall!(self.primitiveDrawing).paintXY(graphics.clone(), x.clone(), y.clone());
                } else if ({ let java_field = jcall!(self.gdObject).opacity.clone(); java_field }) > 0.0_f32 {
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
                self.paintDebug(graphics.clone());
            }
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &mut self method has no Rc of itself */, String::from("paint"), e.clone());
            }
        }
    }
    

    pub fn paintThreed(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>) {
        if !self.sceneLayerVisible {
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut viewPosition: Option<Rc<RefCell<ViewPositionBase>>> = self.getViewPosition();
            let mut x: i32 = jcall!(viewPosition).getX() - self.viewOriginX;
            let mut y: i32 = jcall!(viewPosition).getY() - self.viewOriginY;
            let mut z: i32 = jcall!(viewPosition).getZ();
            jcall!(self.indexedAnimationInterfaceArrayP[(({ let java_field = jcall!(self.gdObject).animation.clone(); java_field })) as usize]).paintThreedXYZ(graphics.clone(), x.clone(), y.clone(), z.clone());
            jcall!(self.primitiveDrawing).paintThreedXYZ(graphics.clone(), x.clone(), y.clone(), z.clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &mut self method has no Rc of itself */, String::from("paintThreed"), e.clone());
            }
        }
    }
    

    pub fn paintPoints(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>) {
    }
    

    pub fn paintAngle(&mut self, mut angle: i16, mut graphics: Option<Rc<RefCell<Graphics>>>) {
        let mut adjustedAngle: i32 = ((angle) as i32).clone();
    }
    

    pub fn paintDebug(&mut self, mut graphics: Option<Rc<RefCell<Graphics>>>) {
        if !self.sceneLayerVisible {
            return;
        }
        { let java_arguments = (graphics.clone(),); self.base.paintDebug(java_arguments.0) };
        jcall!(self.getCollidableInferface()).paint(None /* Java this: a &mut self method has no Rc of itself */, graphics.clone());
    }
    

    pub fn setBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) {
        jcall!(self.initIndexedAnimationInterfaceArrayP[(0) as usize]).setBasicColorP(basicColor.clone());
    }
    

    pub fn setBackgroundBasicColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) {
        jcall!(self.initIndexedAnimationInterfaceArrayP[(0) as usize]).setBackgroundBasicColorP(basicColor.clone());
    }
    

    pub fn setText(&mut self, mut value: i32) {
        { let java_arguments = ((value.clone()).to_string(),); self.setText_String(java_arguments.0) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn setText_String(&mut self, mut text: String) {
        let mut textInterface: Option<Rc<RefCell<dyn TextInterface>>> = ((self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone() /* as TextInterface */);
        if false {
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
        let mut textInterface: Option<Rc<RefCell<dyn TextInterface>>> = ((self.initIndexedAnimationInterfaceArrayP[(0) as usize]).clone() /* as TextInterface */);
        return jcall!(textInterface).getText();
    }
    

    pub fn getDimensionalBehavior(&mut self) -> Option<Rc<RefCell<GDTwodBehavior>>> {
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
        if self.dimensionalBehavior.is_some() {
            jcall!(jcall!(self.dimensionalBehavior).getAnimationBehavior()).toString(self.gdObject.clone(), stringBuffer.clone());
        }
        jcall!(stringBuffer).append(jcall!(self.gdObject).toString());
    }
    

    pub fn toString(&mut self) -> String {
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        self.toStringAppend(stringBuffer.clone());
        return jcall!(stringBuffer).toString();
    }
}
impl std::ops::Deref for GDGameLayer {
    type Target = MultiPlayerGameLayer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameLayer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



pub struct MoveProcessor {
    pub base: Processor,
    pub gameLayer: Option<Rc<RefCell<GDGameLayer>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<GDGameLayer>>>,
}


impl MoveProcessor {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Self {
            let mut this = Self {
            base: Processor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer))))
        }
        

        // throws Exception
        pub fn processt(&mut self, mut timeDelta: i64) {
            jcall!(self.gameLayer).r#move();
        }
}
impl std::ops::Deref for MoveProcessor {
    type Target = Processor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for MoveProcessor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



pub struct MoveAndUpdateProcessor {
    pub base: Processor,
    pub gameLayer: Option<Rc<RefCell<GDGameLayer>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<GDGameLayer>>>,
}


impl MoveAndUpdateProcessor {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Self {
            let mut this = Self {
            base: Processor::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer))))
        }
        

        // throws Exception
        pub fn processt(&mut self, mut timeDelta: i64) {
            jcall!(self.gameLayer).r#move();
            jcall!(self.gameLayer).updateGDObject(timeDelta.clone());
        }
}
impl std::ops::Deref for MoveAndUpdateProcessor {
    type Target = Processor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for MoveAndUpdateProcessor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



pub struct GDTextChangeListener {
    pub base: TextChangeListener,
    pub gameLayer: Option<Rc<RefCell<GDGameLayer>>>,
    pub jouter: *mut GDGameLayer,
    pub jouter_rc: Option<Rc<RefCell<GDGameLayer>>>,
}


impl GDTextChangeListener {
        

        pub fn new_struct(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Self {
            let mut this = Self {
            base: TextChangeListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gameLayer: None,
            };
            this.gameLayer = gameLayer.clone();
            this
        }

        pub fn new(jouter: *mut GDGameLayer, jouter_rc: Option<Rc<RefCell<GDGameLayer>>>, mut gameLayer: Option<Rc<RefCell<GDGameLayer>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gameLayer))))
        }
        

        pub fn onMeasure(&mut self) {
            if !({ let java_field = jcall!(self.gameLayer).centeredTextBox.clone(); java_field }) {
                jcall!(self.gameLayer).onMeasure();
            }
        }
}
impl std::ops::Deref for GDTextChangeListener {
    type Target = TextChangeListener;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDTextChangeListener {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



