# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDNodeStatsFactory
extends BaseGDNodeStats

const jinterfaces_GDNodeStatsFactory = " "
const jclassname_GDNodeStatsFactory = "org.allbinary.game.layout.GDNodeStatsFactory"
var callCountGDNodeStats_pGDNodeStatsFactory = null
var callStackGDNodeStats_pGDNodeStatsFactory = null
static var instance = null
static func jget_instance():
    jclinit_GDNodeStatsFactory()
    return instance
static func jset_instance(value):
    jclinit_GDNodeStatsFactory()
    instance = value
    return value

static var jclinitstate_GDNodeStatsFactory = false
static func jclinit_GDNodeStatsFactory():
    if jclinitstate_GDNodeStatsFactory:
        return
    jclinitstate_GDNodeStatsFactory = true
    instance = BaseGDNodeStats.new().jinit_BaseGDNodeStats_0()

func jfields_GDNodeStatsFactory():
    self.callCountGDNodeStats_pGDNodeStatsFactory = CallCountGDNodeStats.new().jinit_CallCountGDNodeStats_0()
    self.callStackGDNodeStats_pGDNodeStatsFactory = CallStackGDNodeStats.new().jinit_CallStackGDNodeStats_0()
    return self

func jinit_GDNodeStatsFactory_0():
    jclinit_GDNodeStatsFactory()
    super.jinit_BaseGDNodeStats_0()
    self.jfields_GDNodeStatsFactory()
    return self

static func getInstance_0():
    jclinit_GDNodeStatsFactory()
    return GDNodeStatsFactory.instance

func reset_0():
    self.callCountGDNodeStats_pGDNodeStatsFactory.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.callStackGDNodeStats_pGDNodeStatsFactory.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func push_2(index, name):
    self.callCountGDNodeStats_pGDNodeStatsFactory.push_2(index, name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.callStackGDNodeStats_pGDNodeStatsFactory.push_2(index, name)
    if JThrowable.any_pending and JThrowable.pending != null: return

func log_2(stringBuilder, anyType):
    self.callCountGDNodeStats_pGDNodeStatsFactory.log_1(stringBuilder)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.callStackGDNodeStats_pGDNodeStatsFactory.log_2(stringBuilder, anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return

