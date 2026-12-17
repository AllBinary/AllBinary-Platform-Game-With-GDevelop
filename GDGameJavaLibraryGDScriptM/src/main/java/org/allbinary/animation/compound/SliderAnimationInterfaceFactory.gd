# Generated Code Do Not Modify
# package org.allbinary.animation.compound
class_name SliderAnimationInterfaceFactory
extends CompoundAnimationInterfaceFactory

const jinterfaces_SliderAnimationInterfaceFactory = " "
const jclassname_SliderAnimationInterfaceFactory = "org.allbinary.animation.compound.SliderAnimationInterfaceFactory"
var width_pSliderAnimationInterfaceFactory = 0
var height_pSliderAnimationInterfaceFactory = 0
var scaleProperties = null

func jfields_SliderAnimationInterfaceFactory():
    self.scaleProperties = ScaleProperties.jget_instance()
    return self

func jinit_SliderAnimationInterfaceFactory_4(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory):
    super.jinit_CompoundAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
    self.jfields_SliderAnimationInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width_pSliderAnimationInterfaceFactory = width
    self.height_pSliderAnimationInterfaceFactory = height
    return self

func createArray_1(size):
    return J.jnewarray(size, null)

func createAnimation_1(animationInterfaceArray):
    return SliderAnimation.new().jinit_SliderAnimation_4(animationInterfaceArray, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight, self.animationBehaviorFactory.getOrCreateInstance_0())

func setInitialScale_1(scaleProperties):
    self.scaleProperties = scaleProperties

