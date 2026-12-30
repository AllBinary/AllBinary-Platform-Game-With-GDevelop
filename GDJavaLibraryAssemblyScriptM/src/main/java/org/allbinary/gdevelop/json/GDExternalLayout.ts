/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDExternalLayout extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDExternalLayout";
    }
    name: string | null = null;
    initialInstanceList: BasicArrayList | null = null;
    associatedLayout: string | null = null;

    jfields_GDExternalLayout(): void {
    
    this.initialInstanceList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    }
    

    jinit_GDExternalLayout_1(jsonObject: JSONObject | null): GDExternalLayout {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDExternalLayout();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        let initialInstancesJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.INSTANCES); if (JThrowable.pending !== null) return this;
        let size: i32 = initialInstancesJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = initialInstancesJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.initialInstanceList!.add(new GDInitialInstance().jinit_GDInitialInstance_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.ASSOCIATED_LAYOUT); if (JThrowable.pending !== null) return this; this.associatedLayout = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

