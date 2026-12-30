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
// use crate::javax::microedition::lcdui::Command::Command;
// use crate::javax::microedition::lcdui::Displayable::Displayable;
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
    

    pub fn new_struct(mut clientInformationFactory: Option&lt;Rc&lt;RefCell&lt;ClientInformationFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: SpecialDemoGameMidlet::new_struct4(clientInformationFactory.clone(), ({ let java_field = jcall!(LicenseLoadingTypeFactory::getIntance()).OTHER.clone(); java_field }).clone(), LicensedDemoSetupFactory::new(), LicenseCheckRunnableFactory::new()),
            gameTickTimeDelayHelper: None,
            gameGlobalsFactory: None,
        };
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        // super(...) is in the struct literal above
        let mut SIZE: i32 = 26;
        let mut groupNames: Vec&lt;String&gt; = vec![String::new(); (SIZE) as usize];
        let mut GROUP_: String = String::from("Group ");
        let mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt; = StringMaker::new();
        for index in (0..SIZE) {
            jcall!(stringBuilder).delete(0, jcall!(stringBuilder).length());
            groupNames[(index) as usize] = jcall!(stringBuilder).append(GROUP_.clone()).appendint(index.clone()).toString();
        }
        jcall!(GroupFactory::getInstance()).init(((SIZE) as i16), groupNames.clone());
        jcall!(GroupLayerManagerListener::getInstance()).init(SIZE.clone());
        let mut openGLESImageExclusionUtil: Option&lt;Rc&lt;RefCell&lt;OpenGLESImageExclusionUtil&gt;&gt;&gt; = OpenGLESImageExclusionUtil::getInstance();
        this
    }

    pub fn new(mut clientInformationFactory: Option&lt;Rc&lt;RefCell&lt;ClientInformationFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(clientInformationFactory))))
    }
    

    // throws Exception
    pub fn getHelpPaintable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;HelpPaintable&gt;&gt;&gt; {
        return GDGameInputMappingHelpPaintable::getInstance();
    }
    

    // throws Exception
    pub fn createDemoGameCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return self.createGDGamePhase1CanvasRunnableInterface();
    }
    

    // throws Exception
    pub fn createGDGamePhase1CanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGamePhase1Canvas::new(self.abeClientInformation.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, self.createGameLayerManager());
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn createGDGamePhase1CanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGamePhase1Canvas::new(self.abeClientInformation.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, allBinaryGameLayerManager.clone());
    }
    

    // throws Exception
    // synchronized
    pub fn setGDGamePhase1CanvasRunnableInterface(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("setGDGamePhase1Canvas"));
        jcall!(ProgressCanvasFactory::getInstance()).start();
        let mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; = self.getStartStateHashtable();
        { let java_arguments = (({ let java_field = jcall!(StdUtil::getInstance()).NULL_TABLE.clone(); java_field }).clone(),); self.setStartStateHashtable(java_arguments.0) };
        jcall!(PrimaryThreadPool::getInstance()).runTask(GDGamePhase1CanvasRunnable::new(None /* Java this: a &amp;mut self method has no Rc of itself */, hashtable.clone()));
    }
    

    // throws Exception
    pub fn createGameCanvasRunnable(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return self.createGDGameTitleCanvasRunnableInterface1(allBinaryGameLayerManager.clone());
    }
    

    // throws Exception
    pub fn createGDGameTitleCanvasRunnableInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGameTitleCanvas::new(self.abeClientInformation.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, self.createGameLayerManager());
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn createGDGameTitleCanvasRunnableInterface1(&amp;mut self, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn GameCanvasRunnableInterface&gt;&gt;&gt; {
        return GDGameTitleCanvas::new(self.abeClientInformation.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, allBinaryGameLayerManager.clone());
    }
    

    // throws Exception
    // synchronized
    pub fn setGDGameTitleCanvasRunnableInterface(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("setGDGameTitleCanvas"));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jcall!(ProgressCanvasFactory::getInstance()).start();
        let mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; = self.getStartStateHashtable();
        { let java_arguments = (({ let java_field = jcall!(StdUtil::getInstance()).NULL_TABLE.clone(); java_field }).clone(),); self.setStartStateHashtable(java_arguments.0) };
        jcall!(PrimaryThreadPool::getInstance()).runTask(GDGameTitleCanvasRunnable::new(None /* Java this: a &amp;mut self method has no Rc of itself */, hashtable.clone()));
    }
    

    // throws Exception
    pub fn createHighScoresCanvas(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;HighScoresCanvas&gt;&gt;&gt; {
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = self.createGameLayerManager();
        return HighScoresCanvas::new(None /* Java this: a &amp;mut self method has no Rc of itself */, layerManager.clone(), jcall!(layerManager).getGameInfo(), HighScoresPaintable::new(), NoHighScoresFactory::getInstance(), HighScoresCanvasNoInputProcessorFactory::new());
    }
    

    pub fn getHighestLevel(&amp;mut self) -&gt; i32 {
        PreLogUtil::put(String::from("******************Demo Level Limited To: 6"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("getMaxLevel"));
        return jcall!(LicenseLevelUtil::getInstance()).getMaxLevel(unsafe { crate::org::allbinary::game::layer::GDGameLayerManager::GDGameLayerManager_MAX_LEVEL.clone() }.clone(), 6);
    }
    

    pub fn createGameLayerManager(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = GameInfo::new(({ let java_field = jcall!(GameTypeFactory::getInstance()).SINGLE_PLAYER.clone(); java_field }).clone(), unsafe { crate::org::allbinary::game::GameMode::GameMode_SERVER.clone() }.clone(), ({ let java_field = jcall!(PlayerTypesFactory::getInstance()).PLAYER_TYPE_ONE.clone(); java_field }).clone(), self.getHighestLevel(), 1);
        let mut basicColorFactory: Option&lt;Rc&lt;RefCell&lt;BasicColorFactory&gt;&gt;&gt; = BasicColorFactory::getInstance();
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = ({ let java_field = jcall!(basicColorFactory).BLACK.clone(); java_field }).clone();
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = ({ let java_field = jcall!(basicColorFactory).WHITE.clone(); java_field }).clone();
        return GDGameLayerManager::new(backgroundBasicColor.clone(), foregroundBasicColor.clone(), gameInfo.clone());
    }
    

    // throws Exception
    pub fn mediaShutdown(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("mediaShutdown - postStopGameCanvasRunnableInterface"));
        AllBinaryMediaManagerShutdown::shutdown(EarlySoundsFactory::getInstance());
        AllBinaryMediaManagerShutdown::shutdown(GDGameSoundsFactory::getInstance());
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("mediaShutdown - postStopGameCanvasRunnableInterface"));
    }
    

    pub fn setDisplay(&amp;mut self, mut newDisplay: Option&lt;Rc&lt;RefCell&lt;Displayable&gt;&gt;&gt;) {
        jcall!(self.gameGlobalsFactory).newDisplaybleTime = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64);
        { let java_arguments = (newDisplay.clone(),); self.base.setDisplay(java_arguments.0) };
    }
    

    // throws Exception
    pub fn startGameCanvasRunnableInterface(&amp;mut self) {
        jcall!(self.gameGlobalsFactory).newCanvas = true;
        self.base.startGameCanvasRunnableInterface();
    }
    

    // synchronized
    pub fn commandAction(&amp;mut self, mut command: Option&lt;Rc&lt;RefCell&lt;Command&gt;&gt;&gt;, mut displayable2: Option&lt;Rc&lt;RefCell&lt;Displayable&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut gdGameCommandFactory: Option&lt;Rc&lt;RefCell&lt;GDGameCommandFactory&gt;&gt;&gt; = GDGameCommandFactory::getInstance();
            let mut displayable: Option&lt;Rc&lt;RefCell&lt;Displayable&gt;&gt;&gt; = self.getCurrentDisplayable();
            if (displayable).is_some() /* instanceof RunnableCanvas */ {
                let mut runnableCanvas: Option&lt;Rc&lt;RefCell&lt;RunnableCanvas&gt;&gt;&gt; = (displayable).clone() /* as RunnableCanvas */;
                jcall!(runnableCanvas).end2();
            }
            if jcall!(command).equals(({ let java_field = jcall!(gdGameCommandFactory).PHASE1_GD_LAYOUT.clone(); java_field }).clone()) {
                if jcall!(self.gameStartTimeHelper).isTimeTNT() {
                    self.setGDGamePhase1CanvasRunnableInterface();
                } else {
                    { let java_receiver = self.logUtil.clone(); let java_arguments = (String::from("Starting Game Too Often"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            } else if jcall!(command).equals(({ let java_field = jcall!(gdGameCommandFactory).TITLE_GD_LAYOUT.clone(); java_field }).clone()) {
                if jcall!(self.gameStartTimeHelper).isTimeTNT() {
                    self.setGDGameTitleCanvasRunnableInterface();
                } else {
                    { let java_receiver = self.logUtil.clone(); let java_arguments = (String::from("Starting Game Too Often"), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
                }
            } else {
                { let java_arguments = (command.clone(), displayable2.clone(),); self.base.commandAction(java_arguments.0, java_arguments.1) };
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            { let java_receiver = self.logUtil.clone(); let java_arguments = (({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(MidletStrings::getInstance()).COMMAND_ACTION.clone(); java_field }).clone(), e.clone(),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            if !match (&amp;command, &amp;({ let java_field = jcall!(GameCommandsFactory::getInstance()).EXIT_COMMAND.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                self.exitProgress(false);
            }
            }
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



</xsl:text>
</xsl:template>
</xsl:stylesheet>
