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
type J2MEGDGameStaticInitializer =
    inherit GDGameStaticInitializer
    [<DefaultValue(false)>] val mutable platformGameInitialized : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not J2MEGDGameStaticInitializer.jclinitDone then
            J2MEGDGameStaticInitializer.jclinitDone <- true
            J2MEGDGameStaticInitializer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (resourceInitializationArray: ResourceInitialization[], portion: int) =
        { inherit GDGameStaticInitializer(resourceInitializationArray, portion) }
    
    override this.initKey(portion: int) : unit =
        base.initKey(portion)
        ()
    
    override this.init(abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, level: int) : unit =
        let mutable jflow = 0
        base.init(abeClientInformation, commandListener, level)
        if this.isPlatformGameInitialized() then
            jflow <- 1
        if jflow = 0 then
            this.setPlatformGameInitialized(true)
            ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options")
            (new GDGameGameFeatures()).init()
        ()
    
    abstract setPlatformGameInitialized : platformGameInitialized: bool -> unit
    default this.setPlatformGameInitialized(platformGameInitialized: bool) : unit =
        this.platformGameInitialized <- platformGameInitialized
    
    abstract isPlatformGameInitialized : unit -> bool
    default this.isPlatformGameInitialized() : bool =
        this.platformGameInitialized


