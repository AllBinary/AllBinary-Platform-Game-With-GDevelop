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
type GDGlobals =
    [<DefaultValue(false)>] val mutable nullUtil : NullUtil
    [<DefaultValue(false)>] val mutable arrayUtil : ArrayUtil
    [<DefaultValue(false)>] val mutable groupFactory : GroupFactory
    [<DefaultValue(false)>] val mutable commonStrings : CommonStrings
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobals.jclinitDone then
            GDGlobals.jclinitDone <- true
            GDGlobals.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDGlobals()
    member this.jfields_GDGlobals() : unit =
        this.nullUtil <- NullUtil.getInstance()
        this.arrayUtil <- ArrayUtil.getInstance()
        this.groupFactory <- GroupFactory.getInstance()
        this.commonStrings <- CommonStrings.getInstance()
        ()


