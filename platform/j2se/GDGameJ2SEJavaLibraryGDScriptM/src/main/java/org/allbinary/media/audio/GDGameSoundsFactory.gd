# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name GDGameSoundsFactory
extends JObject

const jinterfaces_GDGameSoundsFactory = " "
const jclassname_GDGameSoundsFactory = "org.allbinary.media.audio.GDGameSoundsFactory"
static var STATIC = null
static func jget_STATIC():
    jclinit_GDGameSoundsFactory()
    return STATIC
static func jset_STATIC(value):
    jclinit_GDGameSoundsFactory()
    STATIC = value
    return value

static var jclinitstate_GDGameSoundsFactory = false
static func jclinit_GDGameSoundsFactory():
    if jclinitstate_GDGameSoundsFactory:
        return
    jclinitstate_GDGameSoundsFactory = true
    STATIC = GDGameSounds.new().jinit_GDGameSounds_0()

func jfields_GDGameSoundsFactory():
    return self

func jinit_GDGameSoundsFactory_0():
    jclinit_GDGameSoundsFactory()
    super.jinit_JObject_0()
    self.jfields_GDGameSoundsFactory()
    return self

static func getInstance_0():
    jclinit_GDGameSoundsFactory()
    return GDGameSoundsFactory.STATIC

