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
type CallStackGDNodeStats =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable SIZE : int
    [<DefaultValue(false)>] val mutable callStack : int[][]
    [<DefaultValue(false)>] val mutable total : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not CallStackGDNodeStats.jclinitDone then
            CallStackGDNodeStats.jclinitDone <- true
            CallStackGDNodeStats.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_CallStackGDNodeStats()
    member this.jfields_CallStackGDNodeStats() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.SIZE <- 16
        this.callStack <- (JR.newArray2<int>(this.SIZE, 6000))
        this.total <- 0
        ()
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        let mutable index2 : int = 0
        while index2 < this.SIZE do
            let mutable index : int = 0
            while index < this.total do
                this.callStack.[index2].[index] <- 0
                index <- index + 1
            index2 <- index2 + 1
        this.total <- 0
    
    abstract push : index: int * name: int -> unit
    default this.push(index: int, name: int) : unit =
        this.callStack.[index].[(let jt = this.total in this.total <- this.total + 1; jt)] <- name
    
    abstract log : stringBuilder: StringMaker * anyType: obj -> unit
    default this.log(stringBuilder: StringMaker, anyType: obj) : unit =
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        ignore (stringBuilder.delete(0, stringBuilder.length()))
        let mutable index2 : int = 0
        while index2 < this.total do
            let mutable index : int = 0
            while index < this.SIZE do
                if this.callStack.[index].[index2] <> 0 then
                    ignore (stringBuilder.appendint(index2))
                    ignore (stringBuilder.append(commonSeps.COLON))
                    ignore (stringBuilder.appendint(index))
                    ignore (stringBuilder.append(commonSeps.COLON))
                    ignore (stringBuilder.appendint(this.callStack.[index].[index2]))
                    ignore (stringBuilder.append(commonSeps.SEMICOLON))
                    if stringBuilder.length() > 256 then
                        this.logUtil.putF(stringBuilder.ToString(), anyType, commonStrings.PROCESS)
                        ignore (stringBuilder.delete(0, stringBuilder.length()))
                index <- index + 1
            index2 <- index2 + 1
        if stringBuilder.length() > 0 then
            this.logUtil.putF(stringBuilder.ToString(), anyType, commonStrings.PROCESS)


