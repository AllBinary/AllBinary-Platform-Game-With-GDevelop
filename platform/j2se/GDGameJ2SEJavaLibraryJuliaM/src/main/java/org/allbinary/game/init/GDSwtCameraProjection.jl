# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.game.layer.GDCameraProjection
# java-import org.allbinary.game.layout.GDUtil
# java-import org.eclipse.swt.graphics.Transform
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.microemu.device.swt.SwtMutableImage
# java-import org.eclipse.swt.widgets.Display
# java-import org.microemu.device.swt.SwtDisplayGraphics

# extends GDCameraProjection: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtCameraProjection <: JObject
    GDSwtCameraProjection() = new()
end


function initFieldsGDSwtCameraProjection(this::GDSwtCameraProjection)
    nothing
end

function initGDSwtCameraProjection(this::GDSwtCameraProjection)
    jInitBase(:GDCameraProjection, this)
    initFieldsGDSwtCameraProjection(this)
end

function newGDSwtCameraProjection()
    this = GDSwtCameraProjection()
    initGDSwtCameraProjection(this)
    this
end


function readFrame(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), pixels, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return false
        end
        local display = (graphics)
        if !(Base.isa(AllBinary.getImage(display), SwtMutableImage))
            return false
        end
        local image = (AllBinary.getImage(display))
        if AllBinary.getWidth(image) < width || AllBinary.getHeight(image) < height
            return false
        end
        local data = AllBinary.getImageData(((AllBinary.getImage(image))))
        if !data.palette.isDirect
            return false
        end
        let
            local y::Int32 = (0 % Int32)
            while y < height
            AllBinary.getPixels(data, (0 % Int32), y, width, pixels, y * width)
                y += Int32(1)
            end
        end
        local red::Int32 = data.palette.redMask
        local green::Int32 = data.palette.greenMask
        local blue::Int32 = data.palette.blueMask
        if red != (0xff0000 % Int32) || green != (0xff00 % Int32) || blue != (0xff % Int32)
            local r::Int32 = AllBinary.numberOfTrailingZeros(Integer, red)
            local g::Int32 = AllBinary.numberOfTrailingZeros(Integer, green)
            local b::Int32 = AllBinary.numberOfTrailingZeros(Integer, blue)
            let
                local i::Int32 = (0 % Int32)
                while i < width * height
                local pixel::Int32 = pixels[i + 1]
                pixels[i + 1] = ((jUshr((pixel & red), r)) << (16 % Int32)) | ((jUshr((pixel & green), g)) << (8 % Int32)) | (jUshr((pixel & blue), b))
                    i += Int32(1)
                end
            end
        end
        return true
end


function viewport(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), x, y, scaleX, scaleY)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        scaleX = jAs(Float32, scaleX)
        scaleY = jAs(Float32, scaleY)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return false
        end
        local transform = AllBinary.newTransform(AllBinary.getDefault(Display))
        try
            AllBinary.setElements(transform, scaleX, (0 % Int32), (0 % Int32), scaleY, x, y)
            AllBinary.setTransform(((graphics)).g, transform)
        finally
            AllBinary.dispose(transform)
        end
        return true
end


function supportsSliderRotation(this::GDSwtCameraProjection)
        return true
end


function rotateSlider(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), zoom, angle, centerX, centerY)
        zoom = jAs(Float64, zoom)
        angle = jAs(Int32, angle)
        centerX = jAs(Int32, centerX)
        centerY = jAs(Int32, centerY)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return
        end
        local matrix = AllBinary.newTransform(AllBinary.getDefault(Display))
        try
            local swt = (graphics)
            local util = AllBinary.getInstance(GDUtil)
            local scale::Float32 = Float32(zoom)
            AllBinary.setElements(matrix, scale, (0 % Int32), (0 % Int32), scale, jDivide(jMul(AllBinary.SceneWindowWidth(util), (1.0f0 - scale)), (2 % Int32)), jDivide(jMul(AllBinary.SceneWindowHeight(util), (1.0f0 - scale)), (2 % Int32)))
            AllBinary.translate(matrix, centerX, centerY)
            AllBinary.rotate(matrix, angle)
            AllBinary.translate(matrix, -centerX, -centerY)
            AllBinary.setTransform(swt.g, matrix)
        finally
            AllBinary.dispose(matrix)
        end
        nothing
end


function supportsWidthScale(this::GDSwtCameraProjection)
        return true
end


function scaleWidth(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), widthScale, originX)
        widthScale = jAs(Float32, widthScale)
        originX = jAs(Int32, originX)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return graphics
        end
        return AllBinary.newWidthGraphics((graphics), widthScale, originX)
end


function reflect(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), zoom, y, height)
        zoom = jAs(Float64, zoom)
        y = jAs(Int32, y)
        height = jAs(Int32, height)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return
        end
        local matrix = AllBinary.newTransform(AllBinary.getDefault(Display))
        try
            local util = AllBinary.getInstance(GDUtil)
            local scale::Float32 = Float32(zoom)
            AllBinary.setElements(matrix, scale, (0 % Int32), (0 % Int32), -scale, jDivide(jMul(AllBinary.SceneWindowWidth(util), (1.0f0 - scale)), (2 % Int32)), jAdd(jDivide(jMul(AllBinary.SceneWindowHeight(util), (1.0f0 - scale)), (2 % Int32)), Float32(((2 % Int32) * y + height)) * scale))
            AllBinary.setTransform(((graphics)).g, matrix)
        finally
            AllBinary.dispose(matrix)
        end
        nothing
end


function transform(this::GDSwtCameraProjection, graphics::jOverloadType(:Graphics), zoom)
        zoom = jAs(Float64, zoom)
        if !(Base.isa(graphics, SwtDisplayGraphics))
            return
        end
        local matrix = AllBinary.newTransform(AllBinary.getDefault(Display))
        try
            local util = AllBinary.getInstance(GDUtil)
            local scale::Float32 = Float32(zoom)
            AllBinary.setElements(matrix, scale, (0 % Int32), (0 % Int32), scale, jDivide(jMul(AllBinary.SceneWindowWidth(util), (1.0f0 - scale)), (2 % Int32)), jDivide(jMul(AllBinary.SceneWindowHeight(util), (1.0f0 - scale)), (2 % Int32)))
            AllBinary.setTransform(((graphics)).g, matrix)
        finally
            AllBinary.dispose(matrix)
        end
        nothing
end

# extends SwtDisplayGraphics: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WidthGraphics <: JObject
    scale_pWidthGraphics::Float32
    origin_pWidthGraphics::Int32
    WidthGraphics() = new(0.0f0, Int32(0))
end


function initFieldsWidthGraphics(this::WidthGraphics)
        
        
    nothing
end
    

function initWidthGraphics(this::WidthGraphics, graphics::jOverloadType(:SwtDisplayGraphics), scale, origin)
        scale = jAs(Float32, scale)
            jInitBase(:SwtDisplayGraphics, this, graphics.g, AllBinary.getImage(graphics))
            initFieldsWidthGraphics(this)
            this.scale_pWidthGraphics = scale
            this.origin_pWidthGraphics = origin
        nothing
end

function newWidthGraphics(graphics::jOverloadType(:SwtDisplayGraphics), scale, origin)
    initializeJavaClass(WidthGraphics)
    this = WidthGraphics()
    initWidthGraphics(this, graphics, scale, origin)
    this
end
    

function drawImage(this::WidthGraphics, image::jOverloadType(:Image), x, y, anchor)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        anchor = jAs(Int32, anchor)
            local sourceWidth::Int32 = AllBinary.getWidth(image)
            local height::Int32 = AllBinary.getHeight(image)
            local width::Int32 = jMath_round(Float32(sourceWidth) * this.scale_pWidthGraphics)
            if width <= (0 % Int32)
                return
            end
            local left::Int32 = jAdd(this.origin_pWidthGraphics, jMath_round(Float32((x - this.origin_pWidthGraphics)) * this.scale_pWidthGraphics))
            local dx::Int32 = ((anchor & staticGet_RIGHT(Graphics)) != (0 % Int32) ? width : ((anchor & staticGet_HCENTER(Graphics)) != (0 % Int32) ? jDivide(width, (2 % Int32)) : (0 % Int32)))
            local dy::Int32 = ((anchor & staticGet_BOTTOM(Graphics)) != (0 % Int32) ? height : ((anchor & staticGet_VCENTER(Graphics)) != (0 % Int32) ? jDivide(height, (2 % Int32)) : (0 % Int32)))
            AllBinary.drawImage(this.g, (AllBinary.getImage(image)), (0 % Int32), (0 % Int32), sourceWidth, height, left - dx, y - dy, width, height)
        nothing
end

