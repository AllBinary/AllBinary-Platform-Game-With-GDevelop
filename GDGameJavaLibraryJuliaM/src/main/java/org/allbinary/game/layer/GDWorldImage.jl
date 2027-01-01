# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# Unscaled single-frame scene images, projected around the sprite center. 
mutable struct GDWorldImage <: JObject
    source_pGDWorldImage::Any
    width_pGDWorldImage::Int32
    height_pGDWorldImage::Int32
    original_pGDWorldImage::Any
    suppliedFrame_pGDWorldImage::Bool
    rotated_pGDWorldImage::Any
    lastWidth_pGDWorldImage::Int32
    lastHeight_pGDWorldImage::Int32
    lastAngle_pGDWorldImage::Int32
    panelPixels_pGDWorldImage::Any
    panelWidth_pGDWorldImage::Int32
    panelHeight_pGDWorldImage::Int32
    panelBorders_pGDWorldImage::Any
    tiledPanel_pGDWorldImage::Bool
    lastAlpha_pGDWorldImage::Int32
    translucent_pGDWorldImage::Any
    repeated_pGDWorldImage::Any
    lastTint_pGDWorldImage::Int32
    GDWorldImage() = new(nothing, Int32(0), Int32(0), nothing, false, nothing, Int32(0), Int32(0), Int32(0), nothing, Int32(0), Int32(0), nothing, false, Int32(0), nothing, nothing, Int32(0))
end

const GDWorldImage_loaderValue = Ref{Any}(nothing)
const GDWorldImage_loaderSet = Ref(false)
function staticGet_loader(::Type{GDWorldImage})
    initializeJavaClass(GDWorldImage)
    if !GDWorldImage_loaderSet[]
        GDWorldImage_loaderSet[] = true
        GDWorldImage_loaderValue[] = AllBinary.newSource()
    end
    GDWorldImage_loaderValue[]
end
function staticSet_loader(::Type{GDWorldImage}, value)
    initializeJavaClass(GDWorldImage)
    GDWorldImage_loaderSet[] = true
    GDWorldImage_loaderValue[] = value
end
const GDWorldImage_javaInit = JClassInit()
function initializeJavaClass(::Type{GDWorldImage})
    GDWorldImage_javaInit.state[] == 2 && return nothing
    jInitialize!(GDWorldImage_javaInit, GDWorldImage) do
        GDWorldImage_loaderValue[] = nothing
        GDWorldImage_loaderSet[] = true
        GDWorldImage_loaderValue[] = AllBinary.newSource()
    end
    nothing
end


function initFieldsGDWorldImage(this::GDWorldImage)
    
    
    
    this.original_pGDWorldImage = jNewArray(Int32, (0 % Int32), Int32(0))
    
    this.rotated_pGDWorldImage = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    this.lastAngle_pGDWorldImage = -(1 % Int32)
    this.panelPixels_pGDWorldImage = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    this.panelBorders_pGDWorldImage = jNewArray(Int32, (0 % Int32), Int32(0))
    
    this.lastAlpha_pGDWorldImage = (255 % Int32)
    this.translucent_pGDWorldImage = jNewArray(Any, (0 % Int32), nothing)
    this.repeated_pGDWorldImage = jNewArray(Any, (0 % Int32), nothing)
    this.lastTint_pGDWorldImage = (0xffffffff % Int32)
    nothing
end


function setFrame(this::GDWorldImage, pixels)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if jArrayLength(pixels) != this.width_pGDWorldImage * this.height_pGDWorldImage
            throw(jNewException("IllegalArgumentException", "Incorrect frame dimensions"))
        end
        if jArrayLength(this.original_pGDWorldImage) != jArrayLength(pixels)
            this.original_pGDWorldImage = jNewArray(Int32, jArrayLength(pixels), Int32(0))
        end
        jArraycopy(pixels, (0 % Int32), this.original_pGDWorldImage, (0 % Int32), jArrayLength(pixels))
        this.suppliedFrame_pGDWorldImage = true
        this.lastAngle_pGDWorldImage = -(1 % Int32)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function install(::Type{GDWorldImage}, loader::jOverloadType(:Source))
        initializeJavaClass(GDWorldImage)
        staticSet_loader(GDWorldImage, loader)
        nothing
end


function load(::Type{GDWorldImage}, resource)
        initializeJavaClass(GDWorldImage)
        return AllBinary.load(staticGet_loader(GDWorldImage), resource)
end


function initGDWorldImage(this::GDWorldImage, resource::Union{Nothing,AbstractString})
    jConstruct_GDWorldImage_1(this, resource)
end
function jConstruct_GDWorldImage_1(this::GDWorldImage, resource)
        initFieldsGDWorldImage(this)
        this.source_pGDWorldImage = AllBinary.load(GDWorldImage, resource)
        this.width_pGDWorldImage = AllBinary.getWidth(this.source_pGDWorldImage)
        this.height_pGDWorldImage = AllBinary.getHeight(this.source_pGDWorldImage)
        nothing
end

function newGDWorldImage(resource::Union{Nothing,AbstractString})
    initializeJavaClass(GDWorldImage)
    this = GDWorldImage()
    jConstruct_GDWorldImage_1(this, resource)
    this
end


function getSource(this::GDWorldImage)
        return this.source_pGDWorldImage
end


function initGDWorldImage(this::GDWorldImage, image::jOverloadType(:Image))
    jConstruct_GDWorldImage_2(this, image)
end
function jConstruct_GDWorldImage_2(this::GDWorldImage, image)
        initFieldsGDWorldImage(this)
        this.source_pGDWorldImage = image
        this.width_pGDWorldImage = AllBinary.getWidth(image)
        this.height_pGDWorldImage = AllBinary.getHeight(image)
        nothing
end

function newGDWorldImage(image::jOverloadType(:Image))
    initializeJavaClass(GDWorldImage)
    this = GDWorldImage()
    jConstruct_GDWorldImage_2(this, image)
    this
end


function filter(this::GDWorldImage, type_, amount, color)
        amount = jAs(Int32, amount)
        local pixels = jArrayLocal(Int32, jNewArray(Int32, this.width_pGDWorldImage * this.height_pGDWorldImage, Int32(0)))
        local result = jArrayLocal(Int32, jNewArray(Int32, jArrayLength(pixels), Int32(0)))
        AllBinary.getRGB(this.source_pGDWorldImage, pixels, (0 % Int32), this.width_pGDWorldImage, (0 % Int32), (0 % Int32), this.width_pGDWorldImage, this.height_pGDWorldImage)
        local size::Int32 = Base.max((1 % Int32), Base.min(amount, Base.max(this.width_pGDWorldImage, this.height_pGDWorldImage)))
        local pixelate::Bool = (type_ == "Pixelate")
        let
            local y::Int32 = (0 % Int32)
            while y < this.height_pGDWorldImage
            let
                local x::Int32 = (0 % Int32)
                while x < this.width_pGDWorldImage
                local index::Int32 = y * this.width_pGDWorldImage + x
                if pixelate
                    local sx::Int32 = Base.min(this.width_pGDWorldImage - (1 % Int32), jDivide(x, size) * size + jDivide(size, (2 % Int32)))
                    local sy::Int32 = Base.min(this.height_pGDWorldImage - (1 % Int32), jDivide(y, size) * size + jDivide(size, (2 % Int32)))
                    result[index + 1] = pixels[sy * this.width_pGDWorldImage + sx + 1]
                else
                    result[index + 1] = pixels[index + 1]
                    if (pixels[index + 1] >>> (24 % Int32)) > (0 % Int32)
                        @goto jNext2
                    end
                    let
                        local row::Int32 = Base.max((0 % Int32), y - size)
                        while row <= Base.min(this.height_pGDWorldImage - (1 % Int32), y + size)
                        let
                            local col::Int32 = Base.max((0 % Int32), x - size)
                            while col <= Base.min(this.width_pGDWorldImage - (1 % Int32), x + size)
                            if (col - x) * (col - x) + (row - y) * (row - y) <= size * size && (pixels[row * this.width_pGDWorldImage + col + 1] >>> (24 % Int32)) > (0 % Int32)
                                result[index + 1] = color
                                break
                            end
                                col += Int32(1)
                            end
                        end
                        if result[index + 1] == color
                            break
                        end
                            row += Int32(1)
                        end
                    end
                end
                    @label jNext2
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        return AllBinary.newGDWorldImage(AllBinary.createRGBImage(Image, result, this.width_pGDWorldImage, this.height_pGDWorldImage, true))
end


function panelCoordinate(::Type{GDWorldImage}, position, span, sourceSpan, start, end_, tiled)
        initializeJavaClass(GDWorldImage)
        position = jAs(Int32, position)
        span = jAs(Int32, span)
        sourceSpan = jAs(Int32, sourceSpan)
        start = jAs(Int32, start)
        end_ = jAs(Int32, end_)
        local first::Int32 = Base.max((0 % Int32), Base.min(start, Base.min(sourceSpan, span)))
        local last::Int32 = Base.max((0 % Int32), Base.min(end_, jSub(Base.min(sourceSpan, span), first)))
        if position < first
            return position
        end
        if position >= span - last
            return sourceSpan - (span - position)
        end
        local center::Int32 = sourceSpan - first - last
        if center <= (0 % Int32)
            return jAs(Int32, Base.min(first, sourceSpan - (1 % Int32)))
        end
        return first + ((tiled ? (position - first) % center : jDivide((position - first) * center, (span - first - last))))
end


function panel(this::GDWorldImage, graphics::jOverloadType(:Graphics), x, y, w, h, borders, tiled)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        if w <= (0 % Int32) || h <= (0 % Int32) || jNarrow(Int64, w) * jNarrow(Int64, h) > (4194304 % Int64)
            return
        end
        if this.panelWidth_pGDWorldImage != w || this.panelHeight_pGDWorldImage != h || this.panelBorders_pGDWorldImage !== borders || this.tiledPanel_pGDWorldImage != tiled
            if jArrayLength(this.original_pGDWorldImage) == (0 % Int32)
                this.original_pGDWorldImage = jNewArray(Int32, this.width_pGDWorldImage * this.height_pGDWorldImage, Int32(0))
                AllBinary.getRGB(this.source_pGDWorldImage, this.original_pGDWorldImage, (0 % Int32), this.width_pGDWorldImage, (0 % Int32), (0 % Int32), this.width_pGDWorldImage, this.height_pGDWorldImage)
            end
            if jArrayLength(this.panelPixels_pGDWorldImage) != w * h
                this.panelPixels_pGDWorldImage = jNewArray(Int32, w * h, Int32(0))
            end
            let
                local row::Int32 = (0 % Int32)
                while row < h
                local sy::Int32 = AllBinary.panelCoordinate(GDWorldImage, row, h, this.height_pGDWorldImage, borders[(1 % Int32) + 1], borders[(3 % Int32) + 1], tiled)
                let
                    local col::Int32 = (0 % Int32)
                    while col < w
                    local sx::Int32 = AllBinary.panelCoordinate(GDWorldImage, col, w, this.width_pGDWorldImage, borders[(0 % Int32) + 1], borders[(2 % Int32) + 1], tiled)
                    this.panelPixels_pGDWorldImage[row * w + col + 1] = this.original_pGDWorldImage[sy * this.width_pGDWorldImage + sx + 1]
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            this.panelWidth_pGDWorldImage = w
            this.panelHeight_pGDWorldImage = h
            this.panelBorders_pGDWorldImage = borders
            this.tiledPanel_pGDWorldImage = tiled
        end
        AllBinary.drawRGB(graphics, this.panelPixels_pGDWorldImage, (0 % Int32), w, x, y, w, h, true)
        nothing
end


function tileImage(this::GDWorldImage, opacity)
        opacity = jAs(Int32, opacity)
        if opacity >= (255 % Int32)
            return this.source_pGDWorldImage
        end
        if this.lastAlpha_pGDWorldImage != opacity
            local tinted = jArrayLocal(Int32, jNewArray(Int32, this.width_pGDWorldImage * this.height_pGDWorldImage, Int32(0)))
            AllBinary.getRGB(this.source_pGDWorldImage, tinted, (0 % Int32), this.width_pGDWorldImage, (0 % Int32), (0 % Int32), this.width_pGDWorldImage, this.height_pGDWorldImage)
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(tinted)
                local alpha::Int32 = jDivide((tinted[i + 1] >>> (24 % Int32)) * opacity, (255 % Int32))
                tinted[i + 1] = (tinted[i + 1] & (0xffffff % Int32)) | (alpha << (24 % Int32))
                    i += Int32(1)
                end
            end
            this.translucent_pGDWorldImage = Any[AllBinary.createRGBImage(Image, tinted, this.width_pGDWorldImage, this.height_pGDWorldImage, true)]
            this.lastAlpha_pGDWorldImage = opacity
        end
        return this.translucent_pGDWorldImage[(0 % Int32) + 1]
end


function repeatedTile(this::GDWorldImage)
        if jArrayLength(this.repeated_pGDWorldImage) == (0 % Int32)
            local width::Int32 = jDivide((256 % Int32), this.width_pGDWorldImage) * this.width_pGDWorldImage
            local height::Int32 = jDivide((256 % Int32), this.height_pGDWorldImage) * this.height_pGDWorldImage
            local sourcePixels = jArrayLocal(Int32, jNewArray(Int32, this.width_pGDWorldImage * this.height_pGDWorldImage, Int32(0)))
            AllBinary.getRGB(this.source_pGDWorldImage, sourcePixels, (0 % Int32), this.width_pGDWorldImage, (0 % Int32), (0 % Int32), this.width_pGDWorldImage, this.height_pGDWorldImage)
            local pixels = jArrayLocal(Int32, jNewArray(Int32, width * height, Int32(0)))
            let
                local y::Int32 = (0 % Int32)
                while y < height
                let
                    local x::Int32 = (0 % Int32)
                    while x < width
                    jArraycopy(sourcePixels, (y % this.height_pGDWorldImage) * this.width_pGDWorldImage, pixels, y * width + x, this.width_pGDWorldImage)
                        x += this.width_pGDWorldImage
                    end
                end
                    y += Int32(1)
                end
            end
            this.repeated_pGDWorldImage = Any[AllBinary.createRGBImage(Image, pixels, width, height, true)]
        end
        return this.repeated_pGDWorldImage[(0 % Int32) + 1]
end


function tile(this::GDWorldImage, graphics::jOverloadType(:Graphics), x, y, w, h, offsetX, offsetY, opacity)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        offsetX = jAs(Int32, offsetX)
        offsetY = jAs(Int32, offsetY)
        opacity = jAs(Int32, opacity)
        if opacity <= (0 % Int32)
            return
        end
        local repeat::Bool = !this.suppliedFrame_pGDWorldImage && opacity >= (255 % Int32) && this.width_pGDWorldImage > (0 % Int32) && this.height_pGDWorldImage > (0 % Int32) && this.width_pGDWorldImage <= (128 % Int32) && this.height_pGDWorldImage <= (128 % Int32) && jNarrow(Int64, w) * jNarrow(Int64, h) > (256 % Int64) * Int64(256)
        local tile = (this.suppliedFrame_pGDWorldImage ? this.source_pGDWorldImage : (repeat ? AllBinary.repeatedTile(this) : AllBinary.tileImage(this, opacity)))
        local tileWidth::Int32 = AllBinary.getWidth(tile)
        local tileHeight::Int32 = AllBinary.getHeight(tile)
        local left::Int32 = Base.max(x, AllBinary.getClipX(graphics))
        local top::Int32 = Base.max(y, AllBinary.getClipY(graphics))
        local right::Int32 = Base.min(x + w, jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)))
        local bottom::Int32 = Base.min(y + h, jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)))
        let
            local row::Int32 = top
            while row < bottom
            local sy::Int32 = jMath_floorMod(row - y + offsetY, tileHeight)
            local rows::Int32 = Base.min(tileHeight - sy, bottom - row)
            let
                local col::Int32 = left
                while col < right
                local sx::Int32 = jMath_floorMod(col - x + offsetX, tileWidth)
                local columns::Int32 = Base.min(tileWidth - sx, right - col)
                if this.suppliedFrame_pGDWorldImage
                    AllBinary.drawRGB(graphics, this.original_pGDWorldImage, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true)
                else
                    AllBinary.drawRegion(graphics, tile, sx, sy, columns, rows, (0 % Int32), col, row, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
                end
                col += columns
                end
            end
            row += rows
            end
        end
        nothing
end


function region(this::GDWorldImage, graphics::jOverloadType(:Graphics), x, y, maskX, maskY, maskWidth, maskHeight)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        maskX = jAs(Int32, maskX)
        maskY = jAs(Int32, maskY)
        maskWidth = jAs(Int32, maskWidth)
        maskHeight = jAs(Int32, maskHeight)
        local left::Int32 = Base.max(x, maskX)
        local top::Int32 = Base.max(y, maskY)
        local right::Int32 = Base.min(x + this.width_pGDWorldImage, maskX + maskWidth)
        local bottom::Int32 = Base.min(y + this.height_pGDWorldImage, maskY + maskHeight)
        if left < right && top < bottom
            AllBinary.drawRegion(graphics, this.source_pGDWorldImage, left - x, top - y, right - left, bottom - top, (0 % Int32), left, top, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
        end
        nothing
end


function tint(::Type{GDWorldImage}, pixel, tint)
        initializeJavaClass(GDWorldImage)
        pixel = jAs(Int32, pixel)
        tint = jAs(Int32, tint)
        if tint == (0xffffffff % Int32)
            return pixel
        end
        local alpha::Int32 = jDivide((pixel >>> (24 % Int32)) * (tint >>> (24 % Int32)), (255 % Int32))
        local red::Int32 = jDivide(((pixel >> (16 % Int32)) & (255 % Int32)) * ((tint >> (16 % Int32)) & (255 % Int32)), (255 % Int32))
        local green::Int32 = jDivide(((pixel >> (8 % Int32)) & (255 % Int32)) * ((tint >> (8 % Int32)) & (255 % Int32)), (255 % Int32))
        local blue::Int32 = jDivide((pixel & (255 % Int32)) * (tint & (255 % Int32)), (255 % Int32))
        return (alpha << (24 % Int32)) | (red << (16 % Int32)) | (green << (8 % Int32)) | blue
end


function draw(this::GDWorldImage, graphics::jOverloadType(:Graphics), x, y, angle, w, h)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        angle = jAs(Int32, angle)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        AllBinary.draw(this, graphics, x, y, angle, w, h, (0xffffffff % Int32))
        nothing
end


function draw(this::GDWorldImage, graphics::jOverloadType(:Graphics), x, y, angle, w, h, tint)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        angle = jAs(Int32, angle)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        tint = jAs(Int32, tint)
        if w <= (0 % Int32) || h <= (0 % Int32)
            return
        end
        local heading::Int32 = jMath_floorMod(angle, (360 % Int32))
        if this.suppliedFrame_pGDWorldImage && heading == (0 % Int32) && w == this.width_pGDWorldImage && h == this.height_pGDWorldImage && tint == (0xffffffff % Int32)
            AllBinary.drawRGB(graphics, this.original_pGDWorldImage, (0 % Int32), w, x, y, w, h, true)
            return
        end
        if !this.suppliedFrame_pGDWorldImage && ((tint == (0xffffffff % Int32) && heading == (0 % Int32) && w == this.width_pGDWorldImage && h == this.height_pGDWorldImage) || jNarrow(Int64, w) * jNarrow(Int64, h) > Int64(1048576))
            local left::Int32 = Base.max(x, AllBinary.getClipX(graphics))
            local top::Int32 = Base.max(y, AllBinary.getClipY(graphics))
            local right::Int32 = Base.min(x + this.width_pGDWorldImage, jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)))
            local bottom::Int32 = Base.min(y + this.height_pGDWorldImage, jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)))
            if left < right && top < bottom
                AllBinary.drawRegion(graphics, this.source_pGDWorldImage, left - x, top - y, right - left, bottom - top, (0 % Int32), left, top, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
            end
            return
        end
        local columns::Int32 = (heading == (0 % Int32) ? w : (jToInt32(jMath_ceil(jMath_hypot(w, h))) % Int32))
        local rows::Int32 = (heading == (0 % Int32) ? h : columns)
        local drawX::Int32 = x + jDivide((w - columns), (2 % Int32))
        local drawY::Int32 = y + jDivide((h - rows), (2 % Int32))
        if drawX + columns <= AllBinary.getClipX(graphics) || drawY + rows <= AllBinary.getClipY(graphics) || drawX >= jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)) || drawY >= jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics))
            return
        end
        if jArrayLength(this.original_pGDWorldImage) == (0 % Int32)
            this.original_pGDWorldImage = jNewArray(Int32, this.width_pGDWorldImage * this.height_pGDWorldImage, Int32(0))
            AllBinary.getRGB(this.source_pGDWorldImage, this.original_pGDWorldImage, (0 % Int32), this.width_pGDWorldImage, (0 % Int32), (0 % Int32), this.width_pGDWorldImage, this.height_pGDWorldImage)
        end
        if jArrayLength(this.rotated_pGDWorldImage) != columns * rows
            this.rotated_pGDWorldImage = jNewArray(Int32, columns * rows, Int32(0))
        end
        if this.lastAngle_pGDWorldImage != heading || this.lastWidth_pGDWorldImage != w || this.lastHeight_pGDWorldImage != h || this.lastTint_pGDWorldImage != tint
            local cos::Float64 = jMath_cos(jMath_toRadians(heading))
            local sin::Float64 = jMath_sin(jMath_toRadians(heading))
            let
                local row::Int32 = (0 % Int32)
                while row < rows
                local dy::Float64 = Float64(row) + 0.5 - Float64(rows) * 0.5
                let
                    local col::Int32 = (0 % Int32)
                    while col < columns
                    local dx::Float64 = Float64(col) + 0.5 - Float64(columns) * 0.5
                    local sx::Int32 = (jToInt32(jMath_floor(Float64(this.width_pGDWorldImage) * 0.5 + jDivide((cos * dx + sin * dy) * Float64(this.width_pGDWorldImage), Float64(w)))) % Int32)
                    local sy::Int32 = (jToInt32(jMath_floor(Float64(this.height_pGDWorldImage) * 0.5 + jDivide((-sin * dx + cos * dy) * Float64(this.height_pGDWorldImage), Float64(h)))) % Int32)
                    let jA = this.rotated_pGDWorldImage, jI = row * columns + col; jA[jI + 1] = (sx < (0 % Int32) || sy < (0 % Int32) || sx >= this.width_pGDWorldImage || sy >= this.height_pGDWorldImage ? (0 % Int32) : AllBinary.tint(GDWorldImage, this.original_pGDWorldImage[sy * this.width_pGDWorldImage + sx + 1], tint)); end
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            this.lastWidth_pGDWorldImage = w
            this.lastHeight_pGDWorldImage = h
            this.lastAngle_pGDWorldImage = heading
            this.lastTint_pGDWorldImage = tint
        end
        AllBinary.drawRGB(graphics, this.rotated_pGDWorldImage, (0 % Int32), columns, drawX, drawY, columns, rows, true)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end

mutable struct Source <: JObject
    Source() = new()
end


function initFieldsSource(this::Source)
    nothing
end

function initSource(this::Source)
    initFieldsSource(this)
end

function newSource()
    this = Source()
    initSource(this)
    this
end
    

function load(this::Source, resource)
            return AllBinary.createImage(Image, jstr("/") * jstr(resource))
end

