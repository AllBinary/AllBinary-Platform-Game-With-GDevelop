# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDSceneGlobals
extends JObject

const jinterfaces_GDSceneGlobals = " "
const jclassname_GDSceneGlobals = "org.allbinary.game.canvas.GDSceneGlobals"
var instructions = null
var anyKeyProcessorArray = null
var inputProcessorArray = null
var unmappedInputProcessorArray = null
static var ACTIVE = null
static func jget_ACTIVE():
    jclinit_GDSceneGlobals()
    return ACTIVE
static func jset_ACTIVE(value):
    jclinit_GDSceneGlobals()
    ACTIVE = value
    return value

static var jclinitstate_GDSceneGlobals = false
static func jclinit_GDSceneGlobals():
    if jclinitstate_GDSceneGlobals:
        return
    jclinitstate_GDSceneGlobals = true
    ACTIVE = ThreadLocal.new().jinit_ThreadLocal_0()

func jfields_GDSceneGlobals():
    self.instructions = GDInstructionState.new().jinit_GDInstructionState_0()
    self.anyKeyProcessorArray = J.jnewarray(1, null)
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.unmappedInputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    return self

func jinit_GDSceneGlobals_0():
    jclinit_GDSceneGlobals()
    super.jinit_JObject_0()
    self.jfields_GDSceneGlobals()
    return self

static func hasCurrent_0():
    jclinit_GDSceneGlobals()
    return (GDSceneGlobals.ACTIVE.get_0() != null)

func deactivate_0():
    if (J.jsame(GDSceneGlobals.ACTIVE.get_0(), self)) and not (jexc_pending[0] and JThrowable.pending != null):
        GDSceneGlobals.ACTIVE.remove_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func current_0():
    jclinit_GDSceneGlobals()
    var globals = GDSceneGlobals.ACTIVE.get_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (globals == null):
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1("No active GDevelop scene"))
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return globals

func activate_0():
    GDSceneGlobals.ACTIVE.set_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return
class VariablePoint extends JObject:
    const jinterfaces_VariablePoint = " "
    const jclassname_VariablePoint = "org.allbinary.game.canvas.VariablePoint"
    var X = 0.0
    var Y = 0.0
    
    func jfields_VariablePoint():
        return self
    
    func jinit_VariablePoint_2(x, y):
        super.jinit_JObject_0()
        self.jfields_VariablePoint()
        self.X = x
        self.Y = y
        return self

