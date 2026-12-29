package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Per-emitter history in update frames, independent of render frequency. */
final class GDShadowClones {
    private static final class Pose {
        private int x;
        private int y;
        private short angle;
        private float scaleX;
        private float scaleY;
        private int animation;
        private int frame;

        void read(final GDGameLayer owner) {
            final GDObject object = owner.gdObject;
            this.x = object.X();
            this.y = object.Y();
            this.angle = (short) object.Angle();
            this.scaleX = object.scaleX;
            this.scaleY = object.scaleY;
            this.animation = object.animation;
            this.frame = owner.getIndexedAnimationInterface().getFrame();
        }
    }

    private final GDGameLayer owner;
    private final ArrayList<GDGameLayer> clones = new ArrayList<>();
    private final ArrayList<Pose> history = new ArrayList<>();
    private int head;

    GDShadowClones(final GDGameLayer owner) {
        this.owner = owner;
    }

    private void trim(final int count) throws Exception {
        while (this.clones.size() > count) {
            final GDGameLayer clone = this.clones.remove(this.clones.size() - 1);
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) { clone.setDestroyed(true); }
        }
    }

    boolean expired() throws Exception {
        if (!this.owner.isDestroyed()) { return false; }
        this.trim(0);
        return true;
    }

    private static float scale(final float value, final double end, final double ratio,
            final boolean copyScale, final boolean copyFlip) {
        final double magnitude = end != 1 ? Math.abs(value) * (1 - ratio) + end * ratio : copyScale ? Math.abs(value) : 1;
        return (float) (copyFlip && value < 0 ? -magnitude : magnitude);
    }

    void animate(final GDInstructionState state, final GDExtensionObjectList factory,
            final int count, final int gap, final double start, final double end, final double targetScale,
            final boolean scaleX, final boolean scaleY, final boolean angle, final boolean animation,
            final boolean frame, final boolean horizontal, final boolean vertical) throws Exception {
        if (count < 0 || gap < 0 || (long) count * Math.max(gap,1) >= Integer.MAX_VALUE) {
            throw new IllegalArgumentException("Invalid shadow history size");
        }
        final GDObject source = this.owner.gdObject;
        final int size = count * gap + 1;
        if (this.history.size() != size) {
            this.history.clear();
            this.head = 0;
            for (int i = 0; i < size; i++) {
                final Pose initial = new Pose();
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        this.history.get(this.head).read(this.owner);
        this.trim(count);
        final double lastOpacity = Math.max(end,(start - end) / (count + 1));
        final double lastScale = Math.max(targetScale,1.0 / (count + 1));
        for (int i = 0; i < count; i++) {
            final Pose pose = this.history.get((this.head + size - (i + 1) * gap) % size);
            if (this.clones.size() == i || this.clones.get(i).isDestroyed()) {
                final GDGameLayer next = factory.create(state,pose.x,pose.y,source.gdLayerName);
                if (this.clones.size() == i) {
                    this.clones.add(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove(this.clones.set(i,next));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = source.zOrder - 1;
                next.moveDXYZ(0,0,next.gdObject.zOrder - next.getZP());
                state.updateDepth(next);
            }
            final GDGameLayer clone = this.clones.get(i);
            final GDObject object = clone.gdObject;
            final double ratio = (i + 1.0) / count;
            clone.setPosition(pose.x,pose.y,object.zOrder);
            object.opacity = (float) (source.opacity * (start * (1 - ratio) + lastOpacity * ratio));
            object.scaleX = GDShadowClones.scale(pose.scaleX,lastScale,ratio,scaleX,horizontal);
            object.scaleY = GDShadowClones.scale(pose.scaleY,lastScale,ratio,scaleY,vertical);
            if (angle) { object.setAngle(pose.angle,clone); }
            if (animation && object.setAnimationByIndex(pose.animation)) { clone.resetAnimation(); }
            if (frame) {
                clone.pauseAnimation();
                clone.changeFrame(pose.frame);
            }
            clone.updateGDObject(0);
        }
        this.head = (this.head + 1) % size;
    }
}
