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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//instancesAsString=,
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
use crate::org::allbinary::game::canvas::GDGlobalSpecialAnimationResources::GDGlobalSpecialAnimationResources;
use crate::org::allbinary::game::resource::ResourceLoadingLevelFactory::ResourceLoadingLevelFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::math::PrimitiveIntUtil::PrimitiveIntUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogFactory::LogFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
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

pub struct GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub specialAnimationResources: Option&lt;Rc&lt;RefCell&lt;GDGlobalSpecialAnimationResources&gt;&gt;&gt;,
    pub scale: f32,
    pub NaN: i32,
    pub angleIncrement: i16,
    pub sequenceArray: Vec&lt;i32&gt;,
}

impl crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getHashtable(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self)) }
}
impl crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getBasicAnimationInterfaceFactoryInstance(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getBasicAnimationInterfaceFactoryInstance(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getRectangle(&amp;mut self, p1: String) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangle(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
    fn getRectangleArrayOfArrays(&amp;mut self, p1: String) -&gt; Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::Rectangle::Rectangle&gt;&gt;&gt;&gt;&gt; { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangleArrayOfArrays(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}

impl GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct(String::from("Game Image Animations"), { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }),
            pointFactory: None,
            specialAnimationResources: None,
            scale: 0.0_f32,
            NaN: 0,
            angleIncrement: 0,
            sequenceArray: Vec::new(),
        };
        this.pointFactory = PointFactory::getInstance();
        this.specialAnimationResources = GDGlobalSpecialAnimationResources::getInstance();
        this.scale = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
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
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    pub fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool {
        if level == jcall!(({ let java_field = jcall!(ResourceLoadingLevelFactory::getInstance()).LOAD_GAME.clone(); java_field })).getLevel() {
            return true;
        } else {
            return { let java_arguments = (level.clone(),); self.base.isLoadingLevel(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        }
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn for GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;self) -&gt; &amp;crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;self.base }
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &amp;mut self.base }
    fn init(&amp;mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&amp;mut self) -&gt; bool { Self::isFeature(self) }
    fn isLoadingLevel(&amp;mut self, mut level: i32) -&gt; bool { Self::isLoadingLevel(self, level) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
