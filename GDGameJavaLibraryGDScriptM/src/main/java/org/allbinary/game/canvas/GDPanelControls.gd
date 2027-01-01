# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPanelControls
extends JObject

const jinterfaces_GDPanelControls = " "
const jclassname_GDPanelControls = "org.allbinary.game.canvas.GDPanelControls"
var values_pGDPanelControls = null
var pending_pGDPanelControls = null

func jfields_GDPanelControls():
    self.values_pGDPanelControls = WeakHashMap.new().jinit_WeakHashMap_0()
    self.pending_pGDPanelControls = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDPanelControls_0():
    super.jinit_JObject_0()
    self.jfields_GDPanelControls()
    return self

func update_6(state, sliders, min, max, step, initial):
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < sliders.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var slider = sliders.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not self.values_pGDPanelControls.containsKey_1(slider))) and not (jexc_pending[0] and JThrowable.pending != null):
                var range = Range_.new().jinit_Range__3(min, max, step)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.values_pGDPanelControls.put_2(slider, range)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN116269 = self.pending_pGDPanelControls.containsKey_1(slider)
                if jexc_pending[0] and JThrowable.pending != null: return
                range.assign_2(slider, (self.pending_pGDPanelControls.remove_1(slider) if jcN116269 else initial))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var range = self.values_pGDPanelControls.get_1(slider)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not state.enabled_2(slider, "PanelSpriteSlider"))) and not (jexc_pending[0] and JThrowable.pending != null):
                if ((slider.Value_0() != range.percent)) and not (jexc_pending[0] and JThrowable.pending != null):
                    slider.setValue_1(range.percent)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if state.pressing_1(slider):
                var x = state.pressingX_1(slider)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN116827 = slider.getX2_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN116843 = slider.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var width = Math.max_2(1, (((int(jcN116827 - jcN116843) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN116962 = slider.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN116914 = (float((((max - min)) * float(((((int(x - jcN116962) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) / float(width))
                if jexc_pending[0] and JThrowable.pending != null: return
                range.assign_2(slider, (min + jcN116914))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif ((slider.Value_0() != range.percent)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN116693 = slider.Value_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                range.assign_2(slider, (min + (float((((max - min)) * float(jcN116693))) / 100.0)))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func set_2(layer, value):
    if self.values_pGDPanelControls.containsKey_1(layer):
        var jcN117324 = self.values_pGDPanelControls.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN117324.assign_2(layer, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        self.pending_pGDPanelControls.put_2(layer, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func get_1(layer):
    var jcN117449 = self.values_pGDPanelControls.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (self.values_pGDPanelControls.get_1(layer).value if jcN117449 else layer.Value_0())

func reset_0():
    self.values_pGDPanelControls.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pending_pGDPanelControls.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Range_ extends JObject:
    const jinterfaces_Range_ = " "
    const jclassname_Range_ = "org.allbinary.game.canvas.Range"
    var min = 0.0
    var max = 0.0
    var step = 0.0
    var value = 0.0
    var percent = 0
    
    func jfields_Range_():
        return self
    
    func jinit_Range__3(min, max, step):
        super.jinit_JObject_0()
        self.jfields_Range_()
        self.min = min
        self.max = max
        self.step = step
        return self
    
    func assign_2(layer, input):
        var normalized = ((self.min + (float(Math.round_1((float(((input - self.min))) / self.step))) * self.step)) if (self.step > 0.0) else input)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.value = Math.max_2(self.min, Math.min_2(self.max, normalized))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.percent = (J.jd2i(Math.round_1((float((((self.value - self.min)) * 100.0)) / ((self.max - self.min))))) if (self.max > self.min) else 0)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setValue_1(self.percent)
        if jexc_pending[0] and JThrowable.pending != null: return

