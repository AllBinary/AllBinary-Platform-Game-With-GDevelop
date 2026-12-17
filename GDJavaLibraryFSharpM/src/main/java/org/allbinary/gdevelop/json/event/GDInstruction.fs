namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDInstruction =
    [<DefaultValue(false)>] val mutable typeValue : string
    [<DefaultValue(false)>] val mutable parametersExpressionList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstruction.jclinitDone then
            GDInstruction.jclinitDone <- true
            GDInstruction.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDInstruction() : unit =
        this.parametersExpressionList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDInstruction()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable typeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE)
        this.typeValue <- typeJSONObject.getString(gdProjectStrings.VALUE)
        let mutable expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        let mutable size : int = expressionJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.parametersExpressionList.add((new GDExpression(expressionJSONArray.getString(index)))))
            index <- index + 1
        ()


