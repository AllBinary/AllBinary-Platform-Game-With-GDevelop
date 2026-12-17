namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDLinkEvent =
    inherit GDEvent
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable target : string
    [<DefaultValue(false)>] val mutable includeConfig : int
    [<DefaultValue(false)>] val mutable eventsGroupName : string
    [<DefaultValue(false)>] val mutable includeStart : int
    [<DefaultValue(false)>] val mutable includeEnd : int
    [<DefaultValue(false)>] val mutable linkWasInvalid : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLinkEvent.jclinitDone then
            GDLinkEvent.jclinitDone <- true
            GDLinkEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDLinkEvent() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDEvent(type_, jsonObject) }
        then
            this.jfields_GDLinkEvent()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable includeConfigFactory : GDIncludeConfigFactory = GDIncludeConfigFactory.getInstance()
        let mutable includeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE)
        this.includeConfig <- includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG)
        this.target <- jsonObject.getString(gdProjectStrings.TARGET)
        if this.includeConfig = includeConfigFactory.INCLUDE_ALL then
            this.eventsGroupName <- StringUtil.getInstance().NULL_STRING
        elif this.includeConfig = includeConfigFactory.INCLUDE_EVENTS_GROUP then
            this.eventsGroupName <- includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP)
        else
            this.eventsGroupName <- StringUtil.getInstance().NULL_STRING
            let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, (new JException()))
        this.includeStart <- 0
        this.includeEnd <- 0
        this.linkWasInvalid <- false
        ()


