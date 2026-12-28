package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.Skeleton;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/** Maps one GD named animation to an already-loaded AllBinary Spine skeleton. */
public final class GDSpineAnimation {
    private final Skeleton skeleton;
    private final BasicArrayList events = new BasicArrayListD();
    private Animation animation = new Animation("", new BasicArrayListD(), 0f);
    private boolean playing;
    private boolean loop;
    private float time;

    public GDSpineAnimation(final Skeleton skeleton) {
        if (skeleton == null) { throw new IllegalArgumentException("Missing skeleton"); }
        this.skeleton = skeleton;
        this.skeleton.updateWorldTransform();
    }

    public Skeleton getSkeleton() { return this.skeleton; }
    public String getAnimationName() { return this.animation.getName(); }
    public float getTime() { return this.time; }
    public boolean isPlaying() { return this.playing; }
    public boolean isLooping() { return this.loop; }

    /** Events from the most recent pose update. The list is reused. */
    public BasicArrayList getEvents() { return this.events; }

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
        this.time = 0f;
        this.playing = true;
        this.pose(-1f);
    }

    private void pose(final float previous) {
        this.events.clear();
        this.animation.apply(this.skeleton, previous, this.time, this.loop, this.events);
        this.skeleton.updateWorldTransform();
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
        if (this.loop && duration > 0f) {
            this.time %= duration;
        } else if (this.time >= duration) {
            this.time = duration;
            this.playing = false;
        }
        this.pose(previous);
    }
}
