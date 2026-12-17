# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
class_name MusicManagerFactory
extends JObject

const jinterfaces_MusicManagerFactory = " "
const jclassname_MusicManagerFactory = "org.allbinary.media.audio.music.MusicManagerFactory"

func jfields_MusicManagerFactory():
    return self

func jinit_MusicManagerFactory_0():
    super.jinit_JObject_0()
    self.jfields_MusicManagerFactory()
    return self

static func createMusicManager_1(list):
    return MusicManager.new().jinit_MusicManager_2(J.jclassof("MusicService"), list)

