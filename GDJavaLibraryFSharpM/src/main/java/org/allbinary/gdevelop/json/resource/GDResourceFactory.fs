namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDResourceFactory =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable KIND : string
    [<DefaultValue(false)>] val mutable IMAGE : string
    [<DefaultValue(false)>] val mutable AUDIO : string
    [<DefaultValue(false)>] val mutable FONT : string
    [<DefaultValue(false)>] val mutable VIDEO : string
    [<DefaultValue(false)>] val mutable JSON : string
    [<DefaultValue(false)>] val mutable BITMAP_FONT : string
    [<DefaultValue(false)>] val mutable TILE_MAP : string
    [<DefaultValue(false)>] val mutable TILE_SET : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDResourceFactory
    static member instance with get() : GDResourceFactory = (GDResourceFactory.jclinit(); GDResourceFactory.jcell_instance) and set (jvalue: GDResourceFactory) = (GDResourceFactory.jclinit(); GDResourceFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDResourceFactory.jclinitDone then
            GDResourceFactory.jclinitDone <- true
            GDResourceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDResourceFactory.jcell_instance <- (new GDResourceFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDResourceFactory()
    member this.jfields_GDResourceFactory() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.KIND <- "kind"
        this.IMAGE <- "image"
        this.AUDIO <- "audio"
        this.FONT <- "font"
        this.VIDEO <- "video"
        this.JSON <- "json"
        this.BITMAP_FONT <- "bitmapFont"
        this.TILE_MAP <- "tilemap"
        this.TILE_SET <- "tileset"
        ()
    
    static member getInstance() : GDResourceFactory =
        GDResourceFactory.instance
    
    abstract get : kind: string -> string
    default this.get(kind: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.compareTo(kind, this.IMAGE) = 0 then
            jret <- this.IMAGE
            jflow <- 1
        elif JString.compareTo(kind, this.AUDIO) = 0 then
            jret <- this.AUDIO
            jflow <- 1
        elif JString.compareTo(kind, this.FONT) = 0 then
            jret <- this.FONT
            jflow <- 1
        elif JString.compareTo(kind, this.VIDEO) = 0 then
            jret <- this.VIDEO
            jflow <- 1
        elif JString.compareTo(kind, this.JSON) = 0 then
            jret <- this.JSON
            jflow <- 1
        elif JString.compareTo(kind, this.TILE_MAP) = 0 then
            jret <- this.TILE_MAP
            jflow <- 1
        elif JString.compareTo(kind, this.TILE_SET) = 0 then
            jret <- this.TILE_SET
            jflow <- 1
        elif JString.compareTo(kind, this.BITMAP_FONT) = 0 then
            jret <- this.BITMAP_FONT
            jflow <- 1
        else
            let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR)
            raise ((new JRuntimeException(kind)))
        jret
    
    abstract create : jsonObject: JSONObject -> GDResource
    default this.create(jsonObject: JSONObject) : GDResource =
        let mutable jflow = 0
        let mutable jret : GDResource = Unchecked.defaultof<GDResource>
        let mutable kind : string = this.get(jsonObject.getString(this.KIND))
        if (JR.sameString(kind, this.IMAGE)) then
            jret <- (new GDImageResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.AUDIO)) then
            jret <- (new GDAudioResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.FONT)) then
            jret <- (new GDFontResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.VIDEO)) then
            jret <- (new GDVideoResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.JSON)) then
            jret <- (new GDJsonResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.TILE_MAP)) then
            jret <- (new GDJsonResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.TILE_SET)) then
            jret <- (new GDJsonResource(kind, jsonObject))
            jflow <- 1
        elif (JR.sameString(kind, this.BITMAP_FONT)) then
            jret <- (new GDBitmapFontResource(kind, jsonObject))
            jflow <- 1
        else
            raise ((new JRuntimeException(kind)))
        jret


