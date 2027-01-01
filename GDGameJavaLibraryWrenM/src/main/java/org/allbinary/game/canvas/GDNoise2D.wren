// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D is JObject {
  javaClassName { "org.allbinary.game.canvas.GDNoise2D" }

    static SKEW {
    if (__SKEW_set == null) {
      __SKEW_set = true
      __SKEW = ((((3).sqrt - 1)) / 2)
    }
    return __SKEW
  }
  static SKEW=(value) {
    __SKEW_set = true
    __SKEW = value
  }
    static UNSKEW {
    if (__UNSKEW_set == null) {
      __UNSKEW_set = true
      __UNSKEW = (((3 - (3).sqrt)) / 6)
    }
    return __UNSKEW
  }
  static UNSKEW=(value) {
    __UNSKEW_set = true
    __UNSKEW = value
  }
    static X {
    if (__X_set == null) {
      __X_set = true
      __X = [1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]
    }
    return __X
  }
  static X=(value) {
    __X_set = true
    __X = value
  }
    static Y {
    if (__Y_set == null) {
      __Y_set = true
      __Y = [1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]
    }
    return __Y
  }
  static Y=(value) {
    __Y_set = true
    __Y = value
  }
  permutation { _permutation }
  permutation=(value) { _permutation = value }
  seed { _seed }
  seed=(value) { _seed = value }

  initZeroes_GDNoise2D() {
    _permutation = null
    _seed = 0
  }
  initFields_GDNoise2D() {
        _permutation = List.filled(256, 0)
        
  }
    
    construct new() {
    initZeroes_GDNoise2D()
        super()
        initFields_GDNoise2D()
        this.setSeed(0)
    }
    

    seed() {
        return _seed
    }
    

    setSeed(seed) {
        _seed = seed
        var random = Random.new(seed)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _permutation.count))) break
            var j = random.nextInt(JR.i32(i + 1))
            _permutation[i] = _permutation[j]
            _permutation[j] = i
            }
        }
    }
    

    contribution(i, j, x, y) {
        var weight = ((0.5 - (x * x)) - (y * y))
        if ((weight <= 0)) {
            return 0
        }
        var gradient = JR.irem(_permutation[JR.and((JR.i32(i + _permutation[JR.and(j, 255)])), 255)], GDNoise2D.X.count)
        var square = (weight * weight)
        return ((square * square) * (((x * GDNoise2D.X[gradient]) + (y * GDNoise2D.Y[gradient]))))
    }
    

    value(x, y) {
        var skew = (((x + y)) * GDNoise2D.SKEW)
        var i = JR.d2i(((x + skew)).floor)
        var j = JR.d2i(((y + skew)).floor)
        var unskew = ((JR.i32(i + j)) * GDNoise2D.UNSKEW)
        var a = ((x - i) + unskew)
        var b = ((y - j) + unskew)
        var stepX = ((a > b) ? 1 : 0)
        var stepY = JR.i32(1 - stepX)
        var far = ((2 * GDNoise2D.UNSKEW) - 1)
        var total = ((this.contribution(i, j, a, b) + this.contribution(JR.i32(i + stepX), JR.i32(j + stepY), ((a - stepX) + GDNoise2D.UNSKEW), ((b - stepY) + GDNoise2D.UNSKEW))) + this.contribution(JR.i32(i + 1), JR.i32(j + 1), (a + far), (b + far)))
        return JR.dmax(-1.0, JR.dmin(1.0, (70 * total)))
    }
}

import "../../../../java/util/Random" for Random

