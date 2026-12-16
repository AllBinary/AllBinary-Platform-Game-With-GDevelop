/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata

import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDExpressionMetadata(param_returnType : String, param_extensionNamespace : String, param_name : String, param_fullname : String, param_description : String, param_group : String, param_smallicon : String) {

    //        StringUtil.getInstance().NULL_STRING);
    private val stringUtil : StringUtil = StringUtil.getInstance()

    private val parameterFactory : GDParameterFactory = GDParameterFactory.getInstance()

    var returnType : String = scala.compiletime.uninitialized

    var fullname : String = scala.compiletime.uninitialized

    var description : String = scala.compiletime.uninitialized

    var group : String = scala.compiletime.uninitialized

    var smallIconFilename : String = scala.compiletime.uninitialized

    var extensionNamespace : String = scala.compiletime.uninitialized

    var isPrivate : Boolean = scala.compiletime.uninitialized

    val parameterMetadataList : BasicArrayList = new BasicArrayListD()

    var shown : Boolean = scala.compiletime.uninitialized

    var helpPath : String = StringUtil.getInstance().EMPTY_STRING

    //Constructor
    {
        val returnType : String = param_returnType
        val extensionNamespace : String = param_extensionNamespace
        val name : String = param_name
        val fullname : String = param_fullname
        val description : String = param_description
        val group : String = param_group
        val smallicon : String = param_smallicon
        this.returnType = returnType
        this.extensionNamespace = extensionNamespace
        this.fullname = fullname
        this.description = description
        this.group = group
        this.shown = true
        this.smallIconFilename = smallicon
        this.isPrivate = false
    }

    def addParameter(`type` : String, description : String, optionalObjectType : String, parameterIsOptional : Boolean) : GDExpressionMetadata = {
        val supplementaryInformation : String = (if ((this.parameterFactory.isObject(`type`) || this.parameterFactory.isBehavior(`type`))) ((if (optionalObjectType.isEmpty()) this.stringUtil.EMPTY_STRING else this.extensionNamespace + optionalObjectType)) else optionalObjectType)
        val parameterMetadata : GDParameterMetadata = new GDParameterMetadata(`type`, supplementaryInformation, parameterIsOptional, description, false)
        this.parameterMetadataList.add(parameterMetadata)
        return this
    }

    def addCodeOnlyParameter(`type` : String, supplementaryInformation : String) : GDExpressionMetadata = {
        val parameterMetadata : GDParameterMetadata = new GDParameterMetadata(`type`, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true)
        this.parameterMetadataList.add(parameterMetadata)
        return this
    }

    def setHidden() : GDExpressionMetadata = {
        this.shown = false
        return this
    }

}

object GDExpressionMetadata {
}


