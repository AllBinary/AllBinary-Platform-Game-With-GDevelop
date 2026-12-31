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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//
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
// package org.allbinary.game
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Command::Command;
use crate::javax::microedition::lcdui::Displayable::Displayable;
use crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas;
use crate::org::allbinary::game::midlet::GDGamePhase1CanvasRunnable::GDGamePhase1CanvasRunnable;
use crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas;
use crate::org::allbinary::game::midlet::GDGameTitleCanvasRunnable::GDGameTitleCanvasRunnable;
use crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas;
use crate::org::allbinary::game::canvas::GDGameInputMappingHelpPaintable::GDGameInputMappingHelpPaintable;
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::commands::GameCommandsFactory::GameCommandsFactory;
use crate::org::allbinary::game::layer::GDGameLayerManager::GDGameLayerManager;
use crate::org::allbinary::media::audio::GDGameSoundsFactory::GDGameSoundsFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::communication::log::PreLogUtil::PreLogUtil;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::GameMode::GameMode;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::midlet::LicenseCheckRunnableFactory::LicenseCheckRunnableFactory;
use crate::org::allbinary::game::midlet::LicensedDemoSetupFactory::LicensedDemoSetupFactory;
use crate::org::allbinary::game::PlayerTypesFactory::PlayerTypesFactory;
use crate::org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory::HighScoresCanvasNoInputProcessorFactory;
use crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::midlet::LicenseLevelUtil::LicenseLevelUtil;
use crate::org::allbinary::game::midlet::LicenseLoadingTypeFactory::LicenseLoadingTypeFactory;
use crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet;
use crate::org::allbinary::game::paint::help::HelpPaintable::HelpPaintable;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::score::NoHighScoresFactory::NoHighScoresFactory;
use crate::org::allbinary::game::score::HighScoresPaintable::HighScoresPaintable;
use crate::org::allbinary::game::score::displayable::HighScoresCanvas::HighScoresCanvas;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::image::opengles::OpenGLESImageExclusionUtil::OpenGLESImageExclusionUtil;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactory;
use crate::org::allbinary::media::audio::AllBinaryMediaManagerShutdown::AllBinaryMediaManagerShutdown;
use crate::org::allbinary::media::audio::EarlySoundsFactory::EarlySoundsFactory;
use crate::org::allbinary::midlet::MidletStrings::MidletStrings;
use crate::org::allbinary::thread::PrimaryThreadPool::PrimaryThreadPool;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::GameTickTimeDelayHelperFactory::GameTickTimeDelayHelperFactory;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::java::lang::Exception::*;
use super::GDGameCommandFactory::GDGameCommandFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameMIDlet {
    pub base: SpecialDemoGameMidlet,
    pub gameTickTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;GameTickTimeDelayHelper&gt;&gt;&gt;,
    pub gameGlobalsFactory: Option&lt;Rc&lt;RefCell&lt;GameGlobalsFactory&gt;&gt;&gt;,
}


impl GDGameMIDlet {
    

    pub fn new_struct(mut clientInformationFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn&gt;&gt;&gt;) -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(clientInformationFactory);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut clientInformationFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn&gt;&gt;&gt;) {
        let this: &amp;mut Self = self;
    this.base.init_struct(clientInformationFactory.clone(), { let java_argument = ({ let java_field = jcall!(LicenseLoadingTypeFactory::getIntance()).OTHER.clone(); java_field }).clone(); java_argument }, LicensedDemoSetupFactory::new(), LicenseCheckRunnableFactory::new());
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        // super(...) is in the struct literal above
        let mut SIZE: i32 = 26;
        let mut groupNames: Vec&lt;String&gt; = vec![String::new(); (SIZE) as usize];
        let mut GROUP_: String = String::from("Group ");
        let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
        for index in (0..SIZE) {
            { let java_receiver = stringBuilder.clone(); let java_arguments = (0, jcall!(stringBuilder).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
            groupNames[(index) as usize] = jcall!(stringBuilder).append(GROUP_.clone()).appendint(index.clone()).toString();
        }
        jcall!(GroupFactory::getInstance()).init(((SIZE) as i16), groupNames.clone());
        jcall!(GroupLayerManagerListener::getInstance()).init(SIZE.clone());
        let mut openGLESImageExclusionUtil: Option&lt;Rc&lt;RefCell&lt;OpenGLESImageExclusionUtil&gt;&gt;&gt; = OpenGLESImageExclusionUtil::getInstance();
    }

    pub fn new(mut clientInformationFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(clientInformationFactory);
        this
    }
    

    // throws Exception
    pub fn getHelpPaintable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::paint::help::HelpPaintable::HelpPaintableDyn&gt;&gt;&gt; {
        return GDGameInputMappingHelpPaintable::getInstance();
    }
    

    // throws Exception
    pub fn createDemoGameCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return { let java_arguments = (); crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::createGDGamePhase1CanvasRunnableInterface(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
    }
    

    // throws Exception
    pub fn createGDGamePhase1CanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGamePhase1Canvas::new(self.abeClientInformation.clone(), crate::java::lang::JavaSelf::java_self::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&amp;*self))), { let java_argument = { let java_arguments = (); crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::createGameLayerManager(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) }; java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;);
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn createGDGamePhase1CanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGamePhase1Canvas::new(self.abeClientInformation.clone(), crate::java::lang::JavaSelf::java_self::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&amp;*self))), allBinaryGameLayerManager.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;);
    }
    

    // throws Exception
    // synchronized
    pub fn setGDGamePhase1CanvasRunnableInterface(&amp;mut self) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("setGDGamePhase1Canvas"));
        { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(ProgressCanvasFactory::getInstance())) };
        let mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; = { let java_arguments = (); crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn::getStartStateHashtable(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
        { let java_arguments = (({ let java_field = jcall!(StdUtil::getInstance()).NULL_TABLE.clone(); java_field }).clone(),); crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn::setStartStateHashtable(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self), java_arguments.0) };
        { let pool = (PrimaryThreadPool::getInstance()).clone(); let task = GDGamePhase1CanvasRunnable::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self)), hashtable.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;); let standard = { let value = pool.as_ref().expect("null thread pool").borrow(); (&amp;*value as &amp;dyn std::any::Any).is::&lt;crate::org::allbinary::thread::ThreadPool::ThreadPool&gt;() }; if standard { crate::org::allbinary::thread::ThreadPool::ThreadPool::runTaskOnReference(pool.clone(), task) } else { let result = jcall!(pool).runTask(task); result } };
    }
    

    // throws Exception
    pub fn createGameCanvasRunnable(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return self.createGDGameTitleCanvasRunnableInterface1(allBinaryGameLayerManager.clone());
    }
    

    // throws Exception
    pub fn createGDGameTitleCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGameTitleCanvas::new(self.abeClientInformation.clone(), crate::java::lang::JavaSelf::java_self::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&amp;*self))), { let java_argument = { let java_arguments = (); crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::createGameLayerManager(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) }; java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;);
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn createGDGameTitleCanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGameTitleCanvas::new(self.abeClientInformation.clone(), crate::java::lang::JavaSelf::java_self::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&amp;*self))), allBinaryGameLayerManager.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;);
    }
    

    // throws Exception
    // synchronized
    pub fn setGDGameTitleCanvasRunnableInterface(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("setGDGameTitleCanvas"));
        { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(ProgressCanvasFactory::getInstance())) };
        let mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; = { let java_arguments = (); crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn::getStartStateHashtable(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
        { let java_arguments = (({ let java_field = jcall!(StdUtil::getInstance()).NULL_TABLE.clone(); java_field }).clone(),); crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn::setStartStateHashtable(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self), java_arguments.0) };
        { let pool = (PrimaryThreadPool::getInstance()).clone(); let task = GDGameTitleCanvasRunnable::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self)), hashtable.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;); let standard = { let value = pool.as_ref().expect("null thread pool").borrow(); (&amp;*value as &amp;dyn std::any::Any).is::&lt;crate::org::allbinary::thread::ThreadPool::ThreadPool&gt;() }; if standard { crate::org::allbinary::thread::ThreadPool::ThreadPool::runTaskOnReference(pool.clone(), task) } else { let result = jcall!(pool).runTask(task); result } };
    }
    

    // throws Exception
    pub fn createHighScoresCanvas(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;HighScoresCanvas&gt;&gt;&gt; {
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = { let java_arguments = (); crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::createGameLayerManager(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
        return HighScoresCanvas::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&amp;*self))), layerManager.clone(), { let java_argument = jcall!(layerManager).getGameInfo(); java_argument }, HighScoresPaintable::new(), { let java_argument = NoHighScoresFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresFactoryInterface::HighScoresFactoryInterface&gt;&gt;); java_argument }, HighScoresCanvasNoInputProcessorFactory::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface::HighScoresCanvasInputProcessorFactoryInterface&gt;&gt;));
    }
    

    pub fn getHighestLevel(&amp;mut self) -&gt; i32 {
        PreLogUtil::put(String::from("******************Demo Level Limited To: 6"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("getMaxLevel"));
        return jcall!(LicenseLevelUtil::getInstance()).getMaxLevel(unsafe { crate::org::allbinary::game::layer::GDGameLayerManager::GDGameLayerManager_MAX_LEVEL.clone() }.clone(), 6);
    }
    

    pub fn createGameLayerManager(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = GameInfo::new({ let java_argument = ({ let java_field = jcall!(GameTypeFactory::getInstance()).SINGLE_PLAYER.clone(); java_field }).clone(); java_argument }, unsafe { crate::org::allbinary::game::GameMode::GameMode_SERVER.clone() }.clone(), { let java_argument = ({ let java_field = jcall!(PlayerTypesFactory::getInstance()).PLAYER_TYPE_ONE.clone(); java_field }).clone(); java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn::getHighestLevel(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) }; java_argument }, 1);
        let mut basicColorFactory: Option&lt;Rc&lt;RefCell&lt;BasicColorFactory&gt;&gt;&gt; = BasicColorFactory::getInstance();
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = ({ let java_field = jcall!(basicColorFactory).BLACK.clone(); java_field }).clone();
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = ({ let java_field = jcall!(basicColorFactory).WHITE.clone(); java_field }).clone();
        return GDGameLayerManager::new(backgroundBasicColor.clone(), foregroundBasicColor.clone(), gameInfo.clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;);
    }
    

    // throws Exception
    pub fn mediaShutdown(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("mediaShutdown - postStopGameCanvasRunnableInterface"));
        AllBinaryMediaManagerShutdown::shutdown({ let java_argument = EarlySoundsFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundsFactoryInterface::SoundsFactoryInterface&gt;&gt;); java_argument });
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        AllBinaryMediaManagerShutdown::shutdown({ let java_argument = GDGameSoundsFactory::getInstance(); java_argument });
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("mediaShutdown - postStopGameCanvasRunnableInterface"));
    }
    

    pub fn setDisplay(&amp;mut self, mut newDisplay: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;&gt;) {
        jcall!(self.gameGlobalsFactory).newDisplaybleTime = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64);
        { let java_arguments = (newDisplay.clone(),); self.base.setDisplay(java_arguments.0) };
    }
    

    // throws Exception
    pub fn startGameCanvasRunnableInterface(&amp;mut self) {
        jcall!(self.gameGlobalsFactory).newCanvas = true;
        self.base.startGameCanvasRunnableInterface();
    }
    

    // synchronized
    pub fn commandAction(&amp;mut self, mut command: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;, mut displayable2: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut gdGameCommandFactory: Option&lt;Rc&lt;RefCell&lt;GDGameCommandFactory&gt;&gt;&gt; = GDGameCommandFactory::getInstance();
            let mut displayable: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;&gt; = { let java_arguments = (); crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn::getCurrentDisplayable(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
            if crate::java::lang::JavaSelf::java_interface_cast::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn, _&gt;(&amp;(displayable)).is_some() {
                let mut runnableCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;&gt; = (displayable).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                jcall!(runnableCanvas).end2();
            }
            if { let java_left = (command).clone(); let java_right = (({ let java_field = jcall!(gdGameCommandFactory).PHASE1_GD_LAYOUT.clone(); java_field }).clone()).clone(); match (&amp;java_left, &amp;java_right) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } } {
                if jcall!(self.gameStartTimeHelper).isTimeTNT() {
                    { let java_arguments = (); crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::setGDGamePhase1CanvasRunnableInterface(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
                } else {
                    { let java_receiver = self.logUtil.clone(); let java_arguments = (String::from("Starting Game Too Often"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            } else if { let java_left = (command).clone(); let java_right = (({ let java_field = jcall!(gdGameCommandFactory).TITLE_GD_LAYOUT.clone(); java_field }).clone()).clone(); match (&amp;java_left, &amp;java_right) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } } {
                if jcall!(self.gameStartTimeHelper).isTimeTNT() {
                    { let java_arguments = (); crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn::setGDGameTitleCanvasRunnableInterface(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self)) };
                } else {
                    { let java_receiver = self.logUtil.clone(); let java_arguments = (String::from("Starting Game Too Often"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            } else {
                { let java_arguments = (command.clone(), displayable2.clone(),); self.base.commandAction(java_arguments.0, java_arguments.1) };
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            { let java_receiver = self.logUtil.clone(); let java_arguments = (({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(), crate::java_into_object(e.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            if !match (&amp;command, &amp;({ let java_field = jcall!(GameCommandsFactory::getInstance()).EXIT_COMMAND.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                { let java_arguments = (false,); crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn::exitProgress(crate::java::lang::JavaSelf::java_self_dyn::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self), self), java_arguments.0) };
            }
            }
        }
    }
    

    // throws Exception
    pub fn createDemoGameCanvasRunnableInterfaceOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;dyn GDGameMIDletDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return jcall!(sharedReceiver).createGDGamePhase1CanvasRunnableInterface();
    }
    

    // throws Exception
    pub fn createGameCanvasRunnableOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;dyn GDGameMIDletDyn&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return jcall!(sharedReceiver).createGDGameTitleCanvasRunnableInterface1(allBinaryGameLayerManager.clone());
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameMIDlet SpecialDemoGameMidlet DemoGameMidlet GameMidlet ProgressMidlet AllBinaryMidlet MIDlet ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::midlet::MIDlet::MIDletDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: SpecialDemoGameMidlet::default_struct(),
            gameTickTimeDelayHelper: None,
            gameGlobalsFactory: None,
        }
    }
}
impl std::ops::Deref for GDGameMIDlet {
    type Target = SpecialDemoGameMidlet;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameMIDlet {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

pub trait GDGameMIDletDyn: crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn {
    fn as_GDGameMIDlet(&amp;self) -&gt; &amp;GDGameMIDlet;
    fn as_GDGameMIDlet_mut(&amp;mut self) -&gt; &amp;mut GDGameMIDlet;
    fn createGDGamePhase1CanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { GDGameMIDlet::createGDGamePhase1CanvasRunnableInterface(self.as_GDGameMIDlet_mut()) }
    fn createGDGamePhase1CanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { GDGameMIDlet::createGDGamePhase1CanvasRunnableInterface1(self.as_GDGameMIDlet_mut(), allBinaryGameLayerManager) }
    fn setGDGamePhase1CanvasRunnableInterface(&amp;mut self) { GDGameMIDlet::setGDGamePhase1CanvasRunnableInterface(self.as_GDGameMIDlet_mut()) }
    fn createGDGameTitleCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { GDGameMIDlet::createGDGameTitleCanvasRunnableInterface(self.as_GDGameMIDlet_mut()) }
    fn createGDGameTitleCanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { GDGameMIDlet::createGDGameTitleCanvasRunnableInterface1(self.as_GDGameMIDlet_mut(), allBinaryGameLayerManager) }
    fn setGDGameTitleCanvasRunnableInterface(&amp;mut self) { GDGameMIDlet::setGDGameTitleCanvasRunnableInterface(self.as_GDGameMIDlet_mut()) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>}
impl GDGameMIDletDyn for GDGameMIDlet {
    fn as_GDGameMIDlet(&amp;self) -&gt; &amp;GDGameMIDlet { self }
    fn as_GDGameMIDlet_mut(&amp;mut self) -&gt; &amp;mut GDGameMIDlet { self }
}

impl crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn for GDGameMIDlet {
    fn as_DemoGameMidlet(&amp;self) -&gt; &amp;crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet { &amp;self.base.base }
    fn as_DemoGameMidlet_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet { &amp;mut self.base.base }
    fn getHighestLevel(&amp;mut self) -&gt; i32 { Self::getHighestLevel(self) }
    fn createDemoGameCanvasRunnableInterfaceOnReferenceFn(&amp;self) -&gt; fn(address: usize) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;&gt; { |address| crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createDemoGameCanvasRunnableInterfaceOnReference(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(address)) }
    fn createDemoGameCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { Self::createDemoGameCanvasRunnableInterface(self) }
    fn createGameCanvasRunnableOnReferenceFn(&amp;self) -&gt; fn(address: usize, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;&gt; { |address, p1| crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet::createGameCanvasRunnableOnReference(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(address), p1) }
    fn createGameCanvasRunnable(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; { Self::createGameCanvasRunnable(self, allBinaryGameLayerManager) }
}
impl crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn for GDGameMIDlet {
    fn as_GameMidlet(&amp;self) -&gt; &amp;crate::org::allbinary::game::midlet::GameMidlet::GameMidlet { &amp;self.base.base.base }
    fn as_GameMidlet_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::midlet::GameMidlet::GameMidlet { &amp;mut self.base.base.base }
    fn setDemo(&amp;mut self) { crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet::setDemo(crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn::as_DemoGameMidlet_mut(self)) }
    fn createGame(&amp;mut self) { crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet::createGame(crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn::as_DemoGameMidlet_mut(self)) }
    fn mediaShutdown(&amp;mut self) { Self::mediaShutdown(self) }
    fn getHelpPaintable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::paint::help::HelpPaintable::HelpPaintableDyn&gt;&gt;&gt; { Self::getHelpPaintable(self) }
    fn createHighScoresCanvas(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;HighScoresCanvas&gt;&gt;&gt; { Self::createHighScoresCanvas(self) }
    fn startGameCanvasRunnableInterface(&amp;mut self) { Self::startGameCanvasRunnableInterface(self) }
    fn createGameLayerManager(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; { Self::createGameLayerManager(self) }
}
impl crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn for GDGameMIDlet {
    fn as_SpecialDemoGameMidlet(&amp;self) -&gt; &amp;crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet { &amp;self.base }
    fn as_SpecialDemoGameMidlet_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet { &amp;mut self.base }
}
impl crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidletDyn for GDGameMIDlet {
    fn as_AllBinaryMidlet(&amp;self) -&gt; &amp;crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidlet { &amp;self.base.base.base.base.base }
    fn as_AllBinaryMidlet_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::midlet::AllBinaryMidlet::AllBinaryMidlet { &amp;mut self.base.base.base.base.base }
    fn setDisplay(&amp;mut self, mut newDisplay: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;&gt;) { Self::setDisplay(self, newDisplay) }
    fn destroyAppInRunnable(&amp;mut self, p1: bool, p2: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::destroyAppInRunnable(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1, p2) }
    fn getCurrentStateHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::getCurrentStateHashtable(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
}
impl crate::org::allbinary::midlet::ProgressMidlet::ProgressMidletDyn for GDGameMIDlet {
    fn as_ProgressMidlet(&amp;self) -&gt; &amp;crate::org::allbinary::midlet::ProgressMidlet::ProgressMidlet { &amp;self.base.base.base.base }
    fn as_ProgressMidlet_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::midlet::ProgressMidlet::ProgressMidlet { &amp;mut self.base.base.base.base }
    fn preInit(&amp;mut self) { crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidlet::preInit(crate::org::allbinary::game::midlet::SpecialDemoGameMidlet::SpecialDemoGameMidletDyn::as_SpecialDemoGameMidlet_mut(self)) }
}
impl crate::javax::microedition::midlet::MIDlet::MIDletDyn for GDGameMIDlet {
    fn as_MIDlet(&amp;self) -&gt; &amp;crate::javax::microedition::midlet::MIDlet::MIDlet { &amp;self.base.base.base.base.base.base }
    fn as_MIDlet_mut(&amp;mut self) -&gt; &amp;mut crate::javax::microedition::midlet::MIDlet::MIDlet { &amp;mut self.base.base.base.base.base.base }
    fn startApp(&amp;mut self) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::startApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn pauseApp(&amp;mut self) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::pauseApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn destroyApp(&amp;mut self, p1: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::destroyApp(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1) }
    fn isResized(&amp;mut self) -&gt; bool { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::isResized(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self)) }
    fn setResized(&amp;mut self, p1: bool) { crate::org::allbinary::game::midlet::GameMidlet::GameMidlet::setResized(crate::org::allbinary::game::midlet::GameMidlet::GameMidletDyn::as_GameMidlet_mut(self), p1) }
}
impl crate::javax::microedition::lcdui::CommandListener::CommandListener for GDGameMIDlet {
    fn commandAction(&amp;mut self, mut command: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;, mut displayable2: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;&gt;) { Self::commandAction(self, command, displayable2) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
