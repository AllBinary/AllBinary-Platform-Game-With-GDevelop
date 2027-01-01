// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Per-emitter history in update frames, independent of render frequency. 
public class GDShadowClones
{
    public class Pose
    {
        internal int x = 0;
        internal int y = 0;
        internal short angle = 0;
        internal float scaleX = 0f;
        internal float scaleY = 0f;
        internal int animation = 0;
        internal int frame = 0;
        public virtual void read(GDGameLayer owner)
        {
            GDObject anyType = owner.gdObject;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = ((short) anyType.Angle());
            this.scaleX = anyType.scaleX;
            this.scaleY = anyType.scaleY;
            this.animation = anyType.animation;
            this.frame = owner.getIndexedAnimationInterface().getFrame();
        }

    }
    private readonly GDGameLayer owner;
    private readonly ArrayList<GDGameLayer> clones = new ArrayList<GDGameLayer>();
    private readonly ArrayList<Pose> history = new ArrayList<Pose>();
    private int head = 0;
    public GDShadowClones(GDGameLayer owner)
    {
        this.owner = owner;
    }

    // throws Exception
    private void trim(int count)
    {
        while (this.clones.size() > count) {
            GDGameLayer clone = this.clones.remove(this.clones.size() - 1);
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }

    // throws Exception
    public virtual bool expired()
    {
        if (!this.owner.isDestroyed()) {
            return false;
        }
        this.trim(0);
        return true;
    }

    private static float scale(float value, double end, double ratio, bool copyScale, bool copyFlip)
    {
        double magnitude = (end != 1.0 ? JavaOps.abs(value) * (1.0 - ratio) + end * ratio : (copyScale ? JavaOps.abs(value) : 1));
        return ((float) ((copyFlip && value < 0f ? -magnitude : magnitude)));
    }

    // throws Exception
    public virtual void animate(GDInstructionState state, GDExtensionObjectList factory, int count, int gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical)
    {
        if (count < 0 || gap < 0 || unchecked(((long) count)) * Math.Max(gap, 1) >= int.MaxValue) {
            throw new ArgumentException("Invalid shadow history size");
        }
        GDObject source = this.owner.gdObject;
        int size = count * gap + 1;
        if (this.history.size() != size) {
            this.history.clear();
            this.head = 0;
            for (int i_swtLocal0 = 0; i_swtLocal0 < size; i_swtLocal0++) {
                Pose initial = new Pose();
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        this.history.get(this.head).read(this.owner);
        this.trim(count);
        double lastOpacity = Math.Max(end, (start - end) / ((double) (count + 1)));
        double lastScale = Math.Max(targetScale, 1.0 / ((double) (count + 1)));
        for (int i_swtLocal1 = 0; i_swtLocal1 < count; i_swtLocal1++) {
            Pose pose = this.history.get(JavaOps.rem((this.head + size - (i_swtLocal1 + 1) * gap), size));
            if (this.clones.size() == i_swtLocal1 || this.clones.get(i_swtLocal1).isDestroyed()) {
                GDGameLayer next = factory.create(state, pose.x, pose.y, source.gdLayerName);
                if (this.clones.size() == i_swtLocal1) {
                    this.clones.add(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove(this.clones.set(i_swtLocal1, next));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = source.zOrder - 1;
                next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP());
                state.updateDepth(next);
            }
            GDGameLayer clone = this.clones.get(i_swtLocal1);
            GDObject anyType = clone.gdObject;
            double ratio = (((double) i_swtLocal1) + 1.0) / ((double) count);
            clone.setPosition(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = ((float) (source.opacity * (start * (1.0 - ratio) + lastOpacity * ratio)));
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle(pose.angle, clone);
            }
            if (animation && anyType.setAnimationByIndex(pose.animation)) {
                clone.resetAnimation();
            }
            if (frame) {
                clone.pauseAnimation();
                clone.changeFrame(pose.frame);
            }
            clone.updateGDObject(0);
        }
        this.head = JavaOps.rem((this.head + 1), size);
    }

}

