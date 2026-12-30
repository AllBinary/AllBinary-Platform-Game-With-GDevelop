/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

::GDInstruction <- class(::JObject) {
    static jclassname = "GDInstruction";
    static jpackage = "org.allbinary.gdevelop.json.event";
    static jinterfaces = " ";
    typeValue = null;
    parametersExpressionList = null;

    function initFields_GDInstruction() {
        ;
        this.parametersExpressionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDInstruction_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstruction();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local typeJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.TYPE);
        this.typeValue = typeJSONObject.getString_1(gdProjectStrings.VALUE);
        local expressionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.PARAMETERS);
        local size = ::jcall(expressionJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.parametersExpressionList.add_1(::GDExpression().jinit_GDExpression_1(expressionJSONArray.getString_1(index)));
        }
        return this;
    }
}


