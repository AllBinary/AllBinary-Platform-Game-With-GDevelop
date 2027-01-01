# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDTiledScene
extends JObject

const jinterfaces_GDTiledScene = " "
const jclassname_GDTiledScene = "org.allbinary.game.layer.GDTiledScene"
var maps_pGDTiledScene = null
var atlas_pGDTiledScene = null
var frame_pGDTiledScene = null
var stride_pGDTiledScene = 0
var width_pGDTiledScene = 0
var height_pGDTiledScene = 0
var fps_pGDTiledScene = 0.0
var elapsed_pGDTiledScene = 0.0
var lastIndex_pGDTiledScene = J.jint(-1)
var lastMode_pGDTiledScene = ""
var lastFile_pGDTiledScene = ""
var lastFrame_pGDTiledScene = J.jint(-1)
var tick = 0
var file = ""
var mode = ""
var index = 0
var speed = 0.0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDTiledScene()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDTiledScene()
    EMPTY = value
    return value

static var jclinitstate_GDTiledScene = false
static func jclinit_GDTiledScene():
    if jclinitstate_GDTiledScene:
        return
    jclinitstate_GDTiledScene = true
    EMPTY = GDTiledScene.new().jinit_GDTiledScene_0()

func jfields_GDTiledScene():
    self.maps_pGDTiledScene = HashMap.new().jinit_HashMap_0()
    self.atlas_pGDTiledScene = J.jnewarray(0, 0)
    self.frame_pGDTiledScene = J.jnewarray(0, 0)
    return self

func jinit_GDTiledScene_0():
    jclinit_GDTiledScene()
    super.jinit_JObject_0()
    self.jfields_GDTiledScene()
    pass
    return self

func jinit_GDTiledScene_5(file, mode, index, fps, speed):
    jclinit_GDTiledScene()
    super.jinit_JObject_0()
    self.jfields_GDTiledScene()
    self.file = file
    self.mode = mode
    self.index = index
    self.fps_pGDTiledScene = fps
    self.speed = speed
    return self

func add_7(file, texture, w, h, tileSize, animated, layers):
    if (J.jlen(self.atlas_pGDTiledScene) == 0):
        var source = GDWorldImage.load_1(texture)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN86000 = source.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.stride_pGDTiledScene = jcN86000
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN86063 = source.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.atlas_pGDTiledScene = J.jnewarray((((int(self.stride_pGDTiledScene * jcN86063) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN86150 = source.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        source.getRGB_7(self.atlas_pGDTiledScene, 0, self.stride_pGDTiledScene, 0, 0, self.stride_pGDTiledScene, jcN86150)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.width_pGDTiledScene = w
        self.height_pGDTiledScene = h
        self.frame_pGDTiledScene = J.jnewarray((((int(w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.width_pGDTiledScene != w) or (self.height_pGDTiledScene != h)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Inconsistent map size ") + J.jstrs(file))))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86415 = MapData_.new().jinit_MapData__3(tileSize, animated, layers)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.maps_pGDTiledScene.put_2(file, jcN86415)
    if jexc_pending[0] and JThrowable.pending != null: return

func update_2(image, milliseconds):
    var map = self.maps_pGDTiledScene.get_1(self.file)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (map == null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unknown Tiled map ") + J.jstrs(self.file))))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((map.animated and (self.speed > 0.0)) and (self.fps_pGDTiledScene > 0.0)):
        self.elapsed_pGDTiledScene = (self.elapsed_pGDTiledScene + (((float(milliseconds) * 0.001) * self.fps_pGDTiledScene) * self.speed))
        var frames = J.jd2i(self.elapsed_pGDTiledScene)
        self.tick = (((int(self.tick + frames) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.elapsed_pGDTiledScene = (self.elapsed_pGDTiledScene - float(frames))
    if (((((self.tick == self.lastFrame_pGDTiledScene) and (self.index == self.lastIndex_pGDTiledScene)) and J.s_equals_1(self.mode, self.lastMode_pGDTiledScene)) and J.s_equals_1(self.file, self.lastFile_pGDTiledScene))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    Arrays.fill_2(self.frame_pGDTiledScene, 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.jlen(map.layers)))): break
            var layer = map.layers[i]
            var jcN87301 = J.s_equals_1("index", self.mode)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((i != self.index) if jcN87301 else (J.s_equals_1("visible", self.mode) and (layer[0] == 0)))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var size = map.tileSize
            var offset = 1
            while ((offset < J.jlen(layer))):
                var jtemp1 = offset
                offset = J.jint(offset + 1)
                var x = layer[jtemp1]
                var jtemp2 = offset
                offset = J.jint(offset + 1)
                var y = layer[jtemp2]
                var jtemp3 = offset
                offset = J.jint(offset + 1)
                var flags = layer[jtemp3]
                var jtemp4 = offset
                offset = J.jint(offset + 1)
                var count = layer[jtemp4]
                var sample = (offset + (Math.floorMod_2(self.tick, count) * 2))
                if jexc_pending[0] and JThrowable.pending != null: return
                var u = layer[sample]
                var v = layer[(((int(sample + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                offset = (((int(offset + (((int(count * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var dy = 0
                    var jfor3 = true
                    while true:
                        if jfor3:
                            jfor3 = false
                        else:
                            dy = J.jint(dy + 1)
                        if not (((dy < size))): break
                        if (((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0) or ((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.height_pGDTiledScene)):
                            continue
                        var iy = (dy if (((flags & 2)) == 0) else (((int((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if true:
                            var dx = 0
                            var jfor4 = true
                            while true:
                                if jfor4:
                                    jfor4 = false
                                else:
                                    dx = J.jint(dx + 1)
                                if not (((dx < size))): break
                                if (((((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0) or ((((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.width_pGDTiledScene)):
                                    continue
                                var ix = (dx if (((flags & 4)) == 0) else (((int((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                var pixel = (self.atlas_pGDTiledScene[(((int((((int((((int(((((int(v + iy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDTiledScene) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + u) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + ix) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] if (((flags & 1)) == 0) else self.atlas_pGDTiledScene[(((int((((int((((int(((((int(v + ix) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDTiledScene) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + u) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + iy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                                if (J.jushr(pixel, 24) != 0):
                                    self.frame_pGDTiledScene[(((int((((int((((int(((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.width_pGDTiledScene) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = pixel
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastFrame_pGDTiledScene = self.tick
    self.lastIndex_pGDTiledScene = self.index
    self.lastMode_pGDTiledScene = self.mode
    self.lastFile_pGDTiledScene = self.file
    image.setFrame_1(self.frame_pGDTiledScene)
    if jexc_pending[0] and JThrowable.pending != null: return
class MapData_ extends JObject:
    const jinterfaces_MapData_ = " "
    const jclassname_MapData_ = "org.allbinary.game.layer.MapData"
    var layers = null
    var animated = false
    var tileSize = 0
    
    func jfields_MapData_():
        return self
    
    func jinit_MapData__3(tileSize, animated, layers):
        super.jinit_JObject_0()
        self.jfields_MapData_()
        self.tileSize = tileSize
        self.animated = animated
        self.layers = J.jnewarray(J.jlen(layers), null)
        if true:
            var i = 0
            while ((i < J.jlen(layers))):
                var tokens = J.s_split_1(layers[i], ",")
                if jexc_pending[0] and JThrowable.pending != null: return self
                self.layers[i] = J.jnewarray(J.jlen(tokens), 0)
                if true:
                    var k = 0
                    while ((k < J.jlen(tokens))):
                        var jcN84720 = Integer.parseInt_1(tokens[k])
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        self.layers[i][k] = jcN84720
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        k = J.jint(k + 1)
                if jexc_pending[0] and JThrowable.pending != null: return self
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self

