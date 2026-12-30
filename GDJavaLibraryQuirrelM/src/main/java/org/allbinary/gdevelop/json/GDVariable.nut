/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDVariable <- class(::JObject) {
    static jclassname = "GDVariable";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    type_ = null;
    string = null;
    value = 0.0;
    boolValue = false;
    childVariableMap = null;
    childVariableList = null;

    function initFields_GDVariable() {
        ;
        ;
        ;
        ;
        this.childVariableMap = ::ABHashMap().jinit_ABHashMap_0();
        this.childVariableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDVariable_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDVariable();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local typeFactory = ::GDTypeFactory.getInstance_0();
        this.type_ = typeFactory.get_1(jsonObject.getString_1(gdProjectStrings.TYPE));
        local string = null;
        local value = 0.0;
        local boolValue = false;
        if (typeFactory.isPrimitive_1(this.type_)) {
            if ((this.type_ == typeFactory.STRING)) {
                string = jsonObject.getString_1(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if ((this.type_ == typeFactory.NUMBER)) {
                string = ::StringUtil.getInstance_0().EMPTY_STRING;
                value = jsonObject.getDouble_1(gdProjectStrings.VALUE);
                boolValue = false;
            } else if ((this.type_ == typeFactory.BOOLEAN)) {
                string = ::StringUtil.getInstance_0().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean_1(gdProjectStrings.VALUE);
            } else {
                string = ::StringUtil.getInstance_0().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = ::StringUtil.getInstance_0().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has_1(gdProjectStrings.CHILDREN)) {
                local variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CHILDREN);
                local size = ::jcall(variableJSONArray, "length_0");
                local childJSONObject = null;
                for (local index = 0; (index < size); index++) {
                    childJSONObject = variableJSONArray.getJSONObject_1(index);
                    if ((this.type_ == typeFactory.STRUCTURE)) {
                        this.childVariableMap.put_2(childJSONObject.getString_1(gdProjectStrings.NAME), ::GDVariable().jinit_GDVariable_1(childJSONObject));
                    } else if ((this.type_ == typeFactory.ARRAY)) {
                        this.childVariableList.add_1(::GDVariable().jinit_GDVariable_1(childJSONObject));
                    }
                }
            }
        }
        this.string = string;
        this.value = value;
        this.boolValue = boolValue;
        return this;
    }
}


