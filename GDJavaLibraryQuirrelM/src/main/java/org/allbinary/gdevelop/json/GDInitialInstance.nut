/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDInitialInstance <- class(::JObject) {
    static jclassname = "GDInitialInstance";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    numberPropertiesMap = null;
    stringPropertiesMap = null;
    name = null;
    x = 0.0;
    y = 0.0;
    angle = 0.0;
    zOrder = 0;
    layer = null;
    personalizedSize = false;
    width = 0.0;
    height = 0.0;
    initialVariableList = null;
    persistentUuid = null;

    function initFields_GDInitialInstance() {
        this.numberPropertiesMap = ::ABHashMap().jinit_ABHashMap_0();
        this.stringPropertiesMap = ::ABHashMap().jinit_ABHashMap_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.initialVariableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_GDInitialInstance_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInitialInstance();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.x = jsonObject.getDouble_1(gdProjectStrings.X);
        this.y = jsonObject.getDouble_1(gdProjectStrings.Y);
        this.angle = jsonObject.getDouble_1(gdProjectStrings.ANGLE);
        this.zOrder = jsonObject.getInt_1(gdProjectStrings.Z_ORDER);
        this.personalizedSize = jsonObject.getBoolean_1(gdProjectStrings.CUSTOM_SIZE);
        this.layer = jsonObject.getString_1(gdProjectStrings.LAYER);
        this.width = ((this.personalizedSize || jsonObject.has_1(gdProjectStrings.WIDTH)) ? jsonObject.getDouble_1(gdProjectStrings.WIDTH) : 0);
        this.height = ((this.personalizedSize || jsonObject.has_1(gdProjectStrings.HEIGHT)) ? jsonObject.getDouble_1(gdProjectStrings.HEIGHT) : 0);
        this.persistentUuid = (jsonObject.has_1(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString_1(gdProjectStrings.PERSISTED_UUID) : "");
        local numberPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.NUMBER_PROPERTIES);
        local size = ::jcall(numberPropertiesJSONArray, "length_0");
        local nextJSONObject = null;
        local name = null;
        local valueAsDouble = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = numberPropertiesJSONArray.getJSONObject_1(index);
            name = nextJSONObject.getString_1(gdProjectStrings.NAME);
            valueAsDouble = nextJSONObject.getDouble_1(gdProjectStrings.VALUE);
            this.numberPropertiesMap.put_2(name, valueAsDouble);
        }
        local stringPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.STRING_PROPERTIES);
        size = ::jcall(stringPropertiesJSONArray, "length_0");
        local value = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = stringPropertiesJSONArray.getJSONObject_1(index);
            name = nextJSONObject.getString_1(gdProjectStrings.NAME);
            value = nextJSONObject.getString_1(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put_2(name, value);
        }
        local variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INITIAL_VARIABLE);
        size = ::jcall(variableJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.initialVariableList.add_1(::GDVariable().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)));
        }
        return this;
    }
}


