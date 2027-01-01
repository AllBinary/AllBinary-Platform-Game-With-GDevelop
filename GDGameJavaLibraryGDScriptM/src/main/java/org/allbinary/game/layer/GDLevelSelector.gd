# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDLevelSelector
extends JObject

const jinterfaces_GDLevelSelector = " "
const jclassname_GDLevelSelector = "org.allbinary.game.layer.GDLevelSelector"
var positions_pGDLevelSelector = null
var total_pGDLevelSelector = 0
var slots_pGDLevelSelector = 0
var atlas_pGDLevelSelector = null
var showStars_pGDLevelSelector = false
var stars_pGDLevelSelector = null
var unlocked = 0
var chosen = 0
var page = 0
static var NONE = null
static func jget_NONE():
    jclinit_GDLevelSelector()
    return NONE
static func jset_NONE(value):
    jclinit_GDLevelSelector()
    NONE = value
    return value

static var jclinitstate_GDLevelSelector = false
static func jclinit_GDLevelSelector():
    if jclinitstate_GDLevelSelector:
        return
    jclinitstate_GDLevelSelector = true
    NONE = GDLevelSelector.new().jinit_GDLevelSelector_0()

func jfields_GDLevelSelector():
    self.stars_pGDLevelSelector = J.jnewarray(0, null)
    return self

func jinit_GDLevelSelector_0():
    jclinit_GDLevelSelector()
    super.jinit_JObject_0()
    self.jfields_GDLevelSelector()
    self.positions_pGDLevelSelector = J.jnewarray(0, 0)
    self.total_pGDLevelSelector = 0
    self.slots_pGDLevelSelector = 0
    self.atlas_pGDLevelSelector = J.jnewarray(0, null)
    self.showStars_pGDLevelSelector = false
    return self

func jinit_GDLevelSelector_5(resource, count, available, showStars, positions):
    jclinit_GDLevelSelector()
    super.jinit_JObject_0()
    self.jfields_GDLevelSelector()
    self.positions_pGDLevelSelector = positions
    self.total_pGDLevelSelector = count
    self.unlocked = available
    self.slots_pGDLevelSelector = (((int(J.jdiv(J.jlen(positions), 2) - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.showStars_pGDLevelSelector = showStars
    var jcN83805 = GDWorldImage.load_1(resource)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.atlas_pGDLevelSelector = [jcN83805]
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func setStars_1(values):
    self.stars_pGDLevelSelector = values

func goToLevel_1(level):
    if (self.slots_pGDLevelSelector > 0):
        var jcN84119 = J.jdiv(Math.max_2(0, (((int(Math.min_2(level, self.total_pGDLevelSelector) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.slots_pGDLevelSelector)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.page = jcN84119
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func click_2(x, y):
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < (((int(self.slots_pGDLevelSelector + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))): break
            var dx = (((int(x - self.positions_pGDLevelSelector[(((int(i * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var dy = (((int(y - self.positions_pGDLevelSelector[(((int((((int(i * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var size = (96 if (i < self.slots_pGDLevelSelector) else 64)
            if ((((dx < 0) or (dy < 0)) or (dx >= size)) or (dy >= size)):
                continue
            if (i == self.slots_pGDLevelSelector):
                self.page = Math.max_2(0, (((int(self.page - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif (i > self.slots_pGDLevelSelector):
                if ((((int(((((int(self.page + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.slots_pGDLevelSelector) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.total_pGDLevelSelector):
                    self.page = J.jint(self.page + 1)
            else:
                var level = (((int((((int((((int(self.page * self.slots_pGDLevelSelector) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if ((level <= self.unlocked) and (level <= self.total_pGDLevelSelector)):
                    self.chosen = level
            if jexc_pending[0] and JThrowable.pending != null: return
            return
    if jexc_pending[0] and JThrowable.pending != null: return

func region_6(graphics, index, width, height, x, y):
    graphics.drawRegion_9(self.atlas_pGDLevelSelector[0], (((int(J.jrem(index, 10) * 96) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jdiv(index, 10) * 96) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height, 0, x, y, (Graphics.jget_TOP() | Graphics.jget_LEFT()))
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    if true:
        var i = 0
        while ((i < self.slots_pGDLevelSelector)):
            var level = (((int((((int((((int(self.page * self.slots_pGDLevelSelector) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (level > self.total_pGDLevelSelector):
                break
            var left = (((int(x + self.positions_pGDLevelSelector[(((int(2 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var top = (((int(y + self.positions_pGDLevelSelector[(((int((((int(2 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            region_6(graphics, (level if (level <= self.unlocked) else 0), 96, 96, left, top)
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.showStars_pGDLevelSelector:
                var score = (J.d_intValue_0((self.stars_pGDLevelSelector[(((int(level - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])) if ((level <= J.jlen(self.stars_pGDLevelSelector)) and J.jinstanceof(self.stars_pGDLevelSelector[(((int(level - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], "Number")) else 0)
                if jexc_pending[0] and JThrowable.pending != null: return
                region_6(graphics, (((int((((int(self.total_pGDLevelSelector + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + Math.max_2(0, Math.min_2(3, score))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 91, 35, (((int(left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 98) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.total_pGDLevelSelector > self.slots_pGDLevelSelector):
        region_6(graphics, (((int((((int(self.total_pGDLevelSelector + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.page) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 96, 40, (((int(x + self.positions_pGDLevelSelector[(((int(J.jlen(self.positions_pGDLevelSelector) - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.positions_pGDLevelSelector[(((int(J.jlen(self.positions_pGDLevelSelector) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var i = 0
            while ((i < 2)):
                var offset = (((int(2 * ((((int(self.slots_pGDLevelSelector + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                region_6(graphics, (((int((((int(self.total_pGDLevelSelector + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 64, 64, (((int(x + self.positions_pGDLevelSelector[offset]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.positions_pGDLevelSelector[(((int(offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

