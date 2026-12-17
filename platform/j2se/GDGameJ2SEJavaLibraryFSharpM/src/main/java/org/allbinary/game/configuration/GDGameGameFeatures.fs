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
type GDGameGameFeatures =
    [<DefaultValue(false)>] val mutable GRAPHICS_OPTIONS : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameGameFeatures.jclinitDone then
            GDGameGameFeatures.jclinitDone <- true
            GDGameGameFeatures.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameGameFeatures() : unit =
        this.GRAPHICS_OPTIONS <- "Graphics Options"
        ()
    
    new () as this =
        {  }
        then
            this.jfields_GDGameGameFeatures()
    
    abstract init : unit -> unit
    default this.init() : unit =
        let mutable sensorFeatureFactory : SensorFeatureFactory = SensorFeatureFactory.getInstance()
        let mutable gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
        let mutable gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        let mutable gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance()
        ignore (gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION))
        ignore (gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION))
        ignore (gameConfigurationSingleton.add(gameConfigurationCentral.SPEED))
        let mutable multipleList : BasicArrayList = (new BasicArrayListD())
        ignore (multipleList.add(gameFeatureFactory.SOUND))
        ignore (multipleList.add(gameFeatureFactory.SCREEN_SHAKE))
        GameFeatureChoiceGroups.getMultipleInstance().add(this.GRAPHICS_OPTIONS, multipleList)
        ()
    interface InitInterface with
        member this.init() : unit = this.init()


