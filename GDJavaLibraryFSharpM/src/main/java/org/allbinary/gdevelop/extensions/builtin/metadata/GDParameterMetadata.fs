namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDParameterMetadata =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable supplementaryInformation : string
    [<DefaultValue(false)>] val mutable optional : bool
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable codeOnly : bool
    [<DefaultValue(false)>] val mutable longDescription : string
    [<DefaultValue(false)>] val mutable defaultValue : string
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDParameterMetadata.jclinitDone then
            GDParameterMetadata.jclinitDone <- true
            GDParameterMetadata.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDParameterMetadata() : unit =
        this.longDescription <- StringUtil.getInstance().EMPTY_STRING
        this.defaultValue <- StringUtil.getInstance().EMPTY_STRING
        this.name <- StringUtil.getInstance().EMPTY_STRING
        ()
    
    new (type_: string, supplementaryInformation: string, optional: bool, description: string, codeOnly: bool) as this =
        {  }
        then
            this.jfields_GDParameterMetadata()
            this.jctor1(type_, supplementaryInformation, optional, description, codeOnly)
    member this.jctor1(type_: string, supplementaryInformation: string, optional: bool, description: string, codeOnly: bool) : unit =
        this.type_ <- type_
        this.supplementaryInformation <- supplementaryInformation
        this.optional <- optional
        this.description <- description
        this.codeOnly <- codeOnly
        ()
    
    abstract setLongDescription : longDescription: string -> GDParameterMetadata
    default this.setLongDescription(longDescription: string) : GDParameterMetadata =
        this.longDescription <- longDescription
        this
    
    abstract setDefaultValue : defaultValue: string -> GDParameterMetadata
    default this.setDefaultValue(defaultValue: string) : GDParameterMetadata =
        this.defaultValue <- defaultValue
        this


