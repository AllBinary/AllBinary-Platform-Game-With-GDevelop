/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata


/**  *  * @author User  */
class GDMultipleInstructionMetadata(param_expression : GDExpressionMetadata, param_conditionInstructionMetadata : GDInstructionMetadata, param_actionInstructionMetadata : GDInstructionMetadata) {

    var expression : GDExpressionMetadata = scala.compiletime.uninitialized

    var conditionInstructionMetadata : GDInstructionMetadata = scala.compiletime.uninitialized

    var actionInstructionMetadata : GDInstructionMetadata = scala.compiletime.uninitialized

    //Constructor
    {
        val expression : GDExpressionMetadata = param_expression
        val conditionInstructionMetadata : GDInstructionMetadata = param_conditionInstructionMetadata
        val actionInstructionMetadata : GDInstructionMetadata = param_actionInstructionMetadata
        this.expression = expression
        this.conditionInstructionMetadata = conditionInstructionMetadata
        this.actionInstructionMetadata = actionInstructionMetadata
    }

    def addParameter(`type` : String, label : String, optionalObjectType : String, parameterIsOptional : Boolean) : GDMultipleInstructionMetadata = {
        //        {
        this.expression.addParameter(`type`, label, optionalObjectType, parameterIsOptional)
        //        {
        this.conditionInstructionMetadata.addParameter(`type`, label, optionalObjectType, parameterIsOptional)
        //        {
        this.actionInstructionMetadata.addParameter(`type`, label, optionalObjectType, parameterIsOptional)
        //        }
        return this
    }

    def useStandardParameters(`type` : String) : GDMultipleInstructionMetadata = {
        //        if (this.conditionInstructionMetadata != null) {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(`type`)
        //        if (this.actionInstructionMetadata != null) {
        this.actionInstructionMetadata.useStandardOperatorParameters(`type`)
        //        }
        return this
    }

}

object GDMultipleInstructionMetadata {
}


