/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

::GDExtraInformation <- class(::JObject) {
    static jclassname = "GDExtraInformation";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    type_ = null;

    function initFields_GDExtraInformation() {
        this.type_ = ::StringUtil.getInstance_0().NULL_STRING;
    }

    function jinit_GDExtraInformation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDExtraInformation();
        return this;
    }
    

    function setManipulatedType_1(type_) {
        this.type_ = type_;
    }
}


