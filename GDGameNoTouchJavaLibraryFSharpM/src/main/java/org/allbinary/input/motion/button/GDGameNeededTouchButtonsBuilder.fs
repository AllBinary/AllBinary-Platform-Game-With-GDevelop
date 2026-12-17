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
    inherit BaseTouchInput
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDGameNeededTouchButtonsBuilder
    static member instance with get() : GDGameNeededTouchButtonsBuilder = (GDGameNeededTouchButtonsBuilder.jclinit(); GDGameNeededTouchButtonsBuilder.jcell_instance) and set (jvalue: GDGameNeededTouchButtonsBuilder) = (GDGameNeededTouchButtonsBuilder.jclinit(); GDGameNeededTouchButtonsBuilder.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameNeededTouchButtonsBuilder.jclinitDone then
            GDGameNeededTouchButtonsBuilder.jclinitDone <- true
            GDGameNeededTouchButtonsBuilder.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameNeededTouchButtonsBuilder.jcell_instance <- (new GDGameNeededTouchButtonsBuilder())
        ()
    new () as this =
        { inherit BaseTouchInput() }
        then
            this.jfields_GDGameNeededTouchButtonsBuilder()
    member this.jfields_GDGameNeededTouchButtonsBuilder() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    static member getInstance(sensorGameUpdateProcessor: SensorGameUpdateProcessor) : BaseTouchInput =
        GDGameNeededTouchButtonsBuilder.instance
    
    abstract build : unit -> unit
    default this.build() : unit =
        this.logUtil.putF(this.commonStrings.START, this, "build")
        ()


