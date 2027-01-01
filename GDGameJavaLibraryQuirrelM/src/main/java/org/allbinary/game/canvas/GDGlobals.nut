/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDGlobals <- class(::JObject) {
    static jclassname = "GDGlobals";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    extensionNodes = null;
    implicitStructureStrings = null;
    selectedLeaderboardIndex = 0;
    highScoresTitle = null;
    highScoresNameArray = null;
    highScoresLongArray = null;
    masterVolume = 0.0;
    listenerX = 0.0;
    listenerY = 0.0;
    listenerZ = 0.0;
    pendingSoundPositions = null;
    songShare = 0;
    soundShare = 0;
    songVolumes = null;
    soundChannels = null;
    musicChannels = null;
    loadedSounds = null;
    extensionSounds = null;
    extraChannels = null;
    nullUtil = null;
    arrayUtil = null;
    groupFactory = null;
    commonStrings = null;

    function initFields_GDGlobals() {
        this.extensionNodes = ::HashMap().jinit_HashMap_0();
        this.implicitStructureStrings = ::HashMap().jinit_HashMap_0();
        ;
        this.highScoresTitle = "";
        this.highScoresNameArray = ::jnewarray(0, null);
        this.highScoresLongArray = ::jnewarray(0, 0);
        this.masterVolume = 100.0;
        ;
        ;
        ;
        this.pendingSoundPositions = ::HashMap().jinit_HashMap_0();
        this.songShare = 100;
        this.soundShare = 100;
        this.songVolumes = ::HashMap().jinit_HashMap_0();
        this.soundChannels = ::HashMap().jinit_HashMap_0();
        this.musicChannels = ::HashMap().jinit_HashMap_0();
        this.loadedSounds = ::HashSet().jinit_HashSet_0();
        this.extensionSounds = ::HashMap().jinit_HashMap_0();
        this.extraChannels = ::HashMap().jinit_HashMap_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.groupFactory = ::GroupFactory.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_GDGlobals_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGlobals();
        return this;
    }
    

    function registerExtensionNode_2(name, node) {
        if ((node != null)) {
            this.extensionNodes.put_2(name, node);
        }
    }
    

    function extensionNode_2(name, registry) {
        if (this.extensionNodes.containsKey_1(name)) {
            return this.extensionNodes.get_1(name);
        }
        return ::jgetclass(registry).getField_1(name).get_1(registry);
    }
    

    function positionSound_4(index, x, y, z) {
        local sound = this.soundChannels.get_1(index);
        if ((sound == null)) {
            this.pendingSoundPositions.put_2(index, [x, y, z]);
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume_1(sound.volume);
    }
    

    function moveListener_3(x, y, z) {
        if ((((this.listenerX == x) && (this.listenerY == y)) && (this.listenerZ == z))) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        foreach (sound in ::jforeach(this.soundChannels.values_0())) {
            if (sound.spatial) {
                sound.setVolume_1(sound.volume);
            }
        }
    }
    

    function masterVolume_0() {
        return this.masterVolume;
    }
    

    function setPlaybackVolume_2(player, requested) {
        local share = (this.songVolumes.containsKey_1(player) ? this.songShare : this.soundShare);
        local level = ::jint(::Math.round_1((((((requested).tofloat() * this.masterVolume) / (100.0).tofloat()) * (share).tofloat()) / (100.0).tofloat())));
        player.setVolume_2(level, level);
    }
    

    function setSongVolume_2(player, requested) {
        this.songVolumes.put_2(player, requested);
        this.setPlaybackVolume_2(player, requested);
    }
    

    function songLevel_1(requested) {
        return (::jint(requested * this.songShare) / 100);
    }
    

    function setVolumeShares_2(songShare, soundShare) {
        if (((this.songShare == songShare) && (this.soundShare == soundShare))) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        foreach (player in ::jforeach(this.songVolumes.keySet_0())) {
            this.setPlaybackVolume_2(player, this.songVolumes.get_1(player));
        }
        foreach (channel in ::jforeach(this.soundChannels.values_0())) {
            channel.setVolume_1(channel.volume);
        }
        foreach (channel in ::jforeach(this.musicChannels.values_0())) {
            channel.setVolume_1(channel.volume);
        }
    }
    

    function setMasterVolume_1(value) {
        this.masterVolume = ::Math.max_2(0, ::Math.min_2(100, value));
        foreach (channel in ::jforeach(this.soundChannels.values_0())) {
            channel.setVolume_1(channel.volume);
        }
        foreach (channel in ::jforeach(this.musicChannels.values_0())) {
            channel.setVolume_1(channel.volume);
        }
    }
    

    function playExtensionSound_1(name) {
        this.playExtensionSound_2(name, 100);
    }
    

    function playExtensionSound_2(name, volume) {
        if ((((!::jcall(name, "endsWith_1", ".wav") || ::jcall(name, "contains_1", "/")) || ::jcall(name, "contains_1", "\\")) || ::jcall(name, "contains_1", ".."))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Expected a packaged WAV resource");
        }
        if (!this.extensionSounds.containsKey_1(name)) {
            this.extensionSounds.put_2(name, ::GDExtensionSound().jinit_GDExtensionSound_1(name));
        }
        local player = this.prepareAudio_1(this.extensionSounds.get_1(name));
        this.setPlaybackVolume_2(player, volume);
        player.start_0();
    }
    

    function prepareAudio_1(sound) {
        this.loadedSounds.add_1(sound);
        if ((sound.getPlayerP_0() == ::NoPlayer.staticGet_NO_PLAYER())) {
            sound.init_0();
        }
        return sound.getPlayerP_0();
    }
    

    function includeLoadedAudio_1(sounds) {
        for (local i = 0; (i < sounds.size_0()); i++) {
            this.loadedSounds.add_1(sounds.get_1(i));
        }
    }
    

    function unloadAllAudio_1(channels) {
        foreach (sound in ::jforeach(::HashSet().jinit_HashSet_1(this.loadedSounds))) {
            this.unloadAudio_1(sound);
        }
        this.musicChannels.clear_0();
        this.pendingSoundPositions.clear_0();
        this.soundChannels.clear_0();
        this.extraChannels.clear_0();
        foreach (list in ::jforeach(channels)) {
            if ((list != null)) {
                list.clear_0();
            }
        }
    }
    

    function removeChannels_2(channels, player) {
        local matching = ::HashSet().jinit_HashSet_0();
        foreach (index in ::jforeach(channels.keySet_0())) {
            if ((channels.get_1(index).player == player)) {
                matching.add_1(index);
            }
        }
        foreach (index in ::jforeach(matching)) {
            channels.remove_1(index);
        }
    }
    

    function unloadAudio_1(sound) {
        this.loadedSounds.remove_1(sound);
        if ((sound.getPlayerP_0() == ::NoPlayer.staticGet_NO_PLAYER())) {
            return;
        }
        local player = sound.getPlayerP_0();
        ::GDGlobals.removeChannels_2(this.soundChannels, player);
        ::GDGlobals.removeChannels_2(this.musicChannels, player);
        this.songVolumes.remove_1(player);
        player.stop_0();
        player.deallocate_0();
        player.close_0();
        sound.setPlayerP_1(::NoPlayer.staticGet_NO_PLAYER());
    }
    

    function musicPaused_1(index) {
        local music = this.musicChannels.get_1(index);
        return ((music != null) && music.paused);
    }
    

    function musicPlaying_1(index) {
        local music = this.musicChannels.get_1(index);
        return (((music != null) && !music.paused) && (music.player.getState_0() == ::Player.staticGet_STARTED()));
    }
    

    function soundPaused_1(index) {
        local channel = this.soundChannels.get_1(index);
        return ((channel != null) && channel.paused);
    }
    

    function soundStopped_1(index) {
        local channel = this.soundChannels.get_1(index);
        if ((channel == null)) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        local state = channel.player.getState_0();
        return ((state == ::Player.staticGet_PREFETCHED()) || (state == ::Player.staticGet_CLOSED()));
    }
    

    function channelIndex_2(expression, argument) {
        local objects = ["", argument];
        expression.processExtensionParams_4(objects, ::jnewarray(2, 0), ::jnewarray(2, 0), ::jnewarray(2, 0.0));
        return ::jcall((expression.getReturnValue_0()), "intValue_0");
    }
    

    function channelList_2(channels, index) {
        if (((index >= 0) && (index < channels.len()))) {
            return channels[index];
        }
        if ((index < 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Negative channel " + ::jstr(index)));
        }
        if (!this.extraChannels.containsKey_1(index)) {
            this.extraChannels.put_2(index, ::BasicArrayListD().jinit_BasicArrayListD_0());
        }
        return this.extraChannels.get_1(index);
    }
    

    function stopSoundChannel_1(index) {
        local channel = this.soundChannels.remove_1(index);
        if ((channel != null)) {
            channel.player.stop_0();
        }
    }
    

    function stopMusicChannel_1(index) {
        local channel = this.musicChannels.remove_1(index);
        if ((channel != null)) {
            channel.player.stop_0();
        }
    }
    

    function pitch_1(channel) {
        if ((channel == null)) {
            return 1.0;
        }
        local control = channel.player.getControl_1("RateControl");
        if (::jinstanceof(control, "RateControl")) {
            return ((((control).getRate_0()).tofloat()).tofloat() / 100000.0);
        }
        return 1.0;
    }
    

    function applyPitch_2(player, pitch) {
        local control = player.getControl_1("RateControl");
        if (::jinstanceof(control, "RateControl")) {
            (control).setRate_1(::jint(::Math.round_1((::Math.max_2(0.5, ::Math.min_2(4, pitch)) * 100000))));
        }
    }
    

    function trackSound_3(index, player, volume) {
        this.soundChannels.put_2(index, ::GDGlobals_Channel().jinit_GDGlobals_Channel_3(this, player, volume));
        local pending = this.pendingSoundPositions.remove_1(index);
        if ((pending != null)) {
            this.positionSound_4(index, pending[0], pending[1], pending[2]);
        }
    }
    

    function trackMusic_3(index, player, volume) {
        this.songVolumes.put_2(player, volume);
        this.musicChannels.put_2(index, ::GDGlobals_Channel().jinit_GDGlobals_Channel_3(this, player, volume));
    }
}

// Sound and music channels have separate identifiers and persist across scenes.
::GDGlobals_Channel <- class(::JObject) {
    static jclassname = "GDGlobals_Channel";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    player = null;
    volume = 0;
    volumeFraction = 0.0;
    paused = false;
    spatial = false;
    x = 0.0;
    y = 0.0;
    z = 0.0;

    function initFields_GDGlobals_Channel() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function setVolume_1(volume) {
            this.volume = volume;
            if (!this.spatial) {
                this.jouter.setPlaybackVolume_2(this.player, volume);
                return;
            }
            local dx = (this.x - this.jouter.listenerX);
            local dy = (this.y - this.jouter.listenerY);
            local dz = (this.z - this.jouter.listenerZ);
            local distance = ::Math.sqrt_1((((dx * dx) + (dy * dy)) + (dz * dz)));
            local horizontal = ::Math.hypot_2(dx, dz);
            local pan = ((horizontal == 0.0) ? 0 : (horizontal != 0 ? dx / horizontal : ::jfdiv(dx, horizontal)));
            local level = (((volume * this.jouter.masterVolume) * this.jouter.soundShare) / ((10000 * ::Math.max_2(1, distance))));
            local angle = ((((pan + 1.0)) * ::Math.staticGet_PI()) / (4.0).tofloat());
            this.player.setVolume_2(::jint(::Math.round_1((level * ::Math.cos_1(angle)))), ::jint(::Math.round_1((level * ::Math.sin_1(angle)))));
        }
        

        function jinit_GDGlobals_Channel_3(jouter, player, volume) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDGlobals_Channel();
            this.jouter = jouter;
            this.player = player;
            this.volume = volume;
            return this;
        }
}


