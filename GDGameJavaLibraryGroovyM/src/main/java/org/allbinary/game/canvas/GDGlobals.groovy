/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.HashMap;
import java.util.HashSet;
import javax.microedition.media.Control;
import javax.microedition.media.control.RateControl;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import javax.microedition.media.Player;
import org.allbinary.media.audio.CompositeSound;
import org.allbinary.media.audio.NoPlayer;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.logic.NullUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ArrayUtil;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDGlobals {
    private final HashMap<String, GDNode> extensionNodes = new HashMap<String, GDNode>();

    public void registerExtensionNode(final String name, final GDNode node) {
        if (node != null) {
            this.extensionNodes.put(name, node);
        }
    }

    @groovy.transform.PackageScope GDNode extensionNode(final String name, final Object registry) throws Exception {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name);
        }
        // Older generated projects expose the functions as public fields.
        return ((GDNode) registry.getClass().getField(name).get(registry));
    }

    @groovy.transform.PackageScope final HashMap<String, String> implicitStructureStrings = new HashMap<String, String>();

    public int selectedLeaderboardIndex;

    public String highScoresTitle = '';

    public String[] highScoresNameArray = new String[0];

    public long[] highScoresLongArray = new long[0];

    // Sound and music channels have separate identifiers and persist across scenes.
    final class Channel {
        @groovy.transform.PackageScope final PlayerComposite player;

        @groovy.transform.PackageScope int volume;

        @groovy.transform.PackageScope double volumeFraction;

        @groovy.transform.PackageScope boolean paused;

        @groovy.transform.PackageScope boolean spatial;

        @groovy.transform.PackageScope double x;

        @groovy.transform.PackageScope double y;

        @groovy.transform.PackageScope double z;

        @groovy.transform.PackageScope void setVolume(final int volume) {
            this.@volume = volume;
            if (!this.spatial) {
                GDGlobals.this.setPlaybackVolume(this.player, volume);
                return;
            }
            final double dx = this.x - GDGlobals.this.listenerX;
            final double dy = this.y - GDGlobals.this.listenerY;
            final double dz = this.z - GDGlobals.this.listenerZ;
            final double distance = Math.sqrt(dx * dx + dy * dy + dz * dz);
            final double horizontal = Math.hypot(dx, dz);
            final double pan = horizontal == 0 ? 0 : dx / horizontal;
            final double level = volume * GDGlobals.this.masterVolume * GDGlobals.this.soundShare / (10000 * Math.max(1, distance));
            final double angle = (pan + 1) * Math.PI / 4;
            this.player.setVolume(((int) Math.round(level * Math.cos(angle))), ((int) Math.round(level * Math.sin(angle))));
        }

        Channel(final PlayerComposite player, final int volume) {
            this.@player = player;
            this.@volume = volume;
        }

    }

    private double masterVolume = 100;

    private double listenerX;

    private double listenerY;

    private double listenerZ;

    // SceneJustBegins may position a channel before the first frame starts its sound.
    private final HashMap<Integer, double[]> pendingSoundPositions = new HashMap<Integer, double[]>();

    public void positionSound(final int index, final double x, final double y, final double z) {
        final Channel sound = this.soundChannels.get(index);
        if (sound == null) {
            this.pendingSoundPositions.put(index, new double[] {x, y, z});
            return;
        }
        sound.@spatial = true;
        sound.@x = x;
        sound.@y = y;
        sound.@z = z;
        sound.setVolume(sound.@volume);
    }

    public void moveListener(final double x, final double y, final double z) {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.@listenerX = x;
        this.@listenerY = y;
        this.@listenerZ = z;
        for (final Channel sound : this.soundChannels.values()) {
            if (sound.@spatial) {
                sound.setVolume(sound.@volume);
            }
        }
    }

    public double masterVolume() {
        return this.masterVolume;
    }

    //Percent that the player of the game chose for the songs and for everything else
    private int songShare = 100;

    private int soundShare = 100;

    //The volume that the game asked for with each song
    private final HashMap<PlayerComposite, Integer> songVolumes = new HashMap<PlayerComposite, Integer>();

    public void setPlaybackVolume(final PlayerComposite player, final int requested) {
        final int share = this.songVolumes.containsKey(player) ? this.songShare : this.soundShare;
        final int level = ((int) Math.round(requested * this.masterVolume / 100 * share / 100));
        player.setVolume(level, level);
    }

    public void setSongVolume(final PlayerComposite player, final int requested) {
        this.songVolumes.put(player, requested);
        this.setPlaybackVolume(player, requested);
    }

    // Some platforms play a song with the volume it was started with.
    public int songLevel(final int requested) {
        return Math.divideExact(requested * this.songShare, 100);
    }

    public void setVolumeShares(final int songShare, final int soundShare) {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.@songShare = songShare;
        this.@soundShare = soundShare;
        for (final PlayerComposite player : this.songVolumes.keySet()) {
            this.setPlaybackVolume(player, this.songVolumes.get(player));
        }
        for (final Channel channel : this.soundChannels.values()) {
            channel.setVolume(channel.@volume);
        }
        for (final Channel channel : this.musicChannels.values()) {
            channel.setVolume(channel.@volume);
        }
    }

    public void setMasterVolume(final double value) {
        this.@masterVolume = Math.max(0, Math.min(100, value));
        for (final Channel channel : this.soundChannels.values()) {
            channel.setVolume(channel.@volume);
        }
        for (final Channel channel : this.musicChannels.values()) {
            channel.setVolume(channel.@volume);
        }
    }

    @groovy.transform.PackageScope final HashMap<Integer, Channel> soundChannels = new HashMap<Integer, Channel>();

    @groovy.transform.PackageScope final HashMap<Integer, Channel> musicChannels = new HashMap<Integer, Channel>();

    private final HashSet<Sound> loadedSounds = new HashSet<Sound>();

    private final HashMap<String, Sound> extensionSounds = new HashMap<String, Sound>();

    @groovy.transform.PackageScope void playExtensionSound(final String name) throws Exception {
        this.playExtensionSound(name, 100);
    }

    public void playExtensionSound(final String name, final int volume) throws Exception {
        if (!name.endsWith('.wav') || name.contains('/') || name.contains('\\') || name.contains('..')) {
            throw new IllegalArgumentException('Expected a packaged WAV resource');
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, new GDExtensionSound(name));
        }
        final PlayerComposite player = this.prepareAudio(this.extensionSounds.get(name));
        this.setPlaybackVolume(player, volume);
        player.start();
    }

    public PlayerComposite prepareAudio(final Sound sound) throws Exception {
        this.loadedSounds.add(sound);
        if (sound.getPlayerP() === NoPlayer.NO_PLAYER) {
            sound.init();
        }
        return ((PlayerComposite) sound.getPlayerP());
    }

    protected final void includeLoadedAudio(final BasicArrayList sounds) throws Exception {
        for (int i = 0; i < sounds.size(); i++) {
            this.loadedSounds.add(((Sound) sounds.get(i)));
        }
    }

    public void unloadAllAudio(final BasicArrayList[] channels) throws Exception {
        for (final Sound sound : new HashSet<Sound>(this.loadedSounds)) {
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        for (final BasicArrayList list : channels) {
            if (list != null) {
                list.clear();
            }
        }
    }

    private static void removeChannels(final HashMap<Integer, Channel> channels, final Player player) {
        // Remove matching keys from the map itself after iteration.
        final HashSet<Integer> matching = new HashSet<Integer>();
        for (final Integer index : channels.keySet()) {
            if (channels.get(index).@player === player) {
                matching.add(index);
            }
        }
        for (final Integer index : matching) {
            channels.remove(index);
        }
    }

    public void unloadAudio(final Sound sound) throws Exception {
        this.loadedSounds.remove(sound);
        if (sound.getPlayerP() === NoPlayer.NO_PLAYER) {
            return;
        }
        final Player player = sound.getPlayerP();
        GDGlobals.removeChannels(this.soundChannels, player);
        GDGlobals.removeChannels(this.musicChannels, player);
        this.songVolumes.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }

    public boolean musicPaused(final int index) {
        final Channel music = this.musicChannels.get(index);
        return music != null && music.@paused;
    }

    public boolean musicPlaying(final int index) {
        final Channel music = this.musicChannels.get(index);
        return music != null && !music.@paused && music.@player.getState() == Player.STARTED;
    }

    public boolean soundPaused(final int index) {
        final Channel channel = this.soundChannels.get(index);
        return channel != null && channel.@paused;
    }

    public boolean soundStopped(final int index) {
        final Channel channel = this.soundChannels.get(index);
        if (channel == null) {
            return true;
        }
        if (channel.@paused) {
            return false;
        }
        final int state = channel.@player.getState();
        // An asynchronous start may still be waiting on the audio worker.
        return state == Player.PREFETCHED || state == Player.CLOSED;
    }

    private final HashMap<Integer, BasicArrayList> extraChannels = new HashMap<Integer, BasicArrayList>();

    public int channelIndex(final GDNode expression, final String argument) {
        final Object[] objects = new Object[] {'', argument};
        expression.processExtensionParams(objects, new int[2], new long[2], new float[2]);
        return (((Number) expression.getReturnValue())).intValue();
    }

    public BasicArrayList channelList(final BasicArrayList[] channels, final int index) {
        if (index >= 0 && index < channels.length) {
            return channels[index];
        }
        if (index < 0) {
            throw new IllegalArgumentException('Negative channel ' + index);
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, new BasicArrayListD());
        }
        return this.extraChannels.get(index);
    }

    public void stopSoundChannel(final int index) throws Exception {
        final Channel channel = this.soundChannels.remove(index);
        if (channel != null) {
            channel.@player.stop();
        }
    }

    public void stopMusicChannel(final int index) throws Exception {
        final Channel channel = this.musicChannels.remove(index);
        if (channel != null) {
            channel.@player.stop();
        }
    }

    public static double pitch(final Channel channel) {
        if (channel == null) {
            return 1;
        }
        final Control control = channel.@player.getControl('RateControl');
        if (control instanceof RateControl) {
            return (((RateControl) control)).getRate() / 100000.0d;
        }
        return 1;
    }

    public static void applyPitch(final PlayerComposite player, final double pitch) {
        final Control control = player.getControl('RateControl');
        if (control instanceof RateControl) {
            (((RateControl) control)).setRate(((int) Math.round(Math.max(0.5d, Math.min(4, pitch)) * 100000)));
        }
    }

    public void trackSound(final int index, final PlayerComposite player, final int volume) {
        this.soundChannels.put(index, new Channel(player, volume));
        final double[] pending = this.pendingSoundPositions.remove(index);
        if (pending != null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }

    public void trackMusic(final int index, final PlayerComposite player, final int volume) {
        this.songVolumes.put(player, volume);
        this.musicChannels.put(index, new Channel(player, volume));
    }

    protected final NullUtil nullUtil = NullUtil.getInstance();

    protected final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    protected final GroupFactory groupFactory = GroupFactory.getInstance();

    protected final CommonStrings commonStrings = CommonStrings.getInstance();

}


