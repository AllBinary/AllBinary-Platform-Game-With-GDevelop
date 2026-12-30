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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::image::opengles::OpenGLImageCacheFactory::OpenGLImageCacheFactory;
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
use super::GD0SpecialAnimationResources::GD0SpecialAnimationResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Phase1
pub struct GD0SpecialAnimationTouchImageResources {
    pub base: SpecialAnimation,
    pub imageCopyUtil: Option&lt;Rc&lt;RefCell&lt;ImageCopyUtil&gt;&gt;&gt;,
    pub imageScaleUtil: Option&lt;Rc&lt;RefCell&lt;ImageScaleUtil&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;,
}

pub static mut GD0SpecialAnimationTouchImageResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimationTouchImageResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationTouchImageResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationTouchImageResources_instance = crate::java_into_object(GD0SpecialAnimationTouchImageResources::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationTouchImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimationTouchImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationTouchImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            imageCopyUtil: None,
            imageScaleUtil: None,
            imageCache: None,
            gdResources: None,
            animationInterfaceFactoryInterfaceFactory: None,
        };
        this.imageCopyUtil = ImageCopyUtil::getInstance();
        this.imageScaleUtil = ImageScaleUtil::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.gdResources = GDResources::getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources::getInstance();
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt; = PointFactory::getInstance();
        let mut hashTable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; = jcall!(this.imageCache).getHashtableP();
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        let mut size: i32 = 0;
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn validateSprites(&amp;mut self, mut name: String, mut resourceArray: Vec&lt;String&gt;, mut imageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Image&gt;&gt;&gt;&gt;) {
        let mut commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt; = CommonSeps::getInstance();
        let mut size: i32 = (imageArray.len() as i32).clone();
        let mut image: Option&lt;Rc&lt;RefCell&lt;Image&gt;&gt;&gt; = None;
        for index in (0..size) {
            image = { let java_value = (imageArray[(index) as usize]).clone(); java_value }.clone();
            if jcall!(image).getWidth() &gt; jcall!(image).getHeight() &amp;&amp; jcall!(image).getWidth() % jcall!(image).getHeight() != 0 {
                { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(StringMaker::new()).appendint(index.clone()).append(name.clone()).appendint(((jcall!(image).getWidth()) as i32)).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint(((jcall!(image).getHeight()) as i32)).toString(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), format!("{}: {:?}", "Exception", ()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            }
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationTouchImageResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationTouchImageResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::image::opengles::OpenGLImageCacheFactory::OpenGLImageCacheFactory;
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
use super::GD1SpecialAnimationResources::GD1SpecialAnimationResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Title
pub struct GD1SpecialAnimationTouchImageResources {
    pub base: SpecialAnimation,
    pub imageCopyUtil: Option&lt;Rc&lt;RefCell&lt;ImageCopyUtil&gt;&gt;&gt;,
    pub imageScaleUtil: Option&lt;Rc&lt;RefCell&lt;ImageScaleUtil&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub animationInterfaceFactoryInterfaceFactory: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationTouchImageResources_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimationTouchImageResources {
    

    // throws Exception
    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationTouchImageResources_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationTouchImageResources_instance = crate::java_into_object(GD1SpecialAnimationTouchImageResources::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationTouchImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimationTouchImageResources_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationTouchImageResources&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            imageCopyUtil: None,
            imageScaleUtil: None,
            imageCache: None,
            gdResources: None,
            animationInterfaceFactoryInterfaceFactory: None,
        };
        this.imageCopyUtil = ImageCopyUtil::getInstance();
        this.imageScaleUtil = ImageScaleUtil::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.gdResources = GDResources::getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources::getInstance();
        // super(...) is in the struct literal above
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt; = PointFactory::getInstance();
        let mut hashTable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; = jcall!(this.imageCache).getHashtableP();
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        let mut size: i32 = 0;
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn validateSprites(&amp;mut self, mut name: String, mut resourceArray: Vec&lt;String&gt;, mut imageArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Image&gt;&gt;&gt;&gt;) {
        let mut commonSeps: Option&lt;Rc&lt;RefCell&lt;CommonSeps&gt;&gt;&gt; = CommonSeps::getInstance();
        let mut size: i32 = (imageArray.len() as i32).clone();
        let mut image: Option&lt;Rc&lt;RefCell&lt;Image&gt;&gt;&gt; = None;
        for index in (0..size) {
            image = { let java_value = (imageArray[(index) as usize]).clone(); java_value }.clone();
            if jcall!(image).getWidth() &gt; jcall!(image).getHeight() &amp;&amp; jcall!(image).getWidth() % jcall!(image).getHeight() != 0 {
                { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(StringMaker::new()).appendint(index.clone()).append(name.clone()).appendint(((jcall!(image).getWidth()) as i32)).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint(((jcall!(image).getHeight()) as i32)).toString(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).PROCESS.clone(); java_field }).clone(), format!("{}: {:?}", "Exception", ()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            }
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationTouchImageResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationTouchImageResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
