# Generated Code Do Not Modify
# package org.allbinary.animation.compound
class_name ScrollBarAnimationInterfaceFactory
extends CompoundAnimationInterfaceFactory

const jinterfaces_ScrollBarAnimationInterfaceFactory = " "
const jclassname_ScrollBarAnimationInterfaceFactory = "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory"
var width_pScrollBarAnimationInterfaceFactory = 0
var height_pScrollBarAnimationInterfaceFactory = 0
var scaleProperties = null

func jfields_ScrollBarAnimationInterfaceFactory():
    self.scaleProperties = ScaleProperties.jget_instance()
    return self

func jinit_ScrollBarAnimationInterfaceFactory_4(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory):
    super.jinit_CompoundAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
    self.jfields_ScrollBarAnimationInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width_pScrollBarAnimationInterfaceFactory = width
    self.height_pScrollBarAnimationInterfaceFactory = height
    return self

func createArray_1(size):
    return J.jnewarray(size, null)

func createAnimation_1(animationInterfaceArray):
    return ScrollBarAnimation.new().jinit_ScrollBarAnimation_4(animationInterfaceArray, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight, self.animationBehaviorFactory.getOrCreateInstance_0())

func setInitialScale_1(scaleProperties):
    self.scaleProperties = scaleProperties

