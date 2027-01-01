// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';

// Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones {
    late GDGameLayer owner;
    late ArrayList clones;
    late ArrayList history;
    int head = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDShadowClones() {
    
    this.clones = ArrayList();
    this.history = ArrayList();
    this.head = 0;
    }
    

    GDShadowClones(GDGameLayer owner) {
        this.initFieldsGDShadowClones();
        this.owner = owner;
    }
    

    void trim(int count) {
        while (this.clones.size() > count) {
            final GDGameLayer clone = this.clones.removeIndex(this.clones.size() - 1);
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }
    

    bool expired() {
        if (!this.owner.isDestroyed()) {
            return false;
        }
        this.trim(0);
        return true;
    }
    

    static double scale(double value, double end, double ratio, bool copyScale, bool copyFlip) {
        final double magnitude = (end != 1.0 ? (value).abs() * (1.0 - ratio) + end * ratio : (copyScale ? (value).abs() : 1.0));
        return jfloat(((copyFlip && value < 0.0 ? -magnitude : magnitude)));
    }
    

    void animate(GDInstructionState state, dynamic factory, int count, int gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical) {
        if (count < 0 || gap < 0 || count * ((gap > 1 ? gap : 1) as int) >= Integer.MAX_VALUE) {
            throw JException('IllegalArgumentException', "Invalid shadow history size");
        }
        final GDObject source = this.owner.gdObject;
        final int size = jint(count * gap + 1);
        if (this.history.size() != size) {
            this.history.clear();
            this.head = 0;
            for (int i = 0; i < size; i++) {
                final Pose initial = Pose();
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        this.history.get(this.head).read(this.owner);
        this.trim(count);
        final double lastOpacity = JMath.maxDouble(end, (start - end) / (jint((count + 1))).toDouble());
        final double lastScale = JMath.maxDouble(targetScale, 1.0 / (jint((count + 1))).toDouble());
        for (int i = 0; i < count; i++) {
            final Pose pose = this.history.get((jint((this.head + size - (i + 1) * gap))).remainder(size));
            if (this.clones.size() == i || this.clones.get(i).isDestroyed()) {
                final GDGameLayer next = factory.create(state, pose.x, pose.y, source.gdLayerName);
                if (this.clones.size() == i) {
                    this.clones.add(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove(this.clones.set(i, next));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = jint(source.zOrder - 1);
                next.moveDXYZ(0, 0, jint(next.gdObject.zOrder - (next.getZP() as int)));
                state.updateDepth(next);
            }
            final GDGameLayer clone = this.clones.get(i);
            final GDObject anyType = clone.gdObject;
            final double ratio = ((i).toDouble() + 1.0) / (count).toDouble();
            clone.setPosition(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = jfloat((source.opacity * (start * (1.0 - ratio) + lastOpacity * ratio)));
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
        this.head = (jint((this.head + 1))).remainder(size);
    }
}

class Pose {
    int x = 0;
    int y = 0;
    int angle = 0;
    double scaleX = 0.0;
    double scaleY = 0.0;
    int animation = 0;
    int frame = 0;

    // Java field initializers run after the base constructor
    void initFieldsPose() {
        this.x = 0;
        this.y = 0;
        this.angle = 0;
        this.scaleX = 0.0;
        this.scaleY = 0.0;
        this.animation = 0;
        this.frame = 0;
    }

    Pose() {
        this.initFieldsPose();
    }
        

        void read(dynamic owner) {
            final GDObject anyType = owner.gdObject;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = anyType.Angle_Method();
            this.scaleX = anyType.scaleX;
            this.scaleY = anyType.scaleY;
            this.animation = anyType.animation;
            this.frame = owner.getIndexedAnimationInterface().getFrame();
        }
}

