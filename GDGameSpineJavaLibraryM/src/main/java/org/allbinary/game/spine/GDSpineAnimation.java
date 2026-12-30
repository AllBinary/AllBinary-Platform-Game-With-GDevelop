package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.Skeleton;
import com.esotericsoftware.spine.Slot;
import com.esotericsoftware.spine.SpineDrawPart;
import com.esotericsoftware.spine.AnimationState;
import com.esotericsoftware.spine.AnimationState.TrackEntry;
import com.esotericsoftware.spine.AnimationStateData;
import com.esotericsoftware.spine.SpineSkeletonReader;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import org.allbinary.util.BasicArrayList;

/** Uses track zero for the GD sprite and higher tracks for overlays. */
public final class GDSpineAnimation {
    private final Skeleton skeleton;
    private final AnimationState state;
    private final ArrayList<SpineDrawPart> draw = new ArrayList<SpineDrawPart>();
    public GDSpineAnimation(final Skeleton skeleton) {
        if (skeleton == null) { throw new IllegalArgumentException("Missing skeleton"); }
        this.skeleton = skeleton;
        this.state = new AnimationState(new AnimationStateData(skeleton.getData()));
        this.refreshPose();
    }

    public static GDSpineAnimation readJson(final String json, final String atlas) {
        return new GDSpineAnimation(SpineSkeletonReader.read(json, atlas));
    }

    public static GDSpineAnimation readJsonWithoutAtlas(final String json) {
        return GDSpineAnimation.readJson(json, "");
    }

    public static GDSpineAnimation readBinary(final byte[] skeleton, final String atlas) {
        return new GDSpineAnimation(SpineSkeletonReader.readBinary(skeleton, atlas));
    }

    public static GDSpineAnimation readBinaryStreams(final InputStream skeleton, final InputStream atlas) throws IOException {
        return new GDSpineAnimation(SpineSkeletonReader.readBinaryStreams(skeleton, atlas));
    }

    public static GDSpineAnimation readJsonStreams(final InputStream json, final InputStream atlas) throws IOException {
        return new GDSpineAnimation(SpineSkeletonReader.readJsonStreams(json, atlas));
    }

    public int getDrawCount() { return this.draw.size(); }
    public SpineDrawPart getDraw(final int index) { return this.draw.get(index); }
    public float getBoundsX() { return SpineSkeletonReader.boundsX(this.skeleton.getData()); }
    public float getBoundsY() { return SpineSkeletonReader.boundsY(this.skeleton.getData()); }
    public float getBoundsWidth() { return this.skeleton.getData().getWidth(); }
    public float getBoundsHeight() { return this.skeleton.getData().getHeight(); }
    public float getDuration() {
        final TrackEntry base = this.state.getCurrent(0);
        return base == null ? 0f : base.getEndTime();
    }

    /** Rebuild the draw order after a caller manually changes a bone, slot or skin. */
    public void refreshPose() {
        this.skeleton.updateWorldTransform();
        this.draw.clear();
        final BasicArrayList slots = this.skeleton.getDrawOrder();
        for (int i = 0; i < slots.size(); i++) {
            final Slot slot = (Slot) slots.get(i);
            if (slot.getBone().isActive() && slot.getAttachment() instanceof SpineDrawPart) {
                final SpineDrawPart part = (SpineDrawPart) slot.getAttachment();
                part.pose(this.skeleton, slot);
                if ((part.getTint() >>> 24) != 0) { this.draw.add(part); }
            }
        }
    }

    public Skeleton getSkeleton() { return this.skeleton; }
    public AnimationState getState() { return this.state; }
    public String getAnimationName() { return this.getTrackAnimationName(0); }
    public String getTrackAnimationName(final int track) {
        final TrackEntry item = this.state.getCurrent(track);
        return item == null ? "" : item.getAnimation().getName();
    }
    public float getTime() { return this.getTrackTime(0); }
    public float getTrackTime(final int track) {
        final TrackEntry item = this.state.getCurrent(track);
        return item == null ? 0f : item.getAnimationTime();
    }
    public boolean isPlaying() { return this.state.isPlaying(); }
    public boolean isLooping() {
        final TrackEntry item = this.state.getCurrent(0);
        return item != null && item.getLoop();
    }

    /** Events from the most recent pose update in ascending track order. The list is reused. */
    public BasicArrayList getEvents() { return this.state.getEvents(); }
    public boolean wereEventsTruncated() { return this.state.wereEventsTruncated(); }

    public boolean setSkin(final String name) {
        if (name == null || (name.length() == 0) || this.skeleton.getData().findSkin(name) == null) { return false; }
        this.skeleton.setSkinByName(name);
        this.pose();
        this.getEvents().clear();
        return true;
    }

    public boolean setAnimation(final String name) { return this.setAnimationLooping(name, true); }

    public boolean setAnimationLooping(final String name, final boolean loop) {
        return this.setTrackAnimation(0, name, loop);
    }

    public boolean setTrackAnimation(final int track, final String name, final boolean loop) {
        return this.setTrack(track, name, loop, 1f, false);
    }

    /** Repeated GD actions preserve playback time. Each track has an independent clock. */
    public boolean setTrack(final int track, final String name, final boolean loop, final float weight, final boolean additive) {
        if (name == null || (name.length() == 0)) { return false; }
        if (!(weight >= 0f && weight <= 1f)) { throw new IllegalArgumentException("Weight outside 0..1"); }
        final Animation next = this.skeleton.getData().findAnimation(name);
        if (next == null) { return false; }
        final TrackEntry current = this.state.getCurrent(track);
        final TrackEntry entry;
        if (current != null && current.getAnimation() == next && current.getLoop() == loop) {
            if (current.getAlpha() == weight && current.isAdditive() == additive) { return false; }
            entry = current;
        } else {
            entry = this.state.setAnimation(track, next, loop);
            if (track == 0 && entry.getMixDuration() == 0f) { this.skeleton.resetPhysics(); }
        }
        entry.setAlpha(weight);
        entry.setAdditive(additive);
        this.pose();
        return true;
    }

    public void setMix(final String from, final String to, final float seconds) {
        this.state.getData().setMixByName(from, to, seconds);
    }

    public void setDefaultMix(final float seconds) {
        this.state.getData().setDefaultMix(seconds);
    }

    public TrackEntry addAnimation(final int track, final String name, final boolean loop, final float delay) {
        final boolean empty = this.state.getCurrent(track) == null;
        final TrackEntry entry = this.state.addAnimationByName(track, name, loop, delay);
        if (empty) { this.pose(); }
        return entry;
    }

    public void clearTrack(final int track) {
        this.state.clearTrack(track);
        this.pose();
    }

    public void restart() {
        final TrackEntry old = this.state.getCurrent(0);
        if (old == null) { return; }
        final TrackEntry next = this.state.setAnimationWithMix(0, old.getAnimation(), old.getLoop(), 0f);
        next.setAlpha(old.getAlpha());
        next.setAdditive(old.isAdditive());
        next.setTimeScale(old.getTimeScale());
        this.skeleton.resetPhysics();
        this.pose();
    }

    private void pose() {
        this.state.apply(this.skeleton);
        this.refreshPose();
    }

    public void advanceMillis(final long elapsedMillis) { this.update(elapsedMillis / 1000f); }

    public void update(final float seconds) {
        if (seconds < 0f || Float.isNaN(seconds) || Float.isInfinite(seconds)) {
            throw new IllegalArgumentException("Invalid elapsed seconds");
        }
        if (!this.isPlaying() || seconds == 0f) {
            this.state.clearEvents();
            return;
        }
        this.skeleton.update(seconds);
        this.state.update(seconds);
        this.pose();
    }
}
