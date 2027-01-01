namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDMarchingField =
    [<DefaultValue(false)>] val mutable cellWidth_jfield : float
    [<DefaultValue(false)>] val mutable cellHeight_jfield : float
    [<DefaultValue(false)>] val mutable threshold_jfield : float
    [<DefaultValue(false)>] val mutable outside : bool
    [<DefaultValue(false)>] val mutable interpolated : bool
    [<DefaultValue(false)>] val mutable territoryBorder : float
    [<DefaultValue(false)>] val mutable values : float[][]
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable runs : int[]
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable dirty : bool
    [<DefaultValue(false)>] val mutable hitboxesDirty : bool
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable fill : int
    [<DefaultValue(false)>] val mutable firstRow : int
    [<DefaultValue(false)>] val mutable lastRow : int
    [<DefaultValue(false)>] val mutable floodQueue : int[]
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDMarchingField
    static member EMPTY with get() : GDMarchingField = (GDMarchingField.jclinit(); GDMarchingField.jcell_EMPTY) and set (jvalue: GDMarchingField) = (GDMarchingField.jclinit(); GDMarchingField.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDMarchingField.jclinitDone then GDMarchingField.jclinitRun()
    static member private jclinitRun() : unit =
        GDMarchingField.jclinitDone <- true
        try GDMarchingField.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDMarchingField.jcell_EMPTY <- (new GDMarchingField(0, 0, 1, 1))
        ()
    member this.jfields_GDMarchingField() : unit =
        this.threshold_jfield <- 1.0
        this.territoryBorder <- 19.0
        this.runs <- (Array.zeroCreate<int> (0))
        this.bounds <- (Array.zeroCreate<int> (0))
        this.pixels <- (Array.zeroCreate<int> (0))
        this.floodQueue <- (Array.zeroCreate<int> (0))
        ()
    
    member this.setFill(red: int, green: int, blue: int, alpha: int) : unit =
        this.fill <- (((alpha <<< 24) ||| (red <<< 16)) ||| (green <<< 8)) ||| blue
        this.pixels <- (Array.zeroCreate<int> (this.width_jfield * this.height_jfield))
        this.dirty <- true
    
    member this.fillOpacity() : int =
        int (uint32 (this.fill) >>> 24)
    
    member this.setFillColor(color: int) : unit =
        let mutable next : int = (this.fill &&& 0xff000000) ||| (color &&& 0xffffff)
        if (this.fill <> next) && (not (JR.same(this, GDMarchingField.EMPTY))) then
            this.fill <- next
            this.dirty <- true
    
    member this.setFillOpacity(opacity: int) : unit =
        let mutable next : int = (this.fill &&& 0xffffff) ||| (JMath.max(0, JMath.min(255, opacity)) <<< 24)
        if (this.fill <> next) && (not (JR.same(this, GDMarchingField.EMPTY))) then
            this.fill <- next
            this.dirty <- true
    
    member this.threshold() : float =
        this.threshold_jfield
    
    member this.cellWidth() : float =
        this.cellWidth_jfield
    
    member this.cellHeight() : float =
        this.cellHeight_jfield
    
    member this.fillOutside() : bool =
        this.outside
    
    member this.setInterpolated(value: bool) : unit =
        this.interpolated <- value
    
    member this.setThreshold(threshold: float) : unit =
        if (not (JR.same(this, GDMarchingField.EMPTY))) && (this.threshold_jfield <> threshold) then
            this.threshold_jfield <- threshold
            this.dirty <- true
            this.hitboxesDirty <- true
    
    member this.setFillOutside(value: bool) : unit =
        if (not (JR.same(this, GDMarchingField.EMPTY))) && (this.outside <> value) then
            this.outside <- value
            this.dirty <- true
    
    member this.setCellSize(width: float, height: float) : unit =
        let mutable jflow = 0
        if (((((JR.same(this, GDMarchingField.EMPTY))) || (width < float (1.0))) || (height < float (1.0))) || Double.isNaN_jstatic(width)) || Double.isNaN_jstatic(height) then
            jflow <- 1
        if jflow = 0 then
            if (width <> this.cellWidth_jfield) || (height <> this.cellHeight_jfield) then
                this.cellWidth_jfield <- width
                this.cellHeight_jfield <- height
                if this.interpolated then
                    this.clear()
                this.dirty <- true
                this.hitboxesDirty <- true
    
    member this.valueAt(x: float, y: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable column : int = JR.d2i(float (JMath.floor((x / this.cellWidth_jfield))))
        let mutable row : int = JR.d2i(float (JMath.floor((y / this.cellHeight_jfield))))
        if (((row < 0) || (column < 0)) || (row >= this.values.Length)) || (column >= this.values.[0].Length) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            if not (this.interpolated) then
                jret <- this.values.[row].[column]
                jflow <- 1
            if jflow = 0 then
                if ((row + 1) >= this.rows()) || ((column + 1) >= this.columns()) then
                    jret <- 0.0
                    jflow <- 1
                if jflow = 0 then
                    let mutable gridX : float = x / this.cellWidth_jfield
                    let mutable gridY : float = y / this.cellHeight_jfield
                    let mutable weighted : float = 0.0
                    let mutable total : float = 0.0
                    let mutable v : int = row
                    while jflow = 0 && (v <= (row + 1)) do
                        let mutable u : int = column
                        while jflow = 0 && (u <= (column + 1)) do
                            let mutable distance : float = JMath.hypot((float (float (u)) - gridX), (float (float (v)) - gridY))
                            if distance = float (0.0) then
                                jret <- this.values.[v].[u]
                                jflow <- 1
                            if jflow = 0 then
                                weighted <- weighted + (this.values.[v].[u] / distance)
                                total <- total + (float (1.0) / distance)
                            if jflow = 200002 then jflow <- 0
                            if jflow = 0 then u <- u + 1
                        if jflow = 100002 then jflow <- 0
                        if jflow = 200001 then jflow <- 0
                        if jflow = 0 then v <- v + 1
                    if jflow = 100001 then jflow <- 0
                    if jflow = 0 then
                        jret <- weighted / total
                        jflow <- 1
        jret
    
    member this.contains(x: float, y: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.interpolated && this.outside then
            jret <- this.valueAt(x, y) < this.threshold_jfield
            jflow <- 1
        if jflow = 0 then
            jret <- this.valueAt(x, y) > this.threshold_jfield
            jflow <- 1
        jret
    
    member this.initializeTerritory(border: float) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDMarchingField.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            this.territoryBorder <- border
            this.clear()
            this.stroke(0.0, 0.0, float (this.width_jfield), 0.0, border, 1.5, false)
            this.stroke(float (this.width_jfield), 0.0, float (this.width_jfield), float (this.height_jfield), border, 1.5, false)
            this.stroke(float (this.width_jfield), float (this.height_jfield), 0.0, float (this.height_jfield), border, 1.5, false)
            this.stroke(0.0, float (this.height_jfield), 0.0, 0.0, border, 1.5, false)
            this.draw()
            this.updateHitboxes()
        ()
    
    member this.completion() : int =
        let mutable start : float = this.territoryBorder * 1.5
        let mutable strideX : float = (float (float (this.width_jfield)) - (float (2.0) * start)) / float (9.0)
        let mutable strideY : float = (float (float (this.height_jfield)) - (float (2.0) * start)) / float (9.0)
        let mutable count : int = 0
        let mutable y : int = 0
        while y < 10 do
            let mutable x : int = 0
            while x < 10 do
                if this.valueAt((start + (float (float (x)) * strideX)), (start + (float (float (y)) * strideY))) > float (1.0) then
                    count <- count + 1
                x <- x + 1
            y <- y + 1
        count
    
    member this.visit(x: int, y: int, threshold: float, fillValue: float, erase: bool, count: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (((x < 0) || (x >= this.columns())) || (y < 0)) || (y >= this.rows()) then
            jret <- count
            jflow <- 1
        if jflow = 0 then
            let mutable old : float = this.values.[y].[x]
            if (old = fillValue) || ((if erase then old <= threshold else old >= threshold)) then
                jret <- count
                jflow <- 1
            if jflow = 0 then
                this.values.[y].[x] <- fillValue
                this.floodQueue.[count] <- (y * this.columns()) + x
                jret <- count + 1
                jflow <- 1
        jret
    
    member this.flood(originX: float, originY: float, limit: float, thickness: float, cappingRatio: float, erase: bool) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDMarchingField.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            let mutable columns : int = this.columns()
            let mutable rows : int = this.rows()
            if this.floodQueue.Length < (rows * columns) then
                this.floodQueue <- (Array.zeroCreate<int> (rows * columns))
            let mutable radius : float = thickness / this.cellWidth_jfield
            let mutable fillValue : float = (if erase then float (0) else JMath.max(limit, (((radius * radius) * float (1024.0)) * float (1024.0))))
            let mutable count : int = this.visit(int (JMath.round((originX / this.cellWidth_jfield))), int (JMath.round((originY / this.cellHeight_jfield))), limit, fillValue, erase, 0)
            if count = 0 then
                jflow <- 1
            if jflow = 0 then
                let mutable i : int = 0
                while i < count do
                    let mutable x : int = JR.irem(this.floodQueue.[i], columns)
                    let mutable y : int = JR.idiv(this.floodQueue.[i], columns)
                    count <- this.visit((x - 1), y, limit, fillValue, erase, count)
                    count <- this.visit((x + 1), y, limit, fillValue, erase, count)
                    count <- this.visit(x, (y - 1), limit, fillValue, erase, count)
                    count <- this.visit(x, (y + 1), limit, fillValue, erase, count)
                    i <- i + 1
                if (cappingRatio > float (0.0)) && (thickness > float (0.0)) then
                    let mutable i : int = 0
                    while i < count do
                        let mutable x : int = JR.irem(this.floodQueue.[i], columns)
                        let mutable y : int = JR.idiv(this.floodQueue.[i], columns)
                        if ((((x > 0) && (this.values.[y].[x - 1] <> fillValue)) || (((x + 1) < columns) && (this.values.[y].[x + 1] <> fillValue))) || ((y > 0) && (this.values.[y - 1].[x] <> fillValue))) || (((y + 1) < rows) && (this.values.[y + 1].[x] <> fillValue)) then
                            this.stroke((float (float (x)) * this.cellWidth_jfield), (float (float (y)) * this.cellHeight_jfield), (float (float (x)) * this.cellWidth_jfield), (float (float (y)) * this.cellHeight_jfield), thickness, cappingRatio, erase)
                            this.values.[y].[x] <- fillValue
                        i <- i + 1
                this.dirty <- true
                this.hitboxesDirty <- true
    
    member this.width() : int =
        this.width_jfield
    
    member this.height() : int =
        this.height_jfield
    
    member this.columns() : int =
        this.values.[0].Length
    
    member this.rows() : int =
        this.values.Length
    
    member this.setGridValue(column: int, row: int, value: float) : unit =
        let mutable jflow = 0
        if (((((JR.same(this, GDMarchingField.EMPTY))) || (column < 0)) || (row < 0)) || (column >= this.columns())) || (row >= this.rows()) then
            jflow <- 1
        if jflow = 0 then
            if this.values.[row].[column] <> value then
                this.values.[row].[column] <- value
                this.dirty <- true
                this.hitboxesDirty <- true
    
    member this.transform(coefficient: float, offset: float) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDMarchingField.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            let jarr7 = this.values
            let mutable ji7 = 0
            while ji7 < jarr7.Length do
                let mutable row : float[] = jarr7.[ji7]
                ji7 <- ji7 + 1
                let mutable x : int = 0
                while x < row.Length do
                    row.[x] <- (if coefficient = float (0.0) then offset else (coefficient * row.[x]) + offset)
                    x <- x + 1
            this.dirty <- true
            this.hitboxesDirty <- true
    
    member this.clamp(minimum: float, maximum: float) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDMarchingField.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            let jarr9 = this.values
            let mutable ji9 = 0
            while ji9 < jarr9.Length do
                let mutable row : float[] = jarr9.[ji9]
                ji9 <- ji9 + 1
                let mutable x : int = 0
                while x < row.Length do
                    row.[x] <- JMath.max(minimum, JMath.min(maximum, row.[x]))
                    x <- x + 1
            this.dirty <- true
            this.hitboxesDirty <- true
    
    static member combine(old: float, value: float, operation: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let jsw11 = operation
        let mutable jfall11 = false
        if jflow = 0 && (jfall11 || jsw11 = "Addition") then
            jret <- old + value
            jflow <- 1
            jfall11 <- true
        if jflow = 0 && (jfall11 || jsw11 = "Subtraction") then
            jret <- old - value
            jflow <- 1
            jfall11 <- true
        if jflow = 0 && (jfall11 || jsw11 = "Multiplication") then
            jret <- old * value
            jflow <- 1
            jfall11 <- true
        if jflow = 0 && (jfall11 || jsw11 = "Minimum") then
            jret <- JMath.min(old, value)
            jflow <- 1
            jfall11 <- true
        if jflow = 0 && (jfall11 || not (false || jsw11 = "Addition" || jsw11 = "Subtraction" || jsw11 = "Multiplication" || jsw11 = "Minimum")) then
            jret <- JMath.max(old, value)
            jflow <- 1
            jfall11 <- true
        if jflow = 100011 then jflow <- 0
        jret
    
    member this.hill(centerX: float, centerY: float, height: float, radius: float, opacity: float, cappingRatio: float, operation: string) : unit =
        let mutable jflow = 0
        if ((JR.same(this, GDMarchingField.EMPTY))) || (radius <= float (0.0)) then
            jflow <- 1
        if jflow = 0 then
            let mutable peak : float = JMath.max(1.0, height)
            let mutable scale : float = ((JMath.log(peak) * this.cellWidth_jfield) * this.cellWidth_jfield) / (radius * radius)
            let mutable reach : float = radius * cappingRatio
            let mutable firstX : int = JMath.max(0, JR.d2i(float (JMath.floor(((centerX - reach) / this.cellWidth_jfield)))))
            let mutable lastX : int = JMath.min((this.columns() - 1), JR.d2i(float (JMath.ceil(((centerX + reach) / this.cellWidth_jfield)))))
            let mutable firstY : int = JMath.max(0, JR.d2i(float (JMath.floor(((centerY - reach) / this.cellHeight_jfield)))))
            let mutable lastY : int = JMath.min((this.rows() - 1), JR.d2i(float (JMath.ceil(((centerY + reach) / this.cellHeight_jfield)))))
            let mutable y : int = firstY
            while y <= lastY do
                let mutable dy : float = float (float (y)) - (centerY / this.cellHeight_jfield)
                let mutable x : int = firstX
                while x <= lastX do
                    let mutable dx : float = float (float (x)) - (centerX / this.cellWidth_jfield)
                    let mutable distanceSquared : float = JMath.max((1.0 / float (float ((1024 * 1024)))), ((dx * dx) + (dy * dy)))
                    let mutable strength : float = (opacity * peak) * JMath.exp(((-(distanceSquared)) * scale))
                    this.setGridValue(x, y, GDMarchingField.combine(this.values.[y].[x], strength, operation))
                    x <- x + 1
                y <- y + 1
    
    member this.normal(pointX: float, pointY: float, component_: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (((pointX < float (0.0)) || (pointY < float (0.0))) || (pointX > float (float (this.width_jfield)))) || (pointY > float (float (this.height_jfield))) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            if (this.rows() < 3) || (this.columns() < 3) then
                jret <- float ((if component_ = 2 then 1 else 0))
                jflow <- 1
            if jflow = 0 then
                let mutable gridX : float = JMath.max(1.0, JMath.min(float (this.columns() - 2), (pointX / this.cellWidth_jfield)))
                let mutable gridY : float = JMath.max(1.0, JMath.min(float (this.rows() - 2), (pointY / this.cellHeight_jfield)))
                let mutable column : int = JR.d2i(float (gridX))
                let mutable row : int = JR.d2i(float (gridY))
                let mutable nx : float = 0.0
                let mutable ny : float = 0.0
                let mutable nz : float = 0.0
                let mutable y : int = row
                while float (float (y)) <= JMath.ceil(gridY) do
                    let mutable x : int = column
                    while float (float (x)) <= JMath.ceil(gridX) do
                        let mutable z : float = this.values.[y].[x]
                        let mutable left : float = this.values.[y].[x - 1] - z
                        let mutable right : float = this.values.[y].[x + 1] - z
                        let mutable top : float = this.values.[y - 1].[x] - z
                        let mutable bottom : float = this.values.[y + 1].[x] - z
                        let mutable l : float = JR.idiv(1, JMath.hypot(float (1), left))
                        let mutable r : float = JR.idiv(1, JMath.hypot(float (1), right))
                        let mutable t : float = JR.idiv(1, JMath.hypot(float (1), top))
                        let mutable b : float = JR.idiv(1, JMath.hypot(float (1), bottom))
                        let mutable distance : float = JMath.hypot((gridX - float (float (x))), (gridY - float (float (y))))
                        let mutable weight : float = (if distance = float (0.0) then float (1) else float (1.0) / distance)
                        nx <- nx + ((((left * l) - (right * r)) * (t + b)) * weight)
                        ny <- ny + ((((top * t) - (bottom * b)) * (l + r)) * weight)
                        nz <- nz + (((l + r) * (t + b)) * weight)
                        x <- x + 1
                    y <- y + 1
                let mutable length : float = JMath.sqrt((((nx * nx) + (ny * ny)) + (nz * nz)))
                if length = float (0.0) then
                    jret <- float ((if component_ = 2 then 1 else 0))
                    jflow <- 1
                if jflow = 0 then
                    jret <- ((if component_ = 0 then nx else (if component_ = 1 then ny else nz))) / length
                    jflow <- 1
        jret
    
    member this.merge(source: GDMarchingField, operation: string) : unit =
        let mutable jflow = 0
        if ((JR.same(this, GDMarchingField.EMPTY))) || ((JR.same(source, GDMarchingField.EMPTY))) then
            jflow <- 1
        if jflow = 0 then
            let mutable rows : int = JMath.min(this.values.Length, source.values.Length)
            let mutable columns : int = JMath.min(this.values.[0].Length, source.values.[0].Length)
            let mutable row : int = 0
            while row < rows do
                let mutable output : float[] = this.values.[row]
                let mutable input : float[] = source.values.[row]
                let mutable column : int = 0
                while column < columns do
                    let mutable old : float = output.[column]
                    let mutable value : float = input.[column]
                    output.[column] <- GDMarchingField.combine(old, value, operation)
                    if output.[column] <> old then
                        this.dirty <- true
                        this.hitboxesDirty <- true
                    column <- column + 1
                row <- row + 1
    
    member this.clear() : unit =
        let mutable columns : int = 1 + JR.d2i(float (JMath.ceil((float (float (this.width_jfield)) / this.cellWidth_jfield))))
        let mutable rows : int = 1 + JR.d2i(float (JMath.ceil((float (float (this.height_jfield)) / this.cellHeight_jfield))))
        if (this.values.Length <> rows) || (this.values.[0].Length <> columns) then
            this.values <- (JR.newArray2<float>(rows, columns))
        else
            let jarr18 = this.values
            let mutable ji18 = 0
            while ji18 < jarr18.Length do
                let mutable row : float[] = jarr18.[ji18]
                ji18 <- ji18 + 1
                ignore (Arrays.fill(row, 0.0))
        this.dirty <- true
        this.hitboxesDirty <- true
    
    new (width: int, height: int, cellWidth: int, cellHeight: int) as this =
        GDMarchingField.jclinit()
        {  }
        then
            this.jfields_GDMarchingField()
            this.jctor1(width, height, cellWidth, cellHeight)
    member this.jctor1(width: int, height: int, cellWidth: int, cellHeight: int) : unit =
        this.width_jfield <- width
        this.height_jfield <- height
        this.cellWidth_jfield <- float (JMath.max(1, cellWidth))
        this.cellHeight_jfield <- float (JMath.max(1, cellHeight))
        this.values <- (JR.newArray2<float>(1 + JR.d2i(float (JMath.ceil((float (float (height)) / this.cellHeight_jfield)))), 1 + JR.d2i(float (JMath.ceil((float (float (width)) / this.cellWidth_jfield))))))
        ()
    
    member this.stroke(startX: float, startY: float, endX: float, endY: float, radius: float, cap: float, erase: bool) : unit =
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false)
        ()
    
    member this.stroke(startX: float, startY: float, endX: float, endY: float, radius: float, cap: float, erase: bool, additive: bool) : unit =
        let mutable jflow = 0
        if (radius <= float (0.0)) || ((JR.same(this, GDMarchingField.EMPTY))) then
            jflow <- 1
        if jflow = 0 then
            let mutable dx : float = endX - startX
            let mutable dy : float = endY - startY
            let mutable length2 : float = (dx * dx) + (dy * dy)
            let mutable r2 : float = radius * radius
            let mutable reach : float = (if cap <= float (0.0) then Double.POSITIVE_INFINITY else cap * radius)
            let mutable firstX : int = JMath.max(0, JR.d2i(float (JMath.ceil(((JMath.min(startX, endX) - reach) / this.cellWidth_jfield)))))
            let mutable lastX : int = JMath.min((this.values.[0].Length - 1), JR.d2i(float (JMath.floor(((JMath.max(startX, endX) + reach) / this.cellWidth_jfield)))))
            let mutable firstY : int = JMath.max(0, JR.d2i(float (JMath.ceil(((JMath.min(startY, endY) - reach) / this.cellHeight_jfield)))))
            let mutable lastY : int = JMath.min((this.values.Length - 1), JR.d2i(float (JMath.floor(((JMath.max(startY, endY) + reach) / this.cellHeight_jfield)))))
            let mutable row : int = firstY
            while jflow = 0 && (row <= lastY) do
                let mutable y : float = (float (float (row)) * this.cellHeight_jfield) - startY
                let mutable col : int = firstX
                while jflow = 0 && (col <= lastX) do
                    let mutable x : float = (float (float (col)) * this.cellWidth_jfield) - startX
                    let mutable t : float = (if length2 = float (0.0) then float (0) else JMath.max(0.0, JMath.min(1.0, (((x * dx) + (y * dy)) / length2))))
                    let mutable a : float = x - (t * dx)
                    let mutable b : float = y - (t * dy)
                    let mutable d2 : float = (a * a) + (b * b)
                    if (cap > float (0.0)) && (d2 > ((cap * cap) * r2)) then
                        jflow <- 200020
                    if jflow = 0 then
                        let mutable old : float = this.values.[row].[col]
                        let mutable strength : float = r2 / JMath.max(d2, 0.000001)
                        let mutable value : float = (if erase then JMath.min(old, (d2 / r2)) else (if additive then old + strength else JMath.max(old, strength)))
                        if old <> value then
                            this.values.[row].[col] <- value
                            this.dirty <- true
                            this.hitboxesDirty <- true
                    if jflow = 200020 then jflow <- 0
                    if jflow = 0 then col <- col + 1
                if jflow = 100020 then jflow <- 0
                if jflow = 200019 then jflow <- 0
                if jflow = 0 then row <- row + 1
            if jflow = 100019 then jflow <- 0
    
    member this.spans(vertical: bool) : int[] =
        let mutable jflow = 0
        let mutable jret : int[] = Unchecked.defaultof<int[]>
        let mutable across : int = (if vertical then this.height_jfield else this.width_jfield)
        let mutable along : int = (if vertical then this.width_jfield else this.height_jfield)
        let mutable step : float = (if vertical then this.cellHeight_jfield else this.cellWidth_jfield)
        let mutable stride : float = (if vertical then this.cellWidth_jfield else this.cellHeight_jfield)
        let mutable axis : int = (if vertical then 1 else 0)
        let mutable cells : int = ((if vertical then this.values.Length else this.values.[0].Length)) - 1
        let mutable strips : int = ((if vertical then this.values.[0].Length else this.values.Length)) - 1
        let mutable inverse : bool = (not (vertical)) && this.outside
        let mutable result : int[] = (Array.zeroCreate<int> (128))
        let mutable size : int = 0
        let mutable offset : int = 0
        while jflow = 0 && (offset < along) do
            let mutable index : int = JR.d2i(float ((float (float (offset)) / stride)))
            if index >= strips then
                jflow <- 100021
            if jflow = 0 then
                let mutable fraction : float = JMath.min(1.0, (((float (float (offset)) % stride) + 0.5) / stride))
                let mutable start : int = -1
                let mutable previous : float = 0.0
                let mutable wasInside : bool = false
                let mutable i : int = 0
                while jflow = 0 && (i <= cells) do
                    let mutable lo : float = (if vertical then this.values.[i].[index] else this.values.[index].[i])
                    let mutable hi : float = (if vertical then this.values.[i].[index + 1] else this.values.[index + 1].[i])
                    let mutable value : float = lo + ((hi - lo) * fraction)
                    let mutable inside : bool = inverse <> (value >= this.threshold_jfield)
                    if (inside <> wasInside) || (inside && (i = cells)) then
                        let mutable edge : int = 0
                        if inside && wasInside then
                            edge <- across
                        elif i = 0 then
                            edge <- 0
                        else
                            edge <- JMath.min(across, int (JMath.round(((float (float (i - 1)) + ((this.threshold_jfield - previous) / (value - previous))) * step))))
                        if inside && (not (wasInside)) then
                            start <- edge
                        wasInside <- inside
                        if (not (inside)) || (i = cells) then
                            if (size + 4) > result.Length then
                                result <- Arrays.copyOf(result, (result.Length * 2))
                            let mutable end_ : int = (if inside then across else edge)
                            let mutable thickness : int = JMath.min(2, (along - offset))
                            if end_ = start then
                                previous <- value
                                jflow <- 200022
                            if jflow = 0 then
                                if (((size >= 4) && (result.[(size - 4) + axis] = start)) && (result.[(size - 2) + axis] = (end_ - start))) && ((result.[(size - 3) - axis] + result.[(size - 1) - axis]) = offset) then
                                    result.[(size - 1) - axis] <- result.[(size - 1) - axis] + thickness
                                    previous <- value
                                    jflow <- 200022
                                if jflow = 0 then
                                    result.[(let jt = size in size <- size + 1; jt)] <- (if vertical then offset else start)
                                    result.[(let jt = size in size <- size + 1; jt)] <- (if vertical then start else offset)
                                    result.[(let jt = size in size <- size + 1; jt)] <- (if vertical then thickness else end_ - start)
                                    result.[(let jt = size in size <- size + 1; jt)] <- (if vertical then end_ - start else thickness)
                    if jflow = 0 then
                        previous <- value
                    if jflow = 200022 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100022 then jflow <- 0
            if jflow = 200021 then jflow <- 0
            if jflow = 0 then offset <- offset + 2
        if jflow = 100021 then jflow <- 0
        if jflow = 0 then
            jret <- Arrays.copyOf(result, size)
            jflow <- 1
        jret
    
    member this.draw() : unit =
        if this.dirty then
            this.runs <- this.spans(false)
            if this.pixels.Length > 0 then
                ignore (Arrays.fill(this.pixels, 0))
                this.firstRow <- this.height_jfield
                this.lastRow <- 0
                let mutable i : int = 0
                while i < this.runs.Length do
                    let mutable top : int = this.runs.[i + 1]
                    let mutable bottom : int = top + this.runs.[i + 3]
                    this.firstRow <- JMath.min(this.firstRow, top)
                    this.lastRow <- JMath.max(this.lastRow, bottom)
                    let mutable y : int = top
                    while y < bottom do
                        let mutable start : int = (this.width_jfield * y) + this.runs.[i]
                        ignore (Arrays.fill(this.pixels, start, (start + this.runs.[i + 2]), this.fill))
                        y <- y + 1
                    i <- i + 4
            this.dirty <- false
    
    member this.updateHitboxes() : unit =
        if this.hitboxesDirty then
            this.bounds <- this.spans(true)
            this.hitboxesDirty <- false
    
    member this.hitboxes() : int[] =
        this.bounds
    
    member this.paintFill(graphics: Graphics) : unit =
        if this.lastRow > this.firstRow then
            graphics.drawRGB(this.pixels, (this.firstRow * this.width_jfield), this.width_jfield, 0, this.firstRow, this.width_jfield, (this.lastRow - this.firstRow), true)
    
    member this.paint(graphics: Graphics, image: GDWorldImage, x: int, y: int) : unit =
        let mutable spans : int[] = this.runs
        let mutable i : int = 0
        while i < spans.Length do
            image.region(graphics, x, y, spans.[i], spans.[i + 1], spans.[i + 2], spans.[i + 3])
            i <- i + 4


