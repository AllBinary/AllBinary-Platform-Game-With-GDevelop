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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
// Generated Code Do Not Modify
// package org.allbinary.animation.image
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactory;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::IndexedAnimationBehaviorFactory::IndexedAnimationBehaviorFactory;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory::OneRowSpriteIndexedAnimationFactory;
use crate::org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory::SimultaneousCompoundIndexedAnimationInterfaceFactory;
use crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationResources::GD0SpecialAnimationResources;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::image::opengles::OpenGLImageCacheFactory::OpenGLImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::math::PrimitiveIntUtil::PrimitiveIntUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogFactory::LogFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
    pub animationScale: i32,
}


impl GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct(mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleArrayHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct4(String::from("Game Image Animations"), hashtable.clone(), rectangleHashtable.clone(), rectangleArrayHashtable.clone()),
            pointFactory: None,
            specialAnimationResources: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
            animationScale: 0,
        };
        this.pointFactory = PointFactory::getInstance();
        this.specialAnimationResources = GD0SpecialAnimationResources::getInstance();
        this.scale = ({ let java_field = jcall!(GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = 1.0_f32;
        this.animationScale = 1;
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleArrayHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(hashtable, rectangleHashtable, rectangleArrayHashtable))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self, mut level: i32) {
        { let java_arguments = (ImageCacheFactory::getInstance(), level.clone(),); self.init2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn init2(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;, mut level: i32) {
        if self.isInitialized() {
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut NaN: i32 = 0;
            let mut angleIncrement: i16 = 1;
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    pub fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool {
        if level == 1 {
            return true;
        }
        return false;
    }
    

    pub fn isFeature(&amp;mut self) -&gt; bool {
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        let mut graphicsFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GraphicsFeatureFactory&gt;&gt;&gt; = GraphicsFeatureFactory::getInstance();
        let mut openGLFeatureFactory: Option&lt;Rc&lt;RefCell&lt;OpenGLFeatureFactory&gt;&gt;&gt; = OpenGLFeatureFactory::getInstance();
        if jcall!(features).isFeature(({ let java_field = jcall!(graphicsFeatureFactory).IMAGE_GRAPHICS.clone(); java_field }).clone()) &amp;&amp; jcall!(features).isFeature(({ let java_field = jcall!(graphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone()) &amp;&amp; jcall!(features).isDefault(({ let java_field = jcall!(openGLFeatureFactory).OPENGL.clone(); java_field }).clone()) &amp;&amp; (jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone()) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone())) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(&amp;mut self) {
    }
}
impl std::ops::Deref for GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
// Generated Code Do Not Modify
// package org.allbinary.animation.image
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::animation::AnimationBehaviorFactory::AnimationBehaviorFactory;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite::AnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite::BaseAnimationInterfaceFactoryInterfaceComposite;
use crate::org::allbinary::animation::IndexedAnimationBehaviorFactory::IndexedAnimationBehaviorFactory;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::image::LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
use crate::org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory::OneRowSpriteIndexedAnimationFactory;
use crate::org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory::SimultaneousCompoundIndexedAnimationInterfaceFactory;
use crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationResources::GD1SpecialAnimationResources;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::image::opengles::OpenGLImageCacheFactory::OpenGLImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::math::PrimitiveIntUtil::PrimitiveIntUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogFactory::LogFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;,
    pub scale: f32,
    pub halfScale: f32,
    pub scaleTouchButtons: f32,
    pub animationScale: i32,
}


impl GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct(mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleArrayHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct4(String::from("Game Image Animations"), hashtable.clone(), rectangleHashtable.clone(), rectangleArrayHashtable.clone()),
            pointFactory: None,
            specialAnimationResources: None,
            scale: 0.0_f32,
            halfScale: 0.0_f32,
            scaleTouchButtons: 0.0_f32,
            animationScale: 0,
        };
        this.pointFactory = PointFactory::getInstance();
        this.specialAnimationResources = GD1SpecialAnimationResources::getInstance();
        this.scale = ({ let java_field = jcall!(GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        this.halfScale = (this.scale) / 2.0_f32;
        this.scaleTouchButtons = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        this.animationScale = 1;
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;, mut rectangleArrayHashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(hashtable, rectangleHashtable, rectangleArrayHashtable))))
    }
    

    // throws Exception
    pub fn init(&amp;mut self, mut level: i32) {
        { let java_arguments = (ImageCacheFactory::getInstance(), level.clone(),); self.init2(java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn init2(&amp;mut self, mut imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;, mut level: i32) {
        if self.isInitialized() {
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut NaN: i32 = 0;
            let mut angleIncrement: i16 = 1;
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    pub fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool {
        if level == 1 {
            return true;
        }
        return false;
    }
    

    pub fn isFeature(&amp;mut self) -&gt; bool {
        let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
        let mut graphicsFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GraphicsFeatureFactory&gt;&gt;&gt; = GraphicsFeatureFactory::getInstance();
        let mut openGLFeatureFactory: Option&lt;Rc&lt;RefCell&lt;OpenGLFeatureFactory&gt;&gt;&gt; = OpenGLFeatureFactory::getInstance();
        if jcall!(features).isFeature(({ let java_field = jcall!(graphicsFeatureFactory).IMAGE_GRAPHICS.clone(); java_field }).clone()) &amp;&amp; jcall!(features).isFeature(({ let java_field = jcall!(graphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone()) &amp;&amp; jcall!(features).isDefault(({ let java_field = jcall!(openGLFeatureFactory).OPENGL.clone(); java_field }).clone()) &amp;&amp; (jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone()) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone())) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(&amp;mut self) {
    }
}
impl std::ops::Deref for GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
