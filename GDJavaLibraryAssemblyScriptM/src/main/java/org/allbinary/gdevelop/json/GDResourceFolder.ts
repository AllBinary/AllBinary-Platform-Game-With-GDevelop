/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDResourceFolder extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDResourceFolder";
    }
    @lazy static readonly RESOURCES: string | null = "Resources: ";
    logUtil: LogUtil | null = null;
    name: string | null = null;
    resourceList: BasicArrayList | null = null;

    jfields_GDResourceFolder(): void {
    this.logUtil = LogUtil.getInstance();
    
    this.resourceList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDResourceFolder_1(jsonObject: JSONObject | null): GDResourceFolder {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDResourceFolder();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        let jsonArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.RESOURCES); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = jsonArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.resourceList!.add(nextJSONObject!.getString(gdProjectStrings!.NAME)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(jstr(GDResourceFolder.RESOURCES) + jstr(this.resourceList!.size()), this, commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
}

