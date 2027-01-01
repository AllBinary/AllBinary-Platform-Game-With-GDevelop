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

class GDGlobals : JObjectBase
{
    HashMap@ extensionNodes_GDGlobals;
    HashMap@ implicitStructureStrings;
    int selectedLeaderboardIndex;
    string highScoresTitle;
    string[]@ highScoresNameArray;
    int64[]@ highScoresLongArray;
    double masterVolume_GDGlobals;
    double listenerX_GDGlobals;
    double listenerY_GDGlobals;
    double listenerZ_GDGlobals;
    HashMap@ pendingSoundPositions_GDGlobals;
    int songShare_GDGlobals;
    int soundShare_GDGlobals;
    HashMap@ songVolumes_GDGlobals;
    HashMap@ soundChannels;
    HashMap@ musicChannels;
    HashSet@ loadedSounds_GDGlobals;
    HashMap@ extensionSounds_GDGlobals;
    HashMap@ extraChannels_GDGlobals;
    NullUtil@ nullUtil;
    ArrayUtil@ arrayUtil;
    GroupFactory@ groupFactory;
    CommonStrings@ commonStrings;

    // Java field initializers run after the super constructor
    void jfields_GDGlobals()
    {
    @this.extensionNodes_GDGlobals = HashMap().jinit_HashMap();
    @this.implicitStructureStrings = HashMap().jinit_HashMap();
    
    this.highScoresTitle = "";
    @this.highScoresNameArray = array<string>(0);
    @this.highScoresLongArray = array<int64>(0);
    this.masterVolume_GDGlobals = 100.0;
    
    
    
    @this.pendingSoundPositions_GDGlobals = HashMap().jinit_HashMap();
    this.songShare_GDGlobals = 100;
    this.soundShare_GDGlobals = 100;
    @this.songVolumes_GDGlobals = HashMap().jinit_HashMap();
    @this.soundChannels = HashMap().jinit_HashMap();
    @this.musicChannels = HashMap().jinit_HashMap();
    @this.loadedSounds_GDGlobals = HashSet().jinit_HashSet();
    @this.extensionSounds_GDGlobals = HashMap().jinit_HashMap();
    @this.extraChannels_GDGlobals = HashMap().jinit_HashMap();
    @this.nullUtil = NullUtil::getInstance();
    @this.arrayUtil = ArrayUtil::getInstance();
    @this.groupFactory = GroupFactory::getInstance();
    @this.commonStrings = CommonStrings::getInstance();
    }

    GDGlobals@ jinit_GDGlobals()
    {
        this.jfields_GDGlobals();
        return this;
    }
    

    void registerExtensionNode(string name, GDNode@ node)
    {
        if (node !is null) {
            this.extensionNodes_GDGlobals.put(jbox(name), node);
        }
    }
    

    GDNode@ extensionNode(string name, JObject@ registry)
    {
        if (this.extensionNodes_GDGlobals.containsKey(jbox(name))) {
            return (cast<GDNode>(this.extensionNodes_GDGlobals.get(jbox(name))));
        }
        return cast<GDNode>(jclass_getField(jClassName(registry), name).get(registry));
    }
    

    void positionSound(int index, double x, double y, double z)
    {
        GDGlobals_Channel@ sound = cast<GDGlobals_Channel>(this.soundChannels.get(Integer::valueOf(index)));
        if (sound is null) {
            this.pendingSoundPositions_GDGlobals.put(Integer::valueOf(index), jbox(array<double> = {x, y, z}));
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume(sound.volume);
    }
    

    void moveListener(double x, double y, double z)
    {
        if (this.listenerX_GDGlobals == x && this.listenerY_GDGlobals == y && this.listenerZ_GDGlobals == z) {
            return;
        }
        this.listenerX_GDGlobals = x;
        this.listenerY_GDGlobals = y;
        this.listenerZ_GDGlobals = z;
        { Iterator@ jeach0 = this.soundChannels.values().iterator(); while (jeach0.hasNext()) {
            GDGlobals_Channel@ sound = cast<GDGlobals_Channel>(jeach0.next());
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        } }
    }
    

    double masterVolume()
    {
        return this.masterVolume_GDGlobals;
    }
    

    void setPlaybackVolume(PlayerComposite@ player, int requested)
    {
        int share = (this.songVolumes_GDGlobals.containsKey(player) ? this.songShare_GDGlobals : this.soundShare_GDGlobals);
        int level = int(Math::round(double(requested) * this.masterVolume_GDGlobals / 100.0 * double(share) / 100.0));
        player.setVolume(level, level);
    }
    

    void setSongVolume(PlayerComposite@ player, int requested)
    {
        this.songVolumes_GDGlobals.put(player, Integer::valueOf(requested));
        this.setPlaybackVolume(player, requested);
    }
    

    int songLevel(int requested)
    {
        return requested * this.songShare_GDGlobals / 100;
    }
    

    void setVolumeShares(int songShare, int soundShare)
    {
        if (this.songShare_GDGlobals == songShare && this.soundShare_GDGlobals == soundShare) {
            return;
        }
        this.songShare_GDGlobals = songShare;
        this.soundShare_GDGlobals = soundShare;
        { Iterator@ jeach1 = this.songVolumes_GDGlobals.keySet().iterator(); while (jeach1.hasNext()) {
            PlayerComposite@ player = cast<PlayerComposite>(jeach1.next());
            this.setPlaybackVolume(player, (cast<JInteger>(this.songVolumes_GDGlobals.get(player))).intValue());
        } }
        { Iterator@ jeach2 = this.soundChannels.values().iterator(); while (jeach2.hasNext()) {
            GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(jeach2.next());
            channel.setVolume(channel.volume);
        } }
        { Iterator@ jeach3 = this.musicChannels.values().iterator(); while (jeach3.hasNext()) {
            GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(jeach3.next());
            channel.setVolume(channel.volume);
        } }
    }
    

    void setMasterVolume(double value)
    {
        this.masterVolume_GDGlobals = Math::max(0, Math::min(100, value));
        { Iterator@ jeach4 = this.soundChannels.values().iterator(); while (jeach4.hasNext()) {
            GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(jeach4.next());
            channel.setVolume(channel.volume);
        } }
        { Iterator@ jeach5 = this.musicChannels.values().iterator(); while (jeach5.hasNext()) {
            GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(jeach5.next());
            channel.setVolume(channel.volume);
        } }
    }
    

    void playExtensionSound(string name)
    {
        this.playExtensionSound(name, 100);
    }
    

    void playExtensionSound(string name, int volume)
    {
        if (!String::endsWith(name, ".wav") || String::contains(name, "/") || String::contains(name, "\\") || String::contains(name, "..")) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Expected a packaged WAV resource"));
        }
        if (!this.extensionSounds_GDGlobals.containsKey(jbox(name))) {
            this.extensionSounds_GDGlobals.put(jbox(name), GDExtensionSound().jinit_GDExtensionSound(name));
        }
        PlayerComposite@ player = this.prepareAudio(cast<Sound>(this.extensionSounds_GDGlobals.get(jbox(name))));
        this.setPlaybackVolume(player, volume);
        player.start();
    }
    

    PlayerComposite@ prepareAudio(Sound@ sound)
    {
        this.loadedSounds_GDGlobals.add(sound);
        if (sound.getPlayerP() is NoPlayer::NO_PLAYER) {
            sound.init();
        }
        return cast<PlayerComposite>(sound.getPlayerP());
    }
    

    void includeLoadedAudio(BasicArrayList@ sounds)
    {
        for (int i = 0; i < sounds.size(); i++) {
            this.loadedSounds_GDGlobals.add(cast<Sound>(sounds.get(i)));
        }
    }
    

    void unloadAllAudio(BasicArrayList@[]@ channels)
    {
        { Iterator@ jeach6 = HashSet().jinit_HashSet(this.loadedSounds_GDGlobals).iterator(); while (jeach6.hasNext()) {
            Sound@ sound = cast<Sound>(jeach6.next());
            this.unloadAudio(sound);
        } }
        this.musicChannels.clear();
        this.pendingSoundPositions_GDGlobals.clear();
        this.soundChannels.clear();
        this.extraChannels_GDGlobals.clear();
        { auto@ jeach7 = channels; for (uint jindex7 = 0; jindex7 < jeach7.length(); jindex7++) {
            BasicArrayList@ list = jeach7[jindex7];
            if (list !is null) {
                list.clear();
            }
        } }
    }
    

    void unloadAudio(Sound@ sound)
    {
        this.loadedSounds_GDGlobals.remove(sound);
        if (sound.getPlayerP() is NoPlayer::NO_PLAYER) {
            return;
        }
        Player@ player = sound.getPlayerP();
        GDGlobals::removeChannels(this.soundChannels, player);
        GDGlobals::removeChannels(this.musicChannels, player);
        this.songVolumes_GDGlobals.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer::NO_PLAYER);
    }
    

    bool musicPaused(int index)
    {
        GDGlobals_Channel@ music = cast<GDGlobals_Channel>(this.musicChannels.get(Integer::valueOf(index)));
        return music !is null && music.paused;
    }
    

    bool musicPlaying(int index)
    {
        GDGlobals_Channel@ music = cast<GDGlobals_Channel>(this.musicChannels.get(Integer::valueOf(index)));
        return music !is null && !music.paused && music.player.getState() == Player::STARTED;
    }
    

    bool soundPaused(int index)
    {
        GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(this.soundChannels.get(Integer::valueOf(index)));
        return channel !is null && channel.paused;
    }
    

    bool soundStopped(int index)
    {
        GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(this.soundChannels.get(Integer::valueOf(index)));
        if (channel is null) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        int state = channel.player.getState();
        return state == Player::PREFETCHED || state == Player::CLOSED;
    }
    

    int channelIndex(GDNode@ expression, string argument)
    {
        JObject@[]@ objects = array<JObject@> = {jbox(""), jbox(argument)};
        expression.processExtensionParams(objects, array<int>(2), array<int64>(2), array<float>(2));
        return (cast<Number>(expression.getReturnValue())).intValue();
    }
    

    BasicArrayList@ channelList(BasicArrayList@[]@ channels, int index)
    {
        if (index >= 0 && index < int(channels.length())) {
            return channels[index];
        }
        if (index < 0) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Negative channel " + jstr(index)));
        }
        if (!this.extraChannels_GDGlobals.containsKey(Integer::valueOf(index))) {
            auto jo2 = Integer::valueOf(index); this.extraChannels_GDGlobals.put(jo2, BasicArrayListD().jinit_BasicArrayListD());
        }
        return (cast<BasicArrayList>(this.extraChannels_GDGlobals.get(Integer::valueOf(index))));
    }
    

    void stopSoundChannel(int index)
    {
        GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(this.soundChannels.remove(Integer::valueOf(index)));
        if (channel !is null) {
            channel.player.stop();
        }
    }
    

    void stopMusicChannel(int index)
    {
        GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(this.musicChannels.remove(Integer::valueOf(index)));
        if (channel !is null) {
            channel.player.stop();
        }
    }
    

    void trackSound(int index, PlayerComposite@ player, int volume)
    {
        this.soundChannels.put(Integer::valueOf(index), GDGlobals_Channel().jinit_GDGlobals_Channel(this, player, volume));
        double[]@ pending = jarrayOf_Double(this.pendingSoundPositions_GDGlobals.remove(Integer::valueOf(index)));
        if (pending !is null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }
    

    void trackMusic(int index, PlayerComposite@ player, int volume)
    {
        this.songVolumes_GDGlobals.put(player, Integer::valueOf(volume));
        this.musicChannels.put(Integer::valueOf(index), GDGlobals_Channel().jinit_GDGlobals_Channel(this, player, volume));
    }
}

namespace GDGlobals
{
    

    void removeChannels(HashMap@ channels, Player@ player)
    {
        HashSet@ matching = HashSet().jinit_HashSet();
        { Iterator@ jeach8 = channels.keySet().iterator(); while (jeach8.hasNext()) {
            JInteger@ index = cast<JInteger>(jeach8.next());
            if ((cast<GDGlobals_Channel>(channels.get(index))).player is player) {
                matching.add(index);
            }
        } }
        { Iterator@ jeach9 = matching.iterator(); while (jeach9.hasNext()) {
            JInteger@ index = cast<JInteger>(jeach9.next());
            channels.remove(index);
        } }
    }
    

    double pitch(GDGlobals_Channel@ channel)
    {
        if (channel is null) {
            return 1.0;
        }
        Control@ control = channel.player.getControl("RateControl");
        if ((cast<RateControl>(control) !is null)) {
            return double((cast<RateControl>(control)).getRate()) / 100000.0;
        }
        return 1.0;
    }
    

    void applyPitch(PlayerComposite@ player, double pitch)
    {
        Control@ control = player.getControl("RateControl");
        if ((cast<RateControl>(control) !is null)) {
            (cast<RateControl>(control)).setRate(int(Math::round(Math::max(0.5, Math::min(4, pitch)) * 100000)));
        }
    }
}

// Sound and music channels have separate identifiers and persist across scenes.
class GDGlobals_Channel : JObjectBase
{
    GDGlobals@ jouter_GDGlobals_Channel;
    PlayerComposite@ player;
    int volume;
    double volumeFraction;
    bool paused;
    bool spatial;
    double x;
    double y;
    double z;
        

        void setVolume(int volume)
        {
            this.volume = volume;
            if (!this.spatial) {
                this.jouter_GDGlobals_Channel.setPlaybackVolume(this.player, volume);
                return;
            }
            double dx = this.x - this.jouter_GDGlobals_Channel.listenerX_GDGlobals;
            double dy = this.y - this.jouter_GDGlobals_Channel.listenerY_GDGlobals;
            double dz = this.z - this.jouter_GDGlobals_Channel.listenerZ_GDGlobals;
            double distance = Math::sqrt(dx * dx + dy * dy + dz * dz);
            double horizontal = Math::hypot(dx, dz);
            double pan = (horizontal == 0.0 ? 0 : (horizontal == 0 ? jdiv(horizontal, dx) : dx / horizontal));
            double level = jdiv((10000 * Math::max(1, distance)), volume * this.jouter_GDGlobals_Channel.masterVolume_GDGlobals * this.jouter_GDGlobals_Channel.soundShare_GDGlobals);
            double angle = (pan + 1.0) * Math::PI / 4.0;
            auto jo1 = int(Math::round(level * Math::cos(angle))); this.player.setVolume(jo1, int(Math::round(level * Math::sin(angle))));
        }
        

        GDGlobals_Channel@ jinit_GDGlobals_Channel(GDGlobals@ jouter, PlayerComposite@ player, int volume)
        {
            @this.jouter_GDGlobals_Channel = jouter;
            @this.player = player;
            this.volume = volume;
            return this;
        }
}

