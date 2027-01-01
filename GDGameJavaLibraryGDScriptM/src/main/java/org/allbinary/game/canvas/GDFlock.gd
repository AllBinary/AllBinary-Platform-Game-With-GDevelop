# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDFlock
extends JObject

const jinterfaces_GDFlock = " "
const jclassname_GDFlock = "org.allbinary.game.canvas.GDFlock"
var flock_pGDFlock = null
var stepped_pGDFlock = null
var birds_pGDFlock = null

func jfields_GDFlock():
    self.flock_pGDFlock = WeakHashMap.new().jinit_WeakHashMap_0()
    self.stepped_pGDFlock = IdentityHashMap.new().jinit_IdentityHashMap_0()
    self.birds_pGDFlock = J.jnewarray(0, null)
    return self

func jinit_GDFlock_0():
    super.jinit_JObject_0()
    self.jfields_GDFlock()
    return self

func bird_1(layer):
    if ((not self.flock_pGDFlock.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var bird = Bird.new().jinit_Bird_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN112414 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        bird.x = float(jcN112414)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN112455 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        bird.y = float(jcN112455)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.flock_pGDFlock.put_2(layer, bird)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.flock_pGDFlock.get_1(layer)

func set_3(layer, key, value):
    var bird = bird_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN112672 = bird.changed
    var jcN112688 = GDFlock.settingMask_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return
    bird.changed = (jrN112672 | jcN112688)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDFlock.apply_3(bird, key, value)
    if jexc_pending[0] and JThrowable.pending != null: return

static func settingMask_1(key):
    var jsw0 = key
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "MaxSpeed":
            jfall0 = true
            return 1
        if jfall0 or jsw0 == "MaxAcceleration":
            jfall0 = true
            return 2
        if jfall0 or jsw0 == "AlignmentWeight":
            jfall0 = true
            return 4
        if jfall0 or jsw0 == "SeparationWeight":
            jfall0 = true
            return 8
        if jfall0 or jsw0 == "CohesionWeight":
            jfall0 = true
            return 16
        if jfall0 or jsw0 == "AlignmentRadius":
            jfall0 = true
            return 32
        if jfall0 or jsw0 == "SeparationRadius":
            jfall0 = true
            return 64
        if jfall0 or jsw0 == "CohesionRadius":
            jfall0 = true
            return 128
        if jfall0 or not (jsw0 in ["MaxSpeed", "MaxAcceleration", "AlignmentWeight", "SeparationWeight", "CohesionWeight", "AlignmentRadius", "SeparationRadius", "CohesionRadius"]):
            jfall0 = true
            return 0
        break

func needsConfiguration_1(layer):
    return (not bird_1(layer).configured)

func initial_3(layer, key, value):
    var bird = bird_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((bird.changed & GDFlock.settingMask_1(key))) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        GDFlock.apply_3(bird, key, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func apply_3(bird, key, value):
    var jsw1 = key
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == "MaxSpeed":
            jfall1 = true
            bird.speed = Math.max_2(0, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall1 or jsw1 == "MaxAcceleration":
            jfall1 = true
            bird.acceleration = Math.max_2(0, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall1 or jsw1 == "AlignmentWeight":
            jfall1 = true
            bird.alignment = value
            break
        if jfall1 or jsw1 == "SeparationWeight":
            jfall1 = true
            bird.separation = value
            break
        if jfall1 or jsw1 == "CohesionWeight":
            jfall1 = true
            bird.cohesion = value
            break
        if jfall1 or jsw1 == "AlignmentRadius":
            jfall1 = true
            bird.alignmentRadius = Math.max_2(0, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall1 or jsw1 == "SeparationRadius":
            jfall1 = true
            bird.separationRadius = Math.max_2(0, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall1 or jsw1 == "CohesionRadius":
            jfall1 = true
            bird.cohesionRadius = Math.max_2(0, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        break
    if jexc_pending[0] and JThrowable.pending != null: return

func seek_3(layer, target, weight):
    var jrN114173 = target.gdObject
    var jcN114166 = jrN114173.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN114190 = target.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    seek_4(layer, float(jcN114166), float(jcN114190), weight)
    if jexc_pending[0] and JThrowable.pending != null: return

func seek_4(layer, x, y, weight):
    var jcN114324 = bird_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN114367 = layer.gdObject
    var jcN114360 = jrN114367.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN114397 = layer.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN114324.point_3((x - float(jcN114360)), (y - float(jcN114397)), weight)
    if jexc_pending[0] and JThrowable.pending != null: return

func avoid_5(layer, x, y, radius, weight):
    var bird = bird_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var speed = Math.hypot_2(bird.vx, bird.vy)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((speed == 0.0) or (radius <= 0.0)):
        return
    var dx = (x - float(layer.gdObject.CenterX_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dy = (y - float(layer.gdObject.CenterY_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    var distance = (float((((bird.vy * dx) - (bird.vx * dy)))) / speed)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((distance > 0.0) and (distance < radius)):
        bird.point_3((-dy), dx, weight)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((distance < 0.0) and (distance > (-radius))):
        bird.point_3(dy, (-dx), weight)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func step_4(layers, frame, elapsed, rotate):
    var jcN115321 = self.stepped_pGDFlock.containsKey_1(layers)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN115321 and (self.stepped_pGDFlock.get_1(layers) == frame))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.stepped_pGDFlock.put_2(layers, frame)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = layers.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.birds_pGDFlock) < size):
        self.birds_pGDFlock = J.jnewarray(size, null)
    if true:
        var i = 0
        while ((i < size)):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var bird = bird_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115728 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN115728 != Math.round_1(bird.x))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN115808 = layer.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                bird.x = float(jcN115808)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115836 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN115836 != Math.round_1(bird.y))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN115916 = layer.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                bird.y = float(jcN115916)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            bird.rotate = rotate
            bird.configured = true
            self.birds_pGDFlock[i] = bird
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < size)):
            self.birds_pGDFlock[i].steer_2(self.birds_pGDFlock, size)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var seconds = (float(Math.max_2(0, elapsed)) * 0.001)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < size)):
            var jrN116324 = self.birds_pGDFlock[i]
            var jcN116352 = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN116324.move_2(jcN116352, seconds)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func remove_1(layer):
    self.flock_pGDFlock.remove_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return

func clear_0():
    self.flock_pGDFlock.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.stepped_pGDFlock.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.birds_pGDFlock = J.jnewarray(0, null)
class Bird extends JObject:
    const jinterfaces_Bird = " "
    const jclassname_Bird = "org.allbinary.game.canvas.Bird"
    var x = 0.0
    var y = 0.0
    var vx = 0.0
    var vy = 0.0
    var ax = 0.0
    var ay = 0.0
    var requestX = 0.0
    var requestY = 0.0
    var speed = 360.0
    var acceleration = 360.0
    var cohesion = 1.0
    var separation = 10.0
    var alignment = 1.0
    var cohesionRadius = 64.0
    var separationRadius = 32.0
    var alignmentRadius = 48.0
    var rotate = true
    var configured = false
    var changed = 0
    
    func jfields_Bird():
        return self
    
    func jinit_Bird_0():
        super.jinit_JObject_0()
        self.jfields_Bird()
        return self
    
    func point_3(dx, dy, weight):
        var length = Math.hypot_2(dx, dy)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (length > 0.0):
            var jcN109303 = (float((weight * dx)) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.requestX = (self.requestX + jcN109303)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN109357 = (float((weight * dy)) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.requestY = (self.requestY + jcN109357)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func steer_2(neighbors, size):
        var separateX = 0.0
        var separateY = 0.0
        var alignX = 0.0
        var alignY = 0.0
        var gatherX = 0.0
        var gatherY = 0.0
        var close = (self.separationRadius * self.separationRadius)
        var parallel = (self.alignmentRadius * self.alignmentRadius)
        var gather = (self.cohesionRadius * self.cohesionRadius)
        if true:
            var i = 0
            var jfor0 = true
            while true:
                if jfor0:
                    jfor0 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < size))): break
                var other = neighbors[i]
                if J.jsame(other, self):
                    continue
                var dx = (other.x - self.x)
                var dy = (other.y - self.y)
                var distance = ((dx * dx) + (dy * dy))
                if ((distance < close) and (distance > 0.0)):
                    separateX = (separateX - (float(dx) / distance))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    separateY = (separateY - (float(dy) / distance))
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                if (distance < parallel):
                    alignX = (alignX + other.vx)
                    alignY = (alignY + other.vy)
                if (distance < gather):
                    gatherX = (gatherX + dx)
                    gatherY = (gatherY + dy)
        if jexc_pending[0] and JThrowable.pending != null: return
        point_3(separateX, separateY, self.separation)
        if jexc_pending[0] and JThrowable.pending != null: return
        point_3(alignX, alignY, self.alignment)
        if jexc_pending[0] and JThrowable.pending != null: return
        point_3(gatherX, gatherY, self.cohesion)
        if jexc_pending[0] and JThrowable.pending != null: return
        var desired = Math.hypot_2(self.requestX, self.requestY)
        if jexc_pending[0] and JThrowable.pending != null: return
        var factor = ((float(self.speed) / desired) if (desired > 0.0) else float(0))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.ax = ((self.requestX * factor) - self.vx)
        self.ay = ((self.requestY * factor) - self.vy)
        var length = Math.hypot_2(self.ax, self.ay)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (length > self.acceleration):
            var jcN111005 = (float(self.acceleration) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.ax = (self.ax * jcN111005)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN111049 = (float(self.acceleration) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.ay = (self.ay * jcN111049)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.requestX = 0.0
        self.requestY = 0.0
    
    func move_2(layer, seconds):
        var oldX = self.vx
        var oldY = self.vy
        self.vx = (self.vx + (self.ax * seconds))
        self.vy = (self.vy + (self.ay * seconds))
        var length = Math.hypot_2(self.vx, self.vy)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (length > self.speed):
            var jcN111487 = (float(self.speed) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.vx = (self.vx * jcN111487)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN111531 = (float(self.speed) / length)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.vy = (self.vy * jcN111531)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.x = (self.x + ((((oldX + self.vx)) * seconds) * 0.5))
        self.y = (self.y + ((((oldY + self.vy)) * seconds) * 0.5))
        var anyType = layer.gdObject
        anyType.setX_1_int(J.jd2i(Math.round_1(self.x)))
        if jexc_pending[0] and JThrowable.pending != null: return
        anyType.setY_1_int(J.jd2i(Math.round_1(self.y)))
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.rotate and (length > 0.0)):
            var heading = J.jshort(Math.floorMod_2(J.jd2i(Math.round_1(Math.toDegrees_1(Math.atan2_2(self.vy, self.vx)))), 360))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.jlen(layer.worldImage) > 0):
                anyType.setAngle_1(heading)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                anyType.setAngle_2(heading, layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.updatePosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return

