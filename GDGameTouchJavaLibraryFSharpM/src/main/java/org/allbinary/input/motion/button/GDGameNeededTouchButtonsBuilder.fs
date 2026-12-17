namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[<AllowNullLiteral>]
type GDGameNeededTouchButtonsBuilder =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameNeededTouchButtonsBuilder.jclinitDone then
            GDGameNeededTouchButtonsBuilder.jclinitDone <- true
            GDGameNeededTouchButtonsBuilder.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    static member getInstance(sensorGameUpdateProcessor: SensorGameUpdateProcessor) : BaseTouchInput =
        let mutable jflow = 0
        let mutable jret : BaseTouchInput = Unchecked.defaultof<BaseTouchInput>
        if sensorGameUpdateProcessor.isAnySensor() then
            jret <- (new GDGameNeededWithSensorTouchButtonsBuilder())
            jflow <- 1
        elif TouchScreenFactory.getInstance().isMultiTouch() then
            jret <- (new GDGameNeededMultiTouchButtonsBuilder())
            jflow <- 1
        else
            jret <- (new GDGameNeededMultiTouchButtonsBuilder())
            jflow <- 1
        jret


