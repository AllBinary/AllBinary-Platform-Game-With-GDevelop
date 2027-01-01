# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDShadowClones
extends JObject

const jinterfaces_GDShadowClones = " "
const jclassname_GDShadowClones = "org.allbinary.game.canvas.GDShadowClones"
var owner_pGDShadowClones = null
var clones_pGDShadowClones = null
var history_pGDShadowClones = null
var head_pGDShadowClones = 0

func jfields_GDShadowClones():
    self.clones_pGDShadowClones = ArrayList.new().jinit_ArrayList_0()
    self.history_pGDShadowClones = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDShadowClones_1(owner):
    super.jinit_JObject_0()
    self.jfields_GDShadowClones()
    self.owner_pGDShadowClones = owner
    return self

func trim_1(count):
    while ((self.clones_pGDShadowClones.size_0() > count)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN116000 = self.clones_pGDShadowClones.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var clone = self.clones_pGDShadowClones.remove_1((((int(jcN116000 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.owner_pGDShadowClones.linkedGDGameLayerList.remove_1(clone)
        if jexc_pending[0] and JThrowable.pending != null: return
        clone.linkedGDGameLayerList.remove_1(self.owner_pGDShadowClones)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not clone.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            clone.setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func expired_0():
    if ((not self.owner_pGDShadowClones.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    trim_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func scale_5(value, end, ratio, copyScale, copyFlip):
    var magnitude = (((float(Math.abs_1(value)) * ((1.0 - ratio))) + (end * ratio)) if (end != 1.0) else (Math.abs_1(value) if copyScale else float(1)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return J.jtofloat((((-magnitude) if (copyFlip and (value < 0.0)) else magnitude)))

func animate_14(state, factory, count, gap, start, end, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical):
    if ((((count < 0) or (gap < 0)) or ((J.jd2l(count) * Math.max_2(gap, 1)) >= Integer.MAX_VALUE))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid shadow history size"))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var source = self.owner_pGDShadowClones.gdObject
    var size = (((int((((int(count * gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((self.history_pGDShadowClones.size_0() != size)) and not (jexc_pending[0] and JThrowable.pending != null):
        self.history_pGDShadowClones.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.head_pGDShadowClones = 0
        if true:
            var i = 0
            while ((i < size)):
                var initial = Pose.new().jinit_Pose_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                initial.read_1(self.owner_pGDShadowClones)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.history_pGDShadowClones.add_1(initial)
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117311 = self.history_pGDShadowClones.get_1(self.head_pGDShadowClones)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN117311.read_1(self.owner_pGDShadowClones)
    if jexc_pending[0] and JThrowable.pending != null: return
    trim_1(count)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117429 = (float(((start - end))) / float(((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastOpacity = Math.max_2(end, jcN117429)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117537 = (float(1.0) / float(((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastScale = Math.max_2(targetScale, jcN117537)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < count)):
            var jcN117627 = J.jrem(((((int((((int(self.head_pGDShadowClones + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (((int(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)
            if jexc_pending[0] and JThrowable.pending != null: return
            var pose = self.history_pGDShadowClones.get_1(jcN117627)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN117736 = self.clones_pGDShadowClones.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((jcN117736 == i) or self.clones_pGDShadowClones.get_1(i).isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var next = factory.create_4(state, pose.x_pPose, pose.y_pPose, source.gdLayerName)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((self.clones_pGDShadowClones.size_0() == i)) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.clones_pGDShadowClones.add_1(next)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    var jcN117988 = self.clones_pGDShadowClones.set_2(i, next)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.owner_pGDShadowClones.linkedGDGameLayerList.remove_1(jcN117988)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                self.owner_pGDShadowClones.linkedGDGameLayerList.add_1(next)
                if jexc_pending[0] and JThrowable.pending != null: return
                next.linkedGDGameLayerList.add_1(self.owner_pGDShadowClones)
                if jexc_pending[0] and JThrowable.pending != null: return
                next.gdObject.zOrder = (((int(source.zOrder - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var jrN118247 = next.gdObject.zOrder
                var jcN118271 = next.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                next.moveDXYZ_3(0, 0, (((int(jrN118247 - jcN118271) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                state.updateDepth_1(next)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var clone = self.clones_pGDShadowClones.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var anyType = clone.gdObject
            var ratio = (float(((float(i) + 1.0))) / float(count))
            if jexc_pending[0] and JThrowable.pending != null: return
            clone.setPosition_3(pose.x_pPose, pose.y_pPose, anyType.zOrder)
            if jexc_pending[0] and JThrowable.pending != null: return
            anyType.opacity = J.jtofloat(((float(source.opacity) * (((start * ((1.0 - ratio))) + (lastOpacity * ratio))))))
            var jcN118719 = GDShadowClones.scale_5(pose.scaleX_pPose, lastScale, ratio, scaleX, horizontal)
            if jexc_pending[0] and JThrowable.pending != null: return
            anyType.scaleX = jcN118719
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN118811 = GDShadowClones.scale_5(pose.scaleY_pPose, lastScale, ratio, scaleY, vertical)
            if jexc_pending[0] and JThrowable.pending != null: return
            anyType.scaleY = jcN118811
            if jexc_pending[0] and JThrowable.pending != null: return
            if angle:
                anyType.setAngle_2(pose.angle_pPose, clone)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((animation and anyType.setAnimationByIndex_1(pose.animation_pPose))) and not (jexc_pending[0] and JThrowable.pending != null):
                clone.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if frame:
                clone.pauseAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                clone.changeFrame_1(pose.frame_pPose)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            clone.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN119214 = J.jrem(((((int(self.head_pGDShadowClones + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.head_pGDShadowClones = jcN119214
    if jexc_pending[0] and JThrowable.pending != null: return
class Pose extends JObject:
    const jinterfaces_Pose = " "
    const jclassname_Pose = "org.allbinary.game.canvas.Pose"
    var x_pPose = 0
    var y_pPose = 0
    var angle_pPose = 0
    var scaleX_pPose = 0.0
    var scaleY_pPose = 0.0
    var animation_pPose = 0
    var frame_pPose = 0
    
    func jfields_Pose():
        return self
    
    func jinit_Pose_0():
        super.jinit_JObject_0()
        self.jfields_Pose()
        return self
    
    func read_1(owner):
        var anyType = owner.gdObject
        var jcN115390 = anyType.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.x_pPose = jcN115390
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN115426 = anyType.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.y_pPose = jcN115426
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN115465 = anyType.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.angle_pPose = jcN115465
        if jexc_pending[0] and JThrowable.pending != null: return
        self.scaleX_pPose = anyType.scaleX
        self.scaleY_pPose = anyType.scaleY
        self.animation_pPose = anyType.animation
        var jcN115621 = owner.getIndexedAnimationInterface_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN115614 = jcN115621.getFrame_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.frame_pPose = jcN115614
        if jexc_pending[0] and JThrowable.pending != null: return

