// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDShadowClones;

import jall;
static import java_util_ArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDExtensionObjectList;

//Per-emitter history in update frames, independent of render frequency.
final class GDShadowClones : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    private GDGameLayer owner; alias owner_jfield = owner;
    private ArrayList clones; alias clones_jfield = clones;
    private ArrayList history; alias history_jfield = history;
    private int head; alias head_jfield = head;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDShadowClones()
{
    this.clones = new ArrayList();
    this.history = new ArrayList();
}
    

    this(GDGameLayer owner)
    {
        this.jfields_GDShadowClones();
        this.owner = owner;
    }
    

    private void trim(int count)
    {
        while (this.clones.size() > count) {
            GDGameLayer clone = jcast!(GDGameLayer)(this.clones.remove(this.clones.size() - 1));
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }
    

    bool expired()
    {
        if (!this.owner.isDestroyed()) {
            return false;
        }
        this.trim(0);
        return true;
    }
    

    static float scale(float value, double end, double ratio, bool copyScale, bool copyFlip)
    {
        double magnitude = (end != 1.0 ? Math.abs(value) * (1.0 - ratio) + end * ratio : (copyScale ? Math.abs(value) : 1));
        return cast(float) (((copyFlip && value < 0.0f ? -magnitude : magnitude)));
    }
    

    void animate(GDInstructionState state, GDExtensionObjectList factory, int count, int gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical)
    {
        if (count < 0 || gap < 0 || cast(long) (count) * Math.max(gap, 1) >= Integer.MAX_VALUE) {
            throw jthrowable(new JIllegalArgumentException("Invalid shadow history size"));
        }
        GDObject source = this.owner.gdObject;
        int size = count * gap + 1;
        if (this.history.size() != size) {
            this.history.clear();
            this.head = 0;
            for (int i = 0; i < size; i++) {
                GDShadowClones.Pose initial = new GDShadowClones.Pose();
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        (jcast!(GDShadowClones.Pose)(this.history.get(this.head))).read(this.owner);
        this.trim(count);
        double lastOpacity = Math.max(end, (start - end) / cast(double) ((count + 1)));
        double lastScale = Math.max(targetScale, 1.0 / cast(double) ((count + 1)));
        for (int i = 0; i < count; i++) {
            GDShadowClones.Pose pose = jcast!(GDShadowClones.Pose)(this.history.get(jrem((this.head + size - (i + 1) * gap), size)));
            if (this.clones.size() == i || (jcast!(GDGameLayer)(this.clones.get(i))).isDestroyed()) {
                GDGameLayer next = factory.create(state, pose.x, pose.y, source.gdLayerName);
                if (this.clones.size() == i) {
                    this.clones.add(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove(jcast!(GDGameLayer)(this.clones.set(i, next)));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = source.zOrder - 1;
                next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP());
                state.updateDepth(next);
            }
            GDGameLayer clone = jcast!(GDGameLayer)(this.clones.get(i));
            GDObject anyType = clone.gdObject;
            double ratio = (cast(double) (i) + 1.0) / cast(double) (count);
            clone.setPosition(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = cast(float) ((cast(double) (source.opacity) * (start * (1.0 - ratio) + lastOpacity * ratio)));
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle(pose.angle_jfield, clone);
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
        this.head = jrem((this.head + 1), size);
    }

    static final class Pose : JObjectBase
    {
        private int x; alias x_jfield = x;
        private int y; alias y_jfield = y;
        private short angle; alias angle_jfield = angle;
        private float scaleX = 0; alias scaleX_jfield = scaleX;
        private float scaleY = 0; alias scaleY_jfield = scaleY;
        private int animation; alias animation_jfield = animation;
        private int frame; alias frame_jfield = frame;
        

        void read(GDGameLayer owner)
        {
            GDObject anyType = owner.gdObject;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle_jfield = anyType.Angle();
            this.scaleX = anyType.scaleX;
            this.scaleY = anyType.scaleY;
            this.animation = anyType.animation;
            this.frame = owner.getIndexedAnimationInterface().getFrame();
        }
    }
}

