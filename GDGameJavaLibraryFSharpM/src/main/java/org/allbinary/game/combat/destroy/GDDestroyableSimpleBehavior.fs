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
type GDDestroyableSimpleBehavior =
    inherit DestroyableSimpleBehavior
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDestroyableSimpleBehavior.jclinitDone then
            GDDestroyableSimpleBehavior.jclinitDone <- true
            GDDestroyableSimpleBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDDestroyableSimpleBehavior() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    new (ownerLayer: CollidableCompositeLayer) as this =
        { inherit DestroyableSimpleBehavior(ownerLayer) }
        then
            this.jfields_GDDestroyableSimpleBehavior()
    
    override this.setDestroyed(destroyed: bool) : unit =
        base.setDestroyed(destroyed)
        ()


