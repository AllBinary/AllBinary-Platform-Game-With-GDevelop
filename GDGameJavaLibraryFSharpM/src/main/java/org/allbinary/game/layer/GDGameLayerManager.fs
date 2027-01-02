namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 *)

[<AllowNullLiteral>]
type GDGameLayerManager =
    inherit AllBinaryGameLayerManager
    [<DefaultValue(false)>] val mutable geographicMapInterfaceArray : BasicGeographicMap[]
    [<DefaultValue(false)>] val mutable geographicMapCellTypeArray_jfield : GeographicMapCellType[]
    [<DefaultValue(false)>] val mutable layout_jfield : int
    [<DefaultValue(false)>] static val mutable private jcell_MAX_LEVEL : int
    static member MAX_LEVEL with get() : int = (GDGameLayerManager.jclinit(); GDGameLayerManager.jcell_MAX_LEVEL) and set (jvalue: int) = (GDGameLayerManager.jclinit(); GDGameLayerManager.jcell_MAX_LEVEL <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameLayerManager.jclinitDone then GDGameLayerManager.jclinitRun()
    static member private jclinitRun() : unit =
        GDGameLayerManager.jclinitDone <- true
        try GDGameLayerManager.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGameLayerManager.jcell_MAX_LEVEL <- 7
        ()
    member this.jfields_GDGameLayerManager() : unit =
        this.geographicMapInterfaceArray <- BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        this.geographicMapCellTypeArray_jfield <- GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        this.layout_jfield <- 0
        ()
    
    new (backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor, gameInfo: GameInfo) as this =
        GDGameLayerManager.jclinit()
        { inherit AllBinaryGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo) }
        then
            this.jfields_GDGameLayerManager()
    
    override this.remove(layerInterface: AllBinaryLayer) : unit =
        let mutable jflow = 0
        if (JR.same(layerInterface, null)) then
            this.logUtil.putF("Remove: null", this, "remove")
            jflow <- 1
        if jflow = 0 then
            base.remove(layerInterface)
        ()
    
    abstract getGeographicMapInterface : unit -> BasicGeographicMap[]
    default this.getGeographicMapInterface() : BasicGeographicMap[] =
        this.geographicMapInterfaceArray
    
    abstract setGeographicMapInterface : geographicMapInterfaceArray: BasicGeographicMap[] -> unit
    default this.setGeographicMapInterface(geographicMapInterfaceArray: BasicGeographicMap[]) : unit =
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF((JR.nn(commonStrings.START) + JR.str(this)), this, commonStrings.PROCESS)
        this.geographicMapInterfaceArray <- geographicMapInterfaceArray
        this.geographicMapCellTypeArray_jfield <- (Array.zeroCreate<GeographicMapCellType> (this.geographicMapInterfaceArray.Length))
        let mutable geographicMapEventHandler : GeographicMapEventHandler = GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
        ()
    
    abstract geographicMapCellTypeArray : unit -> GeographicMapCellType[]
    default this.geographicMapCellTypeArray() : GeographicMapCellType[] =
        this.geographicMapCellTypeArray_jfield
    interface GeographicMapCompositeInterface with
        member this.geographicMapCellTypeArray() : GeographicMapCellType[] = this.geographicMapCellTypeArray()
        member this.getGeographicMapInterface() : BasicGeographicMap[] = this.getGeographicMapInterface()
        member this.setGeographicMapInterface(jp0: BasicGeographicMap[]) : unit = this.setGeographicMapInterface(jp0)


