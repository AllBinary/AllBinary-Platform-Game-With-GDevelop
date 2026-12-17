# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDFlagResources
extends FlagGameResources

const jinterfaces_GDFlagResources = " "
const jclassname_GDFlagResources = "org.allbinary.game.layer.GDFlagResources"
static var instance = null
static func jget_instance():
    jclinit_GDFlagResources()
    return instance
static func jset_instance(value):
    jclinit_GDFlagResources()
    instance = value
    return value

static var jclinitstate_GDFlagResources = false
static func jclinit_GDFlagResources():
    if jclinitstate_GDFlagResources:
        return
    jclinitstate_GDFlagResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GDFlagResources():
    return self

static func getInstance_0():
    jclinit_GDFlagResources()
    if J.jsame(GDFlagResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GDFlagResources.instance = GDFlagResources.new().jinit_GDFlagResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GDFlagResources.instance

func jinit_GDFlagResources_0():
    jclinit_GDFlagResources()
    super.jinit_FlagGameResources_0()
    self.jfields_GDFlagResources()
    var ROOT = "/gd_flag"
    var SMALL = "_64_by_64.png"
    var MEDIUM = SMALL
    var SIZE_FOUR = SMALL
    var SIZE_FIVE = SMALL
    var SIZE_SIX = SMALL
    var SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
    super.init_2(ROOT, SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.NAME = "Player Waypoint"
    return self

