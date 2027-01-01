# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDLightMap
extends JObject

const jinterfaces_GDLightMap = " "
const jclassname_GDLightMap = "org.allbinary.game.layer.GDLightMap"
var lights_pGDLightMap = null
var obstacles_pGDLightMap = null
var pixels_pGDLightMap = null
var colors_pGDLightMap = null
var width_pGDLightMap = 0
var height_pGDLightMap = 0
var ambient_pGDLightMap = 0
var ready_pGDLightMap = false
static var NONE = null
static func jget_NONE():
    jclinit_GDLightMap()
    return NONE
static func jset_NONE(value):
    jclinit_GDLightMap()
    NONE = value
    return value
static var RAYS = 1024
static func jget_RAYS():
    jclinit_GDLightMap()
    return RAYS
static func jset_RAYS(value):
    jclinit_GDLightMap()
    RAYS = value
    return value
static var ANGLE = 0.0
static func jget_ANGLE():
    jclinit_GDLightMap()
    return ANGLE
static func jset_ANGLE(value):
    jclinit_GDLightMap()
    ANGLE = value
    return value

static var jclinitstate_GDLightMap = false
static func jclinit_GDLightMap():
    if jclinitstate_GDLightMap:
        return
    jclinitstate_GDLightMap = true
    NONE = GDLightMap.new().jinit_GDLightMap_0()
    ANGLE = (float((2.0 * Math.PI_)) / float(GDLightMap.RAYS))

func jfields_GDLightMap():
    self.lights_pGDLightMap = ArrayList.new().jinit_ArrayList_0()
    self.obstacles_pGDLightMap = ArrayList.new().jinit_ArrayList_0()
    self.pixels_pGDLightMap = J.jnewarray(0, 0)
    self.colors_pGDLightMap = J.jnewarray(0, 0)
    return self

func jinit_GDLightMap_0():
    jclinit_GDLightMap()
    super.jinit_JObject_0()
    self.jfields_GDLightMap()
    return self

func reset_0():
    self.ready_pGDLightMap = false
    self.lights_pGDLightMap.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.obstacles_pGDLightMap.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.width_pGDLightMap = 0

func initialized_0():
    return (self.width_pGDLightMap > 0)

func begin_5(width, height, red, green, blue):
    self.width_pGDLightMap = width
    self.height_pGDLightMap = height
    self.ambient_pGDLightMap = (((J.jint(red << (16 & 31))) | (J.jint(green << (8 & 31)))) | blue)
    self.pixels_pGDLightMap = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    self.colors_pGDLightMap = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)

func addLight_6(layers, radius, red, green, blue, texture):
    if true:
        var i = 0
        while ((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.lights_pGDLightMap.isEmpty_0():
                layer.lightMap = self
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115211 = Light.new().jinit_Light_6(layer, radius, red, green, blue, texture)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.lights_pGDLightMap.add_1(jcN115211)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func addObstacle_4(layers, width, height, points):
    if true:
        var i = 0
        while ((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN115565 = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115549 = Obstacle.new().jinit_Obstacle_4(jcN115565, width, height, points)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.obstacles_pGDLightMap.add_1(jcN115549)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func finish_0():
    self.ready_pGDLightMap = true

func paint_1(graphics):
    if ((((not self.ready_pGDLightMap) or (self.width_pGDLightMap == 0)) or (not GDCameraProjection.getInstance_0().readFrame_4(graphics, self.pixels_pGDLightMap, self.width_pGDLightMap, self.height_pGDLightMap)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    Arrays.fill_2(self.colors_pGDLightMap, self.ambient_pGDLightMap)
    if jexc_pending[0] and JThrowable.pending != null: return
    for obstacle in J.jiterable(self.obstacles_pGDLightMap):
        obstacle.update_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for light in J.jiterable(self.lights_pGDLightMap):
        if (((not light.layer.isVisible_0()) or (not light.layer.sceneLayerVisible))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var radius = light.radius
        Arrays.fill_2(light.reach, (((int(radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        for obstacle in J.jiterable(self.obstacles_pGDLightMap):
            if ((obstacle.layer.isVisible_0() and obstacle.layer.sceneLayerVisible)) and not (jexc_pending[0] and JThrowable.pending != null):
                light.shadow_1(obstacle.world)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var cx = light.layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var cy = light.layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var angle = (light.layer.gdObject.Angle_0() if light.textured else 0)
        if jexc_pending[0] and JThrowable.pending != null: return
        var cos = Math.cos_1(Math.toRadians_1(float(angle)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var sin = Math.sin_1(Math.toRadians_1(float(angle)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = Math.min_2((((int(cx + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_pGDLightMap)
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = Math.min_2((((int(cy + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.height_pGDLightMap)
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = Math.max_2(0, (((int(cx - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var y = Math.max_2(0, (((int(cy - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((y < bottom)):
                var dy = (((int(y - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var index = ((y * self.width_pGDLightMap) + left)
                var sample = (((int((((int((((int((((int((((int(((((int(dy + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var x = left
                    var jfor3 = true
                    while true:
                        if jfor3:
                            jfor3 = false
                        else:
                            x = J.jint(x + 1)
                            index = J.jint(index + 1)
                            sample = J.jint(sample + 1)
                        if not (((x < right))): break
                        var dx = (((int(x - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var rgb = 0
                        if (angle == 0):
                            rgb = light.tint[sample]
                        else:
                            var u = (((int(radius + J.jd2i(Math.round_1(((float(dx) * cos) + (float(dy) * sin))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var v = (((int(radius + J.jd2i(Math.round_1(((float(dy) * cos) - (float(dx) * sin))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            if ((((u < 0) or (v < 0)) or (u >= (((int(radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (v >= (((int(radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                                continue
                            rgb = light.tint[(((int((((int((((int(v * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + u) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((rgb == 0) or (float((((int((((int(dx * dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(dy * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > light.reach[light.ray[sample]])):
                            continue
                        var old = self.colors_pGDLightMap[index]
                        self.colors_pGDLightMap[index] = (((J.jint(Math.min_2(255, (((int(((old >> (16 & 31))) + ((rgb >> (16 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) << (16 & 31))) | (J.jint(Math.min_2(255, (((int(((((old >> (8 & 31))) & 255)) + ((((rgb >> (8 & 31))) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) << (8 & 31)))) | Math.min_2(255, (((int(((old & 255)) + ((rgb & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                y = J.jint(y + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < J.jlen(self.pixels_pGDLightMap))):
            var pixel = self.pixels_pGDLightMap[index]
            var color = self.colors_pGDLightMap[index]
            self.pixels_pGDLightMap[index] = (((J.jint(0xff000000) | (J.jint((J.jdiv((((int((((pixel >> (16 & 31)) & 255)) * ((color >> (16 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)) << (16 & 31)))) | (J.jint((J.jdiv((((int((((pixel >> (8 & 31)) & 255)) * (((color >> (8 & 31)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)) << (8 & 31)))) | J.jdiv((((int(((pixel & 255)) * ((color & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))
            index = J.jint(index + 1)
    graphics.drawRGB_8(self.pixels_pGDLightMap, 0, self.width_pGDLightMap, 0, 0, self.width_pGDLightMap, self.height_pGDLightMap, false)
    if jexc_pending[0] and JThrowable.pending != null: return
class Light extends JObject:
    const jinterfaces_Light = " "
    const jclassname_Light = "org.allbinary.game.layer.Light"
    var layer = null
    var textured = false
    var radius = 0
    var tint = null
    var ray = null
    var reach = null
    var dx = null
    var dy = null
    
    func jfields_Light():
        self.reach = J.jnewarray(GDLightMap.jget_RAYS(), 0.0)
        self.dx = J.jnewarray(GDLightMap.jget_RAYS(), 0.0)
        self.dy = J.jnewarray(GDLightMap.jget_RAYS(), 0.0)
        return self
    
    func jinit_Light_6(layer, radius, red, green, blue, texture):
        super.jinit_JObject_0()
        self.jfields_Light()
        self.layer = layer
        var jcN119625 = J.s_isEmpty_0(texture)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.textured = (not jcN119625)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.radius = radius
        var side = (((int(radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.tint = J.jnewarray((((int(side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.ray = J.jnewarray((((int(side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        var width = 1
        var height = 1
        var source = [J.jint(-1)]
        if ((not J.s_isEmpty_0(texture))) and not (jexc_pending[0] and JThrowable.pending != null):
            var image = GDWorldImage.load_1(texture)
            if jexc_pending[0] and JThrowable.pending != null: return self
            width = image.getWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            height = image.getHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            source = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            image.getRGB_7(source, 0, width, 0, 0, width, height)
            if jexc_pending[0] and JThrowable.pending != null: return self
        elif jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
        if true:
            var i = 0
            while ((i < GDLightMap.jget_RAYS())):
                self.dx[i] = Math.cos_1((float(i) * GDLightMap.jget_ANGLE()))
                if jexc_pending[0] and JThrowable.pending != null: return self
                self.dy[i] = Math.sin_1((float(i) * GDLightMap.jget_ANGLE()))
                if jexc_pending[0] and JThrowable.pending != null: return self
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return self
        if true:
            var y = 0
            while ((y < side)):
                if true:
                    var x = 0
                    var jfor7 = true
                    while true:
                        if jfor7:
                            jfor7 = false
                        else:
                            x = J.jint(x + 1)
                        if not (((x < side))): break
                        var index = (((int((((int(y * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var distance = Math.hypot_2((((int(x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        if (distance >= float(radius)):
                            continue
                        var angle = Math.atan2_2((((int(y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        var jcN120821 = (float(angle) / GDLightMap.jget_ANGLE())
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        self.ray[index] = J.jshort(((J.jd2i(Math.round_1(jcN120821)) & ((((int(GDLightMap.jget_RAYS() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        var jcN120927 = J.jdiv((((int(y * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), side)
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        var jrN120913 = source[(((int((((int((jcN120927) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv((((int(x * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), side)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        var pixel = jrN120913
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        var strength = (float(((((1.0 - (float(distance) / float(radius)))) * float((J.jushr(pixel, 24)))) * float(((pixel & 255))))) / 65025.0)
                        if jexc_pending[0] and JThrowable.pending != null: return self
                        self.tint[index] = (((J.jint(J.jd2i(((float(red) * strength))) << (16 & 31))) | (J.jint(J.jd2i(((float(green) * strength))) << (8 & 31)))) | J.jd2i(((float(blue) * strength))))
                if jexc_pending[0] and JThrowable.pending != null: return self
                y = J.jint(y + 1)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func shadow_1(points):
        var x = self.layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var y = self.layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var i = 0
            while ((i < J.jlen(points))):
                var j = J.jrem(((((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), J.jlen(points))
                if jexc_pending[0] and JThrowable.pending != null: return
                var ax = (points[i] - float(x))
                var ay = (points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - float(y))
                var ex = (points[j] - points[i])
                var ey = (points[(((int(j + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                var cross = ((ax * ey) - (ay * ex))
                if true:
                    var rayIndex = 0
                    var jfor9 = true
                    while true:
                        if jfor9:
                            jfor9 = false
                        else:
                            rayIndex = J.jint(rayIndex + 1)
                        if not (((rayIndex < GDLightMap.jget_RAYS()))): break
                        var determinant = ((self.dx[rayIndex] * ey) - (self.dy[rayIndex] * ex))
                        if ((Math.abs_1(determinant) < 0.000001)) and not (jexc_pending[0] and JThrowable.pending != null):
                            continue
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var distance = (float(cross) / determinant)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((distance < 0.0) or ((distance * distance) >= self.reach[rayIndex])):
                            continue
                        var position = (float((((ax * self.dy[rayIndex]) - (ay * self.dx[rayIndex])))) / determinant)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((position >= 0.0) and (position <= 1.0)):
                            self.reach[rayIndex] = (distance * distance)
                if jexc_pending[0] and JThrowable.pending != null: return
                i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
class Obstacle extends JObject:
    const jinterfaces_Obstacle = " "
    const jclassname_Obstacle = "org.allbinary.game.layer.Obstacle"
    var layer = null
    var vertices = null
    var world = null
    var width = 0.0
    var height = 0.0
    
    func jfields_Obstacle():
        return self
    
    func jinit_Obstacle_4(layer, width, height, vertices):
        super.jinit_JObject_0()
        self.jfields_Obstacle()
        self.layer = layer
        self.width = width
        self.height = height
        self.vertices = vertices
        self.world = J.jnewarray(J.jlen(vertices), 0.0)
        return self
    
    func update_0():
        var jcN123368 = self.layer.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var angle = Math.toRadians_1(float(jcN123368))
        if jexc_pending[0] and JThrowable.pending != null: return
        var cos = Math.cos_1(angle)
        if jexc_pending[0] and JThrowable.pending != null: return
        var sin = Math.sin_1(angle)
        if jexc_pending[0] and JThrowable.pending != null: return
        var w = self.layer.gdObject.width
        var h = self.layer.gdObject.height
        if true:
            var i = 0
            while ((i < J.jlen(self.vertices))):
                var x = ((((float(self.vertices[i]) / self.width) - 0.5)) * w)
                if jexc_pending[0] and JThrowable.pending != null: return
                var y = ((((float(self.vertices[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) / self.height) - 0.5)) * h)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123886 = self.layer.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.world[i] = (((float(jcN123886) + (float(w) * 0.5)) + (cos * x)) - (sin * y))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN124020 = self.layer.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.world[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((float(jcN124020) + (float(h) * 0.5)) + (sin * x)) + (cos * y))
                if jexc_pending[0] and JThrowable.pending != null: return
                i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return

