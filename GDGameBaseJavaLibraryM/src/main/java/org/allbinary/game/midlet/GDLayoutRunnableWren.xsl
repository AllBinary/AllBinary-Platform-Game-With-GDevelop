<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.midlet

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable is JObject {
  javaClassName { "org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  demoGameMidlet { _demoGameMidlet }
  demoGameMidlet=(value) { _demoGameMidlet = value }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }
  startGameMidletEvent { _startGameMidletEvent }
  startGameMidletEvent=(value) { _startGameMidletEvent = value }

  initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable() {
    _logUtil = null
    _commonStrings = null
    _demoGameMidlet = null
    _hashtable = null
    _startGameMidletEvent = null
  }
  initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        
        
        
  }
    
    construct new(demoGameMidlet, hashtable) {
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
        super()
        initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
        _demoGameMidlet = demoGameMidlet
        _hashtable = hashtable
        _startGameMidletEvent = DemoGameMidletEvent.new(this, DemoGameMidletStateFactory.getInstance().START_GAME)
    }
    

    run() {
        var jerror0 = Fiber.new {
            _logUtil.putF(_commonStrings.START_RUNNABLE, this, _commonStrings.RUN)
            _demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            _demoGameMidlet.stopGameCanvasRunnableInterface()
            _demoGameMidlet.setGameCanvasRunnableInterface(_demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface())
            _demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(_hashtable)
            _demoGameMidlet.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance().fireEvent(_startGameMidletEvent)
            _logUtil.putF(_commonStrings.END_RUNNABLE, this, _commonStrings.RUN)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.RUN, e)
        }
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "./DemoGameMidletEvent" for DemoGameMidletEvent
import "./DemoGameMidletStateFactory" for DemoGameMidletStateFactory
import "./DemoGameMidletEventHandler" for DemoGameMidletEventHandler

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
