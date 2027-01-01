namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDEventTypeFactory =
    [<DefaultValue(false)>] val mutable COMMENT : string
    [<DefaultValue(false)>] val mutable FOR_EACH : string
    [<DefaultValue(false)>] val mutable FOR_EACH_CHILD : string
    [<DefaultValue(false)>] val mutable GROUP : string
    [<DefaultValue(false)>] val mutable LINK : string
    [<DefaultValue(false)>] val mutable REPEAT : string
    [<DefaultValue(false)>] val mutable STANDARD : string
    [<DefaultValue(false)>] val mutable WHILE : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDEventTypeFactory
    static member instance with get() : GDEventTypeFactory = (GDEventTypeFactory.jclinit(); GDEventTypeFactory.jcell_instance) and set (jvalue: GDEventTypeFactory) = (GDEventTypeFactory.jclinit(); GDEventTypeFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEventTypeFactory.jclinitDone then GDEventTypeFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDEventTypeFactory.jclinitDone <- true
        try GDEventTypeFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDEventTypeFactory.jcell_instance <- (new GDEventTypeFactory())
        ()
    new () as this =
        GDEventTypeFactory.jclinit()
        {  }
        then
            this.jfields_GDEventTypeFactory()
    member this.jfields_GDEventTypeFactory() : unit =
        this.COMMENT <- "BuiltinCommonInstructions::Comment"
        this.FOR_EACH <- "BuiltinCommonInstructions::ForEach"
        this.FOR_EACH_CHILD <- "BuiltinCommonInstructions::ForEachChild"
        this.GROUP <- "BuiltinCommonInstructions::Group"
        this.LINK <- "BuiltinCommonInstructions::Link"
        this.REPEAT <- "BuiltinCommonInstructions::Repeat"
        this.STANDARD <- "BuiltinCommonInstructions::Standard"
        this.WHILE <- "BuiltinCommonInstructions::While"
        ()
    
    static member getInstance() : GDEventTypeFactory =
        GDEventTypeFactory.jclinit()
        GDEventTypeFactory.instance
    
    abstract get : type_: string -> string
    default this.get(type_: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.compareTo(type_, this.COMMENT) = 0 then
            jret <- this.COMMENT
            jflow <- 1
        elif JString.compareTo(type_, this.FOR_EACH) = 0 then
            jret <- this.FOR_EACH
            jflow <- 1
        elif JString.equals(this.FOR_EACH_CHILD, type_) || JString.equals("BuiltinCommonInstructions::ForEachChildVariable", type_) then
            jret <- this.FOR_EACH_CHILD
            jflow <- 1
        elif JString.compareTo(type_, this.GROUP) = 0 then
            jret <- this.GROUP
            jflow <- 1
        elif JString.compareTo(type_, this.LINK) = 0 then
            jret <- this.LINK
            jflow <- 1
        elif JString.compareTo(type_, this.REPEAT) = 0 then
            jret <- this.REPEAT
            jflow <- 1
        elif JString.compareTo(type_, this.STANDARD) = 0 then
            jret <- this.STANDARD
            jflow <- 1
        elif JString.compareTo(type_, this.WHILE) = 0 then
            jret <- this.WHILE
            jflow <- 1
        if jflow = 0 then
            jret <- StringUtil.getInstance().NULL_STRING
            jflow <- 1
        jret


