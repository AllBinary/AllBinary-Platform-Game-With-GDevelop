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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::layer::special::GDCustomCollidableBehavior::GDCustomCollidableBehavior;
use crate::org::allbinary::game::layer::special::GDCustomMaskCollidableBehavior::GDCustomMaskCollidableBehavior;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGameLayerFactory::GDGameLayerFactory;
use super::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory;
use super::GDCustomGameLayer::GDCustomGameLayer;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCustomGameLayerFactory {
    pub base: GDGameLayerFactory,
    pub primitiveDrawingAnimationFactory: Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;,
    pub width: i32,
    pub height: i32,
}


impl GDCustomGameLayerFactory {
    

    pub fn new_struct(mut primitiveDrawingAnimationFactory: Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut animationBehaviorFactory: Option&lt;Rc&lt;RefCell&lt;GDAnimationBehaviorBaseFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDGameLayerFactory::new_struct10(gameLayerList.clone(), gameLayerDestroyedList.clone(), groupInterface.clone(), behaviorList.clone(), animationInterfaceFactoryInterfaceArray.clone(), proceduralAnimationInterfaceFactoryInterfaceArray.clone(), layerInfo.clone(), rectangleArrayOfArrays.clone(), animationBehaviorFactory.clone(), true),
            primitiveDrawingAnimationFactory: None,
            width: 0,
            height: 0,
        };
        // super(...) is in the struct literal above
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory.clone();
        this.width = { let java_value = (jcall!(layerInfo).getWidth()).clone(); java_value };
        this.height = { let java_value = (jcall!(layerInfo).getHeight()).clone(); java_value };
        this
    }

    pub fn new(mut primitiveDrawingAnimationFactory: Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;, mut gameLayerList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut gameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut groupInterface: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt;, mut behaviorList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;, mut animationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn AnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn BasicAnimationInterfaceFactoryInterface&gt;&gt;&gt;&gt;, mut layerInfo: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;, mut rectangleArrayOfArrays: Vec&lt;Vec&lt;Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt;&gt;&gt;, mut animationBehaviorFactory: Option&lt;Rc&lt;RefCell&lt;GDAnimationBehaviorBaseFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory))))
    }
    

    // throws Exception
    pub fn create(&amp;mut self, mut layoutIndex: i32, mut name: String, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32, mut collidableBehavior: Option&lt;Rc&lt;RefCell&lt;GDConditionWithGroupActions&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;GDGameLayer&gt;&gt;&gt; {
        if !name.starts_with(&amp;({ let java_field = jcall!(gdObject).name.clone(); java_field }).clone()) {
            let mut stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt; = StringUtil::getInstance();
            { let java_receiver = self.logUtil.clone(); let java_arguments = (jcall!(StringMaker::new()).append(name.clone()).append(String::from(" 0GDObject name: ")).append(({ let java_field = jcall!(gdObject).name.clone(); java_field }).clone()).append(String::from(" animationInterfaceFactoryInterfaceArray size: ")).appendint((self.animationInterfaceFactoryInterfaceArray.len() as i32).clone()).append(String::from(" animationInterfaceFactoryInterfaceArray[0]: ")).append(jcall!(stringUtil).toString(self.animationInterfaceFactoryInterfaceArray[(0) as usize].clone())).toString(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("create"), format!("{}: {:?}", "Exception", ()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        }
        let mut gdObjectWidth: i32 = jcall!(gdObject).Width(None);
        let mut gdObjectHeight: i32 = jcall!(gdObject).Height(None);
        if gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (self.width != gdObjectWidth || self.height != gdObjectHeight) {
            jcall!(self.layerInfo).setWidth(gdObjectWidth.clone());
            jcall!(self.layerInfo).setHeight(gdObjectHeight.clone());
        } else {
            jcall!(self.layerInfo).setWidth(self.width.clone());
            jcall!(self.layerInfo).setHeight(self.height.clone());
        }
        let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = self.init(gdObject.clone(), scaleX.clone(), scaleY.clone());
        let mut gameLayer: Option&lt;Rc&lt;RefCell&lt;GDCustomGameLayer&gt;&gt;&gt; = GDCustomGameLayer::new(layoutIndex.clone(), jcall!(self.primitiveDrawingAnimationFactory).getInstance(0), self.gameLayerList.clone(), self.gameLayerDestroyedList.clone(), self.behaviorList.clone(), unsafe { crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo_REMOTE_INFO.clone() }.clone(), self.groupInterface.clone(), name.clone(), self.animationInterfaceFactoryInterfaceArray.clone(), self.proceduralAnimationInterfaceFactoryInterfaceArray.clone(), rectangle.clone(), self.rectangleArrayOfArrays.clone(), gdObject.clone(), jcall!(self.animationBehaviorFactory).create(), self.resetAnimationBehavior.clone());
        if jcall!(gameLayer).hasCollisionMask() {
            jcall!(gameLayer).setCollidableInferface(GDCustomMaskCollidableBehavior::new(collidableBehavior.clone(), true));
        } else {
            jcall!(gameLayer).setCollidableInferface(GDCustomCollidableBehavior::new(collidableBehavior.clone(), true));
        }
        return gameLayer.clone();
    }
    

    pub fn init(&amp;mut self, mut gdObject: Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt;, mut scaleX: f32, mut scaleY: f32) -&gt; Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; {
        jcall!(gdObject).updateScale(scaleX.clone(), scaleY.clone());
        let mut rectangle: Option&lt;Rc&lt;RefCell&lt;Rectangle&gt;&gt;&gt; = Rectangle::new(({ let java_field = jcall!(PointFactory::getInstance()).ZERO_ZERO.clone(); java_field }).clone(), (((jcall!(self.layerInfo).getWidth() * scaleX)) as i32), (((jcall!(self.layerInfo).getHeight() * scaleY)) as i32));
        return rectangle.clone();
    }
}
impl std::ops::Deref for GDCustomGameLayerFactory {
    type Target = GDGameLayerFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDCustomGameLayerFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
