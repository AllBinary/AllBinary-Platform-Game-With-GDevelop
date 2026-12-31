<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
// Generated Code Do Not Modify
// package org.allbinary.animation.image
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::Font::Font;
use crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactory;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::IndexedAnimationBehaviorFactory::IndexedAnimationBehaviorFactory;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::compound::SliderAnimationInterfaceFactory::SliderAnimationInterfaceFactory;
use crate::org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory::SimultaneousCompoundIndexedAnimationInterfaceFactory;
use crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory::OneRowSpriteIndexedAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextAnimationFactory::CustomTextAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory::CustomTextBoxIndexedAnimationFactory;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationResources::GD0SpecialAnimationResources;
use crate::org::allbinary::game::resource::ResourceLoadingLevelFactory::ResourceLoadingLevelFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::math::PrimitiveIntUtil::PrimitiveIntUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogFactory::LogFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;
use super::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
    pub animationScale: i32,
    pub NaN: i32,
    pub angleIncrement: i16,
    pub sequenceArray: Vec&lt;i32&gt;,
}

impl crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getHashtable(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self)) }
}
impl crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getBasicAnimationInterfaceFactoryInstance(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getBasicAnimationInterfaceFactoryInstance(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getRectangle(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangle(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
    fn getRectangleArrayOfArrays(&amp;mut self, p1: String) -&gt; Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangleArrayOfArrays(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}

impl GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct(String::from("Game Image Animations"), { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }),
            stringUtil: None,
            pointFactory: None,
            specialAnimationResources: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
            animationScale: 0,
            NaN: 0,
            angleIncrement: 0,
            sequenceArray: Vec::new(),
        };
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.specialAnimationResources = GD0SpecialAnimationResources::getInstance();
        this.scale = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = 1.0_f32;
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = vec![-1];
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self, mut level: i32) {
        { let java_arguments = ({ let java_argument = ImageCacheFactory::getInstance(); java_argument }, level.clone(),); self.init2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn init2(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;, mut level: i32) {
        if self.isInitialized() {
            return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt; = GameTickDisplayInfoSingleton::getInstance();
            self.addInvader1SpriteAnimations(imageCache.clone());
            self.addInvader2SpriteAnimations(imageCache.clone());
            self.addInvader3SpriteAnimations(imageCache.clone());
            self.addShipSpriteAnimations(imageCache.clone());
            self.addBackgroundSpriteAnimations(imageCache.clone());
            self.addBulletSpriteAnimations(imageCache.clone());
            self.addLeftSpriteAnimations(imageCache.clone());
            self.addRightSpriteAnimations(imageCache.clone());
            self.addFireSpriteAnimations(imageCache.clone());
            self.addScoreTEXTTextObjectAnimations(imageCache.clone());
            self.addScoreNUMTextObjectAnimations(imageCache.clone());
            self.addUFOSpriteAnimations(imageCache.clone());
            self.addBombSpriteAnimations(imageCache.clone());
            self.addCountTextObjectAnimations(imageCache.clone());
            self.addBombTextNUMTextObjectAnimations(imageCache.clone());
            self.addBaseSpriteAnimations(imageCache.clone());
            { let java_arguments = (-1,); crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::init(jcall!(GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::new({ let java_argument = self.getHashtable(); java_argument }, { let java_argument = self.getRectangleHashtable(); java_argument }, { let java_argument = self.getRectangleArrayOfArraysHashtable(); java_argument })), java_arguments.0) };
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    // throws Exception
    pub fn addInvader1SpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Invader1ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).INVADER1_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if Invader1ImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("Invader1ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("Invader1ImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut Invader1AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 0, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(Invader1ImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(Invader1ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader1ImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(-1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER1_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Invader1AnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER1_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut Invader1LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader1ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader1ImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER1_RECTANGLE_NAME.clone(); java_field }).clone(), Invader1LayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addInvader2SpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Invader2ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).INVADER2_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if Invader2ImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("Invader2ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("Invader2ImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut Invader2AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 1, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(Invader2ImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(Invader2ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader2ImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER2_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Invader2AnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER2_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let mut Invader2LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader2ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader2ImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER2_RECTANGLE_NAME.clone(); java_field }).clone(), Invader2LayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Invader21CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((48 - 0)) as f32) * hackScale)) as i32), ((((((48 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Invader21CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER2_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addInvader3SpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Invader3ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).INVADER3_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if Invader3ImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("Invader3ImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("Invader3ImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut Invader3AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 2, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(Invader3ImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(Invader3ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader3ImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER3_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Invader3AnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER3_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut Invader3LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader3ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(Invader3ImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER3_RECTANGLE_NAME.clone(); java_field }).clone(), Invader3LayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Invader31CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((48 - 0)) as f32) * hackScale)) as i32), ((((((48 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Invader31CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INVADER3_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addShipSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut ShipImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).SHIP_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if ShipImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("ShipImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("ShipImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut ShipAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 3, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(ShipImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(ShipImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(ShipImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut ShipProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SHIP_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(ShipAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SHIP_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(ShipProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut ShipLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(ShipImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(ShipImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SHIP_RECTANGLE_NAME.clone(); java_field }).clone(), ShipLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addBackgroundSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if BackgroundImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("BackgroundImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("BackgroundImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut BackgroundAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1::new(self as *const Self as *mut Self, None, BackgroundImageArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BackgroundAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BackgroundLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, 1000, 600);
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_RECTANGLE_NAME.clone(); java_field }).clone(), BackgroundLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut autoScale: f32 = 1.0_f32;
        let mut newX: f32 = (({ let java_value = ((jcall!(BackgroundLayerInfo).getWidth()) as f32) * 1.44_f32; java_value }) - ((jcall!(BackgroundLayerInfo).getWidth()) as f32)) / 2.0_f32;
        let mut newY: f32 = (({ let java_value = ((jcall!(BackgroundLayerInfo).getHeight()) as f32) * 1.44_f32; java_value }) - ((jcall!(BackgroundLayerInfo).getHeight()) as f32)) / 2.0_f32;
        let mut BackgroundRotationCollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((newX * 3.0_f32 * autoScale)) as i32), (((newY * 3.0_f32 * autoScale)) as i32)); java_argument }, { let java_argument = (((((jcall!(BackgroundLayerInfo).getWidth() * 3) as f32) * autoScale)) as i32); java_argument }, { let java_argument = (((((jcall!(BackgroundLayerInfo).getHeight() * 3) as f32) * autoScale)) as i32); java_argument });
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = BackgroundRotationCollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addBulletSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BulletImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).BULLET_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if BulletImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("BulletImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("BulletImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut BulletAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 5, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(BulletImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(BulletImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BulletImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut BulletProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BULLET_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BulletAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BULLET_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BulletProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BulletLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BulletImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BulletImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BULLET_RECTANGLE_NAME.clone(); java_field }).clone(), BulletLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Bullet1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((8 - 0)) as f32) * hackScale)) as i32), ((((((8 - 0)) as f32) * hackScale)) as i32));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Bullet1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BULLET_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addLeftSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut LeftImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).LEFT_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if LeftImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("LeftImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("LeftImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut LeftAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 6, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(LeftImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(LeftImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(LeftImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut LeftProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).LEFT_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(LeftAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).LEFT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(LeftProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut LeftLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, 128, 128);
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).LEFT_RECTANGLE_NAME.clone(); java_field }).clone(), LeftLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut autoScale: f32 = 1.0_f32;
        let mut newX: f32 = (({ let java_value = ((jcall!(LeftLayerInfo).getWidth()) as f32) * 1.44_f32; java_value }) - ((jcall!(LeftLayerInfo).getWidth()) as f32)) / 2.0_f32;
        let mut newY: f32 = (({ let java_value = ((jcall!(LeftLayerInfo).getHeight()) as f32) * 1.44_f32; java_value }) - ((jcall!(LeftLayerInfo).getHeight()) as f32)) / 2.0_f32;
        let mut LeftRotationCollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((newX * 3.0_f32 * autoScale)) as i32), (((newY * 3.0_f32 * autoScale)) as i32)); java_argument }, { let java_argument = (((((jcall!(LeftLayerInfo).getWidth() * 3) as f32) * autoScale)) as i32); java_argument }, { let java_argument = (((((jcall!(LeftLayerInfo).getHeight() * 3) as f32) * autoScale)) as i32); java_argument });
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = LeftRotationCollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).LEFT_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addRightSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut RightImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).RIGHT_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if RightImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("RightImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("RightImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut RightAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 7, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(RightImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(RightImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(RightImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut RightProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).RIGHT_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(RightAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).RIGHT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(RightProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut RightLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, 128, 128);
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).RIGHT_RECTANGLE_NAME.clone(); java_field }).clone(), RightLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Right1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((512 - 0)) as f32) * hackScale)) as i32), ((((((512 - 0)) as f32) * hackScale)) as i32));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Right1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).RIGHT_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addFireSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut FireImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).FIRE_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if FireImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("FireImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("FireImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut FireAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 8, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(FireImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(FireImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(FireImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut FireProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).FIRE_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(FireAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).FIRE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(FireProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut FireLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, 128, 128);
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).FIRE_RECTANGLE_NAME.clone(); java_field }).clone(), FireLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut autoScale: f32 = 1.0_f32;
        let mut newX: f32 = (({ let java_value = ((jcall!(FireLayerInfo).getWidth()) as f32) * 1.44_f32; java_value }) - ((jcall!(FireLayerInfo).getWidth()) as f32)) / 2.0_f32;
        let mut newY: f32 = (({ let java_value = ((jcall!(FireLayerInfo).getHeight()) as f32) * 1.44_f32; java_value }) - ((jcall!(FireLayerInfo).getHeight()) as f32)) / 2.0_f32;
        let mut FireRotationCollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((newX * 3.0_f32 * autoScale)) as i32), (((newY * 3.0_f32 * autoScale)) as i32)); java_argument }, { let java_argument = (((((jcall!(FireLayerInfo).getWidth() * 3) as f32) * autoScale)) as i32); java_argument }, { let java_argument = (((((jcall!(FireLayerInfo).getHeight() * 3) as f32) * autoScale)) as i32); java_argument });
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = FireRotationCollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).FIRE_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addScoreTEXTTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut ScoreTEXTTextAnimationSize: i32 = (20 * 3 / 2);
        let mut ScoreTEXTAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("SCORE:"), ScoreTEXTTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORETEXT_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(ScoreTEXTAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORETEXT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut ScoreTEXTLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, ScoreTEXTTextAnimationSize * (12 - 1), ScoreTEXTTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORETEXT_RECTANGLE_NAME.clone(); java_field }).clone(), ScoreTEXTLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addScoreNUMTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut ScoreNUMTextAnimationSize: i32 = (20 * 3 / 2);
        let mut ScoreNUMAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("00000"), ScoreNUMTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORENUM_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(ScoreNUMAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORENUM_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut ScoreNUMLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, ScoreNUMTextAnimationSize * (12 - 1), ScoreNUMTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).SCORENUM_RECTANGLE_NAME.clone(); java_field }).clone(), ScoreNUMLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addUFOSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut UFOImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).UFO_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        if UFOImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("UFOImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("UFOImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut UFOAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 11, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(UFOImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(UFOImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(UFOImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut UFOProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).UFO_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(UFOAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).UFO_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(UFOProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut UFOLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(UFOImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(UFOImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).UFO_RECTANGLE_NAME.clone(); java_field }).clone(), UFOLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut UFO1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((64 - 0)) as f32) * hackScale)) as i32), ((((((64 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = UFO1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).UFO_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addBombSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BombImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).BOMB_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if BombImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("BombImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("BombImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut BombAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 12, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(BombImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(BombImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BombImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut BombProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMB_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BombAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMB_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BombProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BombLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BombImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BombImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMB_RECTANGLE_NAME.clone(); java_field }).clone(), BombLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Bomb1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((16 - 0)) as f32) * hackScale)) as i32), ((((((16 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Bomb1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMB_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addCountTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut CountTextAnimationSize: i32 = (20 * 3 / 2);
        let mut CountAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("24"), CountTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        let mut CountProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).COUNT_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(CountAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).COUNT_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(CountProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut CountLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, CountTextAnimationSize * (12 - 1), CountTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).COUNT_RECTANGLE_NAME.clone(); java_field }).clone(), CountLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addBombTextNUMTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BombTextNUMTextAnimationSize: i32 = (20 * 3 / 2);
        let mut BombTextNUMAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("Text"), BombTextNUMTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMBTEXTNUM_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BombTextNUMAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BombTextNUMLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, BombTextNUMTextAnimationSize * (12 - 1), BombTextNUMTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BOMBTEXTNUM_RECTANGLE_NAME.clone(); java_field }).clone(), BombTextNUMLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addBaseSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BaseImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).BASE_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if BaseImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("BaseImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("BaseImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut BaseAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![LazyImageRotationAnimationFactory::new(1, 15, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(BaseImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(BaseImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BaseImageArray[(0) as usize])) }; java_argument }, self.angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface, _&gt;(&amp;Some(reference)).expect("ClassCastException: incompatible Java interface"))];
        let mut BaseProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BASE_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BaseAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BASE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BaseProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BaseLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BaseImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BaseImageArray[(0) as usize])) }; java_argument });
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BASE_RECTANGLE_NAME.clone(); java_field }).clone(), BaseLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Base1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((5 - 0)) as f32) * hackScale)) as i32), ((((((8 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Base1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BASE_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    pub fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool {
        if level == jcall!(({ let java_field = jcall!(ResourceLoadingLevelFactory::getInstance()).LOAD_GAME.clone(); java_field })).getLevel() {
            return true;
        } else {
            return { let java_arguments = (level.clone(),); self.base.isLoadingLevel(java_arguments.0) };
        }
    }
    

    pub fn isFeature(&amp;mut self) -&gt; bool {
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        if ({ let java_value = ({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) &amp;&amp; { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) &amp;&amp; !{ let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(&amp;mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;self) -&gt; &amp;crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;self.base }
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;mut self.base }
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}


pub struct GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    pub base: LazyImageRotationAnimationFactory,
    pub BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub jouter: *mut GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;,
}

impl AnimationInterfaceFactoryInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn getInstance(&amp;mut self, p1: i32) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;&gt; { crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory::getInstance(crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn::as_LazyImageRotationAnimationFactory_mut(self), p1) }
    fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) { Self::setInitialScale(self, scaleProperties) }
}
impl BasicAnimationInterfaceFactoryInterface for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
}

impl GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(BackgroundImageArray);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(1, 4, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(BackgroundImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(BackgroundImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BackgroundImageArray[(0) as usize])) }; java_argument }, (unsafe { &amp;mut *jouter }).angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument });
            // super(...) is in the struct literal above
            this.BackgroundImageArray = BackgroundImageArray.clone();
        }

        pub fn new(jouter: *mut GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(BackgroundImageArray);
            this
        }
        

        pub fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) {
            let mut scaleProperties1: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt; = ScaleProperties::new();
            jcall!(scaleProperties1).shouldScale = ({ let java_field = jcall!(scaleProperties).shouldScale.clone(); java_field }).clone();
            jcall!(scaleProperties1).scaleX = ({ let java_field = jcall!(scaleProperties).scaleX.clone(); java_field }) * 116.0_f32 / 100.0_f32;
            jcall!(scaleProperties1).scaleY = ({ let java_field = jcall!(scaleProperties).scaleY.clone(); java_field }) * 116.0_f32 / 100.0_f32;
            jcall!(scaleProperties1).scaleWidth = ({ let java_field = jcall!(scaleProperties).scaleWidth.clone(); java_field }) * 116 / 100;
            jcall!(scaleProperties1).scaleHeight = ({ let java_field = jcall!(scaleProperties).scaleHeight.clone(); java_field }) * 116 / 100;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            { let java_arguments = (scaleProperties1.clone(),); self.base.setInitialScale(java_arguments.0) };
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn AnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 LazyImageRotationAnimationFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 LazyImageRotationAnimationFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: LazyImageRotationAnimationFactory::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            BackgroundImageArray: Vec::new(),
        }
    }
}
impl std::ops::Deref for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    type Target = LazyImageRotationAnimationFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn for GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn as_LazyImageRotationAnimationFactory(&amp;self) -&gt; &amp;crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory { &amp;self.base }
    fn as_LazyImageRotationAnimationFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory { &amp;mut self.base }
    fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) { Self::setInitialScale(self, scaleProperties) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>//instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
// Generated Code Do Not Modify
// package org.allbinary.animation.image
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::javax::microedition::lcdui::Font::Font;
use crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactory;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::IndexedAnimationBehaviorFactory::IndexedAnimationBehaviorFactory;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::compound::SliderAnimationInterfaceFactory::SliderAnimationInterfaceFactory;
use crate::org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory::SimultaneousCompoundIndexedAnimationInterfaceFactory;
use crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory::OneRowSpriteIndexedAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextAnimationFactory::CustomTextAnimationFactory;
use crate::org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory::CustomTextBoxIndexedAnimationFactory;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationResources::GD1SpecialAnimationResources;
use crate::org::allbinary::game::resource::ResourceLoadingLevelFactory::ResourceLoadingLevelFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::math::PrimitiveIntUtil::PrimitiveIntUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogFactory::LogFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;
use super::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
    pub animationScale: i32,
    pub NaN: i32,
    pub angleIncrement: i16,
    pub sequenceArray: Vec&lt;i32&gt;,
}

impl crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getHashtable(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self)) }
}
impl crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getBasicAnimationInterfaceFactoryInstance(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getBasicAnimationInterfaceFactoryInstance(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getRectangle(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangle(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
    fn getRectangleArrayOfArrays(&amp;mut self, p1: String) -&gt; Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangleArrayOfArrays(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}

impl GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct(String::from("Game Image Animations"), { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }),
            stringUtil: None,
            pointFactory: None,
            specialAnimationResources: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
            animationScale: 0,
            NaN: 0,
            angleIncrement: 0,
            sequenceArray: Vec::new(),
        };
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.specialAnimationResources = GD1SpecialAnimationResources::getInstance();
        this.scale = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = vec![-1];
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self, mut level: i32) {
        { let java_arguments = ({ let java_argument = ImageCacheFactory::getInstance(); java_argument }, level.clone(),); self.init2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn init2(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;, mut level: i32) {
        if self.isInitialized() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt; = GameTickDisplayInfoSingleton::getInstance();
            self.addBackgroundSpriteAnimations(imageCache.clone());
            self.addTitleTextObjectAnimations(imageCache.clone());
            self.addInstruction1TextObjectAnimations(imageCache.clone());
            self.addInstruction2TextObjectAnimations(imageCache.clone());
            self.addInstruction1bTextObjectAnimations(imageCache.clone());
            { let java_arguments = (-1,); crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::init(jcall!(GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::new({ let java_argument = self.getHashtable(); java_argument }, { let java_argument = self.getRectangleHashtable(); java_argument }, { let java_argument = self.getRectangleArrayOfArraysHashtable(); java_argument })), java_arguments.0) };
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    // throws Exception
    pub fn addBackgroundSpriteAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt; = { let java_object = (jcall!({ let receiver = jcall!(imageCache).getHashtableP(); receiver }).get(crate::java_into_object(({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_IMAGE_ARRAY_NAME.clone(); java_field }).clone()))).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() };
        if BackgroundImageArray.is_empty() {
            { eprintln!("java.lang.Exception: {}", String::from("BackgroundImageArray was null (This happens 1 time during the initial loading)")); return; }
        } else {
            jcall!(self.logUtil).putF(String::from("BackgroundImageArray found"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).INIT.clone(); java_field }).clone());
        }
        let mut BackgroundAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1::new(self as *const Self as *mut Self, None, BackgroundImageArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(BackgroundAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut BackgroundLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, 1077, 557);
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_RECTANGLE_NAME.clone(); java_field }).clone(), BackgroundLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
        let mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt; = vec![vec![None; (360) as usize]; (1) as usize];
        let mut hackScale: f32 = self.scale.clone();
        let mut Background1CollisionMask: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY((((0.0_f32 * hackScale)) as i32), (((0.0_f32 * hackScale)) as i32)); java_argument }, ((((((2250 - 0)) as f32) * hackScale)) as i32), ((((((1500 - 0)) as f32) * hackScale)) as i32));
        for index2 in (0..1) {
            for index in (0..360) {
                rectangleArrayOfArrays[(index2) as usize][(index) as usize] = Background1CollisionMask.clone();
            }
        }
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).BACKGROUND_ANIMATION_NAME.clone(); java_field }).clone(), rectangleArrayOfArrays.clone(),); self.addRectangleArrayOfArrays(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addTitleTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut TitleTextAnimationSize: i32 = (34 * 3 / 2);
        let mut TitleAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("Mini Space Invaders"), TitleTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut TitleProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).TITLE_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(TitleAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).TITLE_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(TitleProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut TitleLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, TitleTextAnimationSize * (12 - 1), TitleTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).TITLE_RECTANGLE_NAME.clone(); java_field }).clone(), TitleLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addInstruction1TextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Instruction1TextAnimationSize: i32 = (20 * 3 / 2);
        let mut Instruction1AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), Instruction1TextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Instruction1AnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut Instruction1LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, Instruction1TextAnimationSize * (12 - 1), Instruction1TextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1_RECTANGLE_NAME.clone(); java_field }).clone(), Instruction1LayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addInstruction2TextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Instruction2TextAnimationSize: i32 = (28 * 3 / 2);
        let mut Instruction2AnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("Touch or press any key to start."), Instruction2TextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        let mut Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION2_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Instruction2AnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION2_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut Instruction2LayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, Instruction2TextAnimationSize * (12 - 1), Instruction2TextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION2_RECTANGLE_NAME.clone(); java_field }).clone(), Instruction2LayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn addInstruction1bTextObjectAnimations(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;) {
        let mut Instruction1bTextAnimationSize: i32 = (20 * 3 / 2);
        let mut Instruction1bAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![CustomTextAnimationFactory::new(String::from("Mobile - Use touch controls"), Instruction1bTextAnimationSize.clone(), { let java_argument = AnimationBehaviorFactory::getInstance(); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;)];
        let mut Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt; = vec![None; (0) as usize];
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1B_ANIMATION_NAME.clone(); java_field }).clone(), AnimationInterfaceFactoryInterfaceComposite::new(Instruction1bAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME.clone(); java_field }).clone(), BaseAnimationInterfaceFactoryInterfaceComposite::new(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;),); self.add(java_arguments.0, java_arguments.1) };
        let mut Instruction1bLayerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new({ let java_argument = jcall!(self.pointFactory).createXY(0, 0); java_argument }, Instruction1bTextAnimationSize * (12 - 1), Instruction1bTextAnimationSize.clone());
        { let java_arguments = (({ let java_field = jcall!(self.specialAnimationResources).INSTRUCTION1B_RECTANGLE_NAME.clone(); java_field }).clone(), Instruction1bLayerInfo.clone(),); self.addRectangle(java_arguments.0, java_arguments.1) };
    }
    

    pub fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool {
        if level == jcall!(({ let java_field = jcall!(ResourceLoadingLevelFactory::getInstance()).LOAD_GAME.clone(); java_field })).getLevel() {
            return true;
        } else {
            return { let java_arguments = (level.clone(),); self.base.isLoadingLevel(java_arguments.0) };
        }
    }
    

    pub fn isFeature(&amp;mut self) -&gt; bool {
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        if ({ let java_value = ({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) &amp;&amp; { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) &amp;&amp; !{ let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result } {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(&amp;mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;self) -&gt; &amp;crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;self.base }
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;mut self.base }
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}


pub struct GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    pub base: LazyImageRotationAnimationFactory,
    pub BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub jouter: *mut GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;,
}

impl AnimationInterfaceFactoryInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn getInstance(&amp;mut self, p1: i32) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;&gt; { crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory::getInstance(crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn::as_LazyImageRotationAnimationFactory_mut(self), p1) }
    fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) { Self::setInitialScale(self, scaleProperties) }
}
impl BasicAnimationInterfaceFactoryInterface for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
}

impl GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
        

        pub fn new_struct(jouter: *mut GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) -&gt; Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(BackgroundImageArray);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&amp;mut self, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) {
            let this: &amp;mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(2, 0, { let java_argument = AllBinaryJ2SEImageRotationAnimationFactory::new(BackgroundImageArray[(0) as usize].clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(BackgroundImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(BackgroundImageArray[(0) as usize])) }; java_argument }, (unsafe { &amp;mut *jouter }).angleIncrement.clone(), IndexedAnimationBehaviorFactory::new(1, 1000_i64.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactoryDyn&gt;&gt;), true).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory::AllBinaryJ2SEImageRotationAnimationFactoryDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::BaseImageAnimationFactory::BaseImageAnimationFactoryDyn&gt;&gt;); java_argument });
            // super(...) is in the struct literal above
            this.BackgroundImageArray = BackgroundImageArray.clone();
        }

        pub fn new(jouter: *mut GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory&gt;&gt;&gt;, mut BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(BackgroundImageArray);
            this
        }
        

        pub fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) {
            let mut scaleProperties1: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt; = ScaleProperties::new();
            jcall!(scaleProperties1).shouldScale = ({ let java_field = jcall!(scaleProperties).shouldScale.clone(); java_field }).clone();
            jcall!(scaleProperties1).scaleX = ({ let java_field = jcall!(scaleProperties).scaleX.clone(); java_field }) * 116.0_f32 / 100.0_f32;
            jcall!(scaleProperties1).scaleY = ({ let java_field = jcall!(scaleProperties).scaleY.clone(); java_field }) * 116.0_f32 / 100.0_f32;
            jcall!(scaleProperties1).scaleWidth = ({ let java_field = jcall!(scaleProperties).scaleWidth.clone(); java_field }) * 116 / 100;
            jcall!(scaleProperties1).scaleHeight = ({ let java_field = jcall!(scaleProperties).scaleHeight.clone(); java_field }) * 116 / 100;
            { let java_arguments = (scaleProperties1.clone(),); self.base.setInitialScale(java_arguments.0) };
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn AnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 LazyImageRotationAnimationFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 LazyImageRotationAnimationFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: LazyImageRotationAnimationFactory::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
            BackgroundImageArray: Vec::new(),
        }
    }
}
impl std::ops::Deref for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    type Target = LazyImageRotationAnimationFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactoryDyn for GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryAnonymous1 {
    fn as_LazyImageRotationAnimationFactory(&amp;self) -&gt; &amp;crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory { &amp;self.base }
    fn as_LazyImageRotationAnimationFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory { &amp;mut self.base }
    fn setInitialScale(&amp;mut self, mut scaleProperties: Option&lt;Rc&lt;RefCell&lt;ScaleProperties&gt;&gt;&gt;) { Self::setInitialScale(self, scaleProperties) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
