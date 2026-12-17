# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDNodes
extends JObject

const jinterfaces_GDNodes = " "
const jclassname_GDNodes = "org.allbinary.game.layout.GDNodes"
var runnableList = null

func jfields_GDNodes():
    self.runnableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDNodes_0():
    super.jinit_JObject_0()
    self.jfields_GDNodes()
    return self

func process_0():
    var gdNode = null
    var size2 = self.runnableList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size2):
            gdNode = self.runnableList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gdNode.currentRunnable.run_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    var gdNode = null
    var size2 = self.runnableList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size2):
            gdNode = self.runnableList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gdNode.currentRunnable = NullRunnable.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

