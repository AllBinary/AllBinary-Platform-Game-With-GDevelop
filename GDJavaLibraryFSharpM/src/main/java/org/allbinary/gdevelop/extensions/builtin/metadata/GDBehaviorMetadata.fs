namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDBehaviorMetadata =
    [<DefaultValue(false)>] val mutable commonSeps : CommonSeps
    [<DefaultValue(false)>] val mutable parameterFactory : GDParameterFactory
    [<DefaultValue(false)>] val mutable extensionNamespace : string
    [<DefaultValue(false)>] val mutable aname : string
    [<DefaultValue(false)>] val mutable fullname : string
    [<DefaultValue(false)>] val mutable defaultName : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable group : string
    [<DefaultValue(false)>] val mutable icon24x24 : string
    [<DefaultValue(false)>] val mutable className : string
    [<DefaultValue(false)>] val mutable behavior : GDProjectBehavior
    [<DefaultValue(false)>] val mutable behaviorsSharedData : GDProjectBehaviorsSharedData
    [<DefaultValue(false)>] val mutable conditionInstructionMetadataList : BasicArrayList
    [<DefaultValue(false)>] val mutable actionInstructionMetadataList : BasicArrayList
    [<DefaultValue(false)>] val mutable nameToConditionInstructionMetadataMap : ABHashMap
    [<DefaultValue(false)>] val mutable nameToActionInstructionMetadataMap : ABHashMap
    [<DefaultValue(false)>] val mutable nameToExpressionMetadataMap : ABHashMap
    [<DefaultValue(false)>] val mutable nameToStrExpressionMetadataMap : ABHashMap
    static member RETURN_ : string = "Return "
    static member COMPARE_ : string = "Compare "
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDBehaviorMetadata.jclinitDone then
            GDBehaviorMetadata.jclinitDone <- true
            GDBehaviorMetadata.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDBehaviorMetadata() : unit =
        this.commonSeps <- CommonSeps.getInstance()
        this.parameterFactory <- GDParameterFactory.getInstance()
        this.conditionInstructionMetadataList <- (new BasicArrayListD())
        this.actionInstructionMetadataList <- (new BasicArrayListD())
        this.nameToConditionInstructionMetadataMap <- (new ABHashMap())
        this.nameToActionInstructionMetadataMap <- (new ABHashMap())
        this.nameToExpressionMetadataMap <- (new ABHashMap())
        this.nameToStrExpressionMetadataMap <- (new ABHashMap())
        ()
    
    new (extensionNamespace: string, name: string, fullname: string, defaultName: string, description: string, group: string, icon24x24: string, className: string, behavior: GDProjectBehavior, behaviorsSharedData: GDProjectBehaviorsSharedData) as this =
        {  }
        then
            this.jfields_GDBehaviorMetadata()
            this.jctor1(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData)
    member this.jctor1(extensionNamespace: string, name: string, fullname: string, defaultName: string, description: string, group: string, icon24x24: string, className: string, behavior: GDProjectBehavior, behaviorsSharedData: GDProjectBehaviorsSharedData) : unit =
        this.extensionNamespace <- extensionNamespace
        this.aname <- name
        this.fullname <- fullname
        this.defaultName <- defaultName
        this.description <- description
        this.group <- group
        this.icon24x24 <- icon24x24
        this.className <- className
        this.behavior <- behavior
        this.behaviorsSharedData <- behaviorsSharedData
        ()
    
    abstract addCondition : name: string * fullname: string * description: string * sentence: string * group: string * icon: string * smallicon: string -> GDInstructionMetadata
    default this.addCondition(name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallicon: string) : GDInstructionMetadata =
        let mutable nameWithNamespace : string = (if JString.isEmpty(this.extensionNamespace) then name else JR.nn(this.extensionNamespace) + JR.nn(name))
        let mutable instructionMetadata : GDInstructionMetadata = (new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon))
        ignore (this.conditionInstructionMetadataList.add(instructionMetadata))
        instructionMetadata
    
    abstract addAction : name: string * fullname: string * description: string * sentence: string * group: string * icon: string * smallicon: string -> GDInstructionMetadata
    default this.addAction(name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallicon: string) : GDInstructionMetadata =
        let mutable nameWithNamespace : string = (if JString.isEmpty(this.extensionNamespace) then name else JR.nn(this.extensionNamespace) + JR.nn(name))
        let mutable instructionMetadata : GDInstructionMetadata = (new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon))
        ignore (this.actionInstructionMetadataList.add(instructionMetadata))
        instructionMetadata
    
    abstract addScopedCondition : name: string * fullname: string * description: string * sentence: string * group: string * icon: string * smallicon: string -> GDInstructionMetadata
    default this.addScopedCondition(name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallicon: string) : GDInstructionMetadata =
        let mutable nameWithNamespace : string = (new StringBuilder()).append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).ToString()
        let mutable instructionMetadata : GDInstructionMetadata = (new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon))
        ignore (this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata))
        instructionMetadata
    
    abstract addScopedAction : name: string * fullname: string * description: string * sentence: string * group: string * icon: string * smallicon: string -> GDInstructionMetadata
    default this.addScopedAction(name: string, fullname: string, description: string, sentence: string, group: string, icon: string, smallicon: string) : GDInstructionMetadata =
        let mutable nameWithNamespace : string = (new StringBuilder()).append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).ToString()
        let mutable instructionMetadata : GDInstructionMetadata = (new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon))
        ignore (this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata))
        instructionMetadata
    
    abstract addExpression : name: string * fullname: string * description: string * group: string * smallicon: string -> GDExpressionMetadata
    default this.addExpression(name: string, fullname: string, description: string, group: string, smallicon: string) : GDExpressionMetadata =
        let mutable expressionMetadata : GDExpressionMetadata = (new GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon))
        ignore (this.nameToExpressionMetadataMap.put(name, expressionMetadata))
        expressionMetadata
    
    abstract addStrExpression : name: string * fullname: string * description: string * group: string * smallicon: string -> GDExpressionMetadata
    default this.addStrExpression(name: string, fullname: string, description: string, group: string, smallicon: string) : GDExpressionMetadata =
        let mutable expressionMetadata : GDExpressionMetadata = (new GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon))
        ignore (this.nameToStrExpressionMetadataMap.put(name, expressionMetadata))
        expressionMetadata
    
    abstract addExpressionAndConditionAndAction : type_: string * name: string * fullname: string * descriptionSubject: string * sentenceName: string * group: string * icon: string -> GDMultipleInstructionMetadata
    default this.addExpressionAndConditionAndAction(type_: string, name: string, fullname: string, descriptionSubject: string, sentenceName: string, group: string, icon: string) : GDMultipleInstructionMetadata =
        let mutable expression : GDExpressionMetadata = (if ((JR.sameString(type_, this.parameterFactory.NUMBER))) then this.addExpression(name, fullname, (new StringBuilder()).append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), group, icon) else this.addStrExpression(name, fullname, (new StringBuilder()).append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), group, icon))
        let mutable conditionInstructionMetadata : GDInstructionMetadata = this.addScopedCondition(name, fullname, (new StringBuilder()).append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), sentenceName, group, icon, icon)
        let mutable actionInstructionMetadata : GDInstructionMetadata = this.addScopedAction((JR.nn("Set") + JR.nn(name)), fullname, (new StringBuilder()).append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), sentenceName, group, icon, icon)
        (new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata))
    
    member this.getName() : string =
        this.behavior.type_


