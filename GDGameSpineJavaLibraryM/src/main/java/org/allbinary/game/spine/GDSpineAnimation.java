package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.Skeleton;
import com.esotericsoftware.spine.Slot;
import com.esotericsoftware.spine.SpineDrawPart;
import com.esotericsoftware.spine.SpinePhysicsConstraint;
import com.esotericsoftware.spine.SpineSkeletonReader;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/** Maps one GD named animation to an AllBinary Spine skeleton and its live draw order. */
public final class GDSpineAnimation {
    private final Skeleton skeleton;
    private final ArrayList<SpineDrawPart> draw = new ArrayList<SpineDrawPart>();
    private final BasicArrayList events = new BasicArrayListD();
    private Animation animation = new Animation("", new BasicArrayListD(), 0f);
    private boolean playing;
    private boolean loop;
    private float time;

    public GDSpineAnimation(final Skeleton skeleton) {
        if (skeleton == null) { throw new IllegalArgumentException("Missing skeleton"); }
        this.skeleton = skeleton;
        this.refreshPose();
    }

    public static GDSpineAnimation readJson(final String json, final String atlas) {
        return new GDSpineAnimation(SpineSkeletonReader.read(json, atlas));
    }

    public static GDSpineAnimation readJson(final String json) {
        return GDSpineAnimation.readJson(json, "");
    }

    public static GDSpineAnimation readJson(final InputStream json, final InputStream atlas) throws IOException {
        return new GDSpineAnimation(SpineSkeletonReader.read(json, atlas));
    }

    public int getDrawCount() { return this.draw.size(); }
    public SpineDrawPart getDraw(final int index) { return this.draw.get(index); }
    public float getBoundsX() { return SpineSkeletonReader.boundsX(this.skeleton.getData()); }
    public float getBoundsY() { return SpineSkeletonReader.boundsY(this.skeleton.getData()); }
    public float getBoundsWidth() { return this.skeleton.getData().getWidth(); }
    public float getBoundsHeight() { return this.skeleton.getData().getHeight(); }
    public float getDuration() { return this.animation.getDuration(); }

    /** Rebuild the draw order after a caller manually changes a bone, slot or skin. */
    public void refreshPose() {
        this.skeleton.updateWorldTransform();
        this.draw.clear();
        final BasicArrayList slots = this.skeleton.getDrawOrder();
        for (int i = 0; i < slots.size(); i++) {
            final Slot slot = (Slot) slots.get(i);
            if (slot.getAttachment() instanceof SpineDrawPart) {
                final SpineDrawPart part = (SpineDrawPart) slot.getAttachment();
                part.pose(this.skeleton, slot);
                if ((part.getTint() >>> 24) != 0) { this.draw.add(part); }
            }
        }
    }

    public Skeleton getSkeleton() { return this.skeleton; }
    public String getAnimationName() { return this.animation.getName(); }
    public float getTime() { return this.time; }
    public boolean isPlaying() { return this.playing; }
    public boolean isLooping() { return this.loop; }

    /** Events from the most recent pose update. The list is reused. */
    public BasicArrayList getEvents() { return this.events; }

    public boolean setSkin(final String name) {
        if (name == null || name.isEmpty() || this.skeleton.getData().findSkin(name) == null) { return false; }
        this.skeleton.setSkin(name);
        this.skeleton.setSlotsToSetupPose();
        SpineSkeletonReader.resetAttachments(this.skeleton.getData());
        this.pose(-1f);
        this.events.clear();
        return true;
    }

    /** Repeated SetName actions leave the current timeline running. */
    public boolean setAnimation(final String name) {
        return this.setAnimation(name, true);
    }

    public boolean setAnimation(final String name, final boolean loop) {
        if (name == null || name.isEmpty()) { return false; }
        final Animation next = this.skeleton.getData().findAnimation(name);
        if (next == null || (this.animation == next && this.loop == loop)) { return false; }
        this.animation = next;
        this.loop = loop;
        this.restart();
        return true;
    }

    public void restart() {
        if (this.getAnimationName().isEmpty()) { return; }
        this.skeleton.setToSetupPose();
        this.skeleton.resetPhysics();
        SpineSkeletonReader.resetAttachments(this.skeleton.getData());
        this.time = 0f;
        this.playing = true;
        this.pose(-1f);
    }

    private void pose(final float previous) {
        this.events.clear();
        final boolean sliders = SpineSkeletonReader.hasSliders(this.skeleton.getData());
        if (sliders) {
            // A slider mixes into the current frame, never into the previously mixed frame.
            this.skeleton.setToSetupPose();
            SpineSkeletonReader.resetAttachments(this.skeleton.getData());
        }
        if (sliders) {
            this.applyFromSetup(previous);
        } else {
            this.animation.apply(this.skeleton, previous, this.time, this.loop, this.events);
        }
        this.refreshPose();
    }

    private void applyFromSetup(final float previous) {
        final BasicArrayList tracks = this.animation.getTimelines();
        for (int i = 0; i < tracks.size(); i++) {
            final Animation.Timeline track = (Animation.Timeline) tracks.get(i);
            final float start = track instanceof Animation.EventTimeline || track instanceof SpinePhysicsConstraint.Track
                    ? previous : -1f;
            track.apply(this.skeleton, start, this.time, this.events, 1f);
        }
    }

    /** GD tick deltas are milliseconds. The Spine timeline uses seconds. */
    public void advanceMillis(final long elapsedMillis) {
        this.update(elapsedMillis / 1000f);
    }

    public void update(final float seconds) {
        if (seconds < 0f || Float.isNaN(seconds) || Float.isInfinite(seconds)) {
            throw new IllegalArgumentException("Invalid elapsed seconds");
        }
        if (!this.playing || seconds == 0f) {
            this.events.clear();
            return;
        }
        final float previous = this.time;
        final float duration = this.animation.getDuration();
        this.skeleton.update(seconds);
        this.time += seconds;
        if (this.loop && duration > 0f && this.time >= duration) {
            this.time %= duration;
            this.skeleton.setToSetupPose();
            SpineSkeletonReader.resetAttachments(this.skeleton.getData());
            this.events.clear();
            final BasicArrayList tracks = this.animation.getTimelines();
            for (int i = 0; i < tracks.size(); i++) {
                final Animation.Timeline track = (Animation.Timeline) tracks.get(i);
                if (track instanceof Animation.EventTimeline || track instanceof SpinePhysicsConstraint.Track) {
                    track.apply(this.skeleton, previous, duration, this.events, 1f);
                }
            }
            this.applyFromSetup(-1f);
            this.refreshPose();
            return;
        } else if (this.time >= duration) {
            this.time = duration;
            this.playing = false;
        }
        this.pose(previous);
    }
}
