namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
type GDSliderAnimationBehavior =
    inherit GDItemAnimationBehavior
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSliderAnimationBehavior.jclinitDone then
            GDSliderAnimationBehavior.jclinitDone <- true
            GDSliderAnimationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        { inherit GDItemAnimationBehavior() }
    
    override this.init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[]) : IndexedAnimation[] =
        raise ((new JRuntimeException()))
    
    override this.setAnimationArray(animationArray: IndexedAnimation[]) : unit =
        ()
    
    abstract setValue : value: int -> unit
    default this.setValue(value: int) : unit =
        ()
    
    override this.add(gameLayer: GDGameLayer) : unit =
        ()
    
    abstract itemStateChanged : gameLayerAsItem: GDGameLayer -> unit
    default this.itemStateChanged(gameLayerAsItem: GDGameLayer) : unit =
        ()
    
    abstract Value : unit -> int
    default this.Value() : int =
        raise ((new JRuntimeException()))
    interface GDGameLayerItemStateListener with
        member this.itemStateChanged(jp0: GDGameLayer) : unit = this.itemStateChanged(jp0)


