namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDIdeLayout =
    [<DefaultValue(false)>] val mutable editorSettings : GDEditorSettings
    [<DefaultValue(false)>] val mutable objectsGroups : JSONArray
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDIdeLayout.jclinitDone then
            GDIdeLayout.jclinitDone <- true
            GDIdeLayout.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.editorSettings <- (new GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS)))
        this.objectsGroups <- jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        ()


