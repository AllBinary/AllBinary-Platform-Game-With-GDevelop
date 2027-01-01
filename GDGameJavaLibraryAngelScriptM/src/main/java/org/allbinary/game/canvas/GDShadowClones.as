// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones : JObjectBase
{
    GDGameLayer@ owner_GDShadowClones;
    ArrayList@ clones_GDShadowClones;
    ArrayList@ history_GDShadowClones;
    int head_GDShadowClones;

    // Java field initializers run after the super constructor
    void jfields_GDShadowClones()
    {
    
    @this.clones_GDShadowClones = ArrayList().jinit_ArrayList();
    @this.history_GDShadowClones = ArrayList().jinit_ArrayList();
    
    }
    

    GDShadowClones@ jinit_GDShadowClones(GDGameLayer@ owner)
    {
        this.jfields_GDShadowClones();
        @this.owner_GDShadowClones = owner;
        return this;
    }
    

    void trim(int count)
    {
        while (this.clones_GDShadowClones.size() > count) {
            GDGameLayer@ clone = cast<GDGameLayer>(this.clones_GDShadowClones.remove(this.clones_GDShadowClones.size() - 1));
            this.owner_GDShadowClones.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner_GDShadowClones);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }
    

    bool expired()
    {
        if (!this.owner_GDShadowClones.isDestroyed()) {
            return false;
        }
        this.trim(0);
        return true;
    }
    

    void animate(GDInstructionState@ state, GDExtensionObjectList@ factory, int count, int gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical)
    {
        if (count < 0 || gap < 0 || int64(count) * Math::max(gap, 1) >= Integer::MAX_VALUE) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid shadow history size"));
        }
        GDObject@ source = this.owner_GDShadowClones.gdObject;
        int size = count * gap + 1;
        if (this.history_GDShadowClones.size() != size) {
            this.history_GDShadowClones.clear();
            this.head_GDShadowClones = 0;
            for (int i = 0; i < size; i++) {
                GDShadowClones_Pose@ initial = GDShadowClones_Pose().jinit_GDShadowClones_Pose();
                initial.read(this.owner_GDShadowClones);
                this.history_GDShadowClones.add(initial);
            }
        }
        (cast<GDShadowClones_Pose>(this.history_GDShadowClones.get(this.head_GDShadowClones))).read(this.owner_GDShadowClones);
        this.trim(count);
        double lastOpacity = Math::max(end, jdiv(double((count + 1)), (start - end)));
        double lastScale = Math::max(targetScale, jdiv(double((count + 1)), 1.0));
        for (int i = 0; i < count; i++) {
            GDShadowClones_Pose@ pose = cast<GDShadowClones_Pose>(this.history_GDShadowClones.get((size == -1 ? jrem(size, (this.head_GDShadowClones + size - (i + 1) * gap)) : (this.head_GDShadowClones + size - (i + 1) * gap) % size)));
            if (this.clones_GDShadowClones.size() == i || (cast<GDGameLayer>(this.clones_GDShadowClones.get(i))).isDestroyed()) {
                GDGameLayer@ next = factory.create(state, pose.x_Pose, pose.y_Pose, source.gdLayerName);
                if (this.clones_GDShadowClones.size() == i) {
                    this.clones_GDShadowClones.add(next);
                } else {
                    this.owner_GDShadowClones.linkedGDGameLayerList.remove(cast<GDGameLayer>(this.clones_GDShadowClones.set(i, next)));
                }
                this.owner_GDShadowClones.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner_GDShadowClones);
                next.gdObject.zOrder = source.zOrder - 1;
                next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP());
                state.updateDepth(next);
            }
            GDGameLayer@ clone = cast<GDGameLayer>(this.clones_GDShadowClones.get(i));
            GDObject@ anyType = clone.gdObject;
            double ratio = (double(count) == 0 ? jdiv(double(count), (double(i) + 1.0)) : (double(i) + 1.0) / double(count));
            clone.setPosition(pose.x_Pose, pose.y_Pose, anyType.zOrder);
            anyType.opacity = float((double(source.opacity) * (start * (1.0 - ratio) + lastOpacity * ratio)));
            anyType.scaleX = GDShadowClones::scale(pose.scaleX_Pose, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = GDShadowClones::scale(pose.scaleY_Pose, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle(pose.angle_Pose, clone);
            }
            if (animation && anyType.setAnimationByIndex(pose.animation_Pose)) {
                clone.resetAnimation();
            }
            if (frame) {
                clone.pauseAnimation();
                clone.changeFrame(pose.frame_Pose);
            }
            clone.updateGDObject(0);
        }
        this.head_GDShadowClones = (size == -1 ? jrem(size, (this.head_GDShadowClones + 1)) : (this.head_GDShadowClones + 1) % size);
    }
}

namespace GDShadowClones
{
    

    float scale(float value, double end, double ratio, bool copyScale, bool copyFlip)
    {
        double magnitude = (end != 1.0 ? Math::abs(value) * (1.0 - ratio) + end * ratio : (copyScale ? Math::abs(value) : 1));
        return float(((copyFlip && value < 0.0f ? -magnitude : magnitude)));
    }
}

class GDShadowClones_Pose : JObjectBase
{
    int x_Pose;
    int y_Pose;
    int16 angle_Pose;
    float scaleX_Pose;
    float scaleY_Pose;
    int animation_Pose;
    int frame_Pose;

    GDShadowClones_Pose@ jinit_GDShadowClones_Pose()
    {
        return this;
    }
        

        void read(GDGameLayer@ owner)
        {
            GDObject@ anyType = owner.gdObject;
            this.x_Pose = anyType.X();
            this.y_Pose = anyType.Y();
            this.angle_Pose = anyType.Angle();
            this.scaleX_Pose = anyType.scaleX;
            this.scaleY_Pose = anyType.scaleY;
            this.animation_Pose = anyType.animation;
            this.frame_Pose = owner.getIndexedAnimationInterface().getFrame();
        }
}

