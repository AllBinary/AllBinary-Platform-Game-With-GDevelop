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

using System;
using System.Linq;
using java.util;
using Control = javax.microedition.media.Control;
using RateControl = javax.microedition.media.control.RateControl;
using GDNode = org.allbinary.game.layout.GDNode;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using Player = javax.microedition.media.Player;
//using CompositeSound = org.allbinary.media.audio.CompositeSound;
using NoPlayer = org.allbinary.media.audio.NoPlayer;
using Sound = org.allbinary.media.audio.Sound;
using PlayerComposite = org.allbinary.media.audio.PlayerComposite;
using GroupFactory = org.allbinary.game.identification.GroupFactory;
using NullUtil = org.allbinary.logic.NullUtil;
using CommonStrings = org.allbinary.@string.CommonStrings;
using ArrayUtil = org.allbinary.util.ArrayUtil;

namespace org.allbinary.game.canvas;

public class GDGlobals
{
    private readonly HashMap<string, GDNode> extensionNodes = new HashMap<string, GDNode>();
    public virtual void registerExtensionNode(string name, GDNode node)
    {
        if (node != null) {
            this.extensionNodes.put(name, node);
        }
    }

    // throws Exception
    public virtual GDNode extensionNode(string name, object registry)
    {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name);
        }
        return ((GDNode) registry.GetType().getField(name).get(registry));
    }

    public readonly HashMap<string, string> implicitStructureStrings = new HashMap<string, string>();
    public int selectedLeaderboardIndex = 0;
    public string highScoresTitle = "";
    public string[] highScoresNameArray = new string[0];
    public long[] highScoresLongArray = new long[0];
    // Sound and music channels have separate identifiers and persist across scenes.
    public class Channel
    {
        private readonly GDGlobals outer;

        public readonly PlayerComposite player;
        public int volume;
        public double volumeFraction = 0.0;
        public bool paused = false;
        public bool spatial = false;
        public double x = 0.0;
        public double y = 0.0;
        public double z = 0.0;
        public virtual void setVolume(int volume)
        {
            this.volume = volume;
            if (!this.spatial) {
                this.outer.setPlaybackVolume(this.player, volume);
                return;
            }
            double dx = this.x - this.outer.listenerX;
            double dy = this.y - this.outer.listenerY;
            double dz = this.z - this.outer.listenerZ;
            double distance = Math.Sqrt(dx * dx + dy * dy + dz * dz);
            double horizontal = global::java.lang.JavaMath.hypot(dx, dz);
            double pan = (horizontal == 0.0 ? 0 : dx / horizontal);
            double level = JavaOps.div(volume * this.outer.masterVolumeField * this.outer.soundShare, (10000 * Math.Max(1, distance)));
            double angle = (pan + 1.0) * Math.PI / 4;
            this.player.setVolume(((int) global::java.lang.JavaMath.round(level * Math.Cos(angle))), ((int) global::java.lang.JavaMath.round(level * Math.Sin(angle))));
        }

        public Channel(GDGlobals outer, PlayerComposite player, int volume)
        {
            this.outer = outer;
            this.player = player;
            this.volume = volume;
        }

    }
    private double masterVolumeField = 100.0;
    private double listenerX = 0.0;
    private double listenerY = 0.0;
    private double listenerZ = 0.0;
    private readonly HashMap<int?, double[]> pendingSoundPositions = new HashMap<int?, double[]>();
    public virtual void positionSound(int index, double x, double y, double z)
    {
        Channel sound = this.soundChannels.get(index);
        if (sound == null) {
            this.pendingSoundPositions.put(index, new double[] { x, y, z });
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume(sound.volume);
    }

    public virtual void moveListener(double x, double y, double z)
    {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        foreach (Channel sound in this.soundChannels.values()) {
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        }
    }

    public virtual double masterVolume()
    {
        return this.masterVolumeField;
    }

    private int songShare = 100;
    private int soundShare = 100;
    private readonly HashMap<PlayerComposite, int?> songVolumes = new HashMap<PlayerComposite, int?>();
    public virtual void setPlaybackVolume(PlayerComposite player, int requested)
    {
        int share = (this.songVolumes.containsKey(player) ? this.songShare : this.soundShare);
        int level = ((int) global::java.lang.JavaMath.round(((double) requested) * this.masterVolumeField / 100.0 * ((double) share) / 100.0));
        player.setVolume(level, level);
    }

    public virtual void setSongVolume(PlayerComposite player, int requested)
    {
        this.songVolumes.put(player, requested);
        this.setPlaybackVolume(player, requested);
    }

    public virtual int songLevel(int requested)
    {
        return requested * this.songShare / 100;
    }

    public virtual void setVolumeShares(int songShare, int soundShare)
    {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        foreach (PlayerComposite player in this.songVolumes.keySet()) {
            this.setPlaybackVolume(player, ((int) this.songVolumes.get(player)));
        }
        foreach (Channel channel_swtLocal0 in this.soundChannels.values()) {
            channel_swtLocal0.setVolume(channel_swtLocal0.volume);
        }
        foreach (Channel channel_swtLocal1 in this.musicChannels.values()) {
            channel_swtLocal1.setVolume(channel_swtLocal1.volume);
        }
    }

    public virtual void setMasterVolume(double value)
    {
        this.masterVolumeField = Math.Max(0, Math.Min(100, value));
        foreach (Channel channel_swtLocal2 in this.soundChannels.values()) {
            channel_swtLocal2.setVolume(channel_swtLocal2.volume);
        }
        foreach (Channel channel_swtLocal3 in this.musicChannels.values()) {
            channel_swtLocal3.setVolume(channel_swtLocal3.volume);
        }
    }

    public readonly HashMap<int?, Channel> soundChannels = new HashMap<int?, Channel>();
    public readonly HashMap<int?, Channel> musicChannels = new HashMap<int?, Channel>();
    private readonly HashSet<Sound> loadedSounds = new HashSet<Sound>();
    private readonly HashMap<string, Sound> extensionSounds = new HashMap<string, Sound>();
    // throws Exception
    public virtual void playExtensionSound(string name)
    {
        this.playExtensionSound(name, 100);
    }

    // throws Exception
    public virtual void playExtensionSound(string name, int volume)
    {
        if (!name.endsWith(".wav") || name.Contains("/") || name.Contains("\\") || name.Contains("..")) {
            throw new ArgumentException("Expected a packaged WAV resource");
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, new GDExtensionSound(name));
        }
        PlayerComposite player = this.prepareAudio(this.extensionSounds.get(name));
        this.setPlaybackVolume(player, volume);
        player.start();
    }

    // throws Exception
    public virtual PlayerComposite prepareAudio(Sound sound)
    {
        this.loadedSounds.add(sound);
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
            sound.init();
        }
        return ((PlayerComposite) sound.getPlayerP());
    }

    // throws Exception
    public void includeLoadedAudio(BasicArrayList sounds)
    {
        for (int i = 0; i < sounds.size(); i++) {
            this.loadedSounds.add(((Sound) sounds.get(i)));
        }
    }

    // throws Exception
    public virtual void unloadAllAudio(BasicArrayList[] channels)
    {
        foreach (Sound sound in new HashSet<Sound>(this.loadedSounds)) {
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        foreach (BasicArrayList list in channels) {
            if (list != null) {
                list.clear();
            }
        }
    }

    private static void removeChannels(HashMap<int?, Channel> channels, Player player)
    {
        HashSet<int?> matching = new HashSet<int?>();
        foreach (int? index_swtLocal4 in channels.keySet()) {
            if (channels.get(index_swtLocal4).player == player) {
                matching.add(index_swtLocal4);
            }
        }
        foreach (int? index_swtLocal5 in matching) {
            channels.remove(index_swtLocal5);
        }
    }

    // throws Exception
    public virtual void unloadAudio(Sound sound)
    {
        this.loadedSounds.remove(sound);
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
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

    public virtual bool musicPaused(int index)
    {
        Channel music = this.musicChannels.get(index);
        return music != null && music.paused;
    }

    public virtual bool musicPlaying(int index)
    {
        Channel music = this.musicChannels.get(index);
        return music != null && !music.paused && music.player.getState() == Player.STARTED;
    }

    public virtual bool soundPaused(int index)
    {
        Channel channel = this.soundChannels.get(index);
        return channel != null && channel.paused;
    }

    public virtual bool soundStopped(int index)
    {
        Channel channel = this.soundChannels.get(index);
        if (channel == null) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        int state = channel.player.getState();
        return state == Player.PREFETCHED || state == Player.CLOSED;
    }

    private readonly HashMap<int?, BasicArrayList> extraChannels = new HashMap<int?, BasicArrayList>();
    public virtual int channelIndex(GDNode expression, string argument)
    {
        object[] objects = new object[] { "", argument };
        expression.processExtensionParams(objects, new int[2], new long[2], new float[2]);
        return global::java.lang.JavaNumber.intValue((((object) expression.getReturnValue())));
    }

    public virtual BasicArrayList channelList(BasicArrayList[] channels, int index)
    {
        if (index >= 0 && index < channels.Length) {
            return channels[index];
        }
        if (index < 0) {
            throw new ArgumentException("Negative channel " + index);
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, new BasicArrayListD());
        }
        return this.extraChannels.get(index);
    }

    // throws Exception
    public virtual void stopSoundChannel(int index)
    {
        Channel channel = this.soundChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }

    // throws Exception
    public virtual void stopMusicChannel(int index)
    {
        Channel channel = this.musicChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }

    public static double pitch(Channel channel)
    {
        if (channel == null) {
            return 1.0;
        }
        Control control = channel.player.getControl("RateControl");
        if (control is RateControl) {
            return (((RateControl) control)).getRate() / 100000.0;
        }
        return 1.0;
    }

    public static void applyPitch(PlayerComposite player, double pitch)
    {
        Control control = player.getControl("RateControl");
        if (control is RateControl) {
            (((RateControl) control)).setRate(((int) global::java.lang.JavaMath.round(Math.Max(0.5, Math.Min(4, pitch)) * 100000)));
        }
    }

    public virtual void trackSound(int index, PlayerComposite player, int volume)
    {
        this.soundChannels.put(index, new Channel(this, player, volume));
        double[] pending = this.pendingSoundPositions.remove(index);
        if (pending != null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }

    public virtual void trackMusic(int index, PlayerComposite player, int volume)
    {
        this.songVolumes.put(player, volume);
        this.musicChannels.put(index, new Channel(this, player, volume));
    }

    public readonly NullUtil nullUtil = NullUtil.getInstance();
    public readonly ArrayUtil arrayUtil = ArrayUtil.getInstance();
    public readonly GroupFactory groupFactory = GroupFactory.getInstance();
    public readonly CommonStrings commonStrings = CommonStrings.getInstance();
}

