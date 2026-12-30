// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
type GDMarchingField struct {
    CellWidthField float64
    CellHeightField float64
    ThresholdField float64
    Outside bool
    Interpolated bool
    TerritoryBorder float64
    Values [][]float64
    WidthField int
    HeightField int
    Runs []int
    Bounds []int
    Dirty bool
    HitboxesDirty bool
    Pixels []int
    Fill int
    FirstRow int
    LastRow int
    FloodQueue []int
}

var GDMarchingField_EMPTY *GDMarchingField 

func (this *GDMarchingField) initFields() {
    
    
    this.ThresholdField = 1.0
    
    
    this.TerritoryBorder = 19.0
    
    
    
    this.Runs = make([]int, 0)
    this.Bounds = make([]int, 0)
    
    
    this.Pixels = make([]int, 0)
    
    
    
    this.FloodQueue = make([]int, 0)
}


func (this *GDMarchingField) SetFill(red int, green int, blue int, alpha int) {
        this.Fill = (alpha << 24) | (red << 16) | (green << 8) | blue
        this.Pixels = make([]int, this.WidthField * this.HeightField)
        this.Dirty = true
}


func (this *GDMarchingField) FillOpacity() int {
        return int(uint32(this.Fill) >> (24))
}


func (this *GDMarchingField) SetFillColor(color int) {
        var next int = (this.Fill & 0xff000000) | (color & 0xffffff); _ = next
        if this.Fill != next && !Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            this.Fill = next
            this.Dirty = true
        }
}


func (this *GDMarchingField) SetFillOpacity(opacity int) {
        var next int = (this.Fill & 0xffffff) | (max(0, min(255, opacity)) << 24); _ = next
        if this.Fill != next && !Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            this.Fill = next
            this.Dirty = true
        }
}


func (this *GDMarchingField) Threshold() float64 {
        return this.ThresholdField
}


func (this *GDMarchingField) CellWidth() float64 {
        return this.CellWidthField
}


func (this *GDMarchingField) CellHeight() float64 {
        return this.CellHeightField
}


func (this *GDMarchingField) FillOutside() bool {
        return this.Outside
}


func (this *GDMarchingField) SetInterpolated(value bool) {
        this.Interpolated = value
}


func (this *GDMarchingField) SetThreshold(threshold float64) {
        if !Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) && this.ThresholdField != threshold {
            this.ThresholdField = threshold
            this.Dirty = true
            this.HitboxesDirty = true
        }
}


func (this *GDMarchingField) SetFillOutside(value bool) {
        if !Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) && this.Outside != value {
            this.Outside = value
            this.Dirty = true
        }
}


func (this *GDMarchingField) SetCellSize(width float64, height float64) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) || width < 1.0 || height < 1.0 || math.IsNaN(float64(width)) || math.IsNaN(float64(height)) {
            return
        }
        if width != this.CellWidthField || height != this.CellHeightField {
            this.CellWidthField = width
            this.CellHeightField = height
            if this.Interpolated {
                this.Clear()
            }
            this.Dirty = true
            this.HitboxesDirty = true
        }
}


func (this *GDMarchingField) ValueAt(x float64, y float64) float64 {
        var column int = int(math.Floor(float64(x / this.CellWidthField))); _ = column
        var row int = int(math.Floor(float64(y / this.CellHeightField))); _ = row
        if row < 0 || column < 0 || row >= len(this.Values) || column >= len(this.Values[0]) {
            return 0.0
        }
        if !this.Interpolated {
            return float64(this.Values[row][column])
        }
        if row + 1 >= this.Rows() || column + 1 >= this.Columns() {
            return 0.0
        }
        var gridX float64 = x / this.CellWidthField; _ = gridX
        var gridY float64 = y / this.CellHeightField; _ = gridY
        var weighted float64 = 0.0; _ = weighted
        var total float64 = 0.0; _ = total
        for v := int(row); v <= row + 1; v++ {
            for u := int(column); u <= column + 1; u++ {
                var distance float64 = math.Hypot(float64(float64(u) - gridX), float64(float64(v) - gridY)); _ = distance
                if distance == 0.0 {
                    return float64(this.Values[v][u])
                }
                weighted += float64(this.Values[v][u]) / distance
                total += 1.0 / distance
            }
        }
        return weighted / total
}


func (this *GDMarchingField) Contains(x float64, y float64) bool {
        if this.Interpolated && this.Outside {
            return this.ValueAt(x, y) < this.ThresholdField
        }
        return this.ValueAt(x, y) > this.ThresholdField
}


func (this *GDMarchingField) InitializeTerritory(border float64) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            return
        }
        this.TerritoryBorder = border
        this.Clear()
        this.Stroke(0.0, 0.0, float64(this.WidthField), 0.0, border, 1.5, false)
        this.Stroke(float64(this.WidthField), 0.0, float64(this.WidthField), float64(this.HeightField), border, 1.5, false)
        this.Stroke(float64(this.WidthField), float64(this.HeightField), 0.0, float64(this.HeightField), border, 1.5, false)
        this.Stroke(0.0, float64(this.HeightField), 0.0, 0.0, border, 1.5, false)
        this.Draw()
        this.UpdateHitboxes()
}


func (this *GDMarchingField) Completion() int {
        var start float64 = this.TerritoryBorder * 1.5; _ = start
        var strideX float64 = (float64(this.WidthField) - 2.0 * start) / 9.0; _ = strideX
        var strideY float64 = (float64(this.HeightField) - 2.0 * start) / 9.0; _ = strideY
        var count int = 0; _ = count
        for y := int(0); y < 10; y++ {
            for x := int(0); x < 10; x++ {
                if this.ValueAt(start + float64(x) * strideX, start + float64(y) * strideY) > 1.0 {
                    count++
                }
            }
        }
        return count
}


func (this *GDMarchingField) Visit(x int, y int, threshold float64, fillValue float64, erase bool, count int) int {
        if x < 0 || x >= this.Columns() || y < 0 || y >= this.Rows() {
            return count
        }
        var old float64 = float64(this.Values[y][x]); _ = old
        if old == fillValue || (func() bool { if erase { return old <= threshold }; return old >= threshold }()) {
            return count
        }
        this.Values[y][x] = fillValue
        this.FloodQueue[count] = y * this.Columns() + x
        return count + 1
}


func (this *GDMarchingField) Flood(originX float64, originY float64, limit float64, thickness float64, cappingRatio float64, erase bool) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            return
        }
        var columns int = this.Columns(); _ = columns
        var rows int = this.Rows(); _ = rows
        if len(this.FloodQueue) < rows * columns {
            this.FloodQueue = make([]int, rows * columns)
        }
        var radius float64 = thickness / this.CellWidthField; _ = radius
        var fillValue float64 = func() float64 { if erase { return 0.0 }; return max(limit, radius * radius * 1024.0 * 1024.0) }(); _ = fillValue
        var count int = this.Visit(int(int64(math.Floor(float64(originX / this.CellWidthField) + 0.5))), int(int64(math.Floor(float64(originY / this.CellHeightField) + 0.5))), limit, fillValue, erase, 0); _ = count
        if count == 0 {
            return
        }
        for i := int(0); i < count; i++ {
            var x int = this.FloodQueue[i] % columns; _ = x
            var y int = this.FloodQueue[i] / columns; _ = y
            count = this.Visit(x - 1, y, limit, fillValue, erase, count)
            count = this.Visit(x + 1, y, limit, fillValue, erase, count)
            count = this.Visit(x, y - 1, limit, fillValue, erase, count)
            count = this.Visit(x, y + 1, limit, fillValue, erase, count)
        }
        if cappingRatio > 0.0 && thickness > 0.0 {
            for i := int(0); i < count; i++ {
                var x int = this.FloodQueue[i] % columns; _ = x
                var y int = this.FloodQueue[i] / columns; _ = y
                if (x > 0 && this.Values[y][x - 1] != fillValue) || (x + 1 < columns && this.Values[y][x + 1] != fillValue) || (y > 0 && this.Values[y - 1][x] != fillValue) || (y + 1 < rows && this.Values[y + 1][x] != fillValue) {
                    this.Stroke(float64(x) * this.CellWidthField, float64(y) * this.CellHeightField, float64(x) * this.CellWidthField, float64(y) * this.CellHeightField, thickness, cappingRatio, erase)
                    this.Values[y][x] = fillValue
                }
            }
        }
        this.Dirty = true
        this.HitboxesDirty = true
}


func (this *GDMarchingField) Width() int {
        return this.WidthField
}


func (this *GDMarchingField) Height() int {
        return this.HeightField
}


func (this *GDMarchingField) Columns() int {
        return len(this.Values[0])
}


func (this *GDMarchingField) Rows() int {
        return len(this.Values)
}


func (this *GDMarchingField) SetGridValue(column int, row int, value float64) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) || column < 0 || row < 0 || column >= this.Columns() || row >= this.Rows() {
            return
        }
        if this.Values[row][column] != value {
            this.Values[row][column] = value
            this.Dirty = true
            this.HitboxesDirty = true
        }
}


func (this *GDMarchingField) Transform(coefficient float64, offset float64) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            return
        }
        for row := range Java_DesktopRange[[]float64](this.Values) { _ = row;
            for x := int(0); x < len(row); x++ {
                row[x] = func() float64 { if coefficient == 0.0 { return offset }; return coefficient * row[x] + offset }()
            }
        }
        this.Dirty = true
        this.HitboxesDirty = true
}


func (this *GDMarchingField) Clamp(minimum float64, maximum float64) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            return
        }
        for row := range Java_DesktopRange[[]float64](this.Values) { _ = row;
            for x := int(0); x < len(row); x++ {
                row[x] = max(minimum, min(maximum, row[x]))
            }
        }
        this.Dirty = true
        this.HitboxesDirty = true
}


func GDMarchingField_Combine(old float64, value float64, operation string) float64 {
GDMarchingField_EnsureInitialized()

        switch operation {
            case "Addition":
                return old + value
            case "Subtraction":
                return old - value
            case "Multiplication":
                return old * value
            case "Minimum":
                return min(old, value)
            default:
                return max(old, value)
        }
    panic("unreachable")
}


func (this *GDMarchingField) Hill(centerX float64, centerY float64, height float64, radius float64, opacity float64, cappingRatio float64, operation string) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) || radius <= 0.0 {
            return
        }
        var peak float64 = max(1.0, height); _ = peak
        var scale float64 = math.Log(float64(peak)) * this.CellWidthField * this.CellWidthField / (radius * radius); _ = scale
        var reach float64 = radius * cappingRatio; _ = reach
        var firstX int = max(0, int(math.Floor(float64((centerX - reach) / this.CellWidthField)))); _ = firstX
        var lastX int = min(this.Columns() - 1, int(math.Ceil(float64((centerX + reach) / this.CellWidthField)))); _ = lastX
        var firstY int = max(0, int(math.Floor(float64((centerY - reach) / this.CellHeightField)))); _ = firstY
        var lastY int = min(this.Rows() - 1, int(math.Ceil(float64((centerY + reach) / this.CellHeightField)))); _ = lastY
        for y := int(firstY); y <= lastY; y++ {
            var dy float64 = float64(y) - centerY / this.CellHeightField; _ = dy
            for x := int(firstX); x <= lastX; x++ {
                var dx float64 = float64(x) - centerX / this.CellWidthField; _ = dx
                var distanceSquared float64 = max(1.0 / float64((1024 * 1024)), dx * dx + dy * dy); _ = distanceSquared
                var strength float64 = opacity * peak * math.Exp(float64(-distanceSquared * scale)); _ = strength
                this.SetGridValue(x, y, GDMarchingField_Combine(float64(this.Values[y][x]), strength, operation))
            }
        }
}


func (this *GDMarchingField) Normal(pointX float64, pointY float64, component int) float64 {
        if pointX < 0.0 || pointY < 0.0 || pointX > float64(this.WidthField) || pointY > float64(this.HeightField) {
            return 0.0
        }
        if this.Rows() < 3 || this.Columns() < 3 {
            return float64(func() int { if component == 2 { return 1 }; return 0 }())
        }
        var gridX float64 = max(1.0, min(float64(this.Columns() - 2), pointX / this.CellWidthField)); _ = gridX
        var gridY float64 = max(1.0, min(float64(this.Rows() - 2), pointY / this.CellHeightField)); _ = gridY
        var column int = int(gridX); _ = column
        var row int = int(gridY); _ = row
        var nx float64 = 0.0; _ = nx
        var ny float64 = 0.0; _ = ny
        var nz float64 = 0.0; _ = nz
        for y := int(row); float64(y) <= math.Ceil(float64(gridY)); y++ {
            for x := int(column); float64(x) <= math.Ceil(float64(gridX)); x++ {
                var z float64 = float64(this.Values[y][x]); _ = z
                var left float64 = float64(this.Values[y][x - 1]) - z; _ = left
                var right float64 = float64(this.Values[y][x + 1]) - z; _ = right
                var top float64 = float64(this.Values[y - 1][x]) - z; _ = top
                var bottom float64 = float64(this.Values[y + 1][x]) - z; _ = bottom
                var l float64 = 1.0 / math.Hypot(float64(1), float64(left)); _ = l
                var r float64 = 1.0 / math.Hypot(float64(1), float64(right)); _ = r
                var t float64 = 1.0 / math.Hypot(float64(1), float64(top)); _ = t
                var b float64 = 1.0 / math.Hypot(float64(1), float64(bottom)); _ = b
                var distance float64 = math.Hypot(float64(gridX - float64(x)), float64(gridY - float64(y))); _ = distance
                var weight float64 = func() float64 { if distance == 0.0 { return 1.0 }; return 1.0 / distance }(); _ = weight
                nx += (left * l - right * r) * (t + b) * weight
                ny += (top * t - bottom * b) * (l + r) * weight
                nz += (l + r) * (t + b) * weight
            }
        }
        var length float64 = math.Sqrt(float64(nx * nx + ny * ny + nz * nz)); _ = length
        if length == 0.0 {
            return float64(func() int { if component == 2 { return 1 }; return 0 }())
        }
        return (func() float64 { if component == 0 { return nx }; return func() float64 { if component == 1 { return ny }; return nz }() }()) / length
}


func (this *GDMarchingField) Merge(source *GDMarchingField, operation string) {
        if Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) || source == (*GDMarchingField_EMPTY_Access()) {
            return
        }
        var rows int = min(len(this.Values), len(source.Values)); _ = rows
        var columns int = min(len(this.Values[0]), len(source.Values[0])); _ = columns
        for row := int(0); row < rows; row++ {
            var output []float64 = this.Values[row]; _ = output
            var input []float64 = source.Values[row]; _ = input
            for column := int(0); column < columns; column++ {
                var old float64 = output[column]; _ = old
                var value float64 = input[column]; _ = value
                output[column] = GDMarchingField_Combine(old, value, operation)
                if output[column] != old {
                    this.Dirty = true
                    this.HitboxesDirty = true
                }
            }
        }
}


func (this *GDMarchingField) Clear() {
        var columns int = 1 + int(math.Ceil(float64(float64(this.WidthField) / this.CellWidthField))); _ = columns
        var rows int = 1 + int(math.Ceil(float64(float64(this.HeightField) / this.CellHeightField))); _ = rows
        if len(this.Values) != rows || len(this.Values[0]) != columns {
            this.Values = func() [][]float64 { array := make([][]float64, rows); for index := range array { array[index] = make([]float64, columns) }; return array }()
        } else {
            for row := range Java_DesktopRange[[]float64](this.Values) { _ = row;
                Arrays_Fill(row, 0.0)
            }
        }
        this.Dirty = true
        this.HitboxesDirty = true
}


func NewGDMarchingField(width int, height int, cellWidth int, cellHeight int) *GDMarchingField {
javaObject := new(GDMarchingField)
 return JavaInit_NewGDMarchingField(javaObject, javaObject, width, height, cellWidth, cellHeight) }
func JavaInit_NewGDMarchingField(this *GDMarchingField, javaSelf any, width int, height int, cellWidth int, cellHeight int) *GDMarchingField {
GDMarchingField_EnsureInitialized()

    
    this.initFields()
        this.WidthField = width
        this.HeightField = height
        this.CellWidthField = float64(max(1, cellWidth))
        this.CellHeightField = float64(max(1, cellHeight))
        this.Values = func() [][]float64 { array := make([][]float64, 1 + int(math.Ceil(float64(float64(height) / this.CellHeightField)))); for index := range array { array[index] = make([]float64, 1 + int(math.Ceil(float64(float64(width) / this.CellWidthField)))) }; return array }()
    return this
}


func (this *GDMarchingField) Stroke_1(startX float64, startY float64, endX float64, endY float64, radius float64, cap_ float64, erase bool) {
        this.Stroke(startX, startY, endX, endY, radius, cap_, erase, false)
}

// Java overloads of GDMarchingField.stroke
func (this *GDMarchingField) Stroke(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 7 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[float64](args[3], pass) && Java_IsArg[float64](args[4], pass) && Java_IsArg[float64](args[5], pass) && Java_IsArg[bool](args[6], pass) {
            this.Stroke_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[float64](args[3]), Java_Arg[float64](args[4]), Java_Arg[float64](args[5]), Java_Arg[bool](args[6]))
            return
        }
        if len(args) == 8 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[float64](args[3], pass) && Java_IsArg[float64](args[4], pass) && Java_IsArg[float64](args[5], pass) && Java_IsArg[bool](args[6], pass) && Java_IsArg[bool](args[7], pass) {
            this.Stroke_2(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[float64](args[3]), Java_Arg[float64](args[4]), Java_Arg[float64](args[5]), Java_Arg[bool](args[6]), Java_Arg[bool](args[7]))
            return
        }
    }
    panic("No Java overload of GDMarchingField.stroke for the arguments")
}


func (this *GDMarchingField) Stroke_2(startX float64, startY float64, endX float64, endY float64, radius float64, cap_ float64, erase bool, additive bool) {
        if radius <= 0.0 || Java_SameObject(this, (*GDMarchingField_EMPTY_Access())) {
            return
        }
        var dx float64 = endX - startX; _ = dx
        var dy float64 = endY - startY; _ = dy
        var length2 float64 = dx * dx + dy * dy; _ = length2
        var r2 float64 = radius * radius; _ = r2
        var reach float64 = func() float64 { if cap_ <= 0.0 { return Double_POSITIVE_INFINITY }; return cap_ * radius }(); _ = reach
        var firstX int = max(0, int(math.Ceil(float64((min(startX, endX) - reach) / this.CellWidthField)))); _ = firstX
        var lastX int = min(len(this.Values[0]) - 1, int(math.Floor(float64((max(startX, endX) + reach) / this.CellWidthField)))); _ = lastX
        var firstY int = max(0, int(math.Ceil(float64((min(startY, endY) - reach) / this.CellHeightField)))); _ = firstY
        var lastY int = min(len(this.Values) - 1, int(math.Floor(float64((max(startY, endY) + reach) / this.CellHeightField)))); _ = lastY
        for row := int(firstY); row <= lastY; row++ {
            var y float64 = float64(row) * this.CellHeightField - startY; _ = y
            for col := int(firstX); col <= lastX; col++ {
                var x float64 = float64(col) * this.CellWidthField - startX; _ = x
                var t float64 = func() float64 { if length2 == 0.0 { return 0.0 }; return max(0.0, min(1.0, (x * dx + y * dy) / length2)) }(); _ = t
                var a float64 = x - t * dx; _ = a
                var b float64 = y - t * dy; _ = b
                var d2 float64 = a * a + b * b; _ = d2
                if cap_ > 0.0 && d2 > cap_ * cap_ * r2 {
                    continue
                }
                var old float64 = float64(this.Values[row][col]); _ = old
                var strength float64 = r2 / max(d2, 0.000001); _ = strength
                var value float64 = func() float64 { if erase { return min(old, d2 / r2) }; return func() float64 { if additive { return old + strength }; return max(old, strength) }() }(); _ = value
                if old != value {
                    this.Values[row][col] = value
                    this.Dirty = true
                    this.HitboxesDirty = true
                }
            }
        }
}


func (this *GDMarchingField) Spans(vertical bool) []int {
        var across int = func() int { if vertical { return this.HeightField }; return this.WidthField }(); _ = across
        var along int = func() int { if vertical { return this.WidthField }; return this.HeightField }(); _ = along
        var step float64 = func() float64 { if vertical { return this.CellHeightField }; return this.CellWidthField }(); _ = step
        var stride float64 = func() float64 { if vertical { return this.CellWidthField }; return this.CellHeightField }(); _ = stride
        var axis int = func() int { if vertical { return 1 }; return 0 }(); _ = axis
        var cells int = (func() int { if vertical { return len(this.Values) }; return len(this.Values[0]) }()) - 1; _ = cells
        var strips int = (func() int { if vertical { return len(this.Values[0]) }; return len(this.Values) }()) - 1; _ = strips
        var inverse bool = !vertical && this.Outside; _ = inverse
        var result []int = make([]int, 128); _ = result
        var size int = 0; _ = size
        for offset := int(0); offset < along; offset += 2 {
            var index int = int((float64(offset) / stride)); _ = index
            if index >= strips {
                break
            }
            var fraction float64 = min(1.0, (float64(math.Mod(float64(offset), float64(stride))) + 0.5) / stride); _ = fraction
            var start int = -1; _ = start
            var previous float64 = 0.0; _ = previous
            var wasInside bool = false; _ = wasInside
            for i := int(0); i <= cells; i++ {
                var lo float64 = func() float64 { if vertical { return this.Values[i][index] }; return this.Values[index][i] }(); _ = lo
                var hi float64 = func() float64 { if vertical { return this.Values[i][index + 1] }; return this.Values[index + 1][i] }(); _ = hi
                var value float64 = lo + (hi - lo) * fraction; _ = value
                var inside bool = inverse != (value >= this.ThresholdField); _ = inside
                if inside != wasInside || (inside && (int32(i) == int32(cells))) {
                    var edge int; _ = edge
                    if inside && wasInside {
                        edge = across
                    } else if i == 0 {
                        edge = 0
                    } else {
                        edge = min(across, int(int64(math.Floor(float64((float64(i - 1) + (this.ThresholdField - previous) / (value - previous)) * step) + 0.5))))
                    }
                    if inside && !wasInside {
                        start = edge
                    }
                    wasInside = inside
                    if !inside || (int32(i) == int32(cells)) {
                        if size + 4 > len(result) {
                            result = Arrays_CopyOf(result, len(result) * 2)
                        }
                        var end int = func() int { if inside { return across }; return edge }(); _ = end
                        var thickness int = min(2, along - offset); _ = thickness
                        if (int32(end) == int32(start)) {
                            previous = value
                            continue
                        }
                        if size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == end - start && result[size - 3 - axis] + result[size - 1 - axis] == offset {
                            result[size - 1 - axis] += thickness
                            previous = value
                            continue
                        }
                        result[Java_PostIncrement(&size)] = func() int { if vertical { return offset }; return start }()
                        result[Java_PostIncrement(&size)] = func() int { if vertical { return start }; return offset }()
                        result[Java_PostIncrement(&size)] = func() int { if vertical { return thickness }; return end - start }()
                        result[Java_PostIncrement(&size)] = func() int { if vertical { return end - start }; return thickness }()
                    }
                }
                previous = value
            }
        }
        return Arrays_CopyOf(result, size)
}


func (this *GDMarchingField) Draw() {
        if this.Dirty {
            this.Runs = this.Spans(false)
            if len(this.Pixels) > 0 {
                Arrays_Fill(this.Pixels, 0)
                this.FirstRow = this.HeightField
                this.LastRow = 0
                for i := int(0); i < len(this.Runs); i += 4 {
                    var top int = this.Runs[i + 1]; _ = top
                    var bottom int = top + this.Runs[i + 3]; _ = bottom
                    this.FirstRow = min(this.FirstRow, top)
                    this.LastRow = max(this.LastRow, bottom)
                    for y := int(top); y < bottom; y++ {
                        var start int = this.WidthField * y + this.Runs[i]; _ = start
                        Arrays_Fill(this.Pixels, start, start + this.Runs[i + 2], this.Fill)
                    }
                }
            }
            this.Dirty = false
        }
}


func (this *GDMarchingField) UpdateHitboxes() {
        if this.HitboxesDirty {
            this.Bounds = this.Spans(true)
            this.HitboxesDirty = false
        }
}


func (this *GDMarchingField) Hitboxes() []int {
        return this.Bounds
}


func (this *GDMarchingField) PaintFill(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        if this.LastRow > this.FirstRow {
            graphics.DrawRGB(this.Pixels, this.FirstRow * this.WidthField, this.WidthField, 0, this.FirstRow, this.WidthField, this.LastRow - this.FirstRow, true)
        }
}


func (this *GDMarchingField) Paint(graphics IGraphics, image *GDWorldImage, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var spans []int = this.Runs; _ = spans
        for i := int(0); i < len(spans); i += 4 {
            image.Region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3])
        }
}


var GDMarchingField_classInit JavaClassInit
func GDMarchingField_EnsureInitialized() {
GDMarchingField_classInit.Ensure(func() {
GDMarchingField_EMPTY = NewGDMarchingField(0, 0, 1, 1)
})
}
func GDMarchingField_EMPTY_Access() **GDMarchingField { GDMarchingField_EnsureInitialized(); return &GDMarchingField_EMPTY }
