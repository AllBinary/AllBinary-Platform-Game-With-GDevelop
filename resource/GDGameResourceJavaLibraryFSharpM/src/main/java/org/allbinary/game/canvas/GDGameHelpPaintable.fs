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
type GDGameHelpPaintable =
    inherit HelpPaintable
    [<DefaultValue(false)>] static val mutable private jcell_SINGLETON : HelpPaintable
    static member SINGLETON with get() : HelpPaintable = (GDGameHelpPaintable.jclinit(); GDGameHelpPaintable.jcell_SINGLETON) and set (jvalue: HelpPaintable) = (GDGameHelpPaintable.jclinit(); GDGameHelpPaintable.jcell_SINGLETON <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameHelpPaintable.jclinitDone then
            GDGameHelpPaintable.jclinitDone <- true
            GDGameHelpPaintable.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameHelpPaintable.jcell_SINGLETON <- (new GDGameHelpPaintable())
        ()
    
    static member getInstance() : HelpPaintable =
        GDGameHelpPaintable.SINGLETON
    
    new () as this =
        { inherit HelpPaintable("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED) }
        then
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.setInputInfoP(([| "Line 1"; "Line 2" |] : string[]))
        ()


