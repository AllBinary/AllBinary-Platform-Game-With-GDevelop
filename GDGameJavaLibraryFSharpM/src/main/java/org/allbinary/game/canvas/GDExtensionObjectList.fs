namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDExtensionObjectList =
    [<DefaultValue(false)>] val mutable layout_jfield : int
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable objects : GDObjectFactory
    [<DefaultValue(false)>] val mutable layers : GDGameLayerFactory
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable scale : float32
    [<DefaultValue(false)>] val mutable instances : BasicArrayList
    [<DefaultValue(false)>] val mutable sequence : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExtensionObjectList.jclinitDone then
            GDExtensionObjectList.jclinitDone <- true
            GDExtensionObjectList.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layout: int, name: string, objects: GDObjectFactory, layers: GDGameLayerFactory, instances: BasicArrayList, width: int, height: int, scale: float32) as this =
        {  }
        then
            this.jctor1(layout, name, objects, layers, instances, width, height, scale)
    member this.jctor1(layout: int, name: string, objects: GDObjectFactory, layers: GDGameLayerFactory, instances: BasicArrayList, width: int, height: int, scale: float32) : unit =
        this.layout_jfield <- layout
        this.name <- name
        this.objects <- objects
        this.layers <- layers
        this.instances <- instances
        this.width_jfield <- width
        this.height_jfield <- height
        this.scale <- scale
        this.sequence <- instances.size()
        ()
    
    member this.createGrid(state: GDInstructionState, rows: int, columns: int, x: float, y: float, rowSpacing: float, columnSpacing: float, batch: string, layer: string, depth: int) : unit =
        let mutable stepX : float = float (float (this.width_jfield)) + columnSpacing
        let mutable stepY : float = float (float (this.height_jfield)) + rowSpacing
        let mutable creation : int = 0
        let mutable row : int = 0
        while row < rows do
            let mutable column : int = 0
            while column < columns do
                let mutable item : GDGameLayer = this.create(state, JR.d2i(float ((x + (float (float (column)) * stepX)))), JR.d2i(float ((y + (float (float (row)) * stepY)))), layer)
                state.variables.set(item.gdObject, "RowID", (row + 1))
                state.variables.set(item.gdObject, "ColumnID", (column + 1))
                state.variables.set(item.gdObject, "CreationID", (creation <- creation + 1; creation))
                state.variables.set(item.gdObject, "BatchID", batch)
                if depth <> 0 then
                    item.gdObject.zOrder <- item.gdObject.placementDepthBase + depth
                    item.moveDXYZ(0, 0, (item.gdObject.zOrder - item.getZP()))
                    state.updateDepth(item)
                column <- column + 1
            row <- row + 1
    
    member this.fill(state: GDInstructionState, target: GDObject, rowSpacing: float, columnSpacing: float, layer: string, depth: int) : unit =
        let mutable jflow = 0
        let mutable stepX : float = float (float (this.width_jfield)) + columnSpacing
        let mutable stepY : float = float (float (this.height_jfield)) + rowSpacing
        if (stepX <= float (0.0)) || (stepY <= float (0.0)) then
            jflow <- 1
        if jflow = 0 then
            let mutable columns : int = JR.d2i(float (JMath.floor((float (float (target.width_jfield)) / stepX))))
            let mutable rows : int = JR.d2i(float (JMath.floor((float (float (target.height_jfield)) / stepY))))
            let mutable row : int = 0
            while row < rows do
                let mutable column : int = 0
                while column < columns do
                    let mutable item : GDGameLayer = this.create(state, (target.X() + JR.d2i(float ((float (float (column)) * stepX)))), (target.Y() + JR.d2i(float ((float (float (row)) * stepY)))), layer)
                    item.gdObject.zOrder <- item.gdObject.placementDepthBase + depth
                    item.moveDXYZ(0, 0, (item.gdObject.zOrder - item.getZP()))
                    state.updateDepth(item)
                    column <- column + 1
                row <- row + 1
    
    member this.create(state: GDInstructionState, x: int, y: int, layer: string) : GDGameLayer =
        this.createSized(state, x, y, layer, this.width_jfield, this.height_jfield, GDObject.NO_SHARED_FRAME)
    
    member this.createSized(state: GDInstructionState, x: int, y: int, layer: string, width: int, height: int, frame: GDWorldImage[]) : GDGameLayer =
        let mutable anyType : GDObject = this.objects.get(width, height, this.name)
        anyType.sharedFrame <- frame
        anyType.set("", x, y, state.creationDepth(layer))
        anyType.gdLayerName <- layer
        anyType.placementDepthBase <- state.layerDepthOffset(layer)
        let mutable instance : GDGameLayer = this.layers.create(this.layout_jfield, (JR.nn(JR.nn(this.name) + JR.nn("_extension_")) + JR.str((let jt = this.sequence in this.sequence <- this.sequence + 1; jt))), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state.layerManager)
        instance.updateGDObject(0L)
        ignore (this.instances.add(instance))
        state.layerManager.insert(instance)
        instance


