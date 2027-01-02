namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSceneSave =
    [<DefaultValue(false)>] val mutable settings : HashMap
    [<DefaultValue(false)>] val mutable saveFrame : int64
    [<DefaultValue(false)>] val mutable loadFrame : int64
    [<DefaultValue(false)>] val mutable lastSave : int64
    [<DefaultValue(false)>] val mutable lastLoad : int64
    [<DefaultValue(false)>] val mutable saved : bool
    [<DefaultValue(false)>] val mutable loaded : bool
    static member DEFAULT : string = "default"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSceneSave.jclinitDone then
            GDSceneSave.jclinitDone <- true
            GDSceneSave.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDSceneSave()
    member this.jfields_GDSceneSave() : unit =
        this.settings <- (new HashMap())
        this.saveFrame <- int64 (-1)
        this.loadFrame <- int64 (-1)
        this.lastSave <- int64 (-1)
        this.lastLoad <- int64 (-1)
        ()
    
    member this.clear() : unit =
        this.saveFrame <- int64 (-1)
        this.loadFrame <- int64 (-1)
        this.lastSave <- int64 (-1)
        this.lastLoad <- int64 (-1)
        ignore (this.settings.clear())
        ()
    
    member this.configure(name: string, standard: bool, profiles: string) : unit =
        ignore (this.settings.put(name, (new Profiles(standard, profiles))))
        ()
    
    member this.completed(save: bool, success: bool, frame: int64) : bool =
        (if save then (this.saveFrame = frame) && (this.saved = success) else (this.loadFrame = frame) && (this.loaded = success))
    
    member this.elapsed(save: bool, now: int64) : float =
        let mutable then_ : int64 = (if save then this.lastSave else this.lastLoad)
        (if then_ < (0L) then float (-1) else (float ((now - then_))) * 0.001)
    
    member this.allowed(variable: string, profile: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.settings.containsKey(variable) then
            jret <- ((box (this.settings.get(variable)) :?> Profiles)).allows(profile)
            jflow <- 1
        if jflow = 0 then
            jret <- JString.isEmpty(profile) || JString.equals(GDSceneSave.DEFAULT, profile)
            jflow <- 1
        jret
    
    member this.variables(vars: GDInstructionVariables, scope: obj, names: ArrayList, profile: string, data: JSONObject, save: bool) : unit =
        let mutable jflow = 0
        let jarr3 = JR.toArray(names)
        let mutable ji3 = 0
        while jflow = 0 && (ji3 < jarr3.Length) do
            let mutable name : string = (box (jarr3.[ji3]) :?> string)
            ji3 <- ji3 + 1
            if not (this.allowed(name, profile)) then
                jflow <- 200003
            if jflow = 0 then
                if save then
                    let mutable value : obj = vars.get(scope, name)
                    if (((box (value) :? Number)) || ((box (value) :? string))) || ((box (value) :? Boolean)) then
                        ignore (data.put(name, value))
                elif data.has(name) then
                    vars.set(scope, name, data.get(name))
            if jflow = 200003 then jflow <- 0
        if jflow = 100003 then jflow <- 0
    
    static member capture(factory: GDExtensionObjectList) : JSONArray =
        let mutable jflow = 0
        let mutable jret : JSONArray = Unchecked.defaultof<JSONArray>
        let mutable records : JSONArray = (new JSONArray())
        let mutable i : int = 0
        while jflow = 0 && (i < factory.instances.size()) do
            let mutable layer : GDGameLayer = (box (factory.instances.get(i)) :?> GDGameLayer)
            if layer.isDestroyed() then
                jflow <- 200004
            if jflow = 0 then
                let mutable anyType : GDObject = layer.gdObject
                let mutable row : JSONObject = (new JSONObject())
                ignore (row.put("x", anyType.X()))
                ignore (row.put("y", anyType.Y()))
                ignore (row.put("angle", int (anyType.Angle())))
                ignore (row.put("animation", anyType.animation))
                ignore (row.put("z", anyType.zOrder))
                ignore (row.put("layer", anyType.gdLayerName))
                ignore (row.put("visible", layer.isVisible()))
                ignore (records.put(row))
            if jflow = 200004 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            jret <- records
            jflow <- 1
        jret
    
    static member restore(state: GDInstructionState, factory: GDExtensionObjectList, records: JSONArray) : unit =
        let mutable i : int = factory.instances.size() - 1
        while i >= records.length() do
            ((box (factory.instances.get(i)) :?> GDGameLayer)).setDestroyed(true)
            i <- i - 1
        let mutable i : int = 0
        while i < records.length() do
            let mutable row : JSONObject = records.getJSONObject(i)
            let mutable x : int = row.getInt("x")
            let mutable y : int = row.getInt("y")
            let mutable layerName : string = row.getString("layer")
            let mutable layer : GDGameLayer = (if i < factory.instances.size() then (box (factory.instances.get(i)) :?> GDGameLayer) else factory.create(state, x, y, layerName))
            let mutable anyType : GDObject = layer.gdObject
            anyType.gdLayerName <- layerName
            anyType.zOrder <- row.getInt("z")
            layer.setPosition(x, y, anyType.zOrder)
            layer.updateGDObject(0L)
            if anyType.setAnimationByIndex(row.getInt("animation")) then
                layer.resetAnimation()
            anyType.setAngle(int16 (row.getInt("angle")), layer)
            if state.hasPhysics() then
                state.physics().restorePlacement(layer)
            layer.setVisible(row.getBoolean("visible"))
            i <- i + 1
    
    member this.run(state: GDInstructionState, scene: GDSceneGlobals, globals: GDGlobals, definition: Definition, slot: string, profile: string, save: bool, client: AbeClientInformationInterface) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable name : string = JR.nn("GDState_") + JR.nn(JString.replace(JString.replace(slot, '/', '_'), '\\', '_'))
        try
            let mutable data : JSONObject = null
            if save then
                data <- (new JSONObject())
                ignore (data.put("globals", (new JSONObject())))
                ignore (data.put("scene", (new JSONObject())))
                ignore (data.put("sprites", (new JSONObject())))
            else
                data <- state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value")
            this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save)
            this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save)
            let mutable sprites : JSONObject = data.getJSONObject("sprites")
            let jarr7 = JR.toArray(definition.types.keySet())
            let mutable ji7 = 0
            while jflow = 0 && (ji7 < jarr7.Length) do
                let mutable type_ : string = (box (jarr7.[ji7]) :?> string)
                ji7 <- ji7 + 1
                if not (((box (definition.profiles.get(type_)) :?> Profiles)).allows(profile)) then
                    jflow <- 200007
                if jflow = 0 then
                    let mutable factory : GDExtensionObjectList = (box (definition.types.get(type_)) :?> GDExtensionObjectList)
                    if save then
                        ignore (sprites.put(type_, GDSceneSave.capture(factory)))
                    elif sprites.has(type_) then
                        GDSceneSave.restore(state, factory, sprites.getJSONArray(type_))
                if jflow = 200007 then jflow <- 0
            if jflow = 100007 then jflow <- 0
            if jflow = 0 then
                if save then
                    state.storeValue(name, (new JSONObject()), "snapshot", data, client)
                    this.lastSave <- state.sceneTime()
                    this.saved <- true
                else
                    this.lastLoad <- state.sceneTime()
                    this.loaded <- true
        with jex ->
            match JR.throwable(jex) with
            | :? JException as failure ->
                if save then
                    this.saved <- false
                else
                    this.loaded <- false
            | _ -> reraise ()
        if jflow = 0 then
            if save then
                this.saveFrame <- state.frameIndex()
            else
                this.loadFrame <- state.frameIndex()
            jret <- (if save then this.saved else this.loaded)
            jflow <- 1
        jret


[<AllowNullLiteral>]
type Profiles =
    [<DefaultValue(false)>] val mutable standard : bool
    [<DefaultValue(false)>] val mutable names : string[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Profiles.jclinitDone then
            Profiles.jclinitDone <- true
            Profiles.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (standard: bool, names: string) as this =
        {  }
        then
            this.jctor1(standard, names)
    member this.jctor1(standard: bool, names: string) : unit =
        this.standard <- standard
        this.names <- JString.split(names, ",")
        ()
    
    member this.allows(profile: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr1 = JString.split(profile, ",")
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable candidate : string = jarr1.[ji1]
            ji1 <- ji1 + 1
            let mutable value : string = JString.trim(candidate)
            if (JString.isEmpty(value) || JString.equals(GDSceneSave.DEFAULT, value)) && this.standard then
                jret <- true
                jflow <- 1
            if jflow = 0 then
                if JString.isEmpty(value) then
                    jflow <- 200001
                if jflow = 0 then
                    let jarr2 = this.names
                    let mutable ji2 = 0
                    while jflow = 0 && (ji2 < jarr2.Length) do
                        let mutable name : string = jarr2.[ji2]
                        ji2 <- ji2 + 1
                        if JString.equals(value, JString.trim(name)) then
                            jret <- true
                            jflow <- 1
                        if jflow = 200002 then jflow <- 0
                    if jflow = 100002 then jflow <- 0
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret


[<AllowNullLiteral>]
type Definition =
    [<DefaultValue(false)>] val mutable profiles : HashMap
    [<DefaultValue(false)>] val mutable types : HashMap
    [<DefaultValue(false)>] val mutable globals : ArrayList
    [<DefaultValue(false)>] val mutable locals : ArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Definition.jclinitDone then
            Definition.jclinitDone <- true
            Definition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Definition()
    member this.jfields_Definition() : unit =
        this.profiles <- (new HashMap())
        this.types <- (new HashMap())
        this.globals <- (new ArrayList())
        this.locals <- (new ArrayList())
        ()
    
    member this.variable(name: string, global_: bool) : unit =
        if global_ then
            ignore (this.globals.add(name))
        else
            ignore (this.locals.add(name))
    
    member this.anyType(name: string, factory: GDExtensionObjectList, standard: bool, profiles: string) : unit =
        ignore (this.profiles.put(name, (new Profiles(standard, profiles))))
        ignore (this.types.put(name, factory))
        ()


