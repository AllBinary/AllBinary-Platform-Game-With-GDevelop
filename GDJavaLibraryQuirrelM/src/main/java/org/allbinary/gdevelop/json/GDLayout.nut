/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDLayout <- class(::JObject) {
    static jclassname = "GDLayout";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    logUtil = null;
    name = null;
    basicColor = null;
    title = null;
    standardSortMethod = false;
    stopSoundsOnStartup = false;
    disableInputWhenNotFocused = false;
    objectList = null;
    initialInstanceList = null;
    layerList = null;
    variableList = null;
    behaviorContentList = null;
    eventList = null;

    function initFields_GDLayout() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        this.objectList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.initialInstanceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.variableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.behaviorContentList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.eventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDLayout_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLayout();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.basicColor = ::BasicColorFactory.getInstance_0().createInstanceARGB_5(::BasicColorUtil.getInstance_0().ALPHA, jsonObject.getInt_1(gdProjectStrings.R), jsonObject.getInt_1(gdProjectStrings.G_V), jsonObject.getInt_1(gdProjectStrings.B), this.name);
        if (jsonObject.has_1(gdProjectStrings.TITLE)) {
            this.title = jsonObject.getString_1(gdProjectStrings.TITLE);
        } else {
            this.title = ::StringUtil.getInstance_0().EMPTY_STRING;
        }
        this.standardSortMethod = jsonObject.getBoolean_1(gdProjectStrings.STANDARD_SORT_METHOD);
        this.stopSoundsOnStartup = jsonObject.getBoolean_1(gdProjectStrings.STOP_SOUNDS_ON_STARTUP);
        this.disableInputWhenNotFocused = jsonObject.getBoolean_1(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED);
        local objectFactory = ::GDObjectFactory.getInstance_0();
        local objectJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.OBJECTS);
        local size = ::jcall(objectJSONArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = objectJSONArray.getJSONObject_1(index);
            this.objectList.add_1(objectFactory.create_1(nextJSONObject));
        }
        local initialInstancesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INSTANCES);
        size = ::jcall(initialInstancesJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject_1(index);
            this.initialInstanceList.add_1(::GDInitialInstance().jinit_GDInitialInstance_1(nextJSONObject));
        }
        local variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.VARIABLES);
        size = ::jcall(variableJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.variableList.add_1(::GDVariable().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)));
        }
        local layersJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.LAYERS);
        size = ::jcall(layersJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            nextJSONObject = layersJSONArray.getJSONObject_1(index);
            this.layerList.add_1(::GDLayer().jinit_GDLayer_1(nextJSONObject));
        }
        local behaviorsJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = ::jcall(behaviorsJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            nextJSONObject = behaviorsJSONArray.getJSONObject_1(index);
            this.behaviorContentList.add_1(::GDBehavior().jinit_GDBehavior_1(nextJSONObject));
        }
        local eventFactory = ::GDEventFactory.getInstance_0();
        local eventJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EVENTS);
        size = ::jcall(eventJSONArray, "length_0");
        local event = null;
        for (local index = 0; (index < size); index++) {
            event = eventFactory.create_1(eventJSONArray.getJSONObject_1(index));
            if ((event != ::GDEvent.staticGet_NULL_GDEVENT())) {
                this.eventList.add_1(event);
            } else {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_0());
            }
        }
        return this;
    }
}


