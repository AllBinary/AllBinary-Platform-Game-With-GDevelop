namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDExpressionMetadata =
    [<DefaultValue(false)>] val mutable stringUtil : StringUtil
    [<DefaultValue(false)>] val mutable parameterFactory : GDParameterFactory
    [<DefaultValue(false)>] val mutable returnType : string
    [<DefaultValue(false)>] val mutable fullname : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable group : string
    [<DefaultValue(false)>] val mutable smallIconFilename : string
    [<DefaultValue(false)>] val mutable extensionNamespace : string
    [<DefaultValue(false)>] val mutable isPrivate : bool
    [<DefaultValue(false)>] val mutable parameterMetadataList : BasicArrayList
    [<DefaultValue(false)>] val mutable shown : bool
    [<DefaultValue(false)>] val mutable helpPath : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExpressionMetadata.jclinitDone then
            GDExpressionMetadata.jclinitDone <- true
            GDExpressionMetadata.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDExpressionMetadata() : unit =
        this.stringUtil <- StringUtil.getInstance()
        this.parameterFactory <- GDParameterFactory.getInstance()
        this.parameterMetadataList <- (new BasicArrayListD())
        this.helpPath <- StringUtil.getInstance().EMPTY_STRING
        ()
    
    new (returnType: string, extensionNamespace: string, name: string, fullname: string, description: string, group: string, smallicon: string) as this =
        {  }
        then
            this.jfields_GDExpressionMetadata()
            this.jctor1(returnType, extensionNamespace, name, fullname, description, group, smallicon)
    member this.jctor1(returnType: string, extensionNamespace: string, name: string, fullname: string, description: string, group: string, smallicon: string) : unit =
        this.returnType <- returnType
        this.extensionNamespace <- extensionNamespace
        this.fullname <- fullname
        this.description <- description
        this.group <- group
        this.shown <- true
        this.smallIconFilename <- smallicon
        this.isPrivate <- false
        ()
    
    abstract addParameter : type_: string * description: string * optionalObjectType: string * parameterIsOptional: bool -> GDExpressionMetadata
    default this.addParameter(type_: string, description: string, optionalObjectType: string, parameterIsOptional: bool) : GDExpressionMetadata =
        let mutable supplementaryInformation : string = (if (this.parameterFactory.isObject(type_) || this.parameterFactory.isBehavior(type_)) then ((if JString.isEmpty(optionalObjectType) then this.stringUtil.EMPTY_STRING else JR.nn(this.extensionNamespace) + JR.nn(optionalObjectType))) else optionalObjectType)
        let mutable parameterMetadata : GDParameterMetadata = (new GDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false))
        ignore (this.parameterMetadataList.add(parameterMetadata))
        this
    
    abstract addCodeOnlyParameter : type_: string * supplementaryInformation: string -> GDExpressionMetadata
    default this.addCodeOnlyParameter(type_: string, supplementaryInformation: string) : GDExpressionMetadata =
        let mutable parameterMetadata : GDParameterMetadata = (new GDParameterMetadata(type_, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true))
        ignore (this.parameterMetadataList.add(parameterMetadata))
        this
    
    abstract setHidden : unit -> GDExpressionMetadata
    default this.setHidden() : GDExpressionMetadata =
        this.shown <- false
        this


