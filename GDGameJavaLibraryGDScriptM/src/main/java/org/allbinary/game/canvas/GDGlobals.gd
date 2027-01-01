# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobals
extends JObject

const jinterfaces_GDGlobals = " "
const jclassname_GDGlobals = "org.allbinary.game.canvas.GDGlobals"
var extensionNodes_pGDGlobals = null
var implicitStructureStrings = null
var selectedLeaderboardIndex = 0
var highScoresTitle = ""
var highScoresNameArray = null
var highScoresLongArray = null
var masterVolume_pGDGlobals = 100.0
var listenerX_pGDGlobals = 0.0
var listenerY_pGDGlobals = 0.0
var listenerZ_pGDGlobals = 0.0
var pendingSoundPositions_pGDGlobals = null
var songShare_pGDGlobals = 100
var soundShare_pGDGlobals = 100
var songVolumes_pGDGlobals = null
var soundChannels = null
var musicChannels = null
var loadedSounds_pGDGlobals = null
var extensionSounds_pGDGlobals = null
var extraChannels_pGDGlobals = null
var nullUtil = null
var arrayUtil = null
var groupFactory = null
var commonStrings = null

func jfields_GDGlobals():
    self.extensionNodes_pGDGlobals = HashMap.new().jinit_HashMap_0()
    self.implicitStructureStrings = HashMap.new().jinit_HashMap_0()
    self.highScoresNameArray = J.jnewarray(0, null)
    self.highScoresLongArray = J.jnewarray(0, 0)
    self.pendingSoundPositions_pGDGlobals = HashMap.new().jinit_HashMap_0()
    self.songVolumes_pGDGlobals = HashMap.new().jinit_HashMap_0()
    self.soundChannels = HashMap.new().jinit_HashMap_0()
    self.musicChannels = HashMap.new().jinit_HashMap_0()
    self.loadedSounds_pGDGlobals = HashSet.new().jinit_HashSet_0()
    self.extensionSounds_pGDGlobals = HashMap.new().jinit_HashMap_0()
    self.extraChannels_pGDGlobals = HashMap.new().jinit_HashMap_0()
    self.nullUtil = NullUtil.getInstance_0()
    self.arrayUtil = ArrayUtil.getInstance_0()
    self.groupFactory = GroupFactory.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_GDGlobals_0():
    super.jinit_JObject_0()
    self.jfields_GDGlobals()
    return self

func registerExtensionNode_2(name, node):
    if (node != null):
        self.extensionNodes_pGDGlobals.put_2(name, node)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func extensionNode_2(name, registry):
    if self.extensionNodes_pGDGlobals.containsKey_1(name):
        return self.extensionNodes_pGDGlobals.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN90245 = J.d_getClass_0(registry)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN90238 = jcN90245.getField_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN90238.get_1(registry)

func positionSound_4(index, x, y, z):
    var sound = self.soundChannels.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (sound == null):
        self.pendingSoundPositions_pGDGlobals.put_2(index, [x, y, z])
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    sound.spatial = true
    sound.x = x
    sound.y = y
    sound.z = z
    sound.setVolume_1(sound.volume)
    if jexc_pending[0] and JThrowable.pending != null: return

func moveListener_3(x, y, z):
    if (((self.listenerX_pGDGlobals == x) and (self.listenerY_pGDGlobals == y)) and (self.listenerZ_pGDGlobals == z)):
        return
    self.listenerX_pGDGlobals = x
    self.listenerY_pGDGlobals = y
    self.listenerZ_pGDGlobals = z
    for sound in J.jiterable(self.soundChannels.values_0()):
        if sound.spatial:
            sound.setVolume_1(sound.volume)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func masterVolume_0():
    return self.masterVolume_pGDGlobals

func setPlaybackVolume_2(player, requested):
    var share = (self.songShare_pGDGlobals if self.songVolumes_pGDGlobals.containsKey_1(player) else self.soundShare_pGDGlobals)
    if jexc_pending[0] and JThrowable.pending != null: return
    var level = J.jd2i(Math.round_1((float(((float((float(requested) * self.masterVolume_pGDGlobals)) / 100.0) * float(share))) / 100.0)))
    if jexc_pending[0] and JThrowable.pending != null: return
    player.setVolume_2(level, level)
    if jexc_pending[0] and JThrowable.pending != null: return

func setSongVolume_2(player, requested):
    self.songVolumes_pGDGlobals.put_2(player, requested)
    if jexc_pending[0] and JThrowable.pending != null: return
    setPlaybackVolume_2(player, requested)
    if jexc_pending[0] and JThrowable.pending != null: return

func songLevel_1(requested):
    return J.jdiv((((int(requested * self.songShare_pGDGlobals) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100)

func setVolumeShares_2(songShare, soundShare):
    if ((self.songShare_pGDGlobals == songShare) and (self.soundShare_pGDGlobals == soundShare)):
        return
    self.songShare_pGDGlobals = songShare
    self.soundShare_pGDGlobals = soundShare
    for player in J.jiterable(self.songVolumes_pGDGlobals.keySet_0()):
        var jcN93830 = self.songVolumes_pGDGlobals.get_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        setPlaybackVolume_2(player, jcN93830)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for channel in J.jiterable(self.soundChannels.values_0()):
        channel.setVolume_1(channel.volume)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for channel in J.jiterable(self.musicChannels.values_0()):
        channel.setVolume_1(channel.volume)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func setMasterVolume_1(value):
    self.masterVolume_pGDGlobals = Math.max_2(0, Math.min_2(100, value))
    if jexc_pending[0] and JThrowable.pending != null: return
    for channel in J.jiterable(self.soundChannels.values_0()):
        channel.setVolume_1(channel.volume)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for channel in J.jiterable(self.musicChannels.values_0()):
        channel.setVolume_1(channel.volume)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func playExtensionSound_1(name):
    playExtensionSound_2(name, 100)
    if jexc_pending[0] and JThrowable.pending != null: return

func playExtensionSound_2(name, volume):
    var jcN94918 = J.s_endsWith_1(name, ".wav")
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((not jcN94918) or J.s_contains_1(name, "/")) or J.s_contains_1(name, "\\")) or J.s_contains_1(name, ".."))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Expected a packaged WAV resource"))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.extensionSounds_pGDGlobals.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN95119 = GDExtensionSound.new().jinit_GDExtensionSound_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.extensionSounds_pGDGlobals.put_2(name, jcN95119)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN95178 = self.extensionSounds_pGDGlobals.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var player = prepareAudio_1(jcN95178)
    if jexc_pending[0] and JThrowable.pending != null: return
    setPlaybackVolume_2(player, volume)
    if jexc_pending[0] and JThrowable.pending != null: return
    player.start_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func prepareAudio_1(sound):
    self.loadedSounds_pGDGlobals.add_1(sound)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (J.jsame(sound.getPlayerP_0(), NoPlayer.jget_NO_PLAYER())) and not (jexc_pending[0] and JThrowable.pending != null):
        sound.init_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return sound.getPlayerP_0()

func includeLoadedAudio_1(sounds):
    if true:
        var i = 0
        while ((i < sounds.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN95599 = sounds.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.loadedSounds_pGDGlobals.add_1(jcN95599)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func unloadAllAudio_1(channels):
    for sound in J.jiterable(HashSet.new().jinit_HashSet_1(self.loadedSounds_pGDGlobals)):
        unloadAudio_1(sound)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.musicChannels.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pendingSoundPositions_pGDGlobals.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.soundChannels.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.extraChannels_pGDGlobals.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for list in J.jiterable(channels):
        if (list != null):
            list.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func removeChannels_2(channels, player):
    var matching = HashSet.new().jinit_HashSet_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for index in J.jiterable(channels.keySet_0()):
        if (J.jsame(channels.get_1(index).player, player)) and not (jexc_pending[0] and JThrowable.pending != null):
            matching.add_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for index in J.jiterable(matching):
        channels.remove_1(index)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func unloadAudio_1(sound):
    self.loadedSounds_pGDGlobals.remove_1(sound)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jsame(sound.getPlayerP_0(), NoPlayer.jget_NO_PLAYER())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var player = sound.getPlayerP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    GDGlobals.removeChannels_2(self.soundChannels, player)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDGlobals.removeChannels_2(self.musicChannels, player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.songVolumes_pGDGlobals.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    player.stop_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    player.deallocate_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    player.close_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    sound.setPlayerP_1(NoPlayer.jget_NO_PLAYER())
    if jexc_pending[0] and JThrowable.pending != null: return

func musicPaused_1(index):
    var music = self.musicChannels.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((music != null) and music.paused)

func musicPlaying_1(index):
    var music = self.musicChannels.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((music != null) and (not music.paused)) and (music.player.getState_0() == Player.jget_STARTED()))

func soundPaused_1(index):
    var channel = self.soundChannels.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((channel != null) and channel.paused)

func soundStopped_1(index):
    var channel = self.soundChannels.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (channel == null):
        return true
    if channel.paused:
        return false
    var state = channel.player.getState_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((state == Player.jget_PREFETCHED()) or (state == Player.jget_CLOSED()))

func channelIndex_2(expression, argument):
    var objects = ["", argument]
    expression.processExtensionParams_4(objects, J.jnewarray(2, 0), J.jnewarray(2, 0), J.jnewarray(2, 0.0))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN98023 = expression.getReturnValue_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.d_intValue_0((jcN98023))

func channelList_2(channels, index):
    if ((index >= 0) and (index < J.jlen(channels))):
        return channels[index]
    if (index < 0):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Negative channel ") + J.jstr(index))))
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not self.extraChannels_pGDGlobals.containsKey_1(index))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN98352 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.extraChannels_pGDGlobals.put_2(index, jcN98352)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.extraChannels_pGDGlobals.get_1(index)

func stopSoundChannel_1(index):
    var channel = self.soundChannels.remove_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (channel != null):
        channel.player.stop_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func stopMusicChannel_1(index):
    var channel = self.musicChannels.remove_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (channel != null):
        channel.player.stop_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func pitch_1(channel):
    if (channel == null):
        return 1.0
    var control = channel.player.getControl_1("RateControl")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(control, "RateControl"):
        return (float(float((control).getRate_0())) / 100000.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return 1.0

static func applyPitch_2(player, pitch):
    var control = player.getControl_1("RateControl")
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.jinstanceof(control, "RateControl"):
        (control).setRate_1(J.jd2i(Math.round_1((Math.max_2(0.5, Math.min_2(4, pitch)) * 100000.0))))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func trackSound_3(index, player, volume):
    var jcN99407 = Channel.jnew(self).jinit_Channel_2(player, volume)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.soundChannels.put_2(index, jcN99407)
    if jexc_pending[0] and JThrowable.pending != null: return
    var pending = self.pendingSoundPositions_pGDGlobals.remove_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (pending != null):
        positionSound_4(index, pending[0], pending[1], pending[2])
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func trackMusic_3(index, player, volume):
    self.songVolumes_pGDGlobals.put_2(player, volume)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN99772 = Channel.jnew(self).jinit_Channel_2(player, volume)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.musicChannels.put_2(index, jcN99772)
    if jexc_pending[0] and JThrowable.pending != null: return
class Channel extends JObject:
    const jinterfaces_Channel = " "
    const jclassname_Channel = "org.allbinary.game.canvas.Channel"
    var jouter = null
    static func jnew(jo):
        var r = Channel.new()
        r.jouter = jo
        return r
    var player = null
    var volume = 0
    var volumeFraction = 0.0
    var paused = false
    var spatial = false
    var x = 0.0
    var y = 0.0
    var z = 0.0
    
    func jfields_Channel():
        return self
    
    func setVolume_1(volume):
        self.volume = volume
        if (not self.spatial):
            self.jouter.setPlaybackVolume_2(self.player, volume)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (self.x - self.jouter.listenerX_pGDGlobals)
        var dy = (self.y - self.jouter.listenerY_pGDGlobals)
        var dz = (self.z - self.jouter.listenerZ_pGDGlobals)
        var distance = Math.sqrt_1((((dx * dx) + (dy * dy)) + (dz * dz)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var horizontal = Math.hypot_2(dx, dz)
        if jexc_pending[0] and JThrowable.pending != null: return
        var pan = (float(0) if (horizontal == 0.0) else (float(dx) / horizontal))
        if jexc_pending[0] and JThrowable.pending != null: return
        var level = (float(((volume * self.jouter.masterVolume_pGDGlobals) * self.jouter.soundShare_pGDGlobals)) / ((10000.0 * Math.max_2(1, distance))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var angle = (float((((pan + 1.0)) * Math.PI_)) / 4.0)
        self.player.setVolume_2(J.jd2i(Math.round_1((level * Math.cos_1(angle)))), J.jd2i(Math.round_1((level * Math.sin_1(angle)))))
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func jinit_Channel_2(player, volume):
        super.jinit_JObject_0()
        self.jfields_Channel()
        self.player = player
        self.volume = volume
        return self

