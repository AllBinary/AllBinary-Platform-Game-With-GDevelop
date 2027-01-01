# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDParticleEmitter
extends JObject

const jinterfaces_GDParticleEmitter = " "
const jclassname_GDParticleEmitter = "org.allbinary.game.layer.GDParticleEmitter"
var particles_pGDParticleEmitter = null
var random_pGDParticleEmitter = null
var count_pGDParticleEmitter = 0
var remaining_pGDParticleEmitter = 0
var credit_pGDParticleEmitter = 0.0
var flow_pGDParticleEmitter = 0.0
var autoDestroy_pGDParticleEmitter = false
var radius_pGDParticleEmitter = 0.0
var angle_pGDParticleEmitter = 0.0
var arc_pGDParticleEmitter = 0.0
var force_pGDParticleEmitter = 0.0
var forceRange_pGDParticleEmitter = 0.0
var lifetime_pGDParticleEmitter = 0.0
var lifeRange_pGDParticleEmitter = 0.0
var gravityX_pGDParticleEmitter = 0.0
var gravityY_pGDParticleEmitter = 0.0
var start_pGDParticleEmitter = null
var end_pGDParticleEmitter = null
var additive_pGDParticleEmitter = false
var line_pGDParticleEmitter = false
var width_pGDParticleEmitter = 0.0
var height_pGDParticleEmitter = 0.0
var initialSize_pGDParticleEmitter = 0.0
var sizeChange_pGDParticleEmitter = 0.0
var texture_pGDParticleEmitter = null
var textureWidth_pGDParticleEmitter = 1
var textureHeight_pGDParticleEmitter = 1
var pixels_pGDParticleEmitter = null
var disk_pGDParticleEmitter = false
var minSpin_pGDParticleEmitter = 0.0
var spinRange_pGDParticleEmitter = 0.0

func jfields_GDParticleEmitter():
    self.random_pGDParticleEmitter = Random.new().jinit_Random_0()
    self.texture_pGDParticleEmitter = [J.jint(-1)]
    self.pixels_pGDParticleEmitter = J.jnewarray(0, 0)
    return self

func jinit_GDParticleEmitter_22(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource):
    super.jinit_JObject_0()
    self.jfields_GDParticleEmitter()
    self.particles_pGDParticleEmitter = J.jnewarray(Math.max_2(1, capacity), null)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.flow_pGDParticleEmitter = flow
    self.autoDestroy_pGDParticleEmitter = autoDestroy
    self.radius_pGDParticleEmitter = radius
    self.angle_pGDParticleEmitter = fromAngle
    self.arc_pGDParticleEmitter = (toAngle - fromAngle)
    self.force_pGDParticleEmitter = minForce
    self.forceRange_pGDParticleEmitter = (maxForce - minForce)
    self.lifetime_pGDParticleEmitter = minLife
    self.lifeRange_pGDParticleEmitter = (maxLife - minLife)
    self.gravityX_pGDParticleEmitter = gravityX
    self.gravityY_pGDParticleEmitter = gravityY
    self.start_pGDParticleEmitter = start
    self.end_pGDParticleEmitter = end
    self.additive_pGDParticleEmitter = additive
    self.line_pGDParticleEmitter = line
    self.width_pGDParticleEmitter = width
    self.height_pGDParticleEmitter = height
    self.initialSize_pGDParticleEmitter = (initialSize * 0.01)
    self.sizeChange_pGDParticleEmitter = (((finalSize - initialSize)) * 0.01)
    if (((not line) and (not J.s_isEmpty_0(resource)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var image = GDWorldImage.load_1(resource)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN85363 = image.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.textureWidth_pGDParticleEmitter = jcN85363
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN85399 = image.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.textureHeight_pGDParticleEmitter = jcN85399
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.texture_pGDParticleEmitter = J.jnewarray((((int(self.textureWidth_pGDParticleEmitter * self.textureHeight_pGDParticleEmitter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        image.getRGB_7(self.texture_pGDParticleEmitter, 0, self.textureWidth_pGDParticleEmitter, 0, 0, self.textureWidth_pGDParticleEmitter, self.textureHeight_pGDParticleEmitter)
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.remaining_pGDParticleEmitter = tank
    return self

func configureRendering_3(disk, minSpin, maxSpin):
    self.disk_pGDParticleEmitter = disk
    self.minSpin_pGDParticleEmitter = Math.toRadians_1(minSpin)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.spinRange_pGDParticleEmitter = Math.toRadians_1((maxSpin - minSpin))
    if jexc_pending[0] and JThrowable.pending != null: return

func size_0():
    return self.count_pGDParticleEmitter

func emit_0():
    if (self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter] == null):
        var jcN86496 = Particle.new().jinit_Particle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter] = jcN86496
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jtemp1 = self.count_pGDParticleEmitter
    self.count_pGDParticleEmitter = J.jint(self.count_pGDParticleEmitter + 1)
    var particle = self.particles_pGDParticleEmitter[jtemp1]
    var jcN86643 = self.random_pGDParticleEmitter.nextDouble_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var direction = Math.toRadians_1((self.angle_pGDParticleEmitter + (self.arc_pGDParticleEmitter * jcN86643)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var speed = (self.force_pGDParticleEmitter + (self.forceRange_pGDParticleEmitter * self.random_pGDParticleEmitter.nextDouble_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86809 = self.random_pGDParticleEmitter.nextDouble_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var distance = (self.radius_pGDParticleEmitter * Math.sqrt_1(jcN86809))
    if jexc_pending[0] and JThrowable.pending != null: return
    var bearing = ((self.random_pGDParticleEmitter.nextDouble_0() * 2.0) * Math.PI_)
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.x = (distance * Math.cos_1(bearing))
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.y = (distance * Math.sin_1(bearing))
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.vx = (speed * Math.cos_1(direction))
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.vy = (speed * Math.sin_1(direction))
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.age = 0.0
    var jcN87264 = self.random_pGDParticleEmitter.nextDouble_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.spin = (self.minSpin_pGDParticleEmitter + (self.spinRange_pGDParticleEmitter * jcN87264))
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.bearing = direction
    var jcN87394 = self.random_pGDParticleEmitter.nextDouble_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    particle.life = Math.max_2(0.001, (self.lifetime_pGDParticleEmitter + (self.lifeRange_pGDParticleEmitter * jcN87394)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.remaining_pGDParticleEmitter > 0):
        self.remaining_pGDParticleEmitter = J.jint(self.remaining_pGDParticleEmitter - 1)

func step_1(elapsed):
    var seconds = (float(elapsed) * 0.001)
    if true:
        var i = (((int(self.count_pGDParticleEmitter - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i - 1)
            if not (((i >= 0))): break
            var particle = self.particles_pGDParticleEmitter[i]
            particle.age = (particle.age + seconds)
            if (particle.age >= particle.life):
                self.count_pGDParticleEmitter = J.jint(self.count_pGDParticleEmitter - 1)
                var jtemp2 = self.count_pGDParticleEmitter
                self.particles_pGDParticleEmitter[i] = self.particles_pGDParticleEmitter[jtemp2]
                self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter] = particle
                continue
            particle.x = (particle.x + (((particle.vx + ((self.gravityX_pGDParticleEmitter * seconds) * 0.5))) * seconds))
            particle.y = (particle.y + (((particle.vy + ((self.gravityY_pGDParticleEmitter * seconds) * 0.5))) * seconds))
            particle.vx = (particle.vx + (self.gravityX_pGDParticleEmitter * seconds))
            particle.vy = (particle.vy + (self.gravityY_pGDParticleEmitter * seconds))
    self.credit_pGDParticleEmitter = (self.credit_pGDParticleEmitter + (float(J.jlen(self.particles_pGDParticleEmitter)) if (self.flow_pGDParticleEmitter < 0.0) else (self.flow_pGDParticleEmitter * seconds)))
    var requested = J.jd2i(self.credit_pGDParticleEmitter)
    self.credit_pGDParticleEmitter = (self.credit_pGDParticleEmitter - float(requested))
    if true:
        var i = 0
        while ((((i < requested) and (self.remaining_pGDParticleEmitter != 0)) and (self.count_pGDParticleEmitter < J.jlen(self.particles_pGDParticleEmitter)))):
            emit_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((self.autoDestroy_pGDParticleEmitter and (self.remaining_pGDParticleEmitter == 0)) and (self.count_pGDParticleEmitter == 0))

func channel_2(index, t):
    return Math.max_2(0, Math.min_2(255, J.jd2i(((float(self.start_pGDParticleEmitter[index]) + (float(((((int(self.end_pGDParticleEmitter[index] - self.start_pGDParticleEmitter[index]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * t))))))

func blend_5(index, alpha, red, green, blue):
    if (alpha == 0):
        return
    var previous = self.pixels_pGDParticleEmitter[index]
    var weight = (255 if self.additive_pGDParticleEmitter else (((int(255 - alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    var a = Math.min_2(255, (((int(alpha + J.jdiv((((int((J.jushr(previous, 24)) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var r = Math.min_2(255, J.jdiv(((((int((((int(red * alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int((((J.jushr(previous, 16)) & 255)) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
    if jexc_pending[0] and JThrowable.pending != null: return
    var g = Math.min_2(255, J.jdiv(((((int((((int(green * alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int((((J.jushr(previous, 8)) & 255)) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
    if jexc_pending[0] and JThrowable.pending != null: return
    var b = Math.min_2(255, J.jdiv(((((int((((int(blue * alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(((previous & 255)) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pixels_pGDParticleEmitter[index] = ((((J.jint(a << (24 & 31))) | (J.jint(r << (16 & 31)))) | (J.jint(g << (8 & 31)))) | b)

func paint_3(graphics, x, y):
    if (self.count_pGDParticleEmitter == 0):
        return
    var left = Integer.MAX_VALUE
    var top = Integer.MAX_VALUE
    var right = Integer.MIN_VALUE
    var bottom = Integer.MIN_VALUE
    var pad = (((int(2 + J.jd2i(Math.ceil_1((((self.width_pGDParticleEmitter + self.height_pGDParticleEmitter)) * Math.max_2(self.initialSize_pGDParticleEmitter, (self.initialSize_pGDParticleEmitter + self.sizeChange_pGDParticleEmitter)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.count_pGDParticleEmitter)):
            var p = self.particles_pGDParticleEmitter[i]
            left = Math.min_2(left, (((int(J.jd2i(p.x) - pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            right = Math.max_2(right, (((int(J.jd2i(p.x) + pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            top = Math.min_2(top, (((int(J.jd2i(p.y) - pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            bottom = Math.max_2(bottom, (((int(J.jd2i(p.y) + pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90584 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    left = Math.max_2(left, (((int(jcN90584 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90657 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    top = Math.max_2(top, (((int(jcN90657 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90734 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90750 = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    right = Math.min_2(right, (((int((((int(jcN90734 + jcN90750) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90828 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90844 = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    bottom = Math.min_2(bottom, (((int((((int(jcN90828 + jcN90844) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var stride = (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var rows = (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((stride <= 0) or (rows <= 0)):
        return
    var length = (((int(stride * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (J.jlen(self.pixels_pGDParticleEmitter) < length):
        self.pixels_pGDParticleEmitter = J.jnewarray((((int(length + J.jdiv(length, 4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    Arrays.fill_4(self.pixels_pGDParticleEmitter, 0, length, 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.count_pGDParticleEmitter)):
            var p = self.particles_pGDParticleEmitter[i]
            var t = (float(p.age) / p.life)
            if jexc_pending[0] and JThrowable.pending != null: return
            var alpha = channel_2(3, t)
            if jexc_pending[0] and JThrowable.pending != null: return
            var red = channel_2(0, t)
            if jexc_pending[0] and JThrowable.pending != null: return
            var green = channel_2(1, t)
            if jexc_pending[0] and JThrowable.pending != null: return
            var blue = channel_2(2, t)
            if jexc_pending[0] and JThrowable.pending != null: return
            var scale = (self.initialSize_pGDParticleEmitter + (t * self.sizeChange_pGDParticleEmitter))
            var w = Math.max_2(1, J.jd2i(Math.round_1((self.width_pGDParticleEmitter * scale))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var h = Math.max_2(1, J.jd2i(Math.round_1((self.height_pGDParticleEmitter * scale))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var cx = (((int(J.jd2i(Math.round_1(p.x)) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            var cy = (((int(J.jd2i(Math.round_1(p.y)) - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.disk_pGDParticleEmitter:
                if true:
                    var dy = Math.max_2(J.jint(-w), J.jint(-cy))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    while ((dy <= float(Math.min_2(w, (((int((((int(rows - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var extent = J.jd2i(Math.sqrt_1(((float(w) * float(w)) - (dy * dy))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if true:
                            var dx = Math.max_2(J.jint(-extent), J.jint(-cx))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            while ((dx <= float(Math.min_2(extent, (((int((((int(stride - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) and not (jexc_pending[0] and JThrowable.pending != null):
                                blend_5((((((float(cy) + dy)) * float(stride)) + float(cx)) + dx), alpha, red, green, blue)
                                if jexc_pending[0] and JThrowable.pending != null: return
                                dx = dx + 1
                        if jexc_pending[0] and JThrowable.pending != null: return
                        dy = dy + 1
                if jexc_pending[0] and JThrowable.pending != null: return
            elif self.line_pGDParticleEmitter:
                var direction = (Math.atan2_2(p.vy, p.vx) if ((p.spin == 0.0) and (((p.vx != 0.0) or (p.vy != 0.0)))) else (p.bearing + (p.age * p.spin)))
                if jexc_pending[0] and JThrowable.pending != null: return
                var cos = Math.cos_1(direction)
                if jexc_pending[0] and JThrowable.pending != null: return
                var sin = Math.sin_1(direction)
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var j = J.jdiv(J.jint(-w), 2)
                    while ((j < (((int(w - J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                        if true:
                            var k = J.jdiv(J.jint(-h), 2)
                            while ((k < (((int(h - J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                                var px = (((int(cx + J.jd2i(Math.round_1(((cos * float(j)) - (sin * float(k)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                if jexc_pending[0] and JThrowable.pending != null: return
                                var py = (((int(cy + J.jd2i(Math.round_1(((sin * float(j)) + (cos * float(k)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                if jexc_pending[0] and JThrowable.pending != null: return
                                if ((((px >= 0) and (py >= 0)) and (px < stride)) and (py < rows)):
                                    blend_5((((int((((int(py * stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha, red, green, blue)
                                    if jexc_pending[0] and JThrowable.pending != null: return
                                if jexc_pending[0] and JThrowable.pending != null: return
                                k = J.jint(k + 1)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        j = J.jint(j + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif (p.spin != 0.0):
                var cos = Math.cos_1((p.age * p.spin))
                if jexc_pending[0] and JThrowable.pending != null: return
                var sin = Math.sin_1((p.age * p.spin))
                if jexc_pending[0] and JThrowable.pending != null: return
                var radius = J.jd2i(Math.ceil_1((Math.hypot_2(w, h) / 2)))
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var py = Math.max_2(0, (((int(cy - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    while ((py < Math.min_2(rows, (((int(cy + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        if true:
                            var px = Math.max_2(0, (((int(cx - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var jfor7 = true
                            while true:
                                if jfor7:
                                    jfor7 = false
                                else:
                                    px = J.jint(px + 1)
                                if not (((px < Math.min_2(stride, (((int(cx + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null)): break
                                var dx = (float((((int(px - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0.5)
                                var dy = (float((((int(py - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0.5)
                                var jcN93438 = (float((((dx * cos) + (dy * sin)))) / float(w))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                var sx = J.jd2i(Math.floor_1((((0.5 + jcN93438)) * float(self.textureWidth_pGDParticleEmitter))))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                var jcN93588 = (float((((dy * cos) - (dx * sin)))) / float(h))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                var sy = J.jd2i(Math.floor_1((((0.5 + jcN93588)) * float(self.textureHeight_pGDParticleEmitter))))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                if ((((sx < 0) or (sy < 0)) or (sx >= self.textureWidth_pGDParticleEmitter)) or (sy >= self.textureHeight_pGDParticleEmitter)):
                                    continue
                                var sample = self.texture_pGDParticleEmitter[(((int((((int(sy * self.textureWidth_pGDParticleEmitter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                                blend_5((((int((((int(py * stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jdiv((((int(alpha * (J.jushr(sample, 24))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(red * (((J.jushr(sample, 16)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(green * (((J.jushr(sample, 8)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(blue * ((sample & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))
                                if jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        py = J.jint(py + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var ox = (((int(cx - J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var oy = (((int(cy - J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var py = Math.max_2(0, oy)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    while ((py < Math.min_2(rows, (((int(oy + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var sy = J.jdiv((((int(((((int(py - oy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.textureHeight_pGDParticleEmitter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), h)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if true:
                            var px = Math.max_2(0, ox)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            while ((px < Math.min_2(stride, (((int(ox + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                                var sample = self.texture_pGDParticleEmitter[(((int((((int(sy * self.textureWidth_pGDParticleEmitter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv((((int(((((int(px - ox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.textureWidth_pGDParticleEmitter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                                if jexc_pending[0] and JThrowable.pending != null: return
                                blend_5((((int((((int(py * stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jdiv((((int(alpha * (J.jushr(sample, 24))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(red * (((J.jushr(sample, 16)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(green * (((J.jushr(sample, 8)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), J.jdiv((((int(blue * ((sample & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                px = J.jint(px + 1)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        py = J.jint(py + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < length)):
            var pixel = self.pixels_pGDParticleEmitter[i]
            var alpha = J.jushr(pixel, 24)
            if ((alpha > 0) and (alpha < 255)):
                var jcN96292 = J.jdiv((((int((((J.jushr(pixel, 16)) & 255)) * 255) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN96366 = J.jdiv((((int((((J.jushr(pixel, 8)) & 255)) * 255) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN96433 = J.jdiv((((int(((pixel & 255)) * 255) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.pixels_pGDParticleEmitter[i] = ((((J.jint(alpha << (24 & 31))) | (J.jint((jcN96292) << (16 & 31)))) | (J.jint((jcN96366) << (8 & 31)))) | (jcN96433))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDParticleEmitter, 0, stride, (((int(x + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), stride, rows, true)
    if jexc_pending[0] and JThrowable.pending != null: return
class Particle extends JObject:
    const jinterfaces_Particle = " "
    const jclassname_Particle = "org.allbinary.game.layer.Particle"
    var x = 0.0
    var y = 0.0
    var vx = 0.0
    var vy = 0.0
    var age = 0.0
    var life = 0.0
    var spin = 0.0
    var bearing = 0.0
    
    func jfields_Particle():
        return self
    
    func jinit_Particle_0():
        super.jinit_JObject_0()
        self.jfields_Particle()
        return self

