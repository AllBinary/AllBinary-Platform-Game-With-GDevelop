namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDWhileEvent =
    inherit GDStandardEvent
    [<DefaultValue(false)>] val mutable whileConditionInstructionList : BasicArrayList
    [<DefaultValue(false)>] val mutable infiniteLoopWarning : bool
    [<DefaultValue(false)>] val mutable justCreatedByTheUser : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWhileEvent.jclinitDone then
            GDWhileEvent.jclinitDone <- true
            GDWhileEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDWhileEvent() : unit =
        this.whileConditionInstructionList <- (new BasicArrayListD())
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDStandardEvent(type_, jsonObject) }
        then
            this.jfields_GDWhileEvent()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.justCreatedByTheUser <- false
        this.infiniteLoopWarning <- jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        let mutable whileConditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS)
        let mutable size : int = whileConditionJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- whileConditionJSONArray.getJSONObject(index)
            ignore (this.whileConditionInstructionList.add((new GDInstruction(nextJSONObject))))
            index <- index + 1
        ()


