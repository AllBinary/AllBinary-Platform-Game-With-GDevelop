/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.gdevelop.json.resource.GDResourceFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDResourcesManager extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDResourcesManager";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDResourcesManager.jclinitDone) return;
        const jsaved = JThrowable.take(); GDResourcesManager.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDResourcesManager.jclinitDone = true;
        GDResourcesManager.jclinit_NULL_GDRESOURCEMANAGER(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GDRESOURCEMANAGER: GDResourcesManager | null = null;
    static get NULL_GDRESOURCEMANAGER(): GDResourcesManager | null {
        GDResourcesManager.jclinit();
        return GDResourcesManager.jv_NULL_GDRESOURCEMANAGER;
    }
    static set NULL_GDRESOURCEMANAGER(value: GDResourcesManager | null) {
        GDResourcesManager.jclinit();
        GDResourcesManager.jv_NULL_GDRESOURCEMANAGER = value;
    }
    static jclinit_NULL_GDRESOURCEMANAGER(): void {
        GDResourcesManager.jv_NULL_GDRESOURCEMANAGER = new GDResourcesManager().jinit_GDResourcesManager_1(JSONObject.NULL_JSONOBJECT);
    }
    logUtil: LogUtil | null = null;
    RESOURCES: string | null = null;
    resourceList: BasicArrayList | null = null;

    jfields_GDResourcesManager(): void {
    this.logUtil = LogUtil.getInstance();
    this.RESOURCES = "GDResources: ";
    this.resourceList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDResourcesManager_1(jsonObject: JSONObject | null): GDResourcesManager {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDResourcesManager();
        if (jsonObject == JSONObject.NULL_JSONOBJECT) {
        } else {
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this;
            let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
            let resourceFactory: GDResourceFactory | null = GDResourceFactory.getInstance(); if (JThrowable.pending !== null) return this;
            let conditionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.RESOURCES); if (JThrowable.pending !== null) return this;
            let size: i32 = conditionJSONArray!.length(); if (JThrowable.pending !== null) return this;
            let nextJSONObject: JSONObject | null = null;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = conditionJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
                this.resourceList!.add(resourceFactory!.create(nextJSONObject)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            this.logUtil!.putF(jstr(this.RESOURCES) + jstr(this.resourceList!.size()), this, commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

