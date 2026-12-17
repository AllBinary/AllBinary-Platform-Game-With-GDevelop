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
type GDGameGameInputMappingFactory =
    [<DefaultValue(false)>] val mutable gameInputMappingArray : GameInputMapping[]
    [<DefaultValue(false)>] static val mutable private jcell_SINGLETON : GDGameGameInputMappingFactory
    static member SINGLETON with get() : GDGameGameInputMappingFactory = (GDGameGameInputMappingFactory.jclinit(); GDGameGameInputMappingFactory.jcell_SINGLETON) and set (jvalue: GDGameGameInputMappingFactory) = (GDGameGameInputMappingFactory.jclinit(); GDGameGameInputMappingFactory.jcell_SINGLETON <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameGameInputMappingFactory.jclinitDone then
            GDGameGameInputMappingFactory.jclinitDone <- true
            GDGameGameInputMappingFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameGameInputMappingFactory.jcell_SINGLETON <- (new GDGameGameInputMappingFactory())
        ()
    member this.jfields_GDGameGameInputMappingFactory() : unit =
        this.gameInputMappingArray <- (Array.zeroCreate<GameInputMapping> (7))
        ()
    
    static member getInstance() : GDGameGameInputMappingFactory =
        GDGameGameInputMappingFactory.SINGLETON
    
    new () as this =
        {  }
        then
            this.jfields_GDGameGameInputMappingFactory()
            this.jctor1()
    member this.jctor1() : unit =
        let mutable gameKeyFactory : GameKeyFactory = GameKeyFactory.getInstance()
        this.gameInputMappingArray.[0] <- (new GameInputMapping("Fire", gameKeyFactory.KEY_NUM1))
        this.gameInputMappingArray.[1] <- (new GameInputMapping("Up", gameKeyFactory.UP))
        this.gameInputMappingArray.[2] <- (new GameInputMapping("Left", gameKeyFactory.LEFT))
        this.gameInputMappingArray.[3] <- (new GameInputMapping("Right", gameKeyFactory.RIGHT))
        this.gameInputMappingArray.[4] <- (new GameInputMapping("Down", gameKeyFactory.DOWN))
        this.gameInputMappingArray.[5] <- (new GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3))
        this.gameInputMappingArray.[6] <- (new GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0))
        ()
    
    abstract get : unit -> GameInputMapping[]
    default this.get() : GameInputMapping[] =
        this.gameInputMappingArray


