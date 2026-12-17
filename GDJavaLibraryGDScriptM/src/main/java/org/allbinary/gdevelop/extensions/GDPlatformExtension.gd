# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions
class_name GDPlatformExtension
extends GDBehaviorMetadata

const jinterfaces_GDPlatformExtension = " "
const jclassname_GDPlatformExtension = "org.allbinary.gdevelop.extensions.GDPlatformExtension"
var NAMESPACE_SEP = "::"
static var instance = null
static func jget_instance():
    jclinit_GDPlatformExtension()
    return instance
static func jset_instance(value):
    jclinit_GDPlatformExtension()
    instance = value
    return value

static var jclinitstate_GDPlatformExtension = false
static func jclinit_GDPlatformExtension():
    if jclinitstate_GDPlatformExtension:
        return
    jclinitstate_GDPlatformExtension = true
    instance = GDPlatformExtension.new().jinit_GDPlatformExtension_0()

func jfields_GDPlatformExtension():
    return self

static func getInstance_0():
    jclinit_GDPlatformExtension()
    return GDPlatformExtension.instance

func jinit_GDPlatformExtension_0():
    jclinit_GDPlatformExtension()
    super.jinit_GDBehaviorMetadata_10(StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, GDProjectBehavior.jget_NULL_GDBEHAVIOR(), GDProjectBehaviorsSharedData.jget_NULL_GDBEHAVIORSHAREDDATA())
    self.jfields_GDPlatformExtension()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

