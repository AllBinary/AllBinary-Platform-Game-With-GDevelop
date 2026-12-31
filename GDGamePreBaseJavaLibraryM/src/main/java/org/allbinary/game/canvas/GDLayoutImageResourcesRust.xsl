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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationResources::GD0SpecialAnimationResources;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::system::PlatformAssetManager::PlatformAssetManager;
use crate::org::allbinary::media::image::ImageCopyUtil::ImageCopyUtil;
use crate::org::allbinary::media::image::ImageScaleUtil::ImageScaleUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Phase1
pub struct GD0SpecialAnimationImageResources {
    pub base: SpecialAnimation,
    pub imageCopyUtil: Option&lt;Rc&lt;RefCell&lt;ImageCopyUtil&gt;&gt;&gt;,
    pub imageScaleUtil: Option&lt;Rc&lt;RefCell&lt;ImageScaleUtil&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub platformAssetManager: Option&lt;Rc&lt;RefCell&lt;PlatformAssetManager&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;,
    pub EnemyImageArrayList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader1Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader1ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub Invader1ResourceArray: Vec&lt;String&gt;,
    pub Invader2Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader2ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub Invader2ResourceArray: Vec&lt;String&gt;,
    pub Invader3Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Invader3ImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub Invader3ResourceArray: Vec&lt;String&gt;,
    pub ShipRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub ShipImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub ShipResourceArray: Vec&lt;String&gt;,
    pub BackgroundRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub BackgroundResourceArray: Vec&lt;String&gt;,
    pub BulletRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BulletImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub BulletResourceArray: Vec&lt;String&gt;,
    pub LeftRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub LeftImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub LeftResourceArray: Vec&lt;String&gt;,
    pub RightRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub RightImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub RightResourceArray: Vec&lt;String&gt;,
    pub FireRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub FireImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub FireResourceArray: Vec&lt;String&gt;,
    pub ScoreTEXTRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub ScoreNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub UFORectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub UFOImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub UFOResourceArray: Vec&lt;String&gt;,
    pub BombRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BombImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub BombResourceArray: Vec&lt;String&gt;,
    pub CountRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BombTextNUMRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BaseRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BaseImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub BaseResourceArray: Vec&lt;String&gt;,
}

pub static mut GD0SpecialAnimationImageResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD0SpecialAnimationImageResources {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD0SpecialAnimationImageResources {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD0SpecialAnimationImageResources {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD0SpecialAnimationImageResources {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD0SpecialAnimationImageResources {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD0SpecialAnimationImageResources {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD0SpecialAnimationImageResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationImageResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            unsafe { *GD0SpecialAnimationImageResources_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimationImageResources::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationImageResources, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimationImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationImageResources, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getEnemyWidth(&amp;mut self, mut createIndex: i32) -&gt; i32 {
        return (((jcall!(({ let java_object = ({ let java_arguments = (createIndex.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.EnemyImageArrayList), java_arguments.0) }).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() })[(0) as usize]).getWidth())) as i32);
    }
    

    pub fn getEnemyHeight(&amp;mut self, mut createIndex: i32) -&gt; i32 {
        return (((jcall!(({ let java_object = ({ let java_arguments = (createIndex.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.EnemyImageArrayList), java_arguments.0) }).clone(); java_object.map(|object| object.borrow().downcast_ref::&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;&gt;().cloned().expect("ClassCastException")).unwrap_or_default() })[(0) as usize]).getHeight())) as i32);
    }
    

    pub fn Invader1Width(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.Invader1ImageArray[(index) as usize])) };
    }
    

    pub fn Invader1Height(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.Invader1ImageArray[(index) as usize])) };
    }
    

    pub fn Invader2Width(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.Invader2ImageArray[(index) as usize])) };
    }
    

    pub fn Invader2Height(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.Invader2ImageArray[(index) as usize])) };
    }
    

    pub fn Invader3Width(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.Invader3ImageArray[(index) as usize])) };
    }
    

    pub fn Invader3Height(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.Invader3ImageArray[(index) as usize])) };
    }
    

    pub fn ShipWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.ShipImageArray[(index) as usize])) };
    }
    

    pub fn ShipHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.ShipImageArray[(index) as usize])) };
    }
    

    pub fn BackgroundWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.BackgroundImageArray[(index) as usize])) };
    }
    

    pub fn BackgroundHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.BackgroundImageArray[(index) as usize])) };
    }
    

    pub fn BulletWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.BulletImageArray[(index) as usize])) };
    }
    

    pub fn BulletHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.BulletImageArray[(index) as usize])) };
    }
    

    pub fn LeftWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.LeftImageArray[(index) as usize])) };
    }
    

    pub fn LeftHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.LeftImageArray[(index) as usize])) };
    }
    

    pub fn RightWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.RightImageArray[(index) as usize])) };
    }
    

    pub fn RightHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.RightImageArray[(index) as usize])) };
    }
    

    pub fn FireWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.FireImageArray[(index) as usize])) };
    }
    

    pub fn FireHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.FireImageArray[(index) as usize])) };
    }
    

    pub fn UFOWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.UFOImageArray[(index) as usize])) };
    }
    

    pub fn UFOHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.UFOImageArray[(index) as usize])) };
    }
    

    pub fn BombWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.BombImageArray[(index) as usize])) };
    }
    

    pub fn BombHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.BombImageArray[(index) as usize])) };
    }
    

    pub fn BaseWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.BaseImageArray[(index) as usize])) };
    }
    

    pub fn BaseHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.BaseImageArray[(index) as usize])) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = SpecialAnimation::new_struct({ let java_argument = AnimationBehavior::getInstance(); java_argument });
        this.imageCopyUtil = ImageCopyUtil::getInstance();
        this.imageScaleUtil = ImageScaleUtil::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.gdResources = GDResources::getInstance();
        this.platformAssetManager = PlatformAssetManager::getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources::getInstance();
        this.EnemyImageArrayList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt; = PointFactory::getInstance();
        let mut hashTable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; = jcall!(this.imageCache).getHashtableP();
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        let mut size: i32 = 0;
        this.Invader1ResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).A18_25_SPACE_SHIPS_05.clone(); java_field }).clone()]).clone(); java_value };
        let mut Invader1Image0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.Invader1ResourceArray[(0) as usize].clone()));
        this.Invader1ImageArray = vec![Invader1Image0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).INVADER1_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.Invader1ImageArray.clone()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.Invader1Rectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.Invader1ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.Invader1ImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.Invader2ResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).A18_25_SPACE_SHIPS_29.clone(); java_field }).clone()]).clone(); java_value };
        let mut Invader2Image0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.Invader2ResourceArray[(0) as usize].clone()));
        this.Invader2ImageArray = vec![Invader2Image0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).INVADER2_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.Invader2ImageArray.clone()));
        this.Invader2Rectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.Invader2ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.Invader2ImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.Invader3ResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).A18_25_SPACE_SHIPS_44.clone(); java_field }).clone()]).clone(); java_value };
        let mut Invader3Image0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.Invader3ResourceArray[(0) as usize].clone()));
        this.Invader3ImageArray = vec![Invader3Image0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).INVADER3_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.Invader3ImageArray.clone()));
        this.Invader3Rectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.Invader3ImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.Invader3ImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.ShipResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).PLAYER_18_25_SPACE_SHIPS_46.clone(); java_field }).clone()]).clone(); java_value };
        let mut ShipImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.ShipResourceArray[(0) as usize].clone()));
        this.ShipImageArray = vec![ShipImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).SHIP_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.ShipImageArray.clone()));
        this.ShipRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.ShipImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.ShipImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.BackgroundResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).BG_2.clone(); java_field }).clone()]).clone(); java_value };
        let mut BackgroundImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.BackgroundResourceArray[(0) as usize].clone()));
        this.BackgroundImageArray = vec![BackgroundImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).BACKGROUND_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.BackgroundImageArray.clone()));
        this.BackgroundRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.BackgroundImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.BackgroundImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.BulletResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).LASER.clone(); java_field }).clone()]).clone(); java_value };
        let mut BulletImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.BulletResourceArray[(0) as usize].clone()));
        this.BulletImageArray = vec![BulletImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).BULLET_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.BulletImageArray.clone()));
        this.BulletRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.BulletImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.BulletImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.LeftResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).LEFT.clone(); java_field }).clone()]).clone(); java_value };
        let mut LeftImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.LeftResourceArray[(0) as usize].clone()));
        this.LeftImageArray = vec![LeftImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).LEFT_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.LeftImageArray.clone()));
        this.LeftRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.LeftImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.LeftImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.RightResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).RIGHT.clone(); java_field }).clone()]).clone(); java_value };
        let mut RightImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.RightResourceArray[(0) as usize].clone()));
        this.RightImageArray = vec![RightImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).RIGHT_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.RightImageArray.clone()));
        this.RightRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.RightImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.RightImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.FireResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).FIRE.clone(); java_field }).clone()]).clone(); java_value };
        let mut FireImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.FireResourceArray[(0) as usize].clone()));
        this.FireImageArray = vec![FireImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).FIRE_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.FireImageArray.clone()));
        this.FireRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.FireImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.FireImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.ScoreTEXTRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.ScoreNUMRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.UFOResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).SPACESTATION_002.clone(); java_field }).clone()]).clone(); java_value };
        let mut UFOImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.UFOResourceArray[(0) as usize].clone()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.UFOImageArray = vec![UFOImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).UFO_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.UFOImageArray.clone()));
        this.UFORectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.UFOImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.UFOImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.BombResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).BOMB.clone(); java_field }).clone()]).clone(); java_value };
        let mut BombImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.BombResourceArray[(0) as usize].clone()));
        this.BombImageArray = vec![BombImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).BOMB_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.BombImageArray.clone()));
        this.BombRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.BombImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.BombImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.CountRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.BombTextNUMRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.BaseResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).BASE.clone(); java_field }).clone()]).clone(); java_value };
        let mut BaseImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.BaseResourceArray[(0) as usize].clone()));
        this.BaseImageArray = vec![BaseImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).BASE_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.BaseImageArray.clone()));
        this.BaseRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.BaseImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.BaseImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        { let java_arguments = (crate::java_into_object(this.Invader1ImageArray.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyImageArrayList), java_arguments.0) };
        { let java_arguments = (crate::java_into_object(this.Invader2ImageArray.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyImageArrayList), java_arguments.0) };
        { let java_arguments = (crate::java_into_object(this.Invader3ImageArray.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyImageArrayList), java_arguments.0) };
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn validateSprites(&amp;mut self, mut name: String, mut resourceArray: Vec&lt;String&gt;, mut imageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) {
        let mut commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt; = CommonSeps::getInstance();
        let mut size: i32 = (imageArray.len() as i32).clone();
        let mut image: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = None;
        for index in (0..size) {
            image = { let java_value = (imageArray[(index) as usize]).clone(); java_value }.clone();
            if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_value }) &gt; { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_value }) &amp;&amp; ({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_value }) % { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) } != 0 {
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).appendint(index.clone()).append(name.clone()).appendint({ let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_argument }).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint({ let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument }).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(format!("{}: {:?}", "Exception", ())),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            imageCopyUtil: None,
            imageScaleUtil: None,
            imageCache: None,
            gdResources: None,
            platformAssetManager: None,
            animationInterfaceFactoryInterfaceFactory: None,
            EnemyImageArrayList: None,
            Invader1Rectangle: None,
            Invader1ImageArray: Vec::new(),
            Invader1ResourceArray: Vec::new(),
            Invader2Rectangle: None,
            Invader2ImageArray: Vec::new(),
            Invader2ResourceArray: Vec::new(),
            Invader3Rectangle: None,
            Invader3ImageArray: Vec::new(),
            Invader3ResourceArray: Vec::new(),
            ShipRectangle: None,
            ShipImageArray: Vec::new(),
            ShipResourceArray: Vec::new(),
            BackgroundRectangle: None,
            BackgroundImageArray: Vec::new(),
            BackgroundResourceArray: Vec::new(),
            BulletRectangle: None,
            BulletImageArray: Vec::new(),
            BulletResourceArray: Vec::new(),
            LeftRectangle: None,
            LeftImageArray: Vec::new(),
            LeftResourceArray: Vec::new(),
            RightRectangle: None,
            RightImageArray: Vec::new(),
            RightResourceArray: Vec::new(),
            FireRectangle: None,
            FireImageArray: Vec::new(),
            FireResourceArray: Vec::new(),
            ScoreTEXTRectangle: None,
            ScoreNUMRectangle: None,
            UFORectangle: None,
            UFOImageArray: Vec::new(),
            UFOResourceArray: Vec::new(),
            BombRectangle: None,
            BombImageArray: Vec::new(),
            BombResourceArray: Vec::new(),
            CountRectangle: None,
            BombTextNUMRectangle: None,
            BaseRectangle: None,
            BaseImageArray: Vec::new(),
            BaseResourceArray: Vec::new(),
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationImageResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationImageResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD0SpecialAnimationImageResources {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD0SpecialAnimationImageResources {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD0SpecialAnimationImageResources {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD0SpecialAnimationImageResources {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationResources::GD1SpecialAnimationResources;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::system::PlatformAssetManager::PlatformAssetManager;
use crate::org::allbinary::media::image::ImageCopyUtil::ImageCopyUtil;
use crate::org::allbinary::media::image::ImageScaleUtil::ImageScaleUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Title
pub struct GD1SpecialAnimationImageResources {
    pub base: SpecialAnimation,
    pub imageCopyUtil: Option&lt;Rc&lt;RefCell&lt;ImageCopyUtil&gt;&gt;&gt;,
    pub imageScaleUtil: Option&lt;Rc&lt;RefCell&lt;ImageScaleUtil&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub platformAssetManager: Option&lt;Rc&lt;RefCell&lt;PlatformAssetManager&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;,
    pub BackgroundRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub BackgroundImageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;,
    pub BackgroundResourceArray: Vec&lt;String&gt;,
    pub TitleRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction1Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction2Rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
    pub Instruction1bRectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationImageResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GD1SpecialAnimationImageResources {
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn paintThreedXYZ(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface for GD1SpecialAnimationImageResources {
    fn reset(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::reset(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn setFrame(&amp;mut self, p1: i32) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getFrame(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequenceInterface::SequenceInterface for GD1SpecialAnimationImageResources {
    fn setSequence(&amp;mut self, p1: Vec&lt;i32&gt;) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::setSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self), p1) }
    fn getSequence(&amp;mut self) -&gt; Vec&lt;i32&gt; { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSequence(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface for GD1SpecialAnimationImageResources {
    fn getSize(&amp;mut self) -&gt; i32 { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::getSize(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
    fn previousFrame(&amp;mut self) { crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation::previousFrame(crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::as_IndexedAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface for GD1SpecialAnimationImageResources {
    fn setLastFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::setLastFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
    fn isComplete(&amp;mut self) -&gt; bool { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::isComplete(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GD1SpecialAnimationImageResources {
    fn paintXY(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;, p2: i32, p3: i32) { crate::org::allbinary::animation::Animation::Animation::paintXY(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3) }
}

impl GD1SpecialAnimationImageResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationImageResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationImageResources_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimationImageResources::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationImageResources, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimationImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationImageResources, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn BackgroundWidth(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(self.BackgroundImageArray[(index) as usize])) };
    }
    

    pub fn BackgroundHeight(&amp;mut self, mut index: i32) -&gt; i32 {
        return { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(self.BackgroundImageArray[(index) as usize])) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = SpecialAnimation::new_struct({ let java_argument = AnimationBehavior::getInstance(); java_argument });
        this.imageCopyUtil = ImageCopyUtil::getInstance();
        this.imageScaleUtil = ImageScaleUtil::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.gdResources = GDResources::getInstance();
        this.platformAssetManager = PlatformAssetManager::getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources::getInstance();
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt; = PointFactory::getInstance();
        let mut hashTable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; = jcall!(this.imageCache).getHashtableP();
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        let mut size: i32 = 0;
        this.BackgroundResourceArray = { let java_value = (vec![({ let java_field = jcall!(this.gdResources).BG_2.clone(); java_field }).clone()]).clone(); java_value };
        let mut BackgroundImage0: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = jcall!(this.imageCache).getWithKey(crate::java_into_object(this.BackgroundResourceArray[(0) as usize].clone()));
        this.BackgroundImageArray = vec![BackgroundImage0.clone()];
        jcall!(hashTable).put(crate::java_into_object(({ let java_field = jcall!(this.animationInterfaceFactoryInterfaceFactory).BACKGROUND_IMAGE_ARRAY_NAME.clone(); java_field }).clone()), crate::java_into_object(this.BackgroundImageArray.clone()));
        this.BackgroundRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.BackgroundImageArray[(0) as usize])) }; java_argument }, { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.BackgroundImageArray[(0) as usize])) }; java_argument })).clone(); java_value };
        this.TitleRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.Instruction1Rectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.Instruction2Rectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
        this.Instruction1bRectangle = { let java_value = (Rectangle::new(({ let java_field = jcall!(pointFactory).ZERO_ZERO.clone(); java_field }).clone(), 0, 0)).clone(); java_value };
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn validateSprites(&amp;mut self, mut name: String, mut resourceArray: Vec&lt;String&gt;, mut imageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt;&gt;) {
        let mut commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt; = CommonSeps::getInstance();
        let mut size: i32 = (imageArray.len() as i32).clone();
        let mut image: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Image::ImageDyn&gt;&gt;&gt; = None;
        for index in (0..size) {
            image = { let java_value = (imageArray[(index) as usize]).clone(); java_value }.clone();
            if ({ let java_value = ({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_value }) &gt; { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_value }) &amp;&amp; ({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_value }) % { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) } != 0 {
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).appendint(index.clone()).append(name.clone()).appendint({ let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }; java_argument }).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint({ let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument }).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), crate::java_into_object(format!("{}: {:?}", "Exception", ())),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimationInterface::IndexedAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequenceInterface::SequenceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::SequentialAnimationInterface::SequentialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimationInterface::SpecialAnimationInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationImageResources SpecialAnimation IndexedAnimation Animation ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialAnimation::default_struct(),
            imageCopyUtil: None,
            imageScaleUtil: None,
            imageCache: None,
            gdResources: None,
            platformAssetManager: None,
            animationInterfaceFactoryInterfaceFactory: None,
            BackgroundRectangle: None,
            BackgroundImageArray: Vec::new(),
            BackgroundResourceArray: Vec::new(),
            TitleRectangle: None,
            Instruction1Rectangle: None,
            Instruction2Rectangle: None,
            Instruction1bRectangle: None,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationImageResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationImageResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GD1SpecialAnimationImageResources {
    fn as_Animation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::Animation::Animation { &amp;self.base.base.base }
    fn as_Animation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::Animation::Animation { &amp;mut self.base.base.base }
    fn nextFrame(&amp;mut self) { crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation::nextFrame(crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::as_SpecialAnimation_mut(self)) }
}
impl crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn for GD1SpecialAnimationImageResources {
    fn as_IndexedAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;self.base.base }
    fn as_IndexedAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation { &amp;mut self.base.base }
}
impl crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn for GD1SpecialAnimationImageResources {
    fn as_SpecialAnimation(&amp;self) -&gt; &amp;crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;self.base }
    fn as_SpecialAnimation_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation { &amp;mut self.base }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GD1SpecialAnimationImageResources {
    fn set(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::khronos::opengles::GL::GL&gt;&gt;&gt;) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
