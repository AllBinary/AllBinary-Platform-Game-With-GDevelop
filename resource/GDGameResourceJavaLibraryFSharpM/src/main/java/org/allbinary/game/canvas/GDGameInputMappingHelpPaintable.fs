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
type GDGameInputMappingHelpPaintable =
    inherit InputMappingHelpPaintable
    [<DefaultValue(false)>] static val mutable private jcell_SINGLETON : HelpPaintable
    static member SINGLETON with get() : HelpPaintable = (GDGameInputMappingHelpPaintable.jclinit(); GDGameInputMappingHelpPaintable.jcell_SINGLETON) and set (jvalue: HelpPaintable) = (GDGameInputMappingHelpPaintable.jclinit(); GDGameInputMappingHelpPaintable.jcell_SINGLETON <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameInputMappingHelpPaintable.jclinitDone then
            GDGameInputMappingHelpPaintable.jclinitDone <- true
            GDGameInputMappingHelpPaintable.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameInputMappingHelpPaintable.jcell_SINGLETON <- (new GDGameInputMappingHelpPaintable())
        ()
    
    static member getInstance() : HelpPaintable =
        GDGameInputMappingHelpPaintable.SINGLETON
    
    new () =
        { inherit InputMappingHelpPaintable(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW) }
    
    abstract paintXY : graphics: Graphics * x: int * y: int -> unit
    default this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        ()
    
    abstract paintThreedXYZ : graphics: Graphics * x: int * y: int * z: int -> unit
    default this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        ()
    
    abstract nextFrame : unit -> unit
    default this.nextFrame() : unit =
        ()
    interface AnimationInterface with
        member this.nextFrame() : unit = this.nextFrame()
        member this.paintThreedXYZ(jp0: Graphics, jp1: int, jp2: int, jp3: int) : unit = this.paintThreedXYZ(jp0, jp1, jp2, jp3)
    interface LocationPaintableInterface with
        member this.paintXY(jp0: Graphics, jp1: int, jp2: int) : unit = this.paintXY(jp0, jp1, jp2)


