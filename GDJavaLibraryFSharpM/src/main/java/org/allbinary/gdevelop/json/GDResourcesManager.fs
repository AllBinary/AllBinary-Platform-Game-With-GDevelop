namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDResourcesManager =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable RESOURCES : string
    [<DefaultValue(false)>] val mutable resourceList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GDRESOURCEMANAGER : GDResourcesManager
    static member NULL_GDRESOURCEMANAGER with get() : GDResourcesManager = (GDResourcesManager.jclinit(); GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER) and set (jvalue: GDResourcesManager) = (GDResourcesManager.jclinit(); GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDResourcesManager.jclinitDone then
            GDResourcesManager.jclinitDone <- true
            GDResourcesManager.jclinitBody()
    static member private jclinitBody() : unit =
        GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER <- (new GDResourcesManager(JSONObject.NULL_JSONOBJECT))
        ()
    member this.jfields_GDResourcesManager() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.RESOURCES <- "GDResources: "
        this.resourceList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDResourcesManager()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        if (JR.same(jsonObject, JSONObject.NULL_JSONOBJECT)) then
            ()
        else
            let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
            let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
            let mutable resourceFactory : GDResourceFactory = GDResourceFactory.getInstance()
            let mutable conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
            let mutable size : int = conditionJSONArray.length()
            let mutable nextJSONObject : JSONObject = null
            let mutable index : int = 0
            while index < size do
                nextJSONObject <- conditionJSONArray.getJSONObject(index)
                ignore (this.resourceList.add(resourceFactory.create(nextJSONObject)))
                index <- index + 1
            this.logUtil.putF((JR.nn(this.RESOURCES) + JR.str(this.resourceList.size())), this, commonStrings.CONSTRUCTOR)
        ()


