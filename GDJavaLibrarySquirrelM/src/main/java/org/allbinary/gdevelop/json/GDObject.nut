/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDObject extends ::JObject {
    static jclassname = "GDObject";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    jsonObject = null;
    type = null;
    name = null;
    tags = null;
    variableList = null;
    effectsList = null;
    behaviorContentList = null;

    function initFields_GDObject() {
        ;
        ;
        ;
        ;
        this.variableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.effectsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.behaviorContentList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDObject_2(type, jsonObject) {
        base.jinit_JObject_0();
        this.initFields_GDObject();
        this.jsonObject = jsonObject;
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.type = type;
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        if (jsonObject.has_1(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString_1(gdProjectStrings.TAGS);
        } else {
            this.tags = ::StringUtil.getInstance_0().EMPTY_STRING;
        }
        local variableJSONArray = (jsonObject.has_1(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray_1(gdProjectStrings.VARIABLES) : ::JSONArray().jinit_JSONArray_0());
        local size = variableJSONArray.length_0();
        for (local index = 0; (index < size); index++) {
            this.variableList.add_1(::GDVariable().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)));
        }
        if (jsonObject.has_1(gdProjectStrings.EFFECTS)) {
            local effectsJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length_0();
            for (local index = 0; (index < size); index++) {
                this.effectsList.add_1(::GDEffect().jinit_GDEffect_1(effectsJSONArray.getJSONObject_1(index)));
            }
        }
        local behaviorsJSONArray = (jsonObject.has_1(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray_1(gdProjectStrings.BEHAVIORS) : ::JSONArray().jinit_JSONArray_0());
        size = behaviorsJSONArray.length_0();
        for (local index = 0; (index < size); index++) {
            this.behaviorContentList.add_1(::GDBehavior().jinit_GDBehavior_1(behaviorsJSONArray.getJSONObject_1(index)));
        }
        return this;
    }
}


