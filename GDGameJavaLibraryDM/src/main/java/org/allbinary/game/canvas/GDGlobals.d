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
module org_allbinary_game_canvas_GDGlobals;

import jall;
static import java_util_HashMap;
static import java_util_HashSet;
static import javax_microedition_media_Control;
static import javax_microedition_media_control_RateControl;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import javax_microedition_media_Player;
static import org_allbinary_media_audio_NoPlayer;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_PlayerComposite;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ArrayUtil;
static import org_allbinary_game_canvas_GDExtensionSound;

class GDGlobals : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias HashSet = java_util_HashSet.HashSet;
    alias Control = javax_microedition_media_Control.Control;
    alias RateControl = javax_microedition_media_control_RateControl.RateControl;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Player = javax_microedition_media_Player.Player;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias PlayerComposite = org_allbinary_media_audio_PlayerComposite.PlayerComposite;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ArrayUtil = org_allbinary_util_ArrayUtil.ArrayUtil;
    alias GDExtensionSound = org_allbinary_game_canvas_GDExtensionSound.GDExtensionSound;
    private HashMap extensionNodes; alias extensionNodes_jfield = extensionNodes;
    HashMap implicitStructureStrings; alias implicitStructureStrings_jfield = implicitStructureStrings;
    int selectedLeaderboardIndex; alias selectedLeaderboardIndex_jfield = selectedLeaderboardIndex;
    string highScoresTitle = ""; alias highScoresTitle_jfield = highScoresTitle;
    string[] highScoresNameArray; alias highScoresNameArray_jfield = highScoresNameArray;
    long[] highScoresLongArray; alias highScoresLongArray_jfield = highScoresLongArray;
    private double masterVolume_jfield = 100.0;
    private double listenerX = 0; alias listenerX_jfield = listenerX;
    private double listenerY = 0; alias listenerY_jfield = listenerY;
    private double listenerZ = 0; alias listenerZ_jfield = listenerZ;
    private HashMap pendingSoundPositions; alias pendingSoundPositions_jfield = pendingSoundPositions;
    private int songShare = 100; alias songShare_jfield = songShare;
    private int soundShare = 100; alias soundShare_jfield = soundShare;
    private HashMap songVolumes; alias songVolumes_jfield = songVolumes;
    HashMap soundChannels; alias soundChannels_jfield = soundChannels;
    HashMap musicChannels; alias musicChannels_jfield = musicChannels;
    private HashSet loadedSounds; alias loadedSounds_jfield = loadedSounds;
    private HashMap extensionSounds; alias extensionSounds_jfield = extensionSounds;
    private HashMap extraChannels; alias extraChannels_jfield = extraChannels;
    NullUtil nullUtil; alias nullUtil_jfield = nullUtil;
    ArrayUtil arrayUtil; alias arrayUtil_jfield = arrayUtil;
    GroupFactory groupFactory; alias groupFactory_jfield = groupFactory;
    CommonStrings commonStrings; alias commonStrings_jfield = commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGlobals()
{
    this.extensionNodes = new HashMap();
    this.implicitStructureStrings = new HashMap();
    this.highScoresNameArray = jnewArray!(string[])(0);
    this.highScoresLongArray = jnewArray!(long[])(0);
    this.pendingSoundPositions = new HashMap();
    this.songVolumes = new HashMap();
    this.soundChannels = new HashMap();
    this.musicChannels = new HashMap();
    this.loadedSounds = new HashSet();
    this.extensionSounds = new HashMap();
    this.extraChannels = new HashMap();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_GDGlobals();
}
    

    void registerExtensionNode(string name, GDNode node)
    {
        if (node !is null) {
            this.extensionNodes.put(jbox(name), node);
        }
    }
    

    GDNode extensionNode(string name, JObject registry)
    {
        if (this.extensionNodes.containsKey(jbox(name))) {
            return (jcast!(GDNode)(this.extensionNodes.get(jbox(name))));
        }
        return jcast!(GDNode)(jclassName(registry).getField(name).get(registry));
    }
    

    void positionSound(int index, double x, double y, double z)
    {
        GDGlobals.Channel sound = jcast!(GDGlobals.Channel)(this.soundChannels.get(jboxAny(Integer.valueOf(index))));
        if (sound is null) {
            this.pendingSoundPositions.put(Integer.valueOf(index), jboxAny(jtyped(cast(double[])[x, y, z])));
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
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        foreach (GDGlobals.Channel sound; jiterableOf!(GDGlobals.Channel)(this.soundChannels.values())) {
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        }
    }
    

    double masterVolume()
    {
        return this.masterVolume_jfield;
    }
    

    void setPlaybackVolume(PlayerComposite player, int requested)
    {
        int share = (this.songVolumes.containsKey(player) ? this.songShare : this.soundShare);
        int level = jprim!(int)(Math.round(cast(double) (requested) * this.masterVolume_jfield / 100.0 * cast(double) (share) / 100.0));
        player.setVolume(level, level);
    }
    

    void setSongVolume(PlayerComposite player, int requested)
    {
        this.songVolumes.put(player, Integer.valueOf(requested));
        this.setPlaybackVolume(player, requested);
    }
    

    int songLevel(int requested)
    {
        return requested * this.songShare / 100;
    }
    

    void setVolumeShares(int songShare, int soundShare)
    {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        foreach (PlayerComposite player; jiterableOf!(PlayerComposite)(this.songVolumes.keySet())) {
            this.setPlaybackVolume(player, (jcast!(Integer)(this.songVolumes.get(player))).intValue());
        }
        foreach (GDGlobals.Channel channel; jiterableOf!(GDGlobals.Channel)(this.soundChannels.values())) {
            channel.setVolume(channel.volume);
        }
        foreach (GDGlobals.Channel channel; jiterableOf!(GDGlobals.Channel)(this.musicChannels.values())) {
            channel.setVolume(channel.volume);
        }
    }
    

    void setMasterVolume(double value)
    {
        this.masterVolume_jfield = cast(double) (Math.max(0, Math.min(100, value)));
        foreach (GDGlobals.Channel channel; jiterableOf!(GDGlobals.Channel)(this.soundChannels.values())) {
            channel.setVolume(channel.volume);
        }
        foreach (GDGlobals.Channel channel; jiterableOf!(GDGlobals.Channel)(this.musicChannels.values())) {
            channel.setVolume(channel.volume);
        }
    }
    

    void playExtensionSound(string name)
    {
        this.playExtensionSound(name, 100);
    }
    

    void playExtensionSound(string name, int volume)
    {
        if (!jstring_endsWith(name, ".wav") || jstring_contains(name, "/") || jstring_contains(name, "\\") || jstring_contains(name, "..")) {
            throw jthrowable(new JIllegalArgumentException("Expected a packaged WAV resource"));
        }
        if (!this.extensionSounds.containsKey(jbox(name))) {
            this.extensionSounds.put(jbox(name), new GDExtensionSound(name));
        }
        PlayerComposite player = this.prepareAudio(jcast!(Sound)(this.extensionSounds.get(jbox(name))));
        this.setPlaybackVolume(player, volume);
        player.start();
    }
    

    PlayerComposite prepareAudio(Sound sound)
    {
        this.loadedSounds.add(sound);
        if (sound.getPlayerP() is NoPlayer.NO_PLAYER) {
            sound.init_();
        }
        return jcast!(PlayerComposite)(sound.getPlayerP());
    }
    

    final void includeLoadedAudio(BasicArrayList sounds)
    {
        for (int i = 0; i < sounds.size(); i++) {
            this.loadedSounds.add(jcast!(Sound)(sounds.get(i)));
        }
    }
    

    void unloadAllAudio(BasicArrayList[] channels)
    {
        foreach (Sound sound; jiterableOf!(Sound)(new HashSet(this.loadedSounds))) {
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        foreach (BasicArrayList list; channels) {
            if (list !is null) {
                list.clear();
            }
        }
    }
    

    static void removeChannels(HashMap channels, Player player)
    {
        HashSet matching = new HashSet();
        foreach (Integer index; jiterableOf!(Integer)(channels.keySet())) {
            if ((jcast!(GDGlobals.Channel)(channels.get(index))).player is player) {
                matching.add(index);
            }
        }
        foreach (Integer index; jiterableOf!(Integer)(matching)) {
            channels.remove(index);
        }
    }
    

    void unloadAudio(Sound sound)
    {
        this.loadedSounds.remove(sound);
        if (sound.getPlayerP() is NoPlayer.NO_PLAYER) {
            return;
        }
        Player player = sound.getPlayerP();
        GDGlobals.removeChannels(this.soundChannels, player);
        GDGlobals.removeChannels(this.musicChannels, player);
        this.songVolumes.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }
    

    bool musicPaused(int index)
    {
        GDGlobals.Channel music = jcast!(GDGlobals.Channel)(this.musicChannels.get(jboxAny(Integer.valueOf(index))));
        return music !is null && music.paused;
    }
    

    bool musicPlaying(int index)
    {
        GDGlobals.Channel music = jcast!(GDGlobals.Channel)(this.musicChannels.get(jboxAny(Integer.valueOf(index))));
        return music !is null && !music.paused && music.player.getState() == Player.STARTED;
    }
    

    bool soundPaused(int index)
    {
        GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(this.soundChannels.get(jboxAny(Integer.valueOf(index))));
        return channel !is null && channel.paused;
    }
    

    bool soundStopped(int index)
    {
        GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(this.soundChannels.get(jboxAny(Integer.valueOf(index))));
        if (channel is null) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        int state = channel.player.getState();
        return state == Player.PREFETCHED || state == Player.CLOSED;
    }
    

    int channelIndex(GDNode expression, string argument)
    {
        JObject[] objects = jobjects("", argument);
        expression.processExtensionParams(objects, new int[](2), new long[](2), jnewArray!(float[])(2));
        return (jcast!(Number)(expression.getReturnValue())).intValue();
    }
    

    BasicArrayList channelList(BasicArrayList[] channels, int index)
    {
        if (index >= 0 && index < cast(int) channels.length) {
            return channels[index];
        }
        if (index < 0) {
            throw jthrowable(new JIllegalArgumentException("Negative channel " ~ jstr(index)));
        }
        if (!this.extraChannels.containsKey(jboxAny(Integer.valueOf(index)))) {
            this.extraChannels.put(Integer.valueOf(index), new BasicArrayListD());
        }
        return (jcast!(BasicArrayList)(this.extraChannels.get(jboxAny(Integer.valueOf(index)))));
    }
    

    void stopSoundChannel(int index)
    {
        GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(this.soundChannels.remove(jboxAny(Integer.valueOf(index))));
        if (channel !is null) {
            channel.player.stop();
        }
    }
    

    void stopMusicChannel(int index)
    {
        GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(this.musicChannels.remove(jboxAny(Integer.valueOf(index))));
        if (channel !is null) {
            channel.player.stop();
        }
    }
    

    static double pitch(GDGlobals.Channel channel)
    {
        if (channel is null) {
            return 1.0;
        }
        Control control = channel.player.getControl("RateControl");
        if ((jcast!(RateControl)(control) !is null)) {
            return cast(double) ((jcast!(RateControl)(control)).getRate()) / 100000.0;
        }
        return 1.0;
    }
    

    static void applyPitch(PlayerComposite player, double pitch)
    {
        Control control = player.getControl("RateControl");
        if ((jcast!(RateControl)(control) !is null)) {
            (jcast!(RateControl)(control)).setRate(jprim!(int)(Math.round(Math.max(0.5, Math.min(4, pitch)) * 100000)));
        }
    }
    

    void trackSound(int index, PlayerComposite player, int volume)
    {
        this.soundChannels.put(Integer.valueOf(index), new GDGlobals.Channel(player, volume));
        double[] pending = jarrayOf!(double[])(this.pendingSoundPositions.remove(jboxAny(Integer.valueOf(index))));
        if (pending !is null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }
    

    void trackMusic(int index, PlayerComposite player, int volume)
    {
        this.songVolumes.put(player, Integer.valueOf(volume));
        this.musicChannels.put(Integer.valueOf(index), new GDGlobals.Channel(player, volume));
    }

    //Sound and music channels have separate identifiers and persist across scenes.
    final class Channel : JObjectBase
    {
        PlayerComposite player; alias player_jfield = player;
        int volume; alias volume_jfield = volume;
        double volumeFraction = 0; alias volumeFraction_jfield = volumeFraction;
        bool paused; alias paused_jfield = paused;
        bool spatial; alias spatial_jfield = spatial;
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double z = 0; alias z_jfield = z;
        

        void setVolume(int volume)
        {
            this.volume = volume;
            if (!this.spatial) {
                this.outer.setPlaybackVolume(this.player, volume);
                return;
            }
            double dx = this.x - this.outer.listenerX;
            double dy = this.y - this.outer.listenerY;
            double dz = this.z - this.outer.listenerZ;
            double distance = Math.sqrt(dx * dx + dy * dy + dz * dz);
            double horizontal = Math.hypot(dx, dz);
            double pan = (horizontal == 0.0 ? 0 : dx / horizontal);
            double level = jdiv(volume * this.outer.masterVolume_jfield * this.outer.soundShare, (10000 * Math.max(1, distance)));
            double angle = (pan + 1.0) * Math.PI / 4.0;
            this.player.setVolume(jprim!(int)(Math.round(level * Math.cos(angle))), jprim!(int)(Math.round(level * Math.sin(angle))));
        }
        

        this(PlayerComposite player, int volume)
        {
            this.player = player;
            this.volume = volume;
        }
    }
}

