namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDEventFactory =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDEventFactory
    static member instance with get() : GDEventFactory = (GDEventFactory.jclinit(); GDEventFactory.jcell_instance) and set (jvalue: GDEventFactory) = (GDEventFactory.jclinit(); GDEventFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEventFactory.jclinitDone then
            GDEventFactory.jclinitDone <- true
            GDEventFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDEventFactory.jcell_instance <- (new GDEventFactory())
        ()
    new () =
        {  }
    
    static member getInstance() : GDEventFactory =
        GDEventFactory.instance
    
    abstract create : jsonObject: JSONObject -> GDEvent
    default this.create(jsonObject: JSONObject) : GDEvent =
        let mutable jflow = 0
        let mutable jret : GDEvent = Unchecked.defaultof<GDEvent>
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable eventTypeFactory : GDEventTypeFactory = GDEventTypeFactory.getInstance()
        let mutable type_ : string = jsonObject.getString(gdProjectStrings.TYPE)
        type_ <- eventTypeFactory.get(type_)
        if (JR.sameString(type_, eventTypeFactory.COMMENT)) then
            jret <- (new GDCommentEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.FOR_EACH)) then
            jret <- (new GDForEachEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.FOR_EACH_CHILD)) then
            jret <- (new GDForEachChildVariableEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.GROUP)) then
            jret <- (new GDGroupEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.LINK)) then
            jret <- (new GDLinkEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.REPEAT)) then
            jret <- (new GDRepeatEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.STANDARD)) then
            jret <- (new GDStandardEvent(type_, jsonObject))
            jflow <- 1
        elif (JR.sameString(type_, eventTypeFactory.WHILE)) then
            jret <- (new GDWhileEvent(type_, jsonObject))
            jflow <- 1
        if jflow = 0 then
            jret <- GDEvent.NULL_GDEVENT
            jflow <- 1
        jret


