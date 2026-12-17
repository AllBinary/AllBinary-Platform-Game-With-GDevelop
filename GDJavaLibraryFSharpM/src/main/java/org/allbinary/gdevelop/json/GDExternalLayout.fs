namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDExternalLayout =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable initialInstanceList : BasicArrayList
    [<DefaultValue(false)>] val mutable associatedLayout : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExternalLayout.jclinitDone then
            GDExternalLayout.jclinitDone <- true
            GDExternalLayout.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDExternalLayout() : unit =
        this.initialInstanceList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDExternalLayout()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        let mutable initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        let mutable size : int = initialInstancesJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- initialInstancesJSONArray.getJSONObject(index)
            ignore (this.initialInstanceList.add((new GDInitialInstance(nextJSONObject))))
            index <- index + 1
        this.associatedLayout <- jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT)
        ()


