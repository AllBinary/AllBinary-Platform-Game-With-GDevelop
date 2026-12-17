namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDTypeFactory =
    [<DefaultValue(false)>] val mutable STRING : string
    [<DefaultValue(false)>] val mutable NUMBER : string
    [<DefaultValue(false)>] val mutable BOOLEAN : string
    [<DefaultValue(false)>] val mutable STRUCTURE : string
    [<DefaultValue(false)>] val mutable ARRAY : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDTypeFactory
    static member instance with get() : GDTypeFactory = (GDTypeFactory.jclinit(); GDTypeFactory.jcell_instance) and set (jvalue: GDTypeFactory) = (GDTypeFactory.jclinit(); GDTypeFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTypeFactory.jclinitDone then
            GDTypeFactory.jclinitDone <- true
            GDTypeFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDTypeFactory.jcell_instance <- (new GDTypeFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDTypeFactory()
    member this.jfields_GDTypeFactory() : unit =
        this.STRING <- "String"
        this.NUMBER <- "Number"
        this.BOOLEAN <- "Boolean"
        this.STRUCTURE <- "Structure"
        this.ARRAY <- "Array"
        ()
    
    static member getInstance() : GDTypeFactory =
        GDTypeFactory.instance
    
    abstract get : type_: string -> string
    default this.get(type_: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.compareTo(this.STRING, type_) = 0 then
            jret <- this.STRING
            jflow <- 1
        elif JString.compareTo(this.NUMBER, type_) = 0 then
            jret <- this.NUMBER
            jflow <- 1
        elif JString.compareTo(this.BOOLEAN, type_) = 0 then
            jret <- this.BOOLEAN
            jflow <- 1
        elif JString.compareTo(this.STRUCTURE, type_) = 0 then
            jret <- this.STRUCTURE
            jflow <- 1
        elif JString.compareTo(this.ARRAY, type_) = 0 then
            jret <- this.ARRAY
            jflow <- 1
        if jflow = 0 then
            jret <- StringUtil.getInstance().NULL_STRING
            jflow <- 1
        jret
    
    abstract isPrimitive : type_: string -> bool
    default this.isPrimitive(type_: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (JR.sameString(this.STRING, type_)) then
            jret <- true
            jflow <- 1
        elif (JR.sameString(this.NUMBER, type_)) then
            jret <- true
            jflow <- 1
        elif (JR.sameString(this.BOOLEAN, type_)) then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret


