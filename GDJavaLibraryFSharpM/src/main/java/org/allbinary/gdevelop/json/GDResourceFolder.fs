namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDResourceFolder =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable resourceList : BasicArrayList
    static member RESOURCES : string = "Resources: "
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDResourceFolder.jclinitDone then
            GDResourceFolder.jclinitDone <- true
            GDResourceFolder.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDResourceFolder() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.resourceList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDResourceFolder()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        let mutable jsonArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
        let mutable size : int = jsonArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- jsonArray.getJSONObject(index)
            ignore (this.resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME)))
            index <- index + 1
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF((JR.nn(GDResourceFolder.RESOURCES) + JR.str(this.resourceList.size())), this, commonStrings.CONSTRUCTOR)
        ()


