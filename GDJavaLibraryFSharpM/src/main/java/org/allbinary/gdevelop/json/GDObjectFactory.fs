namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDObjectFactory =
    [<DefaultValue(false)>] val mutable SPRITE : string
    [<DefaultValue(false)>] val mutable TILE_MAP : string
    [<DefaultValue(false)>] val mutable PARTICLE_SYSTEM_PARTICLE_EMITTER : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDObjectFactory
    static member instance with get() : GDObjectFactory = (GDObjectFactory.jclinit(); GDObjectFactory.jcell_instance) and set (jvalue: GDObjectFactory) = (GDObjectFactory.jclinit(); GDObjectFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObjectFactory.jclinitDone then
            GDObjectFactory.jclinitDone <- true
            GDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDObjectFactory.jcell_instance <- (new GDObjectFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDObjectFactory()
    member this.jfields_GDObjectFactory() : unit =
        this.SPRITE <- "Sprite"
        this.TILE_MAP <- "TileMap::TileMap"
        this.PARTICLE_SYSTEM_PARTICLE_EMITTER <- "ParticleSystem::ParticleEmitter"
        ()
    
    static member getInstance() : GDObjectFactory =
        GDObjectFactory.instance
    
    abstract create : jsonObject: JSONObject -> GDObject
    default this.create(jsonObject: JSONObject) : GDObject =
        let mutable jflow = 0
        let mutable jret : GDObject = Unchecked.defaultof<GDObject>
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable type_ : string = jsonObject.getString(gdProjectStrings.TYPE)
        if JString.compareTo(type_, this.SPRITE) = 0 then
            jret <- (new GDSpriteObject(this.SPRITE, jsonObject))
            jflow <- 1
        elif JString.compareTo(type_, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) = 0 then
            jret <- (new GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject))
            jflow <- 1
        elif JString.compareTo(type_, this.TILE_MAP) = 0 then
            jret <- (new GDTileMapObject(this.TILE_MAP, jsonObject))
            jflow <- 1
        else
            jret <- (new GDObject(type_, jsonObject))
            jflow <- 1
        jret


