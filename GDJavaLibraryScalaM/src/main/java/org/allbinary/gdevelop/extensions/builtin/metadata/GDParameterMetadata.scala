/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata

import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDParameterMetadata(param_type : String, param_supplementaryInformation : String, param_optional : Boolean, param_description : String, param_codeOnly : Boolean) {

    var `type` : String = scala.compiletime.uninitialized

    var supplementaryInformation : String = scala.compiletime.uninitialized

    var optional : Boolean = scala.compiletime.uninitialized

    var description : String = scala.compiletime.uninitialized

    var codeOnly : Boolean = scala.compiletime.uninitialized

    private var longDescription : String = StringUtil.getInstance().EMPTY_STRING

    private var defaultValue : String = StringUtil.getInstance().EMPTY_STRING

    private var name : String = StringUtil.getInstance().EMPTY_STRING

    //Constructor
    {
        val `type` : String = param_type
        val supplementaryInformation : String = param_supplementaryInformation
        val optional : Boolean = param_optional
        val description : String = param_description
        val codeOnly : Boolean = param_codeOnly
        this.`type` = `type`
        this.supplementaryInformation = supplementaryInformation
        this.optional = optional
        this.description = description
        this.codeOnly = codeOnly
    }

    def setLongDescription(longDescription : String) : GDParameterMetadata = {
        this.longDescription = longDescription
        return this
    }

    def setDefaultValue(defaultValue : String) : GDParameterMetadata = {
        this.defaultValue = defaultValue
        return this
    }

}

object GDParameterMetadata {
}


