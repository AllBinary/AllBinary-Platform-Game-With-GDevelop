#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game
# java-import org.allbinary.game.midlet.DemoGameMidlet
# java-import org.allbinary.game.midlet.DemoGameMidletEvent
# java-import org.allbinary.game.midlet.DemoGameMidletEventHandler
# java-import org.allbinary.game.midlet.DemoGameMidletStateFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.string.CommonLabels
# java-interfaces StartRunnable Runnable

#Similar to DemoRunnable
mutable struct StartRunnable <: JObject
    logUtil::Any
    commonStrings_pStartRunnable::Any
    demoGameMidlet_pStartRunnable::Any
    startDemoGameMidletEvent_pStartRunnable::Any
    StartRunnable() = new(nothing, nothing, nothing, nothing)
end


function initFieldsStartRunnable(this::StartRunnable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings_pStartRunnable = AllBinary.getInstance(CommonStrings)
    
    
    nothing
end


function initStartRunnable(this::StartRunnable, demoGameMidlet::jOverloadType(:DemoGameMidlet))
        initFieldsStartRunnable(this)
        this.demoGameMidlet_pStartRunnable = demoGameMidlet
        this.startDemoGameMidletEvent_pStartRunnable = AllBinary.newDemoGameMidletEvent(this.demoGameMidlet_pStartRunnable, AllBinary.getInstance(DemoGameMidletStateFactory).START_DEMO)
        nothing
end

function newStartRunnable(demoGameMidlet::jOverloadType(:DemoGameMidlet))
    initializeJavaClass(StartRunnable)
    this = StartRunnable()
    initStartRunnable(this, demoGameMidlet)
    this
end


function run(this::StartRunnable)
        try
            AllBinary.putF(this.logUtil, jstr(AllBinary.getInstance(CommonLabels).START_LABEL) * jstr("GameCanvasRunnableInterface"), this, this.commonStrings_pStartRunnable.RUN)
            AllBinary.commandAction(this.demoGameMidlet_pStartRunnable, AllBinary.getInstance(MyCommandsFactory).SET_DISPLAYABLE, AllBinary.getInstance(ProgressCanvasFactory))
            AllBinary.setGameCanvasRunnableInterface(this.demoGameMidlet_pStartRunnable, AllBinary.createDemoGameCanvasRunnableInterface(this.demoGameMidlet_pStartRunnable))
            AllBinary.demoSetup(this.demoGameMidlet_pStartRunnable)
            AllBinary.fireEvent(AllBinary.getInstance(DemoGameMidletEventHandler), this.startDemoGameMidletEvent_pStartRunnable)
            AllBinary.startGameCanvasRunnableInterface(this.demoGameMidlet_pStartRunnable)
            AllBinary.postDemoSetup(this.demoGameMidlet_pStartRunnable)
            AllBinary.putF(this.logUtil, this.commonStrings_pStartRunnable.END_RUNNABLE, this, this.commonStrings_pStartRunnable.RUN)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings_pStartRunnable.EXCEPTION, this, this.commonStrings_pStartRunnable.RUN, e)
        end
        nothing
end

