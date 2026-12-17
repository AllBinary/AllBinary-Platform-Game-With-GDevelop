# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
class_name GDDestroyableSimpleBehavior
extends DestroyableSimpleBehavior

const jinterfaces_GDDestroyableSimpleBehavior = " "
const jclassname_GDDestroyableSimpleBehavior = "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior"
var logUtil = null

func jfields_GDDestroyableSimpleBehavior():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDDestroyableSimpleBehavior_1(ownerLayer):
    super.jinit_DestroyableSimpleBehavior_1(ownerLayer)
    self.jfields_GDDestroyableSimpleBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setDestroyed_1(destroyed):
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return

