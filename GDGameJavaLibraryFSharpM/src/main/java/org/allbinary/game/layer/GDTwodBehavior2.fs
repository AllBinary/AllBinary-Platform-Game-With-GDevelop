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
type GDTwodBehavior2 =
    inherit GDTwodBehavior
    [<DefaultValue(false)>] val mutable rotationRemainder : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTwodBehavior2.jclinitDone then
            GDTwodBehavior2.jclinitDone <- true
            GDTwodBehavior2.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (animationBehavior: GDAnimationBehaviorBase) =
        { inherit GDTwodBehavior(animationBehavior) }


