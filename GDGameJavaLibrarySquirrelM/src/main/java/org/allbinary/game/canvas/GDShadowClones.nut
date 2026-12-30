// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones extends ::JObject {
    static jclassname = "GDShadowClones";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    owner = null;
    clones = null;
    history = null;
    head = 0;

    function initFields_GDShadowClones() {
        ;
        this.clones = ::ArrayList().jinit_ArrayList_0();
        this.history = ::ArrayList().jinit_ArrayList_0();
        ;
    }
    

    function jinit_GDShadowClones_1(owner) {
        base.jinit_JObject_0();
        this.initFields_GDShadowClones();
        this.owner = owner;
        return this;
    }
    

    function trim_1(count) {
        while ((this.clones.size_0() > count)) {
            local clone_ = this.clones.remove_1(jint(this.clones.size_0() - 1));
            this.owner.linkedGDGameLayerList.remove_1(clone_);
            clone_.linkedGDGameLayerList.remove_1(this.owner);
            if (!clone_.isDestroyed_0()) {
                clone_.setDestroyed_1(true);
            }
        }
    }
    

    function expired_0() {
        if (!this.owner.isDestroyed_0()) {
            return false;
        }
        this.trim_1(0);
        return true;
    }
    

    function scale_5(value, end, ratio, copyScale, copyFlip) {
        local magnitude = ((end != 1.0) ? ((::Math.abs_1(value) * ((1.0 - ratio))) + (end * ratio)) : (copyScale ? ::Math.abs_1(value) : 1));
        return jtofloat((((copyFlip && (value < 0.0)) ? -magnitude : magnitude)));
    }
    

    function animate_14(state, factory, count, gap, start, end, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical) {
        if ((((count < 0) || (gap < 0)) || ((count * ::Math.max_2(gap, 1)) >= ::Integer.staticGet_MAX_VALUE()))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid shadow history size");
        }
        local source = this.owner.gdObject;
        local size = jint(jint(count * gap) + 1);
        if ((this.history.size_0() != size)) {
            this.history.clear_0();
            this.head = 0;
            for (local i = 0; (i < size); i++) {
                local initial = ::GDShadowClones_Pose().jinit_GDShadowClones_Pose_0();
                initial.read_1(this.owner);
                this.history.add_1(initial);
            }
        }
        this.history.get_1(this.head).read_1(this.owner);
        this.trim_1(count);
        local lastOpacity = ::Math.max_2(end, (((start - end)) / (((jint(count + 1))).tofloat()).tofloat()));
        local lastScale = ::Math.max_2(targetScale, (1.0 / (((jint(count + 1))).tofloat()).tofloat()));
        for (local i = 0; (i < count); i++) {
            local pose = this.history.get_1((size != 0 ? (jint(jint(this.head + size) - jint((jint(i + 1)) * gap))) % size : ::jirem((jint(jint(this.head + size) - jint((jint(i + 1)) * gap))), 0)));
            if (((this.clones.size_0() == i) || this.clones.get_1(i).isDestroyed_0())) {
                local next = factory.create_4(state, pose.x, pose.y, source.gdLayerName);
                if ((this.clones.size_0() == i)) {
                    this.clones.add_1(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove_1(this.clones.set_2(i, next));
                }
                this.owner.linkedGDGameLayerList.add_1(next);
                next.linkedGDGameLayerList.add_1(this.owner);
                next.gdObject.zOrder = jint(source.zOrder - 1);
                next.moveDXYZ_3(0, 0, jint(next.gdObject.zOrder - next.getZP_0()));
                state.updateDepth_1(next);
            }
            local clone_ = this.clones.get_1(i);
            local anyType = clone_.gdObject;
            local ratio = ((((i).tofloat() + 1.0)) / ((count).tofloat()).tofloat());
            clone_.setPosition_3(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = jtofloat(((source.opacity * (((start * ((1.0 - ratio))) + (lastOpacity * ratio))))));
            anyType.scaleX = ::GDShadowClones.scale_5(pose.scaleX, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = ::GDShadowClones.scale_5(pose.scaleY, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle_2(pose.angle, clone_);
            }
            if ((animation && anyType.setAnimationByIndex_1(pose.animation))) {
                clone_.resetAnimation_0();
            }
            if (frame) {
                clone_.pauseAnimation_0();
                clone_.changeFrame_1(pose.frame);
            }
            clone_.updateGDObject_1(0);
        }
        this.head = (size != 0 ? (jint(this.head + 1)) % size : ::jirem((jint(this.head + 1)), 0));
    }
}

class GDShadowClones_Pose extends ::JObject {
    static jclassname = "GDShadowClones_Pose";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    x = 0;
    y = 0;
    angle = 0;
    scaleX = 0.0;
    scaleY = 0.0;
    animation = 0;
    frame = 0;

    function initFields_GDShadowClones_Pose() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDShadowClones_Pose_0() {
        base.jinit_JObject_0();
        this.initFields_GDShadowClones_Pose();
        return this;
    }
        

        function read_1(owner) {
            local anyType = owner.gdObject;
            this.x = anyType.X_0();
            this.y = anyType.Y_0();
            this.angle = anyType.Angle_0();
            this.scaleX = anyType.scaleX;
            this.scaleY = anyType.scaleY;
            this.animation = anyType.animation;
            this.frame = owner.getIndexedAnimationInterface_0().getFrame_0();
        }
}


