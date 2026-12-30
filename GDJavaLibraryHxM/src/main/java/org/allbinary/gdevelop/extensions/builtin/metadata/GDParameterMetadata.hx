/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;

import org.allbinary.logic.string.StringUtil;

class GDParameterMetadata {
    public final type : String;
    public final supplementaryInformation : String;
    public final optional : Bool;
    public final description : String;
    public final codeOnly : Bool;
    private var longDescription : String = StringUtil.getInstance().EMPTY_STRING;
    private var defaultValue : String = StringUtil.getInstance().EMPTY_STRING;
    private var name : String = StringUtil.getInstance().EMPTY_STRING;
    public function new(type : String, supplementaryInformation : String, optional : Bool, description : String, codeOnly : Bool) {
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
    }

    public function setLongDescription(longDescription : String) : GDParameterMetadata {
        this.longDescription = longDescription;
        return this;
    }

    public function setDefaultValue(defaultValue : String) : GDParameterMetadata {
        this.defaultValue = defaultValue;
        return this;
    }

}

