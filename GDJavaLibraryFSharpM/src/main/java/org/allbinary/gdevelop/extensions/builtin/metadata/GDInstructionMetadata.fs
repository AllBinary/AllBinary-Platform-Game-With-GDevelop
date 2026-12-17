namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDInstructionMetadata =
    [<DefaultValue(false)>] val mutable parameterFactory : GDParameterFactory
    [<DefaultValue(false)>] val mutable commonSeps : CommonSeps
    [<DefaultValue(false)>] val mutable stringUtil : StringUtil
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable fullname : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable sentence : string
    [<DefaultValue(false)>] val mutable group : string
    [<DefaultValue(false)>] val mutable icon : string
    [<DefaultValue(false)>] val mutable smallIcon : string
    [<DefaultValue(false)>] val mutable extensionNamespace : string
    [<DefaultValue(false)>] val mutable helpPath : string
    [<DefaultValue(false)>] val mutable canHaveSubInstructions : bool
    [<DefaultValue(false)>] val mutable isPrivate : bool
    [<DefaultValue(false)>] val mutable objectInstruction : bool
    [<DefaultValue(false)>] val mutable behaviorInstruction : bool
    [<DefaultValue(false)>] val mutable codeExtraInformation : GDExtraInformation
    [<DefaultValue(false)>] val mutable parameterList : BasicArrayList
    [<DefaultValue(false)>] val mutable hidden : bool
    [<DefaultValue(false)>] val mutable usageComplexity : int
    static member _PARAM : string = "_PARAM"
    static member _OF_PARAM0_ : string = " of _PARAM0_ "
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstructionMetadata.jclinitDone then
            GDInstructionMetadata.jclinitDone <- true
            GDInstructionMetadata.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDInstructionMetadata() : unit =
        this.parameterFactory <- GDParameterFactory.getInstance()
        this.commonSeps <- CommonSeps.getInstance()
        this.stringUtil <- StringUtil.getInstance()
        this.codeExtraInformation <- (new GDExtraInformation())
        this.parameterList <- (new BasicArrayListD())
        this.usageComplexity <- 5
        ()
    
    new (extensionNamespace: string, name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallIcon: string) as this =
        {  }
        then
            this.jfields_GDInstructionMetadata()
            this.jctor1(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
    member this.jctor1(extensionNamespace: string, name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallIcon: string) : unit =
        this.extensionNamespace <- extensionNamespace
        this.name <- name
        this.fullname <- fullname
        this.description <- description
        this.sentence <- sentence
        this.group <- group
        this.icon <- icon
        this.smallIcon <- smallIcon
        this.helpPath <- this.stringUtil.EMPTY_STRING
        this.canHaveSubInstructions <- false
        this.hidden <- false
        this.isPrivate <- false
        this.objectInstruction <- false
        this.behaviorInstruction <- false
        ()
    
    abstract addParameter : type_: string * description: string * optionalObjectType: string * parameterIsOptional: bool -> GDInstructionMetadata
    default this.addParameter(type_: string, description: string, optionalObjectType: string, parameterIsOptional: bool) : GDInstructionMetadata =
        let mutable supplementaryInformation : string = (if (this.parameterFactory.isObject(type_) || this.parameterFactory.isBehavior(type_)) then ((if JString.isEmpty(optionalObjectType) then this.stringUtil.EMPTY_STRING else JR.nn(this.extensionNamespace) + JR.nn(optionalObjectType))) else optionalObjectType)
        let mutable parameterMetadata : GDParameterMetadata = (new GDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false))
        ignore (this.parameterList.add(parameterMetadata))
        this
    
    abstract addCodeOnlyParameter : type_: string * supplementaryInformation: string -> GDInstructionMetadata
    default this.addCodeOnlyParameter(type_: string, supplementaryInformation: string) : GDInstructionMetadata =
        let mutable parameterMetadata : GDParameterMetadata = (new GDParameterMetadata(type_, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false))
        ignore (this.parameterList.add(parameterMetadata))
        this
    
    abstract useStandardRelationalOperatorParameters : type_: string -> GDInstructionMetadata
    default this.useStandardRelationalOperatorParameters(type_: string) : GDInstructionMetadata =
        this.codeExtraInformation.setManipulatedType(type_)
        ignore (this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false))
        ignore (this.addParameter((if (JR.sameString(type_, this.parameterFactory.NUMBER)) then this.parameterFactory.EXPRESSION else type_), "Value to compare", StringUtil.getInstance().NULL_STRING, false))
        let mutable operatorParamIndex : int = this.parameterList.size() - 2
        let mutable valueParamIndex : int = this.parameterList.size() - 1
        if this.objectInstruction || this.behaviorInstruction then
            let mutable stringBuilder : StringBuilder = (new StringBuilder())
            ignore (stringBuilder.append(this.sentence))
            ignore (stringBuilder.append(GDInstructionMetadata._OF_PARAM0_))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(operatorParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            ignore (stringBuilder.append(this.commonSeps.SPACE))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(valueParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            this.sentence <- stringBuilder.ToString()
        else
            let mutable stringBuilder : StringBuilder = (new StringBuilder())
            ignore (stringBuilder.append(this.sentence))
            ignore (stringBuilder.append(this.commonSeps.SPACE))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(operatorParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            ignore (stringBuilder.append(this.commonSeps.SPACE))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(valueParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            this.sentence <- stringBuilder.ToString()
        this
    
    abstract setParameterLongDescription : longDescription: string -> GDInstructionMetadata
    default this.setParameterLongDescription(longDescription: string) : GDInstructionMetadata =
        if this.parameterList.size() > 0 then
            let mutable gdParameterMetadata : GDParameterMetadata = (box (this.parameterList.get((this.parameterList.size() - 1))) :?> GDParameterMetadata)
            ignore (gdParameterMetadata.setLongDescription(longDescription))
        this
    
    abstract setDefaultValue : defaultValue: string -> GDInstructionMetadata
    default this.setDefaultValue(defaultValue: string) : GDInstructionMetadata =
        if this.parameterList.size() > 0 then
            let mutable gdParameterMetadata : GDParameterMetadata = (box (this.parameterList.get((this.parameterList.size() - 1))) :?> GDParameterMetadata)
            ignore (gdParameterMetadata.setDefaultValue(defaultValue))
        this
    
    abstract setHidden : unit -> GDInstructionMetadata
    default this.setHidden() : GDInstructionMetadata =
        this.hidden <- true
        this
    
    abstract useStandardOperatorParameters : type_: string -> GDInstructionMetadata
    default this.useStandardOperatorParameters(type_: string) : GDInstructionMetadata =
        this.codeExtraInformation.setManipulatedType(type_)
        ignore (this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false))
        ignore (this.addParameter((if (JR.sameString(type_, this.parameterFactory.NUMBER)) then this.parameterFactory.EXPRESSION else type_), "Value", StringUtil.getInstance().NULL_STRING, false))
        let mutable operatorParamIndex : int = this.parameterList.size() - 2
        let mutable valueParamIndex : int = this.parameterList.size() - 1
        if this.objectInstruction || this.behaviorInstruction then
            let mutable stringBuilder : StringBuilder = (new StringBuilder())
            ignore (stringBuilder.append("Change "))
            ignore (stringBuilder.append(this.sentence))
            ignore (stringBuilder.append(" of _PARAM0_: "))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(operatorParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            ignore (stringBuilder.append(this.commonSeps.SPACE))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(valueParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            this.sentence <- stringBuilder.ToString()
        else
            let mutable stringBuilder : StringBuilder = (new StringBuilder())
            ignore (stringBuilder.append("Change "))
            ignore (stringBuilder.append(this.sentence))
            ignore (stringBuilder.append(": "))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(operatorParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            ignore (stringBuilder.append(this.commonSeps.SPACE))
            ignore (stringBuilder.append(GDInstructionMetadata._PARAM))
            ignore (stringBuilder.append(valueParamIndex))
            ignore (stringBuilder.append(this.commonSeps.UNDERSCORE))
            this.sentence <- stringBuilder.ToString()
        this
    
    abstract markAsSimple : unit -> GDInstructionMetadata
    default this.markAsSimple() : GDInstructionMetadata =
        this.usageComplexity <- 2
        this
    
    abstract markAsAdvanced : unit -> GDInstructionMetadata
    default this.markAsAdvanced() : GDInstructionMetadata =
        this.usageComplexity <- 7
        this
    
    abstract markAsComplex : unit -> GDInstructionMetadata
    default this.markAsComplex() : GDInstructionMetadata =
        this.usageComplexity <- 9
        this


