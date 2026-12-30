/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDIdeLayout extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDIdeLayout";
    }
    editorSettings: GDEditorSettings | null = null;
    objectsGroups: JSONArray | null = null;

    jfields_GDIdeLayout(): void {
    
    
    }
    

    jinit_GDIdeLayout_1(jsonObject: JSONObject | null): GDIdeLayout {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDIdeLayout();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = new GDEditorSettings().jinit_GDEditorSettings_1(jsonObject!.getJSONObject(gdProjectStrings!.EDITOR_SETTINGS)); if (JThrowable.pending !== null) return this; this.editorSettings = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getJSONArray(gdProjectStrings!.OBJECT_GROUPS); if (JThrowable.pending !== null) return this; this.objectsGroups = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

