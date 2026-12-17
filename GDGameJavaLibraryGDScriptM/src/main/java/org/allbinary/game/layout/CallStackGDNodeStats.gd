# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name CallStackGDNodeStats
extends JObject

const jinterfaces_CallStackGDNodeStats = " "
const jclassname_CallStackGDNodeStats = "org.allbinary.game.layout.CallStackGDNodeStats"
var logUtil = null
var SIZE_pCallStackGDNodeStats = 16
var callStack_pCallStackGDNodeStats = null
var total_pCallStackGDNodeStats = 0

func jfields_CallStackGDNodeStats():
    self.logUtil = LogUtil.getInstance_0()
    self.callStack_pCallStackGDNodeStats = J.jnewarray2(self.SIZE_pCallStackGDNodeStats, 6000, 0)
    return self

func jinit_CallStackGDNodeStats_0():
    super.jinit_JObject_0()
    self.jfields_CallStackGDNodeStats()
    return self

func reset_0():
    if true:
        var index2 = 0
        while (index2 < self.SIZE_pCallStackGDNodeStats):
            if true:
                var index = 0
                while (index < self.total_pCallStackGDNodeStats):
                    self.callStack_pCallStackGDNodeStats[index2][index] = 0
                    index = J.jint(index + 1)
            index2 = J.jint(index2 + 1)
    self.total_pCallStackGDNodeStats = 0

func push_2(index, name):
    var jtemp1 = self.total_pCallStackGDNodeStats
    self.total_pCallStackGDNodeStats = J.jint(self.total_pCallStackGDNodeStats + 1)
    self.callStack_pCallStackGDNodeStats[index][jtemp1] = name

func log_2(stringBuilder, anyType):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.delete_2(0, stringBuilder.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index2 = 0
        while (index2 < self.total_pCallStackGDNodeStats):
            if true:
                var index = 0
                while (index < self.SIZE_pCallStackGDNodeStats):
                    if (self.callStack_pCallStackGDNodeStats[index][index2] != 0):
                        stringBuilder.appendint_1(index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.append_1(commonSeps.COLON)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.appendint_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.append_1(commonSeps.COLON)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.appendint_1(self.callStack_pCallStackGDNodeStats[index][index2])
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuilder.append_1(commonSeps.SEMICOLON)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        if (stringBuilder.length_0() > 256):
                            self.logUtil.putF_3(J.d_toString_0(stringBuilder), anyType, commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                            stringBuilder.delete_2(0, stringBuilder.length_0())
                            if JThrowable.any_pending and JThrowable.pending != null: return
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (stringBuilder.length_0() > 0):
        self.logUtil.putF_3(J.d_toString_0(stringBuilder), anyType, commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

