/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

::GDExpression <- class(::JObject) {
    static jclassname = "GDExpression";
    static jpackage = "org.allbinary.gdevelop.json.event";
    static jinterfaces = " ";
    plainString = null;

    function initFields_GDExpression() {
        ;
    }
    

    function jinit_GDExpression_1(plainString) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDExpression();
        this.plainString = plainString;
        return this;
    }
    

    function toString_0() {
        return this.plainString;
    }
}


