/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

::GDParameterMetadata <- class(::JObject) {
    static jclassname = "GDParameterMetadata";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    type_ = null;
    supplementaryInformation = null;
    optional = false;
    description = null;
    codeOnly = false;
    longDescription = null;
    defaultValue = null;
    name = null;

    function initFields_GDParameterMetadata() {
        ;
        ;
        ;
        ;
        ;
        this.longDescription = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.defaultValue = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_GDParameterMetadata_5(type_, supplementaryInformation, optional, description, codeOnly) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDParameterMetadata();
        this.type_ = type_;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
        return this;
    }
    

    function setLongDescription_1(longDescription) {
        this.longDescription = longDescription;
        return this;
    }
    

    function setDefaultValue_1(defaultValue) {
        this.defaultValue = defaultValue;
        return this;
    }
}


