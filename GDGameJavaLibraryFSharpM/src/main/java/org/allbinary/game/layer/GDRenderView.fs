namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRenderView =
    [<DefaultValue(false)>] val mutable layers : AllBinaryGameLayerManager
    [<DefaultValue(false)>] val mutable left_jfield : int
    [<DefaultValue(false)>] val mutable top_jfield : int
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable excluded : string
    [<DefaultValue(false)>] val mutable projectPart : string
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDRenderView
    static member EMPTY with get() : GDRenderView = (GDRenderView.jclinit(); GDRenderView.jcell_EMPTY) and set (jvalue: GDRenderView) = (GDRenderView.jclinit(); GDRenderView.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRenderView.jclinitDone then GDRenderView.jclinitRun()
    static member private jclinitRun() : unit =
        GDRenderView.jclinitDone <- true
        try GDRenderView.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRenderView.jcell_EMPTY <- (new GDRenderView())
        ()
    new () as this =
        GDRenderView.jclinit()
        {  }
        then
            this.jfields_GDRenderView()
    member this.jfields_GDRenderView() : unit =
        this.layers <- AllBinaryGameLayerManager.getNullInstance()
        this.excluded <- ""
        this.projectPart <- ""
        ()
    
    member this.showProject(part: string, width: int, height: int) : unit =
        this.width_jfield <- width
        this.height_jfield <- height
        this.projectPart <- part
    
    member this.capture(layers: AllBinaryGameLayerManager, left: int, top: int, width: int, height: int, excluded: string) : unit =
        this.layers <- layers
        this.left_jfield <- left
        this.top_jfield <- top
        this.width_jfield <- width
        this.height_jfield <- height
        this.excluded <- excluded
    
    member this.paint(graphics: Graphics, x: int, y: int, width: int, height: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.length(this.projectPart) > 0 then
            let mutable color : int = graphics.getColor()
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width_jfield, this.height_jfield)
            graphics.setColor(color)
            jret <- true
            jflow <- 1
        if jflow = 0 then
            if (((this.width_jfield <= 0) || (this.height_jfield <= 0)) || (width <= 0)) || (height <= 0) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable clipX : int = graphics.getClipX()
                let mutable clipY : int = graphics.getClipY()
                let mutable clipW : int = graphics.getClipWidth()
                let mutable clipH : int = graphics.getClipHeight()
                if (((x >= (clipX + clipW)) || (y >= (clipY + clipH))) || ((x + width) <= clipX)) || ((y + height) <= clipY) then
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    let mutable projection : GDCameraProjection = GDCameraProjection.getInstance()
                    let mutable saved : int = projection.clipViewport(graphics, x, y, width, height)
                    let mutable mapped : bool = false
                    try
                        mapped <- projection.viewport(graphics, x, y, (float32 (width) / float32 (float32 (this.width_jfield))), (float32 (height) / float32 (float32 (this.height_jfield))))
                        if not (mapped) then
                            jret <- false
                            jflow <- 1
                        if jflow = 0 then
                            let mutable i : int = this.layers.getSize() - 1
                            while jflow = 0 && (i >= 0) do
                                if not (((box (this.layers.getLayerAt(i)) :? GDGameLayer))) then
                                    jflow <- 200001
                                if jflow = 0 then
                                    let mutable item : GDGameLayer = (box (this.layers.getLayerAt(i)) :?> GDGameLayer)
                                    if (((not (item.isVisible())) || item.isDestroyed()) || (not (JR.same(item.renderView, GDRenderView.EMPTY)))) || JString.equals(this.excluded, item.gdObject.name) then
                                        jflow <- 200001
                                    if jflow = 0 then
                                        item.paintView(graphics, this.left_jfield, this.top_jfield, true)
                                if jflow = 200001 then jflow <- 0
                                if jflow = 0 then i <- i - 1
                            if jflow = 100001 then jflow <- 0
                    finally
                        if mapped then
                            projection.transform(graphics, 1.0)
                        projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
                    if jflow = 0 then
                        jret <- true
                        jflow <- 1
        jret


