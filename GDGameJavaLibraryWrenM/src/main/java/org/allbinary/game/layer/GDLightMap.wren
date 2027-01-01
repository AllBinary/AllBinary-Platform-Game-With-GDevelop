// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap is JObject {
  javaClassName { "org.allbinary.game.layer.GDLightMap" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = GDLightMap.new()
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
    static RAYS { 1024 }
    static ANGLE {
    if (__ANGLE_set == null) {
      __ANGLE_set = true
      __ANGLE = ((2 * Math.PI) / GDLightMap.RAYS)
    }
    return __ANGLE
  }
  static ANGLE=(value) {
    __ANGLE_set = true
    __ANGLE = value
  }
  lights { _lights }
  lights=(value) { _lights = value }
  obstacles { _obstacles }
  obstacles=(value) { _obstacles = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  colors { _colors }
  colors=(value) { _colors = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  ambient { _ambient }
  ambient=(value) { _ambient = value }
  ready { _ready }
  ready=(value) { _ready = value }

  initZeroes_GDLightMap() {
    _lights = null
    _obstacles = null
    _pixels = null
    _colors = null
    _width = 0
    _height = 0
    _ambient = 0
    _ready = false
  }
  initFields_GDLightMap() {
        _lights = ArrayList.new()
        _obstacles = ArrayList.new()
        _pixels = List.filled(0, 0)
        _colors = List.filled(0, 0)
        
        
        
        
  }

  construct new() {
    initZeroes_GDLightMap()
    super()
    initFields_GDLightMap()
  }
    

    reset() {
        _ready = false
        _lights.clear()
        _obstacles.clear()
        _width = 0
    }
    

    initialized() {
        return (_width > 0)
    }
    

    begin(width, height, red, green, blue) {
        _width = width
        _height = height
        _ambient = JR.or(JR.or((JR.shl(red, 16)), (JR.shl(green, 8))), blue)
        _pixels = List.filled(JR.imul(width, height), 0)
        _colors = List.filled(JR.imul(width, height), 0)
    }
    

    addLight(layers, radius, red, green, blue, texture) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (_lights.isEmpty()) {
                layer.lightMap = this
            }
            _lights.add(GDLightMap_Light.new(layer, radius, red, green, blue, texture))
            }
        }
    }
    

    addObstacle(layers, width, height, points) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            _obstacles.add(GDLightMap_Obstacle.new(layers.get(i), width, height, points))
            }
        }
    }
    

    finish() {
        _ready = true
    }
    

    paint(graphics) {
        if (((!_ready || (_width == 0)) || !GDCameraProjection.getInstance().readFrame(graphics, _pixels, _width, _height))) {
            return
        }
        Arrays.fill(_colors, _ambient)
        for (obstacle in JR.iterable(_obstacles)) {
            obstacle.update()
        }
        for (light in JR.iterable(_lights)) {
            if ((!light.layer.isVisible() || !light.layer.sceneLayerVisible)) {
                continue
            }
            var radius = light.radius
            Arrays.fill(light.reach, JR.imul(radius, radius))
            for (obstacle in JR.iterable(_obstacles)) {
                if ((obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible)) {
                    light.shadow(obstacle.world)
                }
            }
            var cx = light.layer.getXP()
            var cy = light.layer.getYP()
            var angle = (light.textured ? light.layer.gdObject.Angle() : 0)
            var cos = (((angle) * Num.pi / 180)).cos
            var sin = (((angle) * Num.pi / 180)).sin
            var right = (JR.i32(cx + radius)).min(_width)
            var bottom = (JR.i32(cy + radius)).min(_height)
            var left = (0).max(JR.i32(cx - radius))
            if (true) {
                var y = (0).max(JR.i32(cy - radius))
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        y = JR.i32(y + 1)
                    }
                    jfirst = false
                    if (!((y < bottom))) break
                var dy = JR.i32(y - cy)
                var index = ((y * _width) + left)
                var sample = JR.i32(JR.i32(JR.i32(JR.imul(JR.imul((JR.i32(dy + radius)), radius), 2) + left) - cx) + radius)
                if (true) {
                    var x = left
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            x = JR.i32(x + 1)
                            index = JR.i32(index + 1)
                            sample = JR.i32(sample + 1)
                        }
                        jfirst = false
                        if (!((x < right))) break
                    var dx = JR.i32(x - cx)
                    var rgb = 0
                    if ((angle == 0)) {
                        rgb = light.tint[sample]
                    } else {
                        var u = JR.i32(radius + JR.i32(JR.round(((dx * cos) + (dy * sin)))))
                        var v = JR.i32(radius + JR.i32(JR.round(((dy * cos) - (dx * sin)))))
                        if (((((u < 0) || (v < 0)) || (u >= JR.imul(radius, 2))) || (v >= JR.imul(radius, 2)))) {
                            continue
                        }
                        rgb = light.tint[JR.i32(JR.imul(JR.imul(v, radius), 2) + u)]
                    }
                    if (((rgb == 0) || (JR.i32(JR.imul(dx, dx) + JR.imul(dy, dy)) > light.reach[light.ray[sample]]))) {
                        continue
                    }
                    var old = _colors[index]
                    _colors[index] = JR.or(JR.or((JR.shl((255).min(JR.i32((JR.shr(old, 16)) + (JR.shr(rgb, 16)))), 16)), (JR.shl((255).min(JR.i32((JR.and((JR.shr(old, 8)), 255)) + (JR.and((JR.shr(rgb, 8)), 255)))), 8))), (255).min(JR.i32((JR.and(old, 255)) + (JR.and(rgb, 255)))))
                    }
                }
                }
            }
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _pixels.count))) break
            var pixel = _pixels[index]
            var color = _colors[index]
            _pixels[index] = JR.or(JR.or(JR.or(0xff000000, (JR.shl((JR.idiv(JR.imul((JR.and(JR.shr(pixel, 16), 255)), (JR.shr(color, 16))), 255)), 16))), (JR.shl((JR.idiv(JR.imul((JR.and(JR.shr(pixel, 8), 255)), (JR.and(JR.shr(color, 8), 255))), 255)), 8))), JR.idiv(JR.imul((JR.and(pixel, 255)), (JR.and(color, 255))), 255))
            }
        }
        graphics.drawRGB(_pixels, 0, _width, 0, 0, _width, _height, false)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Arrays" for Arrays
import "../../../../java/lang/Math" for Math
import "./GDCameraProjection" for GDCameraProjection
import "./GDWorldImage" for GDWorldImage

class GDLightMap_Light is JObject {
  javaClassName { "org.allbinary.game.layer.GDLightMap_Light" }

  layer { _layer }
  layer=(value) { _layer = value }
  textured { _textured }
  textured=(value) { _textured = value }
  radius { _radius }
  radius=(value) { _radius = value }
  tint { _tint }
  tint=(value) { _tint = value }
  ray { _ray }
  ray=(value) { _ray = value }
  reach { _reach }
  reach=(value) { _reach = value }
  dx { _dx }
  dx=(value) { _dx = value }
  dy { _dy }
  dy=(value) { _dy = value }

  initZeroes_GDLightMap_Light() {
    _layer = null
    _textured = false
    _radius = 0
    _tint = null
    _ray = null
    _reach = null
    _dx = null
    _dy = null
  }
  initFields_GDLightMap_Light() {
            
            
            
            
            
            _reach = List.filled(GDLightMap.RAYS, 0.0)
            _dx = List.filled(GDLightMap.RAYS, 0.0)
            _dy = List.filled(GDLightMap.RAYS, 0.0)
  }
        
        construct new(layer, radius, red, green, blue, texture) {
    initZeroes_GDLightMap_Light()
        super()
        initFields_GDLightMap_Light()
            _layer = layer
            _textured = !texture.isEmpty
            _radius = radius
            var side = JR.imul(radius, 2)
            _tint = List.filled(JR.imul(side, side), 0)
            _ray = List.filled(JR.imul(side, side), 0)
            var width = 1
            var height = 1
            var source = [-1]
            if (!texture.isEmpty) {
                var image = GDWorldImage.load(texture)
                width = image.getWidth()
                height = image.getHeight()
                source = List.filled(JR.imul(width, height), 0)
                image.getRGB(source, 0, width, 0, 0, width, height)
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < GDLightMap.RAYS))) break
                _dx[i] = ((i * GDLightMap.ANGLE)).cos
                _dy[i] = ((i * GDLightMap.ANGLE)).sin
                }
            }
            if (true) {
                var y = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        y = JR.i32(y + 1)
                    }
                    jfirst = false
                    if (!((y < side))) break
                if (true) {
                    var x = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            x = JR.i32(x + 1)
                        }
                        jfirst = false
                        if (!((x < side))) break
                    var index = JR.i32(JR.imul(y, side) + x)
                    var distance = JR.hypot(JR.i32(x - radius), JR.i32(y - radius))
                    if ((distance >= radius)) {
                        continue
                    }
                    var angle = (JR.i32(y - radius)).atan(JR.i32(x - radius))
                    _ray[index] = JR.i16((JR.and(JR.i32(JR.round((angle / GDLightMap.ANGLE))), (JR.i32(GDLightMap.RAYS - 1)))))
                    var pixel = source[JR.i32(JR.imul((JR.idiv(JR.imul(y, height), side)), width) + JR.idiv(JR.imul(x, width), side))]
                    var strength = (((((1 - (distance / radius))) * (JR.ushr(pixel, 24))) * (JR.and(pixel, 255))) / 65025.0)
                    _tint[index] = JR.or(JR.or((JR.shl(JR.d2i(((red * strength))), 16)), (JR.shl(JR.d2i(((green * strength))), 8))), JR.d2i(((blue * strength))))
                    }
                }
                }
            }
        }
        

        shadow(points) {
            var x = _layer.getXP()
            var y = _layer.getYP()
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 2)
                    }
                    jfirst = false
                    if (!((i < points.count))) break
                var j = JR.irem((JR.i32(i + 2)), points.count)
                var ax = (points[i] - x)
                var ay = (points[JR.i32(i + 1)] - y)
                var ex = (points[j] - points[i])
                var ey = (points[JR.i32(j + 1)] - points[JR.i32(i + 1)])
                var cross = ((ax * ey) - (ay * ex))
                if (true) {
                    var rayIndex = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            rayIndex = JR.i32(rayIndex + 1)
                        }
                        jfirst = false
                        if (!((rayIndex < GDLightMap.RAYS))) break
                    var determinant = ((_dx[rayIndex] * ey) - (_dy[rayIndex] * ex))
                    if (((determinant).abs < 0.000001)) {
                        continue
                    }
                    var distance = (cross / determinant)
                    if (((distance < 0) || ((distance * distance) >= _reach[rayIndex]))) {
                        continue
                    }
                    var position = ((((ax * _dy[rayIndex]) - (ay * _dx[rayIndex]))) / determinant)
                    if (((position >= 0) && (position <= 1))) {
                        _reach[rayIndex] = (distance * distance)
                    }
                    }
                }
                }
            }
        }
}

class GDLightMap_Obstacle is JObject {
  javaClassName { "org.allbinary.game.layer.GDLightMap_Obstacle" }

  layer { _layer }
  layer=(value) { _layer = value }
  vertices { _vertices }
  vertices=(value) { _vertices = value }
  world { _world }
  world=(value) { _world = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }

  initZeroes_GDLightMap_Obstacle() {
    _layer = null
    _vertices = null
    _world = null
    _width = 0.0
    _height = 0.0
  }
  initFields_GDLightMap_Obstacle() {
            
            
            
            
            
  }
        
        construct new(layer, width, height, vertices) {
    initZeroes_GDLightMap_Obstacle()
        super()
        initFields_GDLightMap_Obstacle()
            _layer = layer
            _width = width
            _height = height
            _vertices = vertices
            _world = List.filled(vertices.count, 0.0)
        }
        

        update() {
            var angle = ((_layer.gdObject.Angle()) * Num.pi / 180)
            var cos = (angle).cos
            var sin = (angle).sin
            var w = _layer.gdObject.width
            var h = _layer.gdObject.height
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 2)
                    }
                    jfirst = false
                    if (!((i < _vertices.count))) break
                var x = ((((_vertices[i] / _width) - 0.5)) * w)
                var y = ((((_vertices[JR.i32(i + 1)] / _height) - 0.5)) * h)
                _world[i] = (((_layer.getXP() + (w * 0.5)) + (cos * x)) - (sin * y))
                _world[JR.i32(i + 1)] = (((_layer.getYP() + (h * 0.5)) + (sin * x)) + (cos * y))
                }
            }
        }
}

