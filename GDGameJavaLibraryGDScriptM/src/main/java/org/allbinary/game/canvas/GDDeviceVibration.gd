# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDDeviceVibration
extends JObject

const jinterfaces_GDDeviceVibration = " "
const jclassname_GDDeviceVibration = "org.allbinary.game.canvas.GDDeviceVibration"
var pattern_pGDDeviceVibration = null
var index_pGDDeviceVibration = 0
var remaining_pGDDeviceVibration = 0
var pulseCount_pGDDeviceVibration = 0
var lastPulse_pGDDeviceVibration = 0
static var output = null
static func jget_output():
    jclinit_GDDeviceVibration()
    return output
static func jset_output(value):
    jclinit_GDDeviceVibration()
    output = value
    return value
static var platformInstalled = false
static func jget_platformInstalled():
    jclinit_GDDeviceVibration()
    return platformInstalled
static func jset_platformInstalled(value):
    jclinit_GDDeviceVibration()
    platformInstalled = value
    return value
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDDeviceVibration()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDDeviceVibration()
    EMPTY = value
    return value

static var jclinitstate_GDDeviceVibration = false
static func jclinit_GDDeviceVibration():
    if jclinitstate_GDDeviceVibration:
        return
    jclinitstate_GDDeviceVibration = true
    output = Output.new().jinit_Output_0()
    EMPTY = J.jnewarray(0, 0)

func jfields_GDDeviceVibration():
    self.pattern_pGDDeviceVibration = GDDeviceVibration.EMPTY
    return self

func jinit_GDDeviceVibration_0():
    jclinit_GDDeviceVibration()
    super.jinit_JObject_0()
    self.jfields_GDDeviceVibration()
    return self

static func installPlatform_1(output):
    jclinit_GDDeviceVibration()
    GDDeviceVibration.output = output
    GDDeviceVibration.platformInstalled = true

static func installDisplay_1(output):
    jclinit_GDDeviceVibration()
    if (not GDDeviceVibration.platformInstalled):
        GDDeviceVibration.output = output

func pulseCount_0():
    return self.pulseCount_pGDDeviceVibration

func lastPulse_0():
    return self.lastPulse_pGDDeviceVibration

func active_0():
    return (self.index_pGDDeviceVibration < J.jlen(self.pattern_pGDDeviceVibration))

func stop_0():
    if active_0():
        GDDeviceVibration.output.vibrate_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pattern_pGDDeviceVibration = GDDeviceVibration.EMPTY
    self.index_pGDDeviceVibration = 0
    self.remaining_pGDDeviceVibration = 0

func start_1(duration):
    stop_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (duration > 0):
        play_1([duration])
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func startPattern_1(text):
    var parts = J.s_split_2(text, ",", J.jint(-1))
    if jexc_pending[0] and JThrowable.pending != null: return
    var values = J.jnewarray(J.jlen(parts), 0)
    if true:
        var i = 0
        while ((i < J.jlen(parts))):
            while true:
                var jcN68044 = J.s_trim_0(parts[i])
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN68027 = Integer.parseInt_1(jcN68044)
                if jexc_pending[0] and JThrowable.pending != null: break
                values[i] = Math.max_2(0, jcN68027)
                if jexc_pending[0] and JThrowable.pending != null: break
                break
            if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
                var invalid = JThrowable.take()
                return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    stop_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    play_1(values)
    if jexc_pending[0] and JThrowable.pending != null: return

func play_1(values):
    self.pattern_pGDDeviceVibration = values
    self.remaining_pGDDeviceVibration = values[0]
    advance_2(0, true)
    if jexc_pending[0] and JThrowable.pending != null: return

func advance_1(elapsed):
    if (elapsed > 0):
        advance_2(elapsed, false)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func advance_2(elapsed, starting):
    if ((not active_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var previous = self.index_pGDDeviceVibration
    var delta = Math.max_2(0, elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
    while ((active_0() and (delta >= self.remaining_pGDDeviceVibration))) and not (jexc_pending[0] and JThrowable.pending != null):
        delta = (delta - self.remaining_pGDDeviceVibration)
        self.index_pGDDeviceVibration = J.jint(self.index_pGDDeviceVibration + 1)
        if active_0():
            self.remaining_pGDDeviceVibration = self.pattern_pGDDeviceVibration[self.index_pGDDeviceVibration]
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not active_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.remaining_pGDDeviceVibration = (((int(self.remaining_pGDDeviceVibration - J.jd2i(delta)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((((self.index_pGDDeviceVibration & 1)) == 0) and (((previous != self.index_pGDDeviceVibration) or starting))):
        self.pulseCount_pGDDeviceVibration = J.jint(self.pulseCount_pGDDeviceVibration + 1)
        self.lastPulse_pGDDeviceVibration = self.pattern_pGDDeviceVibration[self.index_pGDDeviceVibration]
        GDDeviceVibration.output.vibrate_1(self.remaining_pGDDeviceVibration)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
class Output extends JObject:
    const jinterfaces_Output = " "
    const jclassname_Output = "org.allbinary.game.canvas.Output"
    
    func jfields_Output():
        return self
    
    func jinit_Output_0():
        super.jinit_JObject_0()
        self.jfields_Output()
        return self
    
    func vibrate_1(milliseconds):
        pass

