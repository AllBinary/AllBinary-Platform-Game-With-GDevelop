# Generated Code Do Not Modify
# package org.allbinary.animation.compound
class_name ScrollBarAnimation
extends IndexedAnimation

const jinterfaces_ScrollBarAnimation = " "
const jclassname_ScrollBarAnimation = "org.allbinary.animation.compound.ScrollBarAnimation"
var animationInterfaceArray_pScrollBarAnimation = null
var width_pScrollBarAnimation = 0
var height_pScrollBarAnimation = 0
var dy_pScrollBarAnimation = 0
var value_pScrollBarAnimation = 0
var hasFocus = false

func jfields_ScrollBarAnimation():
    return self

func jinit_ScrollBarAnimation_4(animationInterfaceArray, width, height, animationBehavior):
    super.jinit_IndexedAnimation_1(animationBehavior)
    self.jfields_ScrollBarAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterfaceArray_pScrollBarAnimation = animationInterfaceArray
    self.dy_pScrollBarAnimation = self.animationInterfaceArray_pScrollBarAnimation[3].getDy_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width_pScrollBarAnimation = width
    self.height_pScrollBarAnimation = height
    return self

func dxhack_0():
    if J2MEUtil.isHTML_0():
        return J.jdiv((((int(self.height_pScrollBarAnimation * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)
    else:
        return self.height_pScrollBarAnimation
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func setFrame_1(frameIndex):
    if true:
        var index = J.jlen(self.animationInterfaceArray_pScrollBarAnimation)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            self.animationInterfaceArray_pScrollBarAnimation[index].setFrame_1(frameIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFrame_0():
    return self.animationInterfaceArray_pScrollBarAnimation[0].getFrame_0()

func getSize_0():
    return self.animationInterfaceArray_pScrollBarAnimation[0].getSize_0()

func previousFrame_0():
    if true:
        var index = J.jlen(self.animationInterfaceArray_pScrollBarAnimation)
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            self.animationInterfaceArray_pScrollBarAnimation[index].previousFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSequence_1(sequence):
    pass

func getSequence_0():
    return PrimitiveIntUtil.getArrayInstance_0()

func nextFrame_0():
    if true:
        var index = J.jlen(self.animationInterfaceArray_pScrollBarAnimation)
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp3 = index
            if not ((jtemp3 >= 0)): break
            self.animationInterfaceArray_pScrollBarAnimation[index].nextFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    var size = J.jlen(self.animationInterfaceArray_pScrollBarAnimation)
    if true:
        var index = 0
        while (index < size):
            self.animationInterfaceArray_pScrollBarAnimation[index].paintXY_3(graphics, x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    var size = J.jlen(self.animationInterfaceArray_pScrollBarAnimation)
    if true:
        var index = 0
        while (index < size):
            self.animationInterfaceArray_pScrollBarAnimation[index].paintThreedXYZ_4(graphics, x, y, z)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAnimationInterfaceArray_0():
    return self.animationInterfaceArray_pScrollBarAnimation

func setAnimationInterfaceArray_1(animationInterfaceArray):
    self.animationInterfaceArray_pScrollBarAnimation = animationInterfaceArray

func setValue_1(value):
    if ((value >= 0) and (value < 101)):
        self.value_pScrollBarAnimation = value
        var newDy = (((int(self.dy_pScrollBarAnimation + (J.jdiv((((int(value * self.height_pScrollBarAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.animationInterfaceArray_pScrollBarAnimation[3].setDy_1(newDy)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setValue2_1(thumbY):
    var usedThumbX = thumbY
    var maxY = self.height_pScrollBarAnimation
    if ((thumbY >= self.dy_pScrollBarAnimation) and (thumbY < (((int(self.dy_pScrollBarAnimation + self.height_pScrollBarAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        pass
    elif (thumbY < 0):
        usedThumbX = 0
    elif (thumbY > maxY):
        usedThumbX = maxY
    var value = (J.jdiv((((int(100 * usedThumbX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.height_pScrollBarAnimation))
    if (value > 100):
        value = 100
    setValue_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getThumbDy_0():
    return self.animationInterfaceArray_pScrollBarAnimation[3].getDy_0()

func getThumbHeight_0():
    return self.animationInterfaceArray_pScrollBarAnimation[3].getHeight_0()

func getValue_0():
    return self.value_pScrollBarAnimation

func setFocus_1(hasFocus):
    self.hasFocus = hasFocus

