/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata

import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDInstructionMetadata(param_extensionNamespace : String, param_name : String, param_fullname : String, param_description : String, param_sentence : String, param_group : String, param_icon : String, param_smallIcon : String) {
    import _root_.org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata.{*}

    private val parameterFactory : GDParameterFactory = GDParameterFactory.getInstance()

    private val commonSeps : CommonSeps = CommonSeps.getInstance()

    private val stringUtil : StringUtil = StringUtil.getInstance()

    var name : String = scala.compiletime.uninitialized

    var fullname : String = scala.compiletime.uninitialized

    var description : String = scala.compiletime.uninitialized

    var sentence : String = scala.compiletime.uninitialized

    var group : String = scala.compiletime.uninitialized

    var icon : String = scala.compiletime.uninitialized

    var smallIcon : String = scala.compiletime.uninitialized

    var extensionNamespace : String = scala.compiletime.uninitialized

    var helpPath : String = scala.compiletime.uninitialized

    var canHaveSubInstructions : Boolean = scala.compiletime.uninitialized

    var isPrivate : Boolean = scala.compiletime.uninitialized

    var objectInstruction : Boolean = scala.compiletime.uninitialized

    var behaviorInstruction : Boolean = scala.compiletime.uninitialized

    val codeExtraInformation : GDExtraInformation = new GDExtraInformation()

    val parameterList : BasicArrayList = new BasicArrayListD()

    var hidden : Boolean = scala.compiletime.uninitialized

    var usageComplexity : Int = 5

    //Constructor
    {
        val extensionNamespace : String = param_extensionNamespace
        val name : String = param_name
        val fullname : String = param_fullname
        val description : String = param_description
        val sentence : String = param_sentence
        val group : String = param_group
        val icon : String = param_icon
        val smallIcon : String = param_smallIcon
        this.extensionNamespace = extensionNamespace
        this.name = name
        this.fullname = fullname
        this.description = description
        this.sentence = sentence
        this.group = group
        this.icon = icon
        this.smallIcon = smallIcon
        this.helpPath = this.stringUtil.EMPTY_STRING
        this.canHaveSubInstructions = false
        this.hidden = false
        this.isPrivate = false
        this.objectInstruction = false
        this.behaviorInstruction = false
    }

    def addParameter(`type` : String, description : String, optionalObjectType : String, parameterIsOptional : Boolean) : GDInstructionMetadata = {
        val supplementaryInformation : String = (if ((this.parameterFactory.isObject(`type`) || this.parameterFactory.isBehavior(`type`))) ((if (optionalObjectType.isEmpty()) this.stringUtil.EMPTY_STRING else this.extensionNamespace + optionalObjectType)) else optionalObjectType)
        val parameterMetadata : GDParameterMetadata = new GDParameterMetadata(`type`, supplementaryInformation, parameterIsOptional, description, false)
        this.parameterList.add(parameterMetadata)
        return this
    }

    def addCodeOnlyParameter(`type` : String, supplementaryInformation : String) : GDInstructionMetadata = {
        val parameterMetadata : GDParameterMetadata = new GDParameterMetadata(`type`, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false)
        this.parameterList.add(parameterMetadata)
        return this
    }

    def useStandardRelationalOperatorParameters(`type` : String) : GDInstructionMetadata = {
        this.codeExtraInformation.setManipulatedType(`type`)
        this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false)
        this.addParameter((if (`type` eq this.parameterFactory.NUMBER) this.parameterFactory.EXPRESSION else `type`), "Value to compare", StringUtil.getInstance().NULL_STRING, false)
        val operatorParamIndex : Int = this.parameterList.size() - 2
        val valueParamIndex : Int = this.parameterList.size() - 1
        if (this.objectInstruction || this.behaviorInstruction) {
            val stringBuilder : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
            stringBuilder.append(this.sentence)
            stringBuilder.append(GDInstructionMetadata._OF_PARAM0_)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            stringBuilder.append(this.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            this.sentence = stringBuilder.toString()
        } else {
            val stringBuilder : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
            stringBuilder.append(this.sentence)
            stringBuilder.append(this.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            stringBuilder.append(this.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            this.sentence = stringBuilder.toString()
        }
        return this
    }

    def setParameterLongDescription(longDescription : String) : GDInstructionMetadata = {
        if (this.parameterList.size() > 0) {
            val gdParameterMetadata : GDParameterMetadata = this.parameterList.get(this.parameterList.size() - 1).asInstanceOf[GDParameterMetadata]
            gdParameterMetadata.setLongDescription(longDescription)
        }
        return this
    }

    def setDefaultValue(defaultValue : String) : GDInstructionMetadata = {
        if (this.parameterList.size() > 0) {
            val gdParameterMetadata : GDParameterMetadata = this.parameterList.get(this.parameterList.size() - 1).asInstanceOf[GDParameterMetadata]
            gdParameterMetadata.setDefaultValue(defaultValue)
        }
        return this
    }

    def setHidden() : GDInstructionMetadata = {
        this.hidden = true
        return this
    }

    def useStandardOperatorParameters(`type` : String) : GDInstructionMetadata = {
        this.codeExtraInformation.setManipulatedType(`type`)
        this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false)
        this.addParameter((if (`type` eq this.parameterFactory.NUMBER) this.parameterFactory.EXPRESSION else `type`), "Value", StringUtil.getInstance().NULL_STRING, false)
        val operatorParamIndex : Int = this.parameterList.size() - 2
        val valueParamIndex : Int = this.parameterList.size() - 1
        if (this.objectInstruction || this.behaviorInstruction) {
            val stringBuilder : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
            stringBuilder.append("Change ")
            stringBuilder.append(this.sentence)
            stringBuilder.append(" of _PARAM0_: ")
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            stringBuilder.append(this.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            this.sentence = stringBuilder.toString()
        } else {
            val stringBuilder : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
            stringBuilder.append("Change ")
            stringBuilder.append(this.sentence)
            stringBuilder.append(": ")
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            stringBuilder.append(this.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(this.commonSeps.UNDERSCORE)
            this.sentence = stringBuilder.toString()
        }
        return this
    }

    def markAsSimple() : GDInstructionMetadata = {
        this.usageComplexity = 2
        return this
    }

    def markAsAdvanced() : GDInstructionMetadata = {
        this.usageComplexity = 7
        return this
    }

    def markAsComplex() : GDInstructionMetadata = {
        this.usageComplexity = 9
        return this
    }

}

object GDInstructionMetadata {
    private val _PARAM : String = "_PARAM"

    private val _OF_PARAM0_ : String = " of _PARAM0_ "

}


