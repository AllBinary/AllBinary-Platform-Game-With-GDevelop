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
type BaseGDNodeStats =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not BaseGDNodeStats.jclinitDone then
            BaseGDNodeStats.jclinitDone <- true
            BaseGDNodeStats.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()
    
    abstract push : index: int * name: int -> unit
    default this.push(index: int, name: int) : unit =
        ()
    
    abstract log : stringBuilder: StringMaker * anyType: obj -> unit
    default this.log(stringBuilder: StringMaker, anyType: obj) : unit =
        ()


