// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Software particles in scene coordinates. Active particles occupy the start of the array. 
class GDParticleEmitter is JObject {
  javaClassName { "org.allbinary.game.layer.GDParticleEmitter" }

  particles { _particles }
  particles=(value) { _particles = value }
  random { _random }
  random=(value) { _random = value }
  count { _count }
  count=(value) { _count = value }
  remaining { _remaining }
  remaining=(value) { _remaining = value }
  credit { _credit }
  credit=(value) { _credit = value }
  flow { _flow }
  flow=(value) { _flow = value }
  autoDestroy { _autoDestroy }
  autoDestroy=(value) { _autoDestroy = value }
  radius { _radius }
  radius=(value) { _radius = value }
  angle { _angle }
  angle=(value) { _angle = value }
  arc { _arc }
  arc=(value) { _arc = value }
  force { _force }
  force=(value) { _force = value }
  forceRange { _forceRange }
  forceRange=(value) { _forceRange = value }
  lifetime { _lifetime }
  lifetime=(value) { _lifetime = value }
  lifeRange { _lifeRange }
  lifeRange=(value) { _lifeRange = value }
  gravityX { _gravityX }
  gravityX=(value) { _gravityX = value }
  gravityY { _gravityY }
  gravityY=(value) { _gravityY = value }
  start { _start }
  start=(value) { _start = value }
  end { _end }
  end=(value) { _end = value }
  additive { _additive }
  additive=(value) { _additive = value }
  line { _line }
  line=(value) { _line = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  initialSize { _initialSize }
  initialSize=(value) { _initialSize = value }
  sizeChange { _sizeChange }
  sizeChange=(value) { _sizeChange = value }
  texture { _texture }
  texture=(value) { _texture = value }
  textureWidth { _textureWidth }
  textureWidth=(value) { _textureWidth = value }
  textureHeight { _textureHeight }
  textureHeight=(value) { _textureHeight = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  disk { _disk }
  disk=(value) { _disk = value }
  minSpin { _minSpin }
  minSpin=(value) { _minSpin = value }
  spinRange { _spinRange }
  spinRange=(value) { _spinRange = value }

  initZeroes_GDParticleEmitter() {
    _particles = null
    _random = null
    _count = 0
    _remaining = 0
    _credit = 0.0
    _flow = 0.0
    _autoDestroy = false
    _radius = 0.0
    _angle = 0.0
    _arc = 0.0
    _force = 0.0
    _forceRange = 0.0
    _lifetime = 0.0
    _lifeRange = 0.0
    _gravityX = 0.0
    _gravityY = 0.0
    _start = null
    _end = null
    _additive = false
    _line = false
    _width = 0.0
    _height = 0.0
    _initialSize = 0.0
    _sizeChange = 0.0
    _texture = null
    _textureWidth = 0
    _textureHeight = 0
    _pixels = null
    _disk = false
    _minSpin = 0.0
    _spinRange = 0.0
  }
  initFields_GDParticleEmitter() {
        
        _random = Random.new()
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        _texture = [-1]
        _textureWidth = 1
        _textureHeight = 1
        _pixels = List.filled(0, 0)
        
        
        
  }
    
    construct new(jargs) {
    initZeroes_GDParticleEmitter()
        var capacity = jargs[0]
        var tank = jargs[1]
        var flow = jargs[2]
        var autoDestroy = jargs[3]
        var radius = jargs[4]
        var fromAngle = jargs[5]
        var toAngle = jargs[6]
        var minForce = jargs[7]
        var maxForce = jargs[8]
        var minLife = jargs[9]
        var maxLife = jargs[10]
        var gravityX = jargs[11]
        var gravityY = jargs[12]
        var start = jargs[13]
        var end = jargs[14]
        var additive = jargs[15]
        var line = jargs[16]
        var width = jargs[17]
        var height = jargs[18]
        var initialSize = jargs[19]
        var finalSize = jargs[20]
        var resource = jargs[21]
        super()
        initFields_GDParticleEmitter()
        _particles = List.filled((1).max(capacity), null)
        _flow = flow
        _autoDestroy = autoDestroy
        _radius = radius
        _angle = fromAngle
        _arc = (toAngle - fromAngle)
        _force = minForce
        _forceRange = (maxForce - minForce)
        _lifetime = minLife
        _lifeRange = (maxLife - minLife)
        _gravityX = gravityX
        _gravityY = gravityY
        _start = start
        _end = end
        _additive = additive
        _line = line
        _width = width
        _height = height
        _initialSize = (initialSize * 0.01)
        _sizeChange = (((finalSize - initialSize)) * 0.01)
        if ((!line && !resource.isEmpty)) {
            var image = GDWorldImage.load(resource)
            _textureWidth = image.getWidth()
            _textureHeight = image.getHeight()
            _texture = List.filled(JR.imul(_textureWidth, _textureHeight), 0)
            image.getRGB(_texture, 0, _textureWidth, 0, 0, _textureWidth, _textureHeight)
        }
        _remaining = tank
    }
    

    configureRendering(disk, minSpin, maxSpin) {
        _disk = disk
        _minSpin = ((minSpin) * Num.pi / 180)
        _spinRange = (((maxSpin - minSpin)) * Num.pi / 180)
    }
    

    size() {
        return _count
    }
    

    emit() {
        if ((_particles[_count] == null)) {
            _particles[_count] = GDParticleEmitter_Particle.new()
        }
        var particle = _particles[Fn.new {
var jold = _count
_count = JR.i32(jold + 1)
return jold
}.call()]
        var direction = (((_angle + (_arc * _random.nextDouble()))) * Num.pi / 180)
        var speed = (_force + (_forceRange * _random.nextDouble()))
        var distance = (_radius * (_random.nextDouble()).sqrt)
        var bearing = ((_random.nextDouble() * 2) * Math.PI)
        particle.x = (distance * (bearing).cos)
        particle.y = (distance * (bearing).sin)
        particle.vx = (speed * (direction).cos)
        particle.vy = (speed * (direction).sin)
        particle.age = 0
        particle.spin = (_minSpin + (_spinRange * _random.nextDouble()))
        particle.bearing = direction
        particle.life = JR.dmax(0.001, (_lifetime + (_lifeRange * _random.nextDouble())))
        if ((_remaining > 0)) {
            _remaining = JR.i32(_remaining - 1)
        }
    }
    

    step(elapsed) {
        var seconds = (elapsed * 0.001)
        if (true) {
            var i = JR.i32(_count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            var particle = _particles[i]
            particle.age = (particle.age + seconds)
            if ((particle.age >= particle.life)) {
                _particles[i] = _particles[Fn.new {
_count = JR.i32(_count - 1)
return _count
}.call()]
                _particles[_count] = particle
                continue
            }
            particle.x = (particle.x + (((particle.vx + ((_gravityX * seconds) * 0.5))) * seconds))
            particle.y = (particle.y + (((particle.vy + ((_gravityY * seconds) * 0.5))) * seconds))
            particle.vx = (particle.vx + (_gravityX * seconds))
            particle.vy = (particle.vy + (_gravityY * seconds))
            }
        }
        _credit = (_credit + ((_flow < 0) ? _particles.count : (_flow * seconds)))
        var requested = JR.d2i(_credit)
        _credit = (_credit - requested)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((((i < requested) && (_remaining != 0)) && (_count < _particles.count)))) break
            this.emit()
            }
        }
        return ((_autoDestroy && (_remaining == 0)) && (_count == 0))
    }
    

    channel(index, t) {
        return (0).max((255).min(JR.d2i(((_start[index] + ((JR.i32(_end[index] - _start[index])) * t))))))
    }
    

    blend(index, alpha, red, green, blue) {
        if ((alpha == 0)) {
            return
        }
        var previous = _pixels[index]
        var weight = (_additive ? 255 : JR.i32(255 - alpha))
        var a = (255).min(JR.i32(alpha + JR.idiv(JR.imul((JR.ushr(previous, 24)), weight), 255)))
        var r = (255).min(JR.idiv((JR.i32(JR.imul(red, alpha) + JR.imul((JR.and((JR.ushr(previous, 16)), 255)), weight))), 255))
        var g = (255).min(JR.idiv((JR.i32(JR.imul(green, alpha) + JR.imul((JR.and((JR.ushr(previous, 8)), 255)), weight))), 255))
        var b = (255).min(JR.idiv((JR.i32(JR.imul(blue, alpha) + JR.imul((JR.and(previous, 255)), weight))), 255))
        _pixels[index] = JR.or(JR.or(JR.or((JR.shl(a, 24)), (JR.shl(r, 16))), (JR.shl(g, 8))), b)
    }
    

    paint(graphics, x, y) {
        if ((_count == 0)) {
            return
        }
        var left = Integer.MAX_VALUE
        var top = Integer.MAX_VALUE
        var right = Integer.MIN_VALUE
        var bottom = Integer.MIN_VALUE
        var pad = JR.i32(2 + JR.d2i(((((_width + _height)) * JR.dmax(_initialSize, (_initialSize + _sizeChange)))).ceil))
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _count))) break
            var p = _particles[i]
            left = (left).min(JR.i32(JR.toInt(p.x) - pad))
            right = (right).max(JR.i32(JR.toInt(p.x) + pad))
            top = (top).min(JR.i32(JR.toInt(p.y) - pad))
            bottom = (bottom).max(JR.i32(JR.toInt(p.y) + pad))
            }
        }
        left = (left).max(JR.i32(graphics.getClipX() - x))
        top = (top).max(JR.i32(graphics.getClipY() - y))
        right = (right).min(JR.i32(JR.i32(graphics.getClipX() + graphics.getClipWidth()) - x))
        bottom = (bottom).min(JR.i32(JR.i32(graphics.getClipY() + graphics.getClipHeight()) - y))
        var stride = JR.i32(right - left)
        var rows = JR.i32(bottom - top)
        if (((stride <= 0) || (rows <= 0))) {
            return
        }
        var length = JR.imul(stride, rows)
        if ((_pixels.count < length)) {
            _pixels = List.filled(JR.i32(length + JR.idiv(length, 4)), 0)
        }
        Arrays.fill(_pixels, 0, length, 0)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _count))) break
            var p = _particles[i]
            var t = (p.age / p.life)
            var alpha = this.channel(3, t)
            var red = this.channel(0, t)
            var green = this.channel(1, t)
            var blue = this.channel(2, t)
            var scale = (_initialSize + (t * _sizeChange))
            var w = (1).max(JR.i32(JR.round((_width * scale))))
            var h = (1).max(JR.i32(JR.round((_height * scale))))
            var cx = JR.i32(JR.i32(JR.round(p.x)) - left)
            var cy = JR.i32(JR.i32(JR.round(p.y)) - top)
            if (_disk) {
                if (true) {
                    var dy = (JR.i32(-w)).max(JR.i32(-cy))
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            dy = (dy + 1)
                        }
                        jfirst = false
                        if (!((dy <= (w).min(JR.i32(JR.i32(rows - 1) - cy))))) break
                    var extent = JR.d2i((((w * w) - (dy * dy))).sqrt)
                    if (true) {
                        var dx = (JR.i32(-extent)).max(JR.i32(-cx))
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                dx = (dx + 1)
                            }
                            jfirst = false
                            if (!((dx <= (extent).min(JR.i32(JR.i32(stride - 1) - cx))))) break
                        this.blend((((((cy + dy)) * stride) + cx) + dx), alpha, red, green, blue)
                        }
                    }
                    }
                }
            } else if (_line) {
                var direction = (((p.spin == 0) && (((p.vx != 0) || (p.vy != 0)))) ? (p.vy).atan(p.vx) : (p.bearing + (p.age * p.spin)))
                var cos = (direction).cos
                var sin = (direction).sin
                if (true) {
                    var j = JR.idiv(JR.i32(-w), 2)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            j = JR.i32(j + 1)
                        }
                        jfirst = false
                        if (!((j < JR.i32(w - JR.idiv(w, 2))))) break
                    if (true) {
                        var k = JR.idiv(JR.i32(-h), 2)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                k = JR.i32(k + 1)
                            }
                            jfirst = false
                            if (!((k < JR.i32(h - JR.idiv(h, 2))))) break
                        var px = JR.i32(cx + JR.i32(JR.round(((cos * j) - (sin * k)))))
                        var py = JR.i32(cy + JR.i32(JR.round(((sin * j) + (cos * k)))))
                        if (((((px >= 0) && (py >= 0)) && (px < stride)) && (py < rows))) {
                            this.blend(JR.i32(JR.imul(py, stride) + px), alpha, red, green, blue)
                        }
                        }
                    }
                    }
                }
            } else if ((p.spin != 0)) {
                var cos = ((p.age * p.spin)).cos
                var sin = ((p.age * p.spin)).sin
                var radius = JR.d2i(((JR.hypot(w, h) / 2)).ceil)
                if (true) {
                    var py = (0).max(JR.i32(cy - radius))
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            py = JR.i32(py + 1)
                        }
                        jfirst = false
                        if (!((py < (rows).min(JR.i32(cy + radius))))) break
                    if (true) {
                        var px = (0).max(JR.i32(cx - radius))
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                px = JR.i32(px + 1)
                            }
                            jfirst = false
                            if (!((px < (stride).min(JR.i32(cx + radius))))) break
                        var dx = (JR.i32(px - cx) + 0.5)
                        var dy = (JR.i32(py - cy) + 0.5)
                        var sx = JR.d2i(((((0.5 + ((((dx * cos) + (dy * sin))) / w))) * _textureWidth)).floor)
                        var sy = JR.d2i(((((0.5 + ((((dy * cos) - (dx * sin))) / h))) * _textureHeight)).floor)
                        if (((((sx < 0) || (sy < 0)) || (sx >= _textureWidth)) || (sy >= _textureHeight))) {
                            continue
                        }
                        var sample = _texture[JR.i32(JR.imul(sy, _textureWidth) + sx)]
                        this.blend(JR.i32(JR.imul(py, stride) + px), JR.idiv(JR.imul(alpha, (JR.ushr(sample, 24))), 255), JR.idiv(JR.imul(red, (JR.and((JR.ushr(sample, 16)), 255))), 255), JR.idiv(JR.imul(green, (JR.and((JR.ushr(sample, 8)), 255))), 255), JR.idiv(JR.imul(blue, (JR.and(sample, 255))), 255))
                        }
                    }
                    }
                }
            } else {
                var ox = JR.i32(cx - JR.idiv(w, 2))
                var oy = JR.i32(cy - JR.idiv(h, 2))
                if (true) {
                    var py = (0).max(oy)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            py = JR.i32(py + 1)
                        }
                        jfirst = false
                        if (!((py < (rows).min(JR.i32(oy + h))))) break
                    var sy = JR.idiv(JR.imul((JR.i32(py - oy)), _textureHeight), h)
                    if (true) {
                        var px = (0).max(ox)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                px = JR.i32(px + 1)
                            }
                            jfirst = false
                            if (!((px < (stride).min(JR.i32(ox + w))))) break
                        var sample = _texture[JR.i32(JR.imul(sy, _textureWidth) + JR.idiv(JR.imul((JR.i32(px - ox)), _textureWidth), w))]
                        this.blend(JR.i32(JR.imul(py, stride) + px), JR.idiv(JR.imul(alpha, (JR.ushr(sample, 24))), 255), JR.idiv(JR.imul(red, (JR.and((JR.ushr(sample, 16)), 255))), 255), JR.idiv(JR.imul(green, (JR.and((JR.ushr(sample, 8)), 255))), 255), JR.idiv(JR.imul(blue, (JR.and(sample, 255))), 255))
                        }
                    }
                    }
                }
            }
            }
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < length))) break
            var pixel = _pixels[i]
            var alpha = JR.ushr(pixel, 24)
            if (((alpha > 0) && (alpha < 255))) {
                _pixels[i] = JR.or(JR.or(JR.or((JR.shl(alpha, 24)), (JR.shl((JR.idiv(JR.imul((JR.and((JR.ushr(pixel, 16)), 255)), 255), alpha)), 16))), (JR.shl((JR.idiv(JR.imul((JR.and((JR.ushr(pixel, 8)), 255)), 255), alpha)), 8))), (JR.idiv(JR.imul((JR.and(pixel, 255)), 255), alpha)))
            }
            }
        }
        graphics.drawRGB(_pixels, 0, stride, JR.i32(x + left), JR.i32(y + top), stride, rows, true)
    }
}

import "../../../../java/util/Arrays" for Arrays
import "../../../../java/util/Random" for Random
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Math" for Math
import "./GDWorldImage" for GDWorldImage

class GDParticleEmitter_Particle is JObject {
  javaClassName { "org.allbinary.game.layer.GDParticleEmitter_Particle" }

  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  age { _age }
  age=(value) { _age = value }
  life { _life }
  life=(value) { _life = value }
  spin { _spin }
  spin=(value) { _spin = value }
  bearing { _bearing }
  bearing=(value) { _bearing = value }

  initZeroes_GDParticleEmitter_Particle() {
    _x = 0.0
    _y = 0.0
    _vx = 0.0
    _vy = 0.0
    _age = 0.0
    _life = 0.0
    _spin = 0.0
    _bearing = 0.0
  }
  initFields_GDParticleEmitter_Particle() {
            
            
            
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDParticleEmitter_Particle()
    super()
    initFields_GDParticleEmitter_Particle()
  }
}

