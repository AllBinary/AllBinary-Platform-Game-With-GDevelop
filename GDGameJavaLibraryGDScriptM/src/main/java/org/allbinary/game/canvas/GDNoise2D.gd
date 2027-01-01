# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDNoise2D
extends JObject

const jinterfaces_GDNoise2D = " "
const jclassname_GDNoise2D = "org.allbinary.game.canvas.GDNoise2D"
var permutation_pGDNoise2D = null
var seed_pGDNoise2D = 0
static var SKEW = 0.0
static func jget_SKEW():
    jclinit_GDNoise2D()
    return SKEW
static func jset_SKEW(value):
    jclinit_GDNoise2D()
    SKEW = value
    return value
static var UNSKEW = 0.0
static func jget_UNSKEW():
    jclinit_GDNoise2D()
    return UNSKEW
static func jset_UNSKEW(value):
    jclinit_GDNoise2D()
    UNSKEW = value
    return value
static var X = null
static func jget_X():
    jclinit_GDNoise2D()
    return X
static func jset_X(value):
    jclinit_GDNoise2D()
    X = value
    return value
static var Y = null
static func jget_Y():
    jclinit_GDNoise2D()
    return Y
static func jset_Y(value):
    jclinit_GDNoise2D()
    Y = value
    return value

static var jclinitstate_GDNoise2D = false
static func jclinit_GDNoise2D():
    if jclinitstate_GDNoise2D:
        return
    jclinitstate_GDNoise2D = true
    SKEW = (float(((Math.sqrt_1(3.0) - 1.0))) / 2.0)
    UNSKEW = (float(((3.0 - Math.sqrt_1(3.0)))) / 6.0)
    X = [1, J.jint(-1), 1, J.jint(-1), 1, J.jint(-1), 1, J.jint(-1), 0, 0, 0, 0]
    Y = [1, 1, J.jint(-1), J.jint(-1), 0, 0, 0, 0, 1, J.jint(-1), 1, J.jint(-1)]

func jfields_GDNoise2D():
    self.permutation_pGDNoise2D = J.jnewarray(256, 0)
    return self

func jinit_GDNoise2D_0():
    jclinit_GDNoise2D()
    super.jinit_JObject_0()
    self.jfields_GDNoise2D()
    setSeed_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func seed_0():
    return self.seed_pGDNoise2D

func setSeed_1(seed):
    self.seed_pGDNoise2D = seed
    var random = Random.new().jinit_Random_1(seed)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < J.jlen(self.permutation_pGDNoise2D))):
            var j = random.nextInt_1((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.permutation_pGDNoise2D[i] = self.permutation_pGDNoise2D[j]
            self.permutation_pGDNoise2D[j] = i
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func contribution_4(i, j, x, y):
    var weight = ((0.5 - (x * x)) - (y * y))
    if (weight <= 0.0):
        return 0.0
    var gradient = J.jrem(self.permutation_pGDNoise2D[(((((int(i + self.permutation_pGDNoise2D[(j & 255)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255)], J.jlen(GDNoise2D.X))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var square = (weight * weight)
    return ((square * square) * (((x * GDNoise2D.X[gradient]) + (y * GDNoise2D.Y[gradient]))))

func value_2(x, y):
    var skew = (((x + y)) * GDNoise2D.SKEW)
    var i = J.jd2i(Math.floor_1((x + skew)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var j = J.jd2i(Math.floor_1((y + skew)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var unskew = (float(((((int(i + j) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * GDNoise2D.UNSKEW)
    var a = ((x - float(i)) + unskew)
    var b = ((y - float(j)) + unskew)
    var stepX = (1 if (a > b) else 0)
    var stepY = (((int(1 - stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var far = ((2.0 * GDNoise2D.UNSKEW) - 1.0)
    var jcN68278 = contribution_4(i, j, a, b)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN68324 = contribution_4((((int(i + stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(j + stepY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((a - float(stepX)) + GDNoise2D.UNSKEW), ((b - float(stepY)) + GDNoise2D.UNSKEW))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var total = ((jcN68278 + jcN68324) + contribution_4((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(j + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (a + far), (b + far)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.max_2((-1.0), Math.min_2(1.0, (70.0 * total)))

