/*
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
package org.allbinary.game.canvas;

import java.util.HashMap;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import javax.microedition.media.Player;
import org.allbinary.media.audio.NoPlayer;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.logic.NullUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ArrayUtil;

/**
 *
 * @author User
 */
public class GDGlobals {
    public int selectedLeaderboardIndex;
    public String highScoresTitle = "";
    public String[] highScoresNameArray = new String[0];
    public long[] highScoresLongArray = new long[0];
    // Sound and music channels have separate identifiers and persist across scenes.
    static final class Channel {
        final PlayerComposite player;
        int volume;
        double volumeFraction;
        boolean paused;

        Channel(final PlayerComposite player, final int volume) {
            this.player = player;
            this.volume = volume;
        }
    }

    final HashMap<Integer, Channel> soundChannels = new HashMap<>();
    final HashMap<Integer, Channel> musicChannels = new HashMap<>();

    public PlayerComposite prepareAudio(final Sound sound) throws Exception {
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
            sound.init();
        }
        return (PlayerComposite) sound.getPlayerP();
    }

    public void unloadAudio(final Sound sound) throws Exception {
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
            return;
        }
        final Player player = sound.getPlayerP();
        this.soundChannels.values().removeIf(channel -> channel.player == player);
        this.musicChannels.values().removeIf(channel -> channel.player == player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }

    public boolean soundPaused(final int index) {
        final Channel channel = this.soundChannels.get(index);
        return channel != null && channel.paused;
    }

    public boolean soundStopped(final int index) {
        final Channel channel = this.soundChannels.get(index);
        if (channel == null) { return true; }
        if (channel.paused) { return false; }
        final int state = channel.player.getState();
        // An asynchronous start may still be waiting on the audio worker.
        return state == Player.PREFETCHED || state == Player.CLOSED;
    }

    private final HashMap<Integer,BasicArrayList> extraChannels = new HashMap<>();

    public int channelIndex(final GDNode expression, final String argument) {
        final Object[] objects = {"",argument};
        expression.processExtensionParams(objects,new int[2],new long[2],new float[2]);
        return ((Number)expression.getReturnValue()).intValue();
    }

    public BasicArrayList channelList(final BasicArrayList[] channels, final int index) {
        if (index >= 0 && index < channels.length) { return channels[index]; }
        if (index < 0) { throw new IllegalArgumentException("Negative channel " + index); }
        if (!this.extraChannels.containsKey(index)) { this.extraChannels.put(index,new BasicArrayListD()); }
        return this.extraChannels.get(index);
    }

    public void trackSound(final int index, final PlayerComposite player, final int volume) {
        this.soundChannels.put(index, new Channel(player, volume));
    }

    public void trackMusic(final int index, final PlayerComposite player, final int volume) {
        this.musicChannels.put(index, new Channel(player, volume));
    }

    
    protected final NullUtil nullUtil = NullUtil.getInstance();
    protected final ArrayUtil arrayUtil = ArrayUtil.getInstance();
    protected final GroupFactory groupFactory = GroupFactory.getInstance();
    protected final CommonStrings commonStrings = CommonStrings.getInstance();

}
