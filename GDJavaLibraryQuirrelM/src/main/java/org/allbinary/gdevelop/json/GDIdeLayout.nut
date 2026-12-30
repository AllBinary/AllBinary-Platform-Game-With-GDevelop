/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDIdeLayout <- class(::JObject) {
    static jclassname = "GDIdeLayout";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    editorSettings = null;
    objectsGroups = null;

    function initFields_GDIdeLayout() {
        ;
        ;
    }
    

    function jinit_GDIdeLayout_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDIdeLayout();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.editorSettings = ::GDEditorSettings().jinit_GDEditorSettings_1(jsonObject.getJSONObject_1(gdProjectStrings.EDITOR_SETTINGS));
        this.objectsGroups = jsonObject.getJSONArray_1(gdProjectStrings.OBJECT_GROUPS);
        return this;
    }
}


