namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDMultipleInstructionMetadata =
    [<DefaultValue(false)>] val mutable expression : GDExpressionMetadata
    [<DefaultValue(false)>] val mutable conditionInstructionMetadata : GDInstructionMetadata
    [<DefaultValue(false)>] val mutable actionInstructionMetadata : GDInstructionMetadata
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDMultipleInstructionMetadata.jclinitDone then
            GDMultipleInstructionMetadata.jclinitDone <- true
            GDMultipleInstructionMetadata.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (expression: GDExpressionMetadata, conditionInstructionMetadata: GDInstructionMetadata, actionInstructionMetadata: GDInstructionMetadata) as this =
        {  }
        then
            this.jctor1(expression, conditionInstructionMetadata, actionInstructionMetadata)
    member this.jctor1(expression: GDExpressionMetadata, conditionInstructionMetadata: GDInstructionMetadata, actionInstructionMetadata: GDInstructionMetadata) : unit =
        this.expression <- expression
        this.conditionInstructionMetadata <- conditionInstructionMetadata
        this.actionInstructionMetadata <- actionInstructionMetadata
        ()
    
    abstract addParameter : type_: string * label: string * optionalObjectType: string * parameterIsOptional: bool -> GDMultipleInstructionMetadata
    default this.addParameter(type_: string, label: string, optionalObjectType: string, parameterIsOptional: bool) : GDMultipleInstructionMetadata =
        ignore (this.expression.addParameter(type_, label, optionalObjectType, parameterIsOptional))
        ignore (this.conditionInstructionMetadata.addParameter(type_, label, optionalObjectType, parameterIsOptional))
        ignore (this.actionInstructionMetadata.addParameter(type_, label, optionalObjectType, parameterIsOptional))
        this
    
    abstract useStandardParameters : type_: string -> GDMultipleInstructionMetadata
    default this.useStandardParameters(type_: string) : GDMultipleInstructionMetadata =
        ignore (this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type_))
        ignore (this.actionInstructionMetadata.useStandardOperatorParameters(type_))
        this


