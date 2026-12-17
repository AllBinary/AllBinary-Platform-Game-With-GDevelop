# Generated Code Do Not Modify
# package org.allbinary.animation.compound
class_name SliderAnimation
extends IndexedAnimation

const jinterfaces_SliderAnimation = " "
const jclassname_SliderAnimation = "org.allbinary.animation.compound.SliderAnimation"
var animationInterfaceArray_pSliderAnimation = null
var width_pSliderAnimation = 0
var height_pSliderAnimation = 0
var dx_pSliderAnimation = 0
var value_pSliderAnimation = 0
var hasFocus = false

func jfields_SliderAnimation():
    return self

func jinit_SliderAnimation_4(animationInterfaceArray, width, height, animationBehavior):
    super.jinit_IndexedAnimation_1(animationBehavior)
    self.jfields_SliderAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterfaceArray_pSliderAnimation = animationInterfaceArray
    self.dx_pSliderAnimation = self.animationInterfaceArray_pSliderAnimation[3].getDx_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width_pSliderAnimation = width
    self.height_pSliderAnimation = height
    var animation = self.animationInterfaceArray_pSliderAnimation[4]
    if SWTUtil.jget_isSWT():
        var h = dxhack_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        animation.setDy_1((((int(J.jdiv(J.jint(-h), 3) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        var h = dxhack_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        animation.setDy_1((((int(J.jint(-h) + (J.jdiv(h, 10))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func dxhack_0():
    if J2MEUtil.isHTML_0():
        return J.jdiv((((int(self.height_pSliderAnimation * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)
    else:
        return self.height_pSliderAnimation
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func setFrame_1(frameIndex):
    if true:
        var index = J.jlen(self.animationInterfaceArray_pSliderAnimation)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            self.animationInterfaceArray_pSliderAnimation[index].setFrame_1(frameIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFrame_0():
    return self.animationInterfaceArray_pSliderAnimation[0].getFrame_0()

func getSize_0():
    return self.animationInterfaceArray_pSliderAnimation[0].getSize_0()

func previousFrame_0():
    if true:
        var index = J.jlen(self.animationInterfaceArray_pSliderAnimation)
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            self.animationInterfaceArray_pSliderAnimation[index].previousFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSequence_1(sequence):
    pass

func getSequence_0():
    return PrimitiveIntUtil.getArrayInstance_0()

func nextFrame_0():
    if true:
        var index = J.jlen(self.animationInterfaceArray_pSliderAnimation)
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp3 = index
            if not ((jtemp3 >= 0)): break
            self.animationInterfaceArray_pSliderAnimation[index].nextFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    var size = J.jlen(self.animationInterfaceArray_pSliderAnimation)
    if true:
        var index = 0
        while (index < size):
            self.animationInterfaceArray_pSliderAnimation[index].paintXY_3(graphics, x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    var size = J.jlen(self.animationInterfaceArray_pSliderAnimation)
    if true:
        var index = 0
        while (index < size):
            self.animationInterfaceArray_pSliderAnimation[index].paintThreedXYZ_4(graphics, x, y, z)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAnimationInterfaceArray_0():
    return self.animationInterfaceArray_pSliderAnimation

func setAnimationInterfaceArray_1(animationInterfaceArray):
    self.animationInterfaceArray_pSliderAnimation = animationInterfaceArray

func setValue_1(value):
    if ((value >= 0) and (value < 101)):
        self.value_pSliderAnimation = value
        var newDx = (((int(self.dx_pSliderAnimation + (J.jdiv((((int(value * self.width_pSliderAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.animationInterfaceArray_pSliderAnimation[3].setDx_1(newDx)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var customTextAnimation = (self.animationInterfaceArray_pSliderAnimation[4])
        customTextAnimation.setText_1(Integer.toString_1(self.value_pSliderAnimation))
        if JThrowable.any_pending and JThrowable.pending != null: return
        customTextAnimation.setDx_1((((int((((int(newDx + (J.jdiv(getThumbWidth_0(), 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (J.jdiv(customTextAnimation.getWidth_0(), 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setValue2_1(thumbX):
    var usedThumbX = thumbX
    var maxX = self.width_pSliderAnimation
    if ((thumbX >= self.dx_pSliderAnimation) and (thumbX < (((int(self.dx_pSliderAnimation + self.width_pSliderAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        pass
    elif (thumbX < 0):
        usedThumbX = 0
    elif (thumbX > maxX):
        usedThumbX = maxX
    var value = (J.jdiv((((int(100 * usedThumbX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_pSliderAnimation))
    if (value > 100):
        value = 100
    setValue_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getThumbDx_0():
    return self.animationInterfaceArray_pSliderAnimation[3].getDx_0()

func getThumbWidth_0():
    return self.animationInterfaceArray_pSliderAnimation[3].getWidth_0()

func getValue_0():
    return self.value_pSliderAnimation

func setFocus_1(hasFocus):
    self.hasFocus = hasFocus

