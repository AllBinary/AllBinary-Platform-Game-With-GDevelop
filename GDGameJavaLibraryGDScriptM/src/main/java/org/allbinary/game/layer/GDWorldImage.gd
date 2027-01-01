# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDWorldImage
extends JObject

const jinterfaces_GDWorldImage = " "
const jclassname_GDWorldImage = "org.allbinary.game.layer.GDWorldImage"
var source_pGDWorldImage = null
var width_pGDWorldImage = 0
var height_pGDWorldImage = 0
var original_pGDWorldImage = null
var suppliedFrame_pGDWorldImage = false
var rotated_pGDWorldImage = null
var lastWidth_pGDWorldImage = 0
var lastHeight_pGDWorldImage = 0
var lastAngle_pGDWorldImage = J.jint(-1)
var panelPixels_pGDWorldImage = null
var panelWidth_pGDWorldImage = 0
var panelHeight_pGDWorldImage = 0
var panelBorders_pGDWorldImage = null
var tiledPanel_pGDWorldImage = false
var lastAlpha_pGDWorldImage = 255
var translucent_pGDWorldImage = null
var repeated_pGDWorldImage = null
var lastTint_pGDWorldImage = J.jint(0xffffffff)
static var loader = null
static func jget_loader():
    jclinit_GDWorldImage()
    return loader
static func jset_loader(value):
    jclinit_GDWorldImage()
    loader = value
    return value

static var jclinitstate_GDWorldImage = false
static func jclinit_GDWorldImage():
    if jclinitstate_GDWorldImage:
        return
    jclinitstate_GDWorldImage = true
    loader = Source.new().jinit_Source_0()

func jfields_GDWorldImage():
    self.original_pGDWorldImage = J.jnewarray(0, 0)
    self.rotated_pGDWorldImage = J.jnewarray(0, 0)
    self.panelPixels_pGDWorldImage = J.jnewarray(0, 0)
    self.panelBorders_pGDWorldImage = J.jnewarray(0, 0)
    self.translucent_pGDWorldImage = J.jnewarray(0, null)
    self.repeated_pGDWorldImage = J.jnewarray(0, null)
    return self

func setFrame_1(pixels):
    if (J.jlen(pixels) != (((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Incorrect frame dimensions"))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.original_pGDWorldImage) != J.jlen(pixels)):
        self.original_pGDWorldImage = J.jnewarray(J.jlen(pixels), 0)
    System.arraycopy_5(pixels, 0, self.original_pGDWorldImage, 0, J.jlen(pixels))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.suppliedFrame_pGDWorldImage = true
    self.lastAngle_pGDWorldImage = J.jint(-1)

static func install_1(loader):
    jclinit_GDWorldImage()
    GDWorldImage.loader = loader

static func load_1(resource):
    jclinit_GDWorldImage()
    return GDWorldImage.loader.load_1(resource)

func jinit_GDWorldImage_1_String(resource):
    jclinit_GDWorldImage()
    super.jinit_JObject_0()
    self.jfields_GDWorldImage()
    var jcN84398 = GDWorldImage.load_1(resource)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.source_pGDWorldImage = jcN84398
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84445 = self.source_pGDWorldImage.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width_pGDWorldImage = jcN84445
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84484 = self.source_pGDWorldImage.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.height_pGDWorldImage = jcN84484
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func getSource_0():
    return self.source_pGDWorldImage

func jinit_GDWorldImage_1_Image(image):
    jclinit_GDWorldImage()
    super.jinit_JObject_0()
    self.jfields_GDWorldImage()
    self.source_pGDWorldImage = image
    var jcN84656 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width_pGDWorldImage = jcN84656
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84692 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.height_pGDWorldImage = jcN84692
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func filter_3(type, amount, color):
    var pixels = J.jnewarray((((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var result = J.jnewarray(J.jlen(pixels), 0)
    self.source_pGDWorldImage.getRGB_7(pixels, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var size = Math.max_2(1, Math.min_2(amount, Math.max_2(self.width_pGDWorldImage, self.height_pGDWorldImage)))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var pixelate = J.s_equals_1(type, "Pixelate")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if true:
        var y = 0
        while ((y < self.height_pGDWorldImage)):
            if true:
                var x = 0
                var jfor1 = true
                while true:
                    if jfor1:
                        jfor1 = false
                    else:
                        x = J.jint(x + 1)
                    if not (((x < self.width_pGDWorldImage))): break
                    var index = (((int((((int(y * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if pixelate:
                        var jcN86076 = J.jdiv(x, size)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        var sx = Math.min_2((((int(self.width_pGDWorldImage - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN86076 * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        var jcN86201 = J.jdiv(y, size)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        var sy = Math.min_2((((int(self.height_pGDWorldImage - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN86201 * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        result[index] = pixels[(((int((((int(sy * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    else:
                        result[index] = pixels[index]
                        if ((J.jushr(pixels[index], 24)) > 0):
                            continue
                        if true:
                            var row = Math.max_2(0, (((int(y - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            while ((row <= Math.min_2((((int(self.height_pGDWorldImage - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                                if true:
                                    var col = Math.max_2(0, (((int(x - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                                    while ((col <= Math.min_2((((int(self.width_pGDWorldImage - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                                        if (((((int((((int(((((int(col - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(col - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(((((int(row - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(row - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= (((int(size * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and ((J.jushr(pixels[(((int((((int(row * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], 24)) > 0)):
                                            result[index] = color
                                            break
                                        col = J.jint(col + 1)
                                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                                if (result[index] == color):
                                    break
                                row = J.jint(row + 1)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN86498 = JImage.createRGBImage_4(result, self.width_pGDWorldImage, self.height_pGDWorldImage, true)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return GDWorldImage.new().jinit_GDWorldImage_1_Image(jcN86498)

static func panelCoordinate_6(position, span, sourceSpan, start, end, tiled):
    jclinit_GDWorldImage()
    var first = Math.max_2(0, Math.min_2(start, Math.min_2(sourceSpan, span)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var last = Math.max_2(0, Math.min_2(end, (((int(Math.min_2(sourceSpan, span) - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (position < first):
        return position
    if (position >= (((int(span - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return (((int(sourceSpan - ((((int(span - position) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var center = (((int((((int(sourceSpan - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (center <= 0):
        return Math.min_2(first, (((int(sourceSpan - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(first + ((J.jrem(((((int(position - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), center) if tiled else J.jdiv((((int(((((int(position - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * center) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((int((((int(span - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func panel_7(graphics, x, y, w, h, borders, tiled):
    if (((w <= 0) or (h <= 0)) or ((J.jd2l(w) * h) > 4194304)):
        return
    if ((((self.panelWidth_pGDWorldImage != w) or (self.panelHeight_pGDWorldImage != h)) or not J.jsame(self.panelBorders_pGDWorldImage, borders)) or (self.tiledPanel_pGDWorldImage != tiled)):
        if (J.jlen(self.original_pGDWorldImage) == 0):
            self.original_pGDWorldImage = J.jnewarray((((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            self.source_pGDWorldImage.getRGB_7(self.original_pGDWorldImage, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.jlen(self.panelPixels_pGDWorldImage) != (((int(w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            self.panelPixels_pGDWorldImage = J.jnewarray((((int(w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if true:
            var row = 0
            while ((row < h)):
                var sy = GDWorldImage.panelCoordinate_6(row, h, self.height_pGDWorldImage, borders[1], borders[3], tiled)
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var col = 0
                    while ((col < w)):
                        var sx = GDWorldImage.panelCoordinate_6(col, w, self.width_pGDWorldImage, borders[0], borders[2], tiled)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.panelPixels_pGDWorldImage[(((int((((int(row * w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = self.original_pGDWorldImage[(((int((((int(sy * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        col = J.jint(col + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.panelWidth_pGDWorldImage = w
        self.panelHeight_pGDWorldImage = h
        self.panelBorders_pGDWorldImage = borders
        self.tiledPanel_pGDWorldImage = tiled
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.panelPixels_pGDWorldImage, 0, w, x, y, w, h, true)
    if jexc_pending[0] and JThrowable.pending != null: return

func tileImage_1(opacity):
    if (opacity >= 255):
        return self.source_pGDWorldImage
    if (self.lastAlpha_pGDWorldImage != opacity):
        var tinted = J.jnewarray((((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.source_pGDWorldImage.getRGB_7(tinted, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if true:
            var i = 0
            while ((i < J.jlen(tinted))):
                var alpha = J.jdiv((((int((J.jushr(tinted[i], 24)) * opacity) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
                tinted[i] = (((tinted[i] & 0xffffff)) | (J.jint(alpha << (24 & 31))))
                i = J.jint(i + 1)
        var jcN89630 = JImage.createRGBImage_4(tinted, self.width_pGDWorldImage, self.height_pGDWorldImage, true)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.translucent_pGDWorldImage = [jcN89630]
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.lastAlpha_pGDWorldImage = opacity
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.translucent_pGDWorldImage[0]

func repeatedTile_0():
    if (J.jlen(self.repeated_pGDWorldImage) == 0):
        var width = (((int(J.jdiv(256, self.width_pGDWorldImage) * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var height = (((int(J.jdiv(256, self.height_pGDWorldImage) * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var sourcePixels = J.jnewarray((((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.source_pGDWorldImage.getRGB_7(sourcePixels, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var pixels = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if true:
            var y = 0
            while ((y < height)):
                if true:
                    var x = 0
                    while ((x < width)):
                        var jcN90309 = J.jrem(y, self.height_pGDWorldImage)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        System.arraycopy_5(sourcePixels, (((int((jcN90309) * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), pixels, (((int((((int(y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_pGDWorldImage)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        x = (((int(x + self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                y = J.jint(y + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN90579 = JImage.createRGBImage_4(pixels, width, height, true)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.repeated_pGDWorldImage = [jcN90579]
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.repeated_pGDWorldImage[0]

func tile_8(graphics, x, y, w, h, offsetX, offsetY, opacity):
    if (opacity <= 0):
        return
    var repeat = (((((((not self.suppliedFrame_pGDWorldImage) and (opacity >= 255)) and (self.width_pGDWorldImage > 0)) and (self.height_pGDWorldImage > 0)) and (self.width_pGDWorldImage <= 128)) and (self.height_pGDWorldImage <= 128)) and ((J.jd2l(w) * h) > (256 * 256)))
    var tile = (self.source_pGDWorldImage if self.suppliedFrame_pGDWorldImage else (repeatedTile_0() if repeat else tileImage_1(opacity)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var tileWidth = tile.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var tileHeight = tile.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91184 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = Math.max_2(x, jcN91184)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91257 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = Math.max_2(y, jcN91257)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91347 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91363 = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var right = Math.min_2((((int(x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN91347 + jcN91363) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91454 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91470 = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottom = Math.min_2((((int(y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN91454 + jcN91470) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var row = top
        while ((row < bottom)):
            var sy = Math.floorMod_2((((int((((int(row - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileHeight)
            if jexc_pending[0] and JThrowable.pending != null: return
            var rows = Math.min_2((((int(tileHeight - sy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bottom - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var col = left
                while ((col < right)):
                    var sx = Math.floorMod_2((((int((((int(col - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var columns = Math.min_2((((int(tileWidth - sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(right - col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if self.suppliedFrame_pGDWorldImage:
                        graphics.drawRGB_8(self.original_pGDWorldImage, (((int((((int(sy * tileWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth, col, row, columns, rows, true)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    else:
                        graphics.drawRegion_9(tile, sx, sy, columns, rows, 0, col, row, (Graphics.jget_LEFT() | Graphics.jget_TOP()))
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                    col = (((int(col + columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = (((int(row + rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return

func region_7(graphics, x, y, maskX, maskY, maskWidth, maskHeight):
    var left = Math.max_2(x, maskX)
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = Math.max_2(y, maskY)
    if jexc_pending[0] and JThrowable.pending != null: return
    var right = Math.min_2((((int(x + self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(maskX + maskWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottom = Math.min_2((((int(y + self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(maskY + maskHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((left < right) and (top < bottom)):
        graphics.drawRegion_9(self.source_pGDWorldImage, (((int(left - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, (Graphics.jget_LEFT() | Graphics.jget_TOP()))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func tint_2(pixel, tint):
    jclinit_GDWorldImage()
    if (tint == J.jint(0xffffffff)):
        return pixel
    var alpha = J.jdiv((((int((J.jushr(pixel, 24)) * (J.jushr(tint, 24))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
    var red = J.jdiv((((int((((pixel >> (16 & 31)) & 255)) * (((tint >> (16 & 31)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
    var green = J.jdiv((((int((((pixel >> (8 & 31)) & 255)) * (((tint >> (8 & 31)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
    var blue = J.jdiv((((int(((pixel & 255)) * ((tint & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
    return (((J.jint(alpha << (24 & 31)) | J.jint(red << (16 & 31))) | J.jint(green << (8 & 31))) | blue)

func draw_6(graphics, x, y, angle, w, h):
    draw_7(graphics, x, y, angle, w, h, J.jint(0xffffffff))
    if jexc_pending[0] and JThrowable.pending != null: return

func draw_7(graphics, x, y, angle, w, h, tint):
    if ((w <= 0) or (h <= 0)):
        return
    var heading = Math.floorMod_2(angle, 360)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((self.suppliedFrame_pGDWorldImage and (heading == 0)) and (w == self.width_pGDWorldImage)) and (h == self.height_pGDWorldImage)) and (tint == J.jint(0xffffffff))):
        graphics.drawRGB_8(self.original_pGDWorldImage, 0, w, x, y, w, h, true)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.suppliedFrame_pGDWorldImage) and (((((((tint == J.jint(0xffffffff)) and (heading == 0)) and (w == self.width_pGDWorldImage)) and (h == self.height_pGDWorldImage))) or ((J.jd2l(w) * h) > 1048576)))):
        var jcN94581 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = Math.max_2(x, jcN94581)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN94654 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = Math.max_2(y, jcN94654)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN94747 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN94763 = graphics.getClipWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = Math.min_2((((int(x + self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN94747 + jcN94763) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN94857 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN94873 = graphics.getClipHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = Math.min_2((((int(y + self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN94857 + jcN94873) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((left < right) and (top < bottom)):
            graphics.drawRegion_9(self.source_pGDWorldImage, (((int(left - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, (Graphics.jget_LEFT() | Graphics.jget_TOP()))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var columns = (w if (heading == 0) else J.jd2i(Math.ceil_1(Math.hypot_2(w, h))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var rows = (h if (heading == 0) else columns)
    var drawX = (((int(x + J.jdiv(((((int(w - columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var drawY = (((int(y + J.jdiv(((((int(h - rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jcN95525 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((((((int(drawX + columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= jcN95525) or ((((int(drawY + rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= graphics.getClipY_0())) or (drawX >= (((int(graphics.getClipX_0() + graphics.getClipWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (drawY >= (((int(graphics.getClipY_0() + graphics.getClipHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.original_pGDWorldImage) == 0):
        self.original_pGDWorldImage = J.jnewarray((((int(self.width_pGDWorldImage * self.height_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.source_pGDWorldImage.getRGB_7(self.original_pGDWorldImage, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.rotated_pGDWorldImage) != (((int(columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.rotated_pGDWorldImage = J.jnewarray((((int(columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if ((((self.lastAngle_pGDWorldImage != heading) or (self.lastWidth_pGDWorldImage != w)) or (self.lastHeight_pGDWorldImage != h)) or (self.lastTint_pGDWorldImage != tint)):
        var cos = Math.cos_1(Math.toRadians_1(float(heading)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var sin = Math.sin_1(Math.toRadians_1(float(heading)))
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var row = 0
            while ((row < rows)):
                var dy = ((float(row) + 0.5) - (float(rows) * 0.5))
                if true:
                    var col = 0
                    while ((col < columns)):
                        var dx = ((float(col) + 0.5) - (float(columns) * 0.5))
                        var jcN96480 = (float(((((cos * dx) + (sin * dy))) * float(self.width_pGDWorldImage))) / float(w))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var sx = J.jd2i(Math.floor_1(((float(self.width_pGDWorldImage) * 0.5) + jcN96480)))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN96642 = (float((((((-sin) * dx) + (cos * dy))) * float(self.height_pGDWorldImage))) / float(h))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var sy = J.jd2i(Math.floor_1(((float(self.height_pGDWorldImage) * 0.5) + jcN96642)))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.rotated_pGDWorldImage[(((int((((int(row * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (0 if ((((sx < 0) or (sy < 0)) or (sx >= self.width_pGDWorldImage)) or (sy >= self.height_pGDWorldImage)) else GDWorldImage.tint_2(self.original_pGDWorldImage[(((int((((int(sy * self.width_pGDWorldImage) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], tint))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        col = J.jint(col + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.lastWidth_pGDWorldImage = w
        self.lastHeight_pGDWorldImage = h
        self.lastAngle_pGDWorldImage = heading
        self.lastTint_pGDWorldImage = tint
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.rotated_pGDWorldImage, 0, columns, drawX, drawY, columns, rows, true)
    if jexc_pending[0] and JThrowable.pending != null: return
class Source extends JObject:
    const jinterfaces_Source = " "
    const jclassname_Source = "org.allbinary.game.layer.Source"
    
    func jfields_Source():
        return self
    
    func jinit_Source_0():
        super.jinit_JObject_0()
        self.jfields_Source()
        return self
    
    func load_1(resource):
        return JImage.createImage_1((J.jstrs("/") + J.jstrs(resource)))

