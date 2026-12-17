# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
class_name GDItemAnimationBehavior
extends GDAnimationBehaviorBase

const jinterfaces_GDItemAnimationBehavior = " "
const jclassname_GDItemAnimationBehavior = "org.allbinary.game.layer.form.GDItemAnimationBehavior"
var gameKeyFactory = null
var hasFocus = false

func jfields_GDItemAnimationBehavior():
    self.gameKeyFactory = GameKeyFactory.getInstance_0()
    return self

func jinit_GDItemAnimationBehavior_0():
    super.jinit_GDAnimationBehaviorBase_0()
    self.jfields_GDItemAnimationBehavior()
    return self

func select_2(gameKey, keyCode):
    return 0

func onMotionGestureEvent_1(motionGestureEvent):
    pass

func keyPressed_1(keyCode):
    pass

func isFocusable_0():
    return true

func setFocus_1(hasFocus):
    self.hasFocus = hasFocus

func hasFocus_0():
    return self.hasFocus

func traverse_4(gameKeyCode, top, bottom, action):
    return 0

