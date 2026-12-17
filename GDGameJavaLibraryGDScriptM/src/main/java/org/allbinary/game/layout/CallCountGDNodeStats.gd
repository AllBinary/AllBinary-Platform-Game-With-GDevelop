# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name CallCountGDNodeStats
extends JObject

const jinterfaces_CallCountGDNodeStats = " "
const jclassname_CallCountGDNodeStats = "org.allbinary.game.layout.CallCountGDNodeStats"
var logUtil = null
var TOTAL_CALLS_pCallCountGDNodeStats = "total calls: "
var SIZE_pCallCountGDNodeStats = 16
var totalCalls_pCallCountGDNodeStats = null

func jfields_CallCountGDNodeStats():
    self.logUtil = LogUtil.getInstance_0()
    self.totalCalls_pCallCountGDNodeStats = J.jnewarray2(self.SIZE_pCallCountGDNodeStats, 15000, 0)
    return self

func jinit_CallCountGDNodeStats_0():
    super.jinit_JObject_0()
    self.jfields_CallCountGDNodeStats()
    return self

func reset_0():
    if true:
        var index2 = 0
        while (index2 < self.SIZE_pCallCountGDNodeStats):
            if true:
                var index = 0
                while (index < 15000):
                    self.totalCalls_pCallCountGDNodeStats[index2][index] = 0
                    index = J.jint(index + 1)
            index2 = J.jint(index2 + 1)

func push_2(index, name):
    self.totalCalls_pCallCountGDNodeStats[index][name] = self.totalCalls_pCallCountGDNodeStats[index][name] + 1

func log_1(stringBuilder):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.delete_2(0, stringBuilder.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.append_1(self.TOTAL_CALLS_pCallCountGDNodeStats)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < self.SIZE_pCallCountGDNodeStats):
            if true:
                var index2 = 0
                while (index2 < 15000):
                    if (self.totalCalls_pCallCountGDNodeStats[index][index2] > 20):
                        stringBuilder.appendint_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.append_1(commonSeps.COLON)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.appendint_1(index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.append_1(commonSeps.COLON)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.appendlong_1(self.totalCalls_pCallCountGDNodeStats[index][index2])
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (stringBuilder.length_0() > (((int(J.s_length_0(self.TOTAL_CALLS_pCallCountGDNodeStats) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.logUtil.putF_3(J.d_toString_0(stringBuilder), self, commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

