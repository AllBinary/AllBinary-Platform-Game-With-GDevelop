/*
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
// package org.allbinary.game

import "../../../allbinary_java" for JObject, JException, JR, Exception

//Similar to DemoRunnable
class StartRunnable is JObject {
  javaClassName { "org.allbinary.game.StartRunnable" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  demoGameMidlet { _demoGameMidlet }
  demoGameMidlet=(value) { _demoGameMidlet = value }
  startDemoGameMidletEvent { _startDemoGameMidletEvent }
  startDemoGameMidletEvent=(value) { _startDemoGameMidletEvent = value }

  initZeroes_StartRunnable() {
    _logUtil = null
    _commonStrings = null
    _demoGameMidlet = null
    _startDemoGameMidletEvent = null
  }
  initFields_StartRunnable() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        
        
  }
    
    construct new(demoGameMidlet) {
    initZeroes_StartRunnable()
        super()
        initFields_StartRunnable()
        _demoGameMidlet = demoGameMidlet
        _startDemoGameMidletEvent = DemoGameMidletEvent.new(_demoGameMidlet, DemoGameMidletStateFactory.getInstance().START_DEMO)
    }
    

    run() {
        var jerror0 = Fiber.new {
            _logUtil.putF(JR.str(CommonLabels.getInstance().START_LABEL) + "GameCanvasRunnableInterface", this, _commonStrings.RUN)
            _demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            _demoGameMidlet.setGameCanvasRunnableInterface(_demoGameMidlet.createDemoGameCanvasRunnableInterface())
            _demoGameMidlet.demoSetup()
            DemoGameMidletEventHandler.getInstance().fireEvent(_startDemoGameMidletEvent)
            _demoGameMidlet.startGameCanvasRunnableInterface()
            _demoGameMidlet.postDemoSetup()
            _logUtil.putF(_commonStrings.END_RUNNABLE, this, _commonStrings.RUN)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.RUN, e)
        }
    }
}

import "../../../org/allbinary/game/midlet/DemoGameMidletEvent" for DemoGameMidletEvent
import "../../../org/allbinary/game/midlet/DemoGameMidletEventHandler" for DemoGameMidletEventHandler
import "../../../org/allbinary/game/midlet/DemoGameMidletStateFactory" for DemoGameMidletStateFactory
import "../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "../../../org/allbinary/string/CommonLabels" for CommonLabels

