// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens : JObjectBase
{
    JObject@ lockObject_GDPositionTweens;
    ArrayList@ active_GDPositionTweens;
    ArrayList@ sceneTransitions_GDPositionTweens;
    ArrayList@ cameraTransitions_GDPositionTweens;
    WeakHashMap@ completed_GDPositionTweens;

    // Java field initializers run after the super constructor
    void jfields_GDPositionTweens()
    {
    @this.lockObject_GDPositionTweens = JObjectBase();
    @this.active_GDPositionTweens = ArrayList().jinit_ArrayList();
    @this.sceneTransitions_GDPositionTweens = ArrayList().jinit_ArrayList();
    @this.cameraTransitions_GDPositionTweens = ArrayList().jinit_ArrayList();
    @this.completed_GDPositionTweens = WeakHashMap().jinit_WeakHashMap();
    }

    GDPositionTweens@ jinit_GDPositionTweens()
    {
        this.jfields_GDPositionTweens();
        return this;
    }
    

    void startCamera(GDInstructionState@ state, string name, string layer, double x, double y, string easing, int64 duration)
    {
        {
            for (int i = this.cameraTransitions_GDPositionTweens.size() - 1; i >= 0; i--) {
                GDPositionTweens_CameraTransition@ prior = cast<GDPositionTweens_CameraTransition>(this.cameraTransitions_GDPositionTweens.get(i));
                if ((prior.name == name) || (prior.layer == layer)) {
                    this.cameraTransitions_GDPositionTweens.remove(i);
                }
            }
            GDPositionTweens_CameraTransition@ camera = GDPositionTweens_CameraTransition().jinit_GDPositionTweens_CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.start)) {
                this.cameraTransitions_GDPositionTweens.add(camera);
            }
        }
    }
    

    void startSceneVariable(GDSceneGlobals@ scene, GDInstructionVariables@ variables, string name, string path, double target, string easing, int64 start, int64 duration)
    {
        {
            for (int index = this.sceneTransitions_GDPositionTweens.size() - 1; index >= 0; index--) {
                if (((cast<GDPositionTweens_SceneTransition>(this.sceneTransitions_GDPositionTweens.get(index))).name_SceneTransition == name)) {
                    this.sceneTransitions_GDPositionTweens.remove(index);
                }
            }
            GDPositionTweens_SceneTransition@ transition = GDPositionTweens_SceneTransition().jinit_GDPositionTweens_SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions_GDPositionTweens.add(transition);
            }
        }
    }
    

    void startVariable(GDGameLayer@ layer, string name, string path, GDInstructionVariables@ variables, double target, string easing, int64 start, int64 duration, bool destroy)
    {
        this.schedule(GDPositionTweens_VariableTransition().jinit_GDPositionTweens_VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }
    

    void stop(GDGameLayer@ layer, string name, bool finish)
    {
        {
            for (int index = this.active_GDPositionTweens.size() - 1; index >= 0; index--) {
                GDPositionTweens_Transition@ item = cast<GDPositionTweens_Transition>(this.active_GDPositionTweens.get(index));
                if (item.layer is layer && (item.name == name)) {
                    this.active_GDPositionTweens.remove(index);
                    if (finish && item.update(item.start + item.duration)) {
                        this.complete(item);
                    }
                }
            }
        }
    }
    

    void clear()
    {
        {
            this.active_GDPositionTweens.clear();
            this.sceneTransitions_GDPositionTweens.clear();
            this.cameraTransitions_GDPositionTweens.clear();
            this.completed_GDPositionTweens.clear();
        }
    }
    

    bool finished(GDGameLayer@ layer, string name)
    {
        {
            return this.completed_GDPositionTweens.containsKey(layer.gdObject) && (cast<HashSet>(this.completed_GDPositionTweens.get(layer.gdObject))).contains(jbox(name));
        }
        return false;
    }
    

    void complete(GDPositionTweens_Transition@ transition)
    {
        if (transition.layer.gdObject !is transition.owner || transition.layer.isDestroyed()) {
            this.completed_GDPositionTweens.remove(transition.owner);
            return;
        }
        if (!this.completed_GDPositionTweens.containsKey(transition.layer.gdObject)) {
            this.completed_GDPositionTweens.put(transition.layer.gdObject, HashSet().jinit_HashSet());
        }
        (cast<HashSet>(this.completed_GDPositionTweens.get(transition.layer.gdObject))).add(jbox(transition.name));
    }
    

    double progress(GDGameLayer@ layer, string name, int64 now)
    {
        {
            { Iterator@ jeach0 = this.active_GDPositionTweens.iterator(); while (jeach0.hasNext()) {
                GDPositionTweens_Transition@ item = cast<GDPositionTweens_Transition>(jeach0.next());
                if (item.layer is layer && item.owner is layer.gdObject && (item.name == name)) {
                    return item.progress(now);
                }
            } }
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
        return 0.0;
    }
    

    bool playing(GDGameLayer@ layer, string name)
    {
        {
            { Iterator@ jeach1 = this.active_GDPositionTweens.iterator(); while (jeach1.hasNext()) {
                GDPositionTweens_Transition@ item = cast<GDPositionTweens_Transition>(jeach1.next());
                if (item.layer is layer && item.owner is layer.gdObject && (item.name == name)) {
                    return true;
                }
            } }
            return false;
        }
        return false;
    }
    

    void start(GDGameLayer@ layer, string name, bool horizontal, double target, string easing, int64 now, int64 duration, bool destroy)
    {
        this.schedule(GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }
    

    void startSize(GDGameLayer@ layer, string name, bool width, double target, string easing, int64 now, int64 duration, bool destroy)
    {
        GDPositionTweens_Transition@ item = GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = target - item.initialSize;
        this.schedule(item);
    }
    

    void startOpacity(GDGameLayer@ layer, string name, double target, string easing, int64 now, int64 duration, bool destroy)
    {
        GDPositionTweens_Transition@ transition = GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = Math::max(0, Math::min(255, target)) - transition.initialOpacity;
        this.schedule(transition);
    }
    

    void startScale(GDGameLayer@ layer, string name, double x, double y, string easing, int64 now, int64 duration, bool destroy)
    {
        GDPositionTweens_Transition@ transition = GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x - transition.initialScaleX;
        transition.otherDistance = y - transition.initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }
    

    void startAngle(GDGameLayer@ layer, string name, double target, string easing, int64 now, int64 duration, bool destroy)
    {
        GDPositionTweens_Transition@ transition = GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle();
        transition.distance = target - transition.initialAngle;
        this.schedule(transition);
    }
    

    void startPosition(GDGameLayer@ layer, string name, double x, double y, string easing, int64 now, int64 duration, bool destroy)
    {
        GDPositionTweens_Transition@ transition = GDPositionTweens_Transition().jinit_GDPositionTweens_Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = y - double(layer.getYP());
        this.schedule(transition);
    }
    

    void schedule(GDPositionTweens_Transition@ next)
    {
        {
            for (int index = this.active_GDPositionTweens.size() - 1; index >= 0; index--) {
                GDPositionTweens_Transition@ item = cast<GDPositionTweens_Transition>(this.active_GDPositionTweens.get(index));
                if (item.layer is next.layer && (item.name == next.name)) {
                    this.active_GDPositionTweens.remove(index);
                }
            }
            if (this.completed_GDPositionTweens.containsKey(next.layer.gdObject)) {
                (cast<HashSet>(this.completed_GDPositionTweens.get(next.layer.gdObject))).remove(jbox(next.name));
            }
            if (next.update(next.start)) {
                this.complete(next);
            } else {
                this.active_GDPositionTweens.add(next);
            }
        }
    }
    

    void update(int64 now)
    {
        {
            for (int index = this.cameraTransitions_GDPositionTweens.size() - 1; index >= 0; index--) {
                if ((cast<GDPositionTweens_CameraTransition>(this.cameraTransitions_GDPositionTweens.get(index))).update(now)) {
                    this.cameraTransitions_GDPositionTweens.remove(index);
                }
            }
            for (int index = this.sceneTransitions_GDPositionTweens.size() - 1; index >= 0; index--) {
                if ((cast<GDPositionTweens_SceneTransition>(this.sceneTransitions_GDPositionTweens.get(index))).update(now)) {
                    this.sceneTransitions_GDPositionTweens.remove(index);
                }
            }
            for (int index = this.active_GDPositionTweens.size() - 1; index >= 0; index--) {
                GDPositionTweens_Transition@ transition = cast<GDPositionTweens_Transition>(this.active_GDPositionTweens.get(index));
                if (transition.update(now)) {
                    this.active_GDPositionTweens.remove(index);
                    this.complete(transition);
                }
            }
        }
    }
}

namespace GDPositionTweens
{
    

    double eased(double t, string easing)
    {
        double progress = 0.0;
        if (("swingFrom" == easing) || ("easeInBack" == easing)) {
            progress = t * t * ((6083417340655792.0 / 1125899906842624.0 / 2.0) * t - 1.70158);
        } else if (("swingTo" == easing) || ("easeOutBack" == easing)) {
            double u = t - 1.0;
            progress = u * u * ((6083417340655792.0 / 1125899906842624.0 / 2.0) * u + 1.70158) + 1.0;
        } else if (("bouncePast" == easing)) {
            double center = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            double distance = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : (4573968371548160.0 / 1125899906842624.0 / 4.0)))) - distance * distance);
        } else if (("easeOutQuad" == easing)) {
            progress = t * (2.0 - t);
        } else if (("easeInOutQuad" == easing)) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutCubic" == easing)) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutSine" == easing)) {
            progress = (1.0 - Math::cos(t * Math::PI)) / 2.0;
        } else if (("easeOutSine" == easing)) {
            progress = Math::sin(t * Math::PI / 2.0);
        } else if (("easeOutExpo" == easing)) {
            progress = (1.0 <= t ? 1 : 1.0 - Math::pow(2, double(-10) * t));
        } else if (("easeOutCubic" == easing)) {
            double inverse = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (("easeInCirc" == easing)) {
            progress = 1.0 - Math::sqrt(Math::max(0, 1.0 - t * t));
        } else if (("easeInCubic" == easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }
}

class GDPositionTweens_CameraTransition : JObjectBase
{
    GDInstructionState@ state;
    string name_SceneTransition;
    string layer;
    string easing_SceneTransition;
    int fromX;
    int fromY;
    double toX;
    double toY;
    int64 start_SceneTransition;
    int64 duration_SceneTransition;
        

        GDPositionTweens_CameraTransition@ jinit_GDPositionTweens_CameraTransition(GDInstructionState@ state, string name, string layer, double x, double y, string easing, int64 duration)
        {
            @this.state = state;
            this.name_SceneTransition = name;
            this.layer = layer;
            this.easing_SceneTransition = easing;
            this.fromX = state.cameraLeft(layer);
            this.fromY = state.cameraTop(layer);
            this.toX = x;
            this.toY = y;
            this.start_SceneTransition = state.sceneTime();
            this.duration_SceneTransition = duration;
            return this;
        }
        

        bool update(int64 now)
        {
            double t = (this.duration_SceneTransition <= 0 ? 1 : Math::max(0, Math::min(1, jdiv(double(this.duration_SceneTransition), double((now - this.start_SceneTransition))))));
            double progress = (1.0 <= t ? 1 : GDPositionTweens::eased(t, this.easing_SceneTransition));
            auto jo1 = int(Math::round(double(this.fromX) + (this.toX - double(this.fromX)) * progress)); this.state.centerWorldView(this.layer, jo1, int(Math::round(double(this.fromY) + (this.toY - double(this.fromY)) * progress)));
            return 1.0 <= t;
        }
}

class GDPositionTweens_SceneTransition : JObjectBase
{
    GDSceneGlobals@ scene_SceneTransition;
    GDInstructionVariables@ variables_SceneTransition;
    string name_SceneTransition;
    string path_SceneTransition;
    string easing_SceneTransition;
    double initial_SceneTransition;
    double target_SceneTransition;
    int64 start_SceneTransition;
    int64 duration_SceneTransition;
        

        GDPositionTweens_SceneTransition@ jinit_GDPositionTweens_SceneTransition(GDSceneGlobals@ scene, GDInstructionVariables@ variables, string name, string path, double target, string easing, int64 start, int64 duration)
        {
            @this.scene_SceneTransition = scene;
            @this.variables_SceneTransition = variables;
            this.name_SceneTransition = name;
            this.path_SceneTransition = path;
            this.target_SceneTransition = target;
            this.easing_SceneTransition = easing;
            this.start_SceneTransition = start;
            this.duration_SceneTransition = duration;
            JObject@ value = variables.get(scene, path);
            this.initial_SceneTransition = ((cast<Number>(value) !is null) ? (cast<Number>(value)).doubleValue() : 0);
            return this;
        }
        

        bool update(int64 now)
        {
            double t = (this.duration_SceneTransition <= 0 ? 1 : Math::min(1, Math::max(0, jdiv(double(this.duration_SceneTransition), double((now - this.start_SceneTransition))))));
            double value = (1.0 <= t ? this.target_SceneTransition : this.initial_SceneTransition + (this.target_SceneTransition - this.initial_SceneTransition) * GDPositionTweens::eased(t, this.easing_SceneTransition));
            this.variables_SceneTransition.set(this.scene_SceneTransition, this.path_SceneTransition, Double::valueOf(value));
            return 1.0 <= t;
        }
}

class GDPositionTweens_Transition : JObjectBase
{
    GDGameLayer@ layer;
    GDObject@ owner;
    string name_SceneTransition;
    bool horizontal;
    double distance;
    bool angular;
    bool resizing;
    bool scaling;
    float initialScaleX;
    float initialScaleY;
    int initialSize;
    bool alpha;
    float initialOpacity;
    int initialAngle;
    string easing_SceneTransition;
    int64 start_SceneTransition;
    int64 duration_SceneTransition;
    bool destroy;
    int advanced;
    double otherDistance;
    int otherAdvanced;
        

        GDPositionTweens_Transition@ jinit_GDPositionTweens_Transition(GDGameLayer@ layer, string name, bool horizontal, double target, string easing, int64 start, int64 duration, bool destroy)
        {
            this.layer = layer;
            @this.owner = layer.gdObject;
            this.name_SceneTransition = name;
            this.horizontal = horizontal;
            this.distance = target - double(((horizontal ? layer.getXP() : layer.getYP())));
            this.easing_SceneTransition = easing;
            this.start_SceneTransition = start;
            this.duration_SceneTransition = duration;
            this.destroy = destroy;
            return this;
        }
        

        double progress(int64 now)
        {
            return (this.duration_SceneTransition <= 0 ? 1.0 : Math::max(0, Math::min(1, jdiv(double(this.duration_SceneTransition), double((now - this.start_SceneTransition))))));
        }
        

        bool update(int64 now)
        {
            if (this.layer.gdObject !is this.owner || this.layer.isDestroyed()) {
                return true;
            }
            double t = this.progress(now);
            this.apply(GDPositionTweens::eased(t, this.easing_SceneTransition));
            if (1.0 <= t && this.destroy) {
                this.layer.setDestroyed(true);
            }
            return 1.0 <= t;
        }
        

        void apply(double progress)
        {
            int amount = int(Math::round(this.distance * progress));
            int delta = amount - this.advanced;
            this.advanced = amount;
            int otherAmount = int(Math::round(this.otherDistance * progress));
            int otherDelta = otherAmount - this.otherAdvanced;
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.scaleX = float((double(this.initialScaleX) + this.distance * progress));
                this.owner.scaleY = float((double(this.initialScaleY) + this.otherDistance * progress));
                this.layer.updateGDObject(0);
            } else if (this.resizing) {
                int dimension = Math::max(0, this.initialSize + amount);
                this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
                this.layer.updateSize();
            } else if (this.alpha) {
                this.layer.gdObject.opacity = float((double(this.initialOpacity) + this.distance * progress));
                this.layer.updateGDObject(0);
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.gdObject.setAngle(int16((this.initialAngle + amount)), this.layer);
                }
            } else if (delta != 0 || otherDelta != 0) {
                auto jo2 = this.layer.getXP() + ((this.horizontal ? delta : otherDelta)); auto jo3 = this.layer.getYP() + ((this.horizontal ? otherDelta : delta)); this.layer.setPosition(jo2, jo3, this.layer.getZP());
                this.layer.updateGDObject(0);
            }
        }
}

class GDPositionTweens_VariableTransition : GDPositionTweens_Transition
{
    GDInstructionVariables@ variables_SceneTransition;
    string path_SceneTransition;
    double initial_SceneTransition;
    double target_SceneTransition;
        

        GDPositionTweens_VariableTransition@ jinit_GDPositionTweens_VariableTransition(GDGameLayer@ layer, string name, string path, GDInstructionVariables@ variables, double target, string easing, int64 start, int64 duration, bool destroy)
        {
            this.jinit_GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, start, duration, destroy);
            @this.variables_SceneTransition = variables;
            this.path_SceneTransition = path;
            this.target_SceneTransition = target;
            JObject@ value = variables.get(this.owner, path);
            this.initial_SceneTransition = ((cast<Number>(value) !is null) ? (cast<Number>(value)).doubleValue() : 0.0);
            return this;
        }
        

        void apply(double progress)
        {
            this.variables_SceneTransition.set(this.owner, this.path_SceneTransition, Double::valueOf((progress == 1.0 ? this.target_SceneTransition : this.initial_SceneTransition + (this.target_SceneTransition - this.initial_SceneTransition) * progress)));
        }
}

