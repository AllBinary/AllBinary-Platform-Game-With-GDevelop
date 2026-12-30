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

// Unscaled single-frame scene images, projected around the sprite center. 
type GDWorldImage struct {
    Source IImage
    Width int
    Height int
    Original []int
    SuppliedFrame bool
    Rotated []int
    LastWidth int
    LastHeight int
    LastAngle int
    PanelPixels []int
    PanelWidth int
    PanelHeight int
    PanelBorders []int
    TiledPanel bool
    LastAlpha int
    Translucent []IImage
    Repeated []IImage
    LastTint int
}

var GDWorldImage_Loader *Source 

func (this *GDWorldImage) initFields() {
    
    
    
    this.Original = make([]int, 0)
    
    this.Rotated = make([]int, 0)
    
    
    this.LastAngle = -1
    this.PanelPixels = make([]int, 0)
    
    
    this.PanelBorders = make([]int, 0)
    
    this.LastAlpha = 255
    this.Translucent = make([]IImage, 0)
    this.Repeated = make([]IImage, 0)
    this.LastTint = 0xffffffff
}


// synchronized
func (this *GDWorldImage) SetFrame(pixels []int) {
        if len(pixels) != this.Width * this.Height {
            panic(errors.New(JavaDesktopString("Incorrect frame dimensions")))
        }
        if len(this.Original) != len(pixels) {
            this.Original = make([]int, len(pixels))
        }
        copy(this.Original[0:0 + len(pixels)], pixels[0:0 + len(pixels)])
        this.SuppliedFrame = true
        this.LastAngle = -1
}


func GDWorldImage_Install(loader *Source) {
GDWorldImage_EnsureInitialized()

        (*GDWorldImage_Loader_Access()) = loader
}


// throws Exception
func GDWorldImage_Load(resource string) IImage {
GDWorldImage_EnsureInitialized()

        return (*GDWorldImage_Loader_Access()).Load(resource)
}




// Java overloads of new GDWorldImage
func NewGDWorldImage(args ...any) *GDWorldImage {
javaObject := new(GDWorldImage)
 return JavaInit_NewGDWorldImage(javaObject, javaObject, args...) }
func JavaInit_NewGDWorldImage(this *GDWorldImage, javaSelf any, args ...any) *GDWorldImage {
GDWorldImage_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return JavaInit_NewGDWorldImage_1(this, javaSelf, Java_Arg[string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[IImage](args[0], pass) {
            return JavaInit_NewGDWorldImage_2(this, javaSelf, Java_Arg[IImage](args[0]))
        }
    }
    panic("No Java overload of new GDWorldImage for the arguments")
}
func NewGDWorldImage_1(resource string) *GDWorldImage {
javaObject := new(GDWorldImage)
 return JavaInit_NewGDWorldImage_1(javaObject, javaObject, resource) }
func JavaInit_NewGDWorldImage_1(this *GDWorldImage, javaSelf any, resource string) *GDWorldImage {
GDWorldImage_EnsureInitialized()

    
    this.initFields()
        this.Source = GDWorldImage_Load(resource)
        this.Width = this.Source.GetWidth()
        this.Height = this.Source.GetHeight()
    return this
}


func (this *GDWorldImage) GetSource() IImage {
        return this.Source
}


func NewGDWorldImage_2(image IImage) *GDWorldImage {
image = JavaDesktopDynamic(image)

javaObject := new(GDWorldImage)
 return JavaInit_NewGDWorldImage_2(javaObject, javaObject, image) }
func JavaInit_NewGDWorldImage_2(this *GDWorldImage, javaSelf any, image IImage) *GDWorldImage {
image = JavaDesktopDynamic(image)

GDWorldImage_EnsureInitialized()

    
    this.initFields()
        this.Source = image
        this.Width = image.GetWidth()
        this.Height = image.GetHeight()
    return this
}


func (this *GDWorldImage) Filter(type_ string, amount int, color int) *GDWorldImage {
        var pixels []int = make([]int, this.Width * this.Height); _ = pixels
        var result []int = make([]int, len(pixels)); _ = result
        this.Source.GetRGB(pixels, 0, this.Width, 0, 0, this.Width, this.Height)
        var size int = max(1, min(amount, max(this.Width, this.Height))); _ = size
        var pixelate bool = (type_ == "Pixelate"); _ = pixelate
        for y := int(0); y < this.Height; y++ {
            for x := int(0); x < this.Width; x++ {
                var index int = y * this.Width + x; _ = index
                if pixelate {
                    var sx int = min(this.Width - 1, x / size * size + size / 2); _ = sx
                    var sy int = min(this.Height - 1, y / size * size + size / 2); _ = sy
                    result[index] = pixels[sy * this.Width + sx]
                } else {
                    result[index] = pixels[index]
                    if (int(uint32(pixels[index]) >> (24))) > 0 {
                        continue
                    }
                    for row := int(max(0, y - size)); row <= min(this.Height - 1, y + size); row++ {
                        for col := int(max(0, x - size)); col <= min(this.Width - 1, x + size); col++ {
                            if (col - x) * (col - x) + (row - y) * (row - y) <= size * size && (int(uint32(pixels[row * this.Width + col]) >> (24))) > 0 {
                                result[index] = color
                                break
                            }
                        }
                        if result[index] == color {
                            break
                        }
                    }
                }
            }
        }
        return NewGDWorldImage(Image_CreateRGBImage(result, this.Width, this.Height, true))
}


func GDWorldImage_PanelCoordinate(position int, span int, sourceSpan int, start int, end int, tiled bool) int {
GDWorldImage_EnsureInitialized()

        var first int = max(0, min(start, min(sourceSpan, span))); _ = first
        var last int = max(0, min(end, min(sourceSpan, span) - first)); _ = last
        if position < first {
            return position
        }
        if position >= span - last {
            return sourceSpan - (span - position)
        }
        var center int = sourceSpan - first - last; _ = center
        if center <= 0 {
            return min(first, sourceSpan - 1)
        }
        return first + (func() int { if tiled { return (position - first) % center }; return (position - first) * center / (span - first - last) }())
}


func (this *GDWorldImage) Panel(graphics IGraphics, x int, y int, w int, h int, borders []int, tiled bool) {
graphics = JavaDesktopDynamic(graphics)

        if w <= 0 || h <= 0 || int64(w) * int64(h) > 4194304 {
            return
        }
        if this.PanelWidth != w || this.PanelHeight != h || !Java_SameArray(this.PanelBorders, borders) || this.TiledPanel != tiled {
            if len(this.Original) == 0 {
                this.Original = make([]int, this.Width * this.Height)
                this.Source.GetRGB(this.Original, 0, this.Width, 0, 0, this.Width, this.Height)
            }
            if len(this.PanelPixels) != w * h {
                this.PanelPixels = make([]int, w * h)
            }
            for row := int(0); row < h; row++ {
                var sy int = GDWorldImage_PanelCoordinate(row, h, this.Height, borders[1], borders[3], tiled); _ = sy
                for col := int(0); col < w; col++ {
                    var sx int = GDWorldImage_PanelCoordinate(col, w, this.Width, borders[0], borders[2], tiled); _ = sx
                    this.PanelPixels[row * w + col] = this.Original[sy * this.Width + sx]
                }
            }
            this.PanelWidth = w
            this.PanelHeight = h
            this.PanelBorders = borders
            this.TiledPanel = tiled
        }
        graphics.DrawRGB(this.PanelPixels, 0, w, x, y, w, h, true)
}


func (this *GDWorldImage) TileImage(opacity int) IImage {
        if opacity >= 255 {
            return this.Source
        }
        if this.LastAlpha != opacity {
            var tinted []int = make([]int, this.Width * this.Height); _ = tinted
            this.Source.GetRGB(tinted, 0, this.Width, 0, 0, this.Width, this.Height)
            for i := int(0); i < len(tinted); i++ {
                var alpha int = (int(uint32(tinted[i]) >> (24))) * opacity / 255; _ = alpha
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24)
            }
            this.Translucent = []IImage{Image_CreateRGBImage(tinted, this.Width, this.Height, true)}
            this.LastAlpha = opacity
        }
        return this.Translucent[0]
}


func (this *GDWorldImage) RepeatedTile() IImage {
        if len(this.Repeated) == 0 {
            var width int = 256 / this.Width * this.Width; _ = width
            var height int = 256 / this.Height * this.Height; _ = height
            var sourcePixels []int = make([]int, this.Width * this.Height); _ = sourcePixels
            this.Source.GetRGB(sourcePixels, 0, this.Width, 0, 0, this.Width, this.Height)
            var pixels []int = make([]int, width * height); _ = pixels
            for y := int(0); y < height; y++ {
                for x := int(0); x < width; x += this.Width {
                    copy(pixels[y * width + x:y * width + x + this.Width], sourcePixels[(y % this.Height) * this.Width:(y % this.Height) * this.Width + this.Width])
                }
            }
            this.Repeated = []IImage{Image_CreateRGBImage(pixels, width, height, true)}
        }
        return this.Repeated[0]
}


func (this *GDWorldImage) Tile(graphics IGraphics, x int, y int, w int, h int, offsetX int, offsetY int, opacity int) {
graphics = JavaDesktopDynamic(graphics)

        if opacity <= 0 {
            return
        }
        var repeat bool = !this.SuppliedFrame && opacity >= 255 && this.Width > 0 && this.Height > 0 && this.Width <= 128 && this.Height <= 128 && int64(w) * int64(h) > 256 * 256; _ = repeat
        var tile IImage = func() IImage { if this.SuppliedFrame { return this.Source }; return func() IImage { if repeat { return this.RepeatedTile() }; return this.TileImage(opacity) }() }(); _ = tile
        var tileWidth int = tile.GetWidth(); _ = tileWidth
        var tileHeight int = tile.GetHeight(); _ = tileHeight
        var left int = max(x, graphics.GetClipX()); _ = left
        var top int = max(y, graphics.GetClipY()); _ = top
        var right int = min(x + w, graphics.GetClipX() + graphics.GetClipWidth()); _ = right
        var bottom int = min(y + h, graphics.GetClipY() + graphics.GetClipHeight()); _ = bottom
        for row := int(top); row < bottom;  {
            var sy int = Java_FloorMod(row - y + offsetY, tileHeight); _ = sy
            var rows int = min(tileHeight - sy, bottom - row); _ = rows
            for col := int(left); col < right;  {
                var sx int = Java_FloorMod(col - x + offsetX, tileWidth); _ = sx
                var columns int = min(tileWidth - sx, right - col); _ = columns
                if this.SuppliedFrame {
                    graphics.DrawRGB(this.Original, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true)
                } else {
                    graphics.DrawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics_LEFT | Graphics_TOP)
                }
                col += columns
            }
            row += rows
        }
}


func (this *GDWorldImage) Region(graphics IGraphics, x int, y int, maskX int, maskY int, maskWidth int, maskHeight int) {
graphics = JavaDesktopDynamic(graphics)

        var left int = max(x, maskX); _ = left
        var top int = max(y, maskY); _ = top
        var right int = min(x + this.Width, maskX + maskWidth); _ = right
        var bottom int = min(y + this.Height, maskY + maskHeight); _ = bottom
        if left < right && top < bottom {
            graphics.DrawRegion(this.Source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics_LEFT | Graphics_TOP)
        }
}


func GDWorldImage_Tint(pixel int, tint int) int {
GDWorldImage_EnsureInitialized()

        if tint == 0xffffffff {
            return pixel
        }
        var alpha int = (int(uint32(pixel) >> (24))) * (int(uint32(tint) >> (24))) / 255; _ = alpha
        var red int = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255; _ = red
        var green int = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255; _ = green
        var blue int = (pixel & 255) * (tint & 255) / 255; _ = blue
        return alpha << 24 | red << 16 | green << 8 | blue
}


func (this *GDWorldImage) Draw_1(graphics IGraphics, x int, y int, angle int, w int, h int) {
graphics = JavaDesktopDynamic(graphics)

        this.Draw(graphics, x, y, angle, w, h, 0xffffffff)
}

// Java overloads of GDWorldImage.draw
func (this *GDWorldImage) Draw(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 6 && Java_IsArg[IGraphics](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[int](args[5], pass) {
            this.Draw_1(Java_Arg[IGraphics](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[int](args[5]))
            return
        }
        if len(args) == 7 && Java_IsArg[IGraphics](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[int](args[5], pass) && Java_IsArg[int](args[6], pass) {
            this.Draw_2(Java_Arg[IGraphics](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[int](args[5]), Java_Arg[int](args[6]))
            return
        }
    }
    panic("No Java overload of GDWorldImage.draw for the arguments")
}


// synchronized
func (this *GDWorldImage) Draw_2(graphics IGraphics, x int, y int, angle int, w int, h int, tint int) {
graphics = JavaDesktopDynamic(graphics)

        if w <= 0 || h <= 0 {
            return
        }
        var heading int = Java_FloorMod(angle, 360); _ = heading
        if this.SuppliedFrame && heading == 0 && w == this.Width && h == this.Height && tint == 0xffffffff {
            graphics.DrawRGB(this.Original, 0, w, x, y, w, h, true)
            return
        }
        if !this.SuppliedFrame && ((tint == 0xffffffff && heading == 0 && w == this.Width && h == this.Height) || int64(w) * int64(h) > 1048576) {
            var left int = max(x, graphics.GetClipX()); _ = left
            var top int = max(y, graphics.GetClipY()); _ = top
            var right int = min(x + this.Width, graphics.GetClipX() + graphics.GetClipWidth()); _ = right
            var bottom int = min(y + this.Height, graphics.GetClipY() + graphics.GetClipHeight()); _ = bottom
            if left < right && top < bottom {
                graphics.DrawRegion(this.Source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics_LEFT | Graphics_TOP)
            }
            return
        }
        var columns int = func() int { if heading == 0 { return w }; return int(math.Ceil(float64(math.Hypot(float64(w), float64(h))))) }(); _ = columns
        var rows int = func() int { if heading == 0 { return h }; return columns }(); _ = rows
        var drawX int = x + (w - columns) / 2; _ = drawX
        var drawY int = y + (h - rows) / 2; _ = drawY
        if drawX + columns <= graphics.GetClipX() || drawY + rows <= graphics.GetClipY() || drawX >= graphics.GetClipX() + graphics.GetClipWidth() || drawY >= graphics.GetClipY() + graphics.GetClipHeight() {
            return
        }
        if len(this.Original) == 0 {
            this.Original = make([]int, this.Width * this.Height)
            this.Source.GetRGB(this.Original, 0, this.Width, 0, 0, this.Width, this.Height)
        }
        if len(this.Rotated) != columns * rows {
            this.Rotated = make([]int, columns * rows)
        }
        if this.LastAngle != heading || this.LastWidth != w || this.LastHeight != h || this.LastTint != tint {
            var cos float64 = math.Cos(float64((float64(heading) * math.Pi / 180))); _ = cos
            var sin float64 = math.Sin(float64((float64(heading) * math.Pi / 180))); _ = sin
            for row := int(0); row < rows; row++ {
                var dy float64 = float64(row) + 0.5 - float64(rows) * 0.5; _ = dy
                for col := int(0); col < columns; col++ {
                    var dx float64 = float64(col) + 0.5 - float64(columns) * 0.5; _ = dx
                    var sx int = int(math.Floor(float64(float64(this.Width) * 0.5 + (cos * dx + sin * dy) * float64(this.Width) / float64(w)))); _ = sx
                    var sy int = int(math.Floor(float64(float64(this.Height) * 0.5 + (-sin * dx + cos * dy) * float64(this.Height) / float64(h)))); _ = sy
                    this.Rotated[row * columns + col] = func() int { if sx < 0 || sy < 0 || sx >= this.Width || sy >= this.Height { return 0 }; return GDWorldImage_Tint(this.Original[sy * this.Width + sx], tint) }()
                }
            }
            this.LastWidth = w
            this.LastHeight = h
            this.LastAngle = heading
            this.LastTint = tint
        }
        graphics.DrawRGB(this.Rotated, 0, columns, drawX, drawY, columns, rows, true)
}

type Source struct {
}


func NewSource() *Source {
javaObject := new(Source)
 return JavaInit_NewSource(javaObject, javaObject) }
func JavaInit_NewSource(this *Source, javaSelf any) *Source {
    
    return this
}
    

    // throws Exception
    func (this *Source) Load(resource string) IImage {
            return Image_CreateImage("/" + resource)
    }


var GDWorldImage_classInit JavaClassInit
func GDWorldImage_EnsureInitialized() {
GDWorldImage_classInit.Ensure(func() {
GDWorldImage_Loader = NewSource()
})
}
func GDWorldImage_Loader_Access() **Source { GDWorldImage_EnsureInitialized(); return &GDWorldImage_Loader }
