# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDCurvePath
extends JObject

const jinterfaces_GDCurvePath = " "
const jclassname_GDCurvePath = "org.allbinary.game.canvas.GDCurvePath"
var paths_pGDCurvePath = null
var motions_pGDCurvePath = null

func jfields_GDCurvePath():
    self.paths_pGDCurvePath = HashMap.new().jinit_HashMap_0()
    self.motions_pGDCurvePath = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDCurvePath_0():
    super.jinit_JObject_0()
    self.jfields_GDCurvePath()
    return self

func create_2(name, svg):
    var track = Track.new().jinit_Track_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    track.parse_1(svg)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.paths_pGDCurvePath.put_2(name, track)
    if jexc_pending[0] and JThrowable.pending != null: return

func endpoint_2(name, horizontal):
    if ((not self.paths_pGDCurvePath.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var track = self.paths_pGDCurvePath.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (track.x if horizontal else track.y)

func scale_3(name, x, y):
    var result = Track.new().jinit_Track_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for point in J.jiterable(self.paths_pGDCurvePath.get_1(name).points):
        result.add_2((x * point[0]), (y * point[1]))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.paths_pGDCurvePath.put_2(name, result)
    if jexc_pending[0] and JThrowable.pending != null: return

func assign_3(owner, name, repeat):
    var jcN113111 = self.paths_pGDCurvePath.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN113098 = Motion.new().jinit_Motion_3(jcN113111, owner, repeat)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.motions_pGDCurvePath.put_2(owner, jcN113098)
    if jexc_pending[0] and JThrowable.pending != null: return

func position_2(owner, offset):
    if self.motions_pGDCurvePath.containsKey_1(owner):
        var jcN113303 = self.motions_pGDCurvePath.get_1(owner)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN113303.offset = offset
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func accelerate_3(owner, target, amount):
    if ((not self.motions_pGDCurvePath.containsKey_1(owner))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDCurvePath.get_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.target = target
    motion.acceleration = Math.abs_1(amount)
    if jexc_pending[0] and JThrowable.pending != null: return

func speed_1(owner):
    var jcN113701 = self.motions_pGDCurvePath.containsKey_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (self.motions_pGDCurvePath.get_1(owner).speed if jcN113701 else 0)

func angle_1(owner):
    var jcN113834 = self.motions_pGDCurvePath.containsKey_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (self.motions_pGDCurvePath.get_1(owner).angle if jcN113834 else 0)

func step_2(layer, delta):
    if ((not self.motions_pGDCurvePath.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDCurvePath.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var change = (float((motion.acceleration * float(delta))) / 1000.0)
    motion.speed = (motion.speed + Math.max_2((-change), Math.min_2(change, (motion.target - motion.speed))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var track = motion.track
    motion.offset = (motion.offset + (float((motion.speed * float(delta))) / 1000.0))
    if motion.repeat:
        var jrN114506 = motion.offset
        var jcN114543 = (float(motion.offset) / float(J.jlen(track)))
        if jexc_pending[0] and JThrowable.pending != null: return
        motion.offset = (jrN114506 - (Math.floor_1(jcN114543) * float(J.jlen(track))))
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        motion.offset = Math.max_2(0, Math.min_2(J.jlen(track), motion.offset))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var high = (((int(track.points.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var low = 0
    while (((((int(high - low) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 1)):
        var middle = J.jdiv(((((int(high + low) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if ((track.points.get_1(middle)[2] < motion.offset)) and not (jexc_pending[0] and JThrowable.pending != null):
            low = middle
        elif jexc_pending[0] and JThrowable.pending != null: return
        else:
            high = middle
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var a = track.points.get_1(low)
    if jexc_pending[0] and JThrowable.pending != null: return
    var b = track.points.get_1(high)
    if jexc_pending[0] and JThrowable.pending != null: return
    var t = (float(((motion.offset - a[2]))) / Math.max_2(0.000001, (b[2] - a[2])))
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.angle = (Math.toDegrees_1(Math.atan2_2((b[1] - a[1]), (b[0] - a[0]))) + float(((180 if (motion.speed < 0.0) else 0))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (motion.angle < 0.0):
        motion.angle = (motion.angle + 360.0)
    layer.gdObject.setX_1_int(J.jd2i(Math.round_1(((motion.x + a[0]) + (((b[0] - a[0])) * t)))))
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.gdObject.setY_1_int(J.jd2i(Math.round_1(((motion.y + a[1]) + (((b[1] - a[1])) * t)))))
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updatePosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Track extends JObject:
    const jinterfaces_Track = " "
    const jclassname_Track = "org.allbinary.game.canvas.Track"
    var points = null
    var length = 0.0
    var x = 0.0
    var y = 0.0
    var cx = 0.0
    var cy = 0.0
    
    func jfields_Track():
        self.points = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Track_0():
        super.jinit_JObject_0()
        self.jfields_Track()
        return self
    
    func add_2(x, y):
        if ((not self.points.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            self.length = (((int(self.length + Math.hypot_2((x - self.x), (y - self.y))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.x = x
        self.y = y
        self.points.add_1([x, y, float(self.length)])
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func cubic_6(a, b, c, d, e, f):
        var startX = self.x
        var startY = self.y
        if true:
            var i = 1
            while ((i <= 48)):
                var t = (float(float(i)) / 48.0)
                var u = (1.0 - t)
                add_2(((((((u * u) * u) * startX) + ((((3.0 * u) * u) * t) * a)) + ((((3.0 * u) * t) * t) * c)) + (((t * t) * t) * e)), ((((((u * u) * u) * startY) + ((((3.0 * u) * u) * t) * b)) + ((((3.0 * u) * t) * t) * d)) + (((t * t) * t) * f)))
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.cx = c
        self.cy = d
    
    func parse_1(svg):
        var index = 0
        var mode = 77
        var values = J.jnewarray(6, 0.0)
        var count = 0
        while ((index < J.s_length_0(svg))) and not (jexc_pending[0] and JThrowable.pending != null):
            var first = J.s_charAt_1(svg, index)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((Character.isWhitespace_1(first) or (first == 44))) and not (jexc_pending[0] and JThrowable.pending != null):
                index = J.jint(index + 1)
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if Character.isLetter_1(first):
                mode = first
                index = J.jint(index + 1)
                if ((mode == 122) or (mode == 90)):
                    var jcN110149 = self.points.get_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN110183 = self.points.get_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    add_2(jcN110149[0], jcN110183[1])
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
            var start = index
            if ((first == 45) or (first == 43)):
                index = J.jint(index + 1)
            while (((index < J.s_length_0(svg)) and Character.isDigit_1(J.s_charAt_1(svg, index)))) and not (jexc_pending[0] and JThrowable.pending != null):
                index = J.jint(index + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN110454 = J.s_length_0(svg)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((index < jcN110454) and (J.s_charAt_1(svg, index) == 46))) and not (jexc_pending[0] and JThrowable.pending != null):
                index = J.jint(index + 1)
                while (((index < J.s_length_0(svg)) and Character.isDigit_1(J.s_charAt_1(svg, index)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    index = J.jint(index + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var base = (((self.x if (J.jrem(count, 2) == 0) else self.y)) if Character.isLowerCase_1(mode) else float(0))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jtemp1 = count
            count = J.jint(count + 1)
            var jcN110823 = J.s_substring_2(svg, start, index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN110806 = Double.parseDouble_1(jcN110823)
            if jexc_pending[0] and JThrowable.pending != null: return
            values[jtemp1] = (base + jcN110806)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jsw0 = Character.toUpperCase_1(mode)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jfall0 = false
            while true:
                if jfall0 or jsw0 == 77:
                    jfall0 = true
                if jfall0 or jsw0 == 76:
                    jfall0 = true
                    if (count == 2):
                        add_2(values[0], values[1])
                        if jexc_pending[0] and JThrowable.pending != null: return
                        count = 0
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall0 or jsw0 == 67:
                    jfall0 = true
                    if (count == 6):
                        cubic_6(values[0], values[1], values[2], values[3], values[4], values[5])
                        if jexc_pending[0] and JThrowable.pending != null: return
                        count = 0
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall0 or jsw0 == 83:
                    jfall0 = true
                    if (count == 4):
                        cubic_6(((2.0 * self.x) - self.cx), ((2.0 * self.y) - self.cy), values[0], values[1], values[2], values[3])
                        if jexc_pending[0] and JThrowable.pending != null: return
                        count = 0
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall0 or not (jsw0 in [77, 76, 67, 83]):
                    jfall0 = true
                    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unsupported SVG command ") + J.jcharstr(mode))))
                    return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((count != 0) or (self.length == 0)):
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Incomplete SVG path"))
            return
        if jexc_pending[0] and JThrowable.pending != null: return
class Motion extends JObject:
    const jinterfaces_Motion = " "
    const jclassname_Motion = "org.allbinary.game.canvas.Motion"
    var track = null
    var x = 0.0
    var y = 0.0
    var repeat = false
    var speed = 0.0
    var target = 0.0
    var acceleration = 0.0
    var offset = 0.0
    var angle = 0.0
    
    func jfields_Motion():
        return self
    
    func jinit_Motion_3(track, layer, repeat):
        super.jinit_JObject_0()
        self.jfields_Motion()
        self.track = track
        var jcN111910 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN111933 = track.points.get_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = (jcN111910 - jcN111933[0])
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN111990 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN112013 = track.points.get_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = (jcN111990 - jcN112013[1])
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.repeat = repeat
        return self

