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
type CallCountGDNodeStats =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable TOTAL_CALLS : string
    [<DefaultValue(false)>] val mutable SIZE : int
    [<DefaultValue(false)>] val mutable totalCalls : int64[][]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not CallCountGDNodeStats.jclinitDone then
            CallCountGDNodeStats.jclinitDone <- true
            CallCountGDNodeStats.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_CallCountGDNodeStats()
    member this.jfields_CallCountGDNodeStats() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.TOTAL_CALLS <- "total calls: "
        this.SIZE <- 16
        this.totalCalls <- (JR.newArray2<int64>(this.SIZE, 15000))
        ()
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        let mutable index2 : int = 0
        while index2 < this.SIZE do
            let mutable index : int = 0
            while index < 15000 do
                this.totalCalls.[index2].[index] <- 0L
                index <- index + 1
            index2 <- index2 + 1
    
    abstract push : index: int * name: int -> unit
    default this.push(index: int, name: int) : unit =
        this.totalCalls.[index].[name] <- this.totalCalls.[index].[name] + 1L
    
    abstract log : stringBuilder: StringMaker -> unit
    default this.log(stringBuilder: StringMaker) : unit =
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        ignore (stringBuilder.delete(0, stringBuilder.length()))
        ignore (stringBuilder.append(this.TOTAL_CALLS))
        let mutable index : int = 0
        while index < this.SIZE do
            let mutable index2 : int = 0
            while index2 < 15000 do
                if this.totalCalls.[index].[index2] > int64 (20L) then
                    ignore (stringBuilder.appendint(index))
                    ignore (stringBuilder.append(commonSeps.COLON))
                    ignore (stringBuilder.appendint(index2))
                    ignore (stringBuilder.append(commonSeps.COLON))
                    ignore (stringBuilder.appendlong(this.totalCalls.[index].[index2]))
                index2 <- index2 + 1
            index <- index + 1
        ignore (stringBuilder.append(commonSeps.NEW_LINE))
        if stringBuilder.length() > (JString.length(this.TOTAL_CALLS) + 1) then
            this.logUtil.putF(stringBuilder.ToString(), this, commonStrings.PROCESS)


