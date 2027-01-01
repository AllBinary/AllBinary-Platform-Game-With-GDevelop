// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashSet.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionVariables.dart';

// Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens {
    late Object lockObject;
    late ArrayList active;
    late ArrayList sceneTransitions;
    late ArrayList cameraTransitions;
    late WeakHashMap completed;

    // Java field initializers run after the base constructor
    void initFieldsGDPositionTweens() {
    this.lockObject = Object();
    this.active = ArrayList();
    this.sceneTransitions = ArrayList();
    this.cameraTransitions = ArrayList();
    this.completed = WeakHashMap();
    }

    GDPositionTweens() {
        this.initFieldsGDPositionTweens();
    }
    

    static double eased(double t, String easing) {
        double progress = 0.0;
        if (("swingFrom" == easing) || ("easeInBack" == easing)) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if (("swingTo" == easing) || ("easeOutBack" == easing)) {
            final double u = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if (("bouncePast" == easing)) {
            final double center = (t < 1.0 / 2.75 ? 0.0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            final double distance = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else if (("easeOutQuad" == easing)) {
            progress = t * (2.0 - t);
        } else if (("easeInOutQuad" == easing)) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutCubic" == easing)) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutSine" == easing)) {
            progress = (1.0 - JMath.cos(t * JMath.PI)) / 2.0;
        } else if (("easeOutSine" == easing)) {
            progress = JMath.sin(t * JMath.PI / 2.0);
        } else if (("easeOutExpo" == easing)) {
            progress = (t >= 1.0 ? 1.0 : 1.0 - JMath.pow(2.0, (-10).toDouble() * t));
        } else if (("easeOutCubic" == easing)) {
            final double inverse = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (("easeInCirc" == easing)) {
            progress = 1.0 - JMath.sqrt(JMath.maxDouble(0.0, 1.0 - t * t));
        } else if (("easeInCubic" == easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }
    

    void startCamera(GDInstructionState state, dynamic name, dynamic layer, double x, double y, dynamic easing, int duration) {
        {
            for (int i = this.cameraTransitions.size() - 1; i >= 0; i--) {
                final CameraTransition prior = this.cameraTransitions.get(i);
                if ((prior.name == name) || (prior.layer == layer)) {
                    this.cameraTransitions.removeIndex(i);
                }
            }
            final CameraTransition camera = CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera);
            }
        }
    }
    

    void startSceneVariable(GDSceneGlobals scene, GDInstructionVariables variables, dynamic name, dynamic path, double target, dynamic easing, int start, int duration) {
        {
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if ((this.sceneTransitions.get(index).name == name)) {
                    this.sceneTransitions.removeIndex(index);
                }
            }
            final SceneTransition transition = SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition);
            }
        }
    }
    

    void startVariable(dynamic layer, dynamic name, dynamic path, GDInstructionVariables variables, double target, dynamic easing, int start, int duration, bool destroy) {
        this.schedule(VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }
    

    void stop(dynamic layer, dynamic name, bool finish) {
        {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition item = this.active.get(index);
                if (identical(item.layer, layer) && (item.name == name)) {
                    this.active.removeIndex(index);
                    if (finish && item.update(item.start + (item.duration as int))) {
                        this.complete(item);
                    }
                }
            }
        }
    }
    

    void clear() {
        {
            this.active.clear();
            this.sceneTransitions.clear();
            this.cameraTransitions.clear();
            this.completed.clear();
        }
    }
    

    bool finished(GDGameLayer layer, dynamic name) {
        {
            return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject).contains(name);
        }
    }
    

    void complete(Transition transition) {
        if (!identical(transition.layer.gdObject, transition.owner) || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner);
            return;
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, HashSet());
        }
        this.completed.get(transition.layer.gdObject).add(transition.name);
    }
    

    double progress(GDGameLayer layer, dynamic name, int now) {
        {
            for (Transition item in jiterate<Transition>(this.active)) {
                if (identical(item.layer, layer) && identical(item.owner, layer.gdObject) && (item.name == name)) {
                    return item.progress(now);
                }
            }
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
    }
    

    bool playing(GDGameLayer layer, dynamic name) {
        {
            for (Transition item in jiterate<Transition>(this.active)) {
                if (identical(item.layer, layer) && identical(item.owner, layer.gdObject) && (item.name == name)) {
                    return true;
                }
            }
            return false;
        }
    }
    

    void start(dynamic layer, dynamic name, bool horizontal, double target, dynamic easing, int now, int duration, bool destroy) {
        this.schedule(Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }
    

    void startSize(GDGameLayer layer, dynamic name, bool width, double target, dynamic easing, int now, int duration, bool destroy) {
        final Transition item = Transition(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = target - (item.initialSize).toDouble();
        this.schedule(item);
    }
    

    void startOpacity(dynamic layer, dynamic name, double target, dynamic easing, int now, int duration, bool destroy) {
        final Transition transition = Transition(layer, name, true, (layer.getXP()).toDouble(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = JMath.maxDouble(0.0, JMath.minDouble(255.0, target)) - transition.initialOpacity;
        this.schedule(transition);
    }
    

    void startScale(dynamic layer, dynamic name, double x, double y, dynamic easing, int now, int duration, bool destroy) {
        final Transition transition = Transition(layer, name, true, (layer.getXP()).toDouble(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x - transition.initialScaleX;
        transition.otherDistance = y - transition.initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }
    

    void startAngle(dynamic layer, dynamic name, double target, dynamic easing, int now, int duration, bool destroy) {
        final Transition transition = Transition(layer, name, true, (layer.getXP()).toDouble(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle_Method();
        transition.distance = target - (transition.initialAngle).toDouble();
        this.schedule(transition);
    }
    

    void startPosition(dynamic layer, dynamic name, double x, double y, dynamic easing, int now, int duration, bool destroy) {
        final Transition transition = Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = y - (layer.getYP()).toDouble();
        this.schedule(transition);
    }
    

    void schedule(Transition next) {
        {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition item = this.active.get(index);
                if (identical(item.layer, next.layer) && (item.name == next.name)) {
                    this.active.removeIndex(index);
                }
            }
            if (this.completed.containsKey(next.layer.gdObject)) {
                this.completed.get(next.layer.gdObject).remove(next.name);
            }
            if (next.update(next.start)) {
                this.complete(next);
            } else {
                this.active.add(next);
            }
        }
    }
    

    void update(int now) {
        {
            for (int index = this.cameraTransitions.size() - 1; index >= 0; index--) {
                if (this.cameraTransitions.get(index).update(now)) {
                    this.cameraTransitions.removeIndex(index);
                }
            }
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if (this.sceneTransitions.get(index).update(now)) {
                    this.sceneTransitions.removeIndex(index);
                }
            }
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition transition = this.active.get(index);
                if (transition.update(now)) {
                    this.active.removeIndex(index);
                    this.complete(transition);
                }
            }
        }
    }
}

class CameraTransition {
    late GDInstructionState state;
    dynamic name;
    dynamic layer;
    dynamic easing;
    int fromX = 0;
    int fromY = 0;
    double toX = 0.0;
    double toY = 0.0;
    int start = 0;
    int duration = 0;

    // Java field initializers run after the base constructor
    void initFieldsCameraTransition() {
        
        
        
        
        
        
        
        
        
        
    }
        

        CameraTransition(GDInstructionState state, dynamic name, dynamic layer, double x, double y, dynamic easing, int duration) {
            this.initFieldsCameraTransition();
            this.state = state;
            this.name = name;
            this.layer = layer;
            this.easing = easing;
            this.fromX = state.cameraLeft(layer);
            this.fromY = state.cameraTop(layer);
            this.toX = x;
            this.toY = y;
            this.start = state.sceneTime();
            this.duration = duration;
        }
        

        bool update(int now) {
            final double t = (this.duration <= 0 ? 1.0 : JMath.maxDouble(0.0, JMath.minDouble(1.0, ((now - this.start)).toDouble() / (this.duration).toDouble())));
            final double progress = (t >= 1.0 ? 1.0 : GDPositionTweens.eased(t, this.easing));
            this.state.centerWorldView(this.layer, jint(JMath.round((this.fromX).toDouble() + (this.toX - (this.fromX).toDouble()) * progress)), jint(JMath.round((this.fromY).toDouble() + (this.toY - (this.fromY).toDouble()) * progress)));
            return t >= 1.0;
        }
}

class SceneTransition {
    late GDSceneGlobals scene;
    late GDInstructionVariables variables;
    dynamic name;
    dynamic path;
    dynamic easing;
    double initial = 0.0;
    double target = 0.0;
    int start = 0;
    int duration = 0;

    // Java field initializers run after the base constructor
    void initFieldsSceneTransition() {
        
        
        
        
        
        
        
        
        
    }
        

        SceneTransition(GDSceneGlobals scene, GDInstructionVariables variables, dynamic name, dynamic path, double target, dynamic easing, int start, int duration) {
            this.initFieldsSceneTransition();
            this.scene = scene;
            this.variables = variables;
            this.name = name;
            this.path = path;
            this.target = target;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            final dynamic value = variables.get(scene, path);
            this.initial = ((value is num) ? JBox.doubleValue(((value as num))) : 0.0);
        }
        

        bool update(int now) {
            final double t = (this.duration <= 0 ? 1.0 : JMath.minDouble(1.0, JMath.maxDouble(0.0, ((now - this.start)).toDouble() / (this.duration).toDouble())));
            final double value = (t >= 1.0 ? this.target : this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing));
            this.variables.set(this.scene, this.path, value);
            return t >= 1.0;
        }
}

class Transition {
    dynamic layer;
    dynamic owner;
    dynamic name;
    bool horizontal = false;
    double distance = 0.0;
    bool angular = false;
    bool resizing = false;
    bool scaling = false;
    double initialScaleX = 0.0;
    double initialScaleY = 0.0;
    int initialSize = 0;
    bool alpha = false;
    double initialOpacity = 0.0;
    int initialAngle = 0;
    dynamic easing;
    int start = 0;
    int duration = 0;
    bool destroy = false;
    int advanced = 0;
    double otherDistance = 0.0;
    int otherAdvanced = 0;

    // Java field initializers run after the base constructor
    void initFieldsTransition() {
        
        
        
        
        
        this.angular = false;
        this.resizing = false;
        this.scaling = false;
        this.initialScaleX = 0.0;
        this.initialScaleY = 0.0;
        this.initialSize = 0;
        this.alpha = false;
        this.initialOpacity = 0.0;
        this.initialAngle = 0;
        
        
        
        
        this.advanced = 0;
        this.otherDistance = 0.0;
        this.otherAdvanced = 0;
    }
        

        Transition(dynamic layer, dynamic name, bool horizontal, double target, dynamic easing, int start, int duration, bool destroy) {
            this.initFieldsTransition();
            this.layer = layer;
            this.owner = layer.gdObject;
            this.name = name;
            this.horizontal = horizontal;
            this.distance = target - (((horizontal ? layer.getXP() : layer.getYP()))).toDouble();
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            this.destroy = destroy;
        }
        

        double progress(int now) {
            return (this.duration <= 0 ? 1.0 : JMath.maxDouble(0.0, JMath.minDouble(1.0, ((now - this.start)).toDouble() / (this.duration).toDouble())));
        }
        

        bool update(int now) {
            if (!identical(this.layer.gdObject, this.owner) || this.layer.isDestroyed()) {
                return true;
            }
            final double t = this.progress(now);
            this.apply(GDPositionTweens.eased(t, this.easing));
            if (t >= 1.0 && this.destroy) {
                this.layer.setDestroyed(true);
            }
            return t >= 1.0;
        }
        

        void apply(double progress) {
            final int amount = jint(JMath.round(this.distance * progress));
            final int delta = jint(amount - this.advanced);
            this.advanced = amount;
            final int otherAmount = jint(JMath.round(this.otherDistance * progress));
            final int otherDelta = jint(otherAmount - this.otherAdvanced);
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.scaleX = jfloat((this.initialScaleX + this.distance * progress));
                this.owner.scaleY = jfloat((this.initialScaleY + this.otherDistance * progress));
                this.layer.updateGDObject(0);
            } else if (this.resizing) {
                final int dimension = JMath.maxInt(0, jint(this.initialSize + amount));
                this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
                this.layer.updateSize();
            } else if (this.alpha) {
                this.layer.gdObject.opacity = jfloat((this.initialOpacity + this.distance * progress));
                this.layer.updateGDObject(0);
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.gdObject.setAngle(jshort((this.initialAngle + amount)), this.layer);
                }
            } else if (delta != 0 || otherDelta != 0) {
                this.layer.setPosition(jint(this.layer.getXP() + ((this.horizontal ? delta : otherDelta))), jint(this.layer.getYP() + ((this.horizontal ? otherDelta : delta))), this.layer.getZP());
                this.layer.updateGDObject(0);
            }
        }
}

class VariableTransition extends Transition {
    late GDInstructionVariables variables;
    dynamic path;
    double initial = 0.0;
    double target = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsVariableTransition() {
        
        
        
        
    }
        

        VariableTransition(dynamic layer, dynamic name, dynamic path, GDInstructionVariables variables, double target, dynamic easing, int start, int duration, bool destroy) : super(layer, name, true, (layer.getXP()).toDouble(), easing, start, duration, destroy) {
            this.initFieldsVariableTransition();
            
            this.variables = variables;
            this.path = path;
            this.target = target;
            final dynamic value = variables.get(this.owner, path);
            this.initial = ((value is num) ? JBox.doubleValue(((value as num))) : 0.0);
        }
        

        @override
        void apply(double progress) {
            this.variables.set(this.owner, this.path, (progress == 1.0 ? this.target : this.initial + (this.target - this.initial) * progress));
        }
}

