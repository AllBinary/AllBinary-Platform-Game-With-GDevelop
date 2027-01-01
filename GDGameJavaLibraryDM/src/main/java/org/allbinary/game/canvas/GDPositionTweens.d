// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPositionTweens;

import jall;
static import java_util_ArrayList;
static import java_util_HashSet;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDInstructionVariables;

//Updates position relative to the layer's current position, including camera scrolling.
final class GDPositionTweens : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashSet = java_util_HashSet.HashSet;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDInstructionVariables = org_allbinary_game_canvas_GDInstructionVariables.GDInstructionVariables;
    private JObject lockObject; alias lockObject_jfield = lockObject;
    private ArrayList active; alias active_jfield = active;
    private ArrayList sceneTransitions; alias sceneTransitions_jfield = sceneTransitions;
    private ArrayList cameraTransitions; alias cameraTransitions_jfield = cameraTransitions;
    private WeakHashMap completed; alias completed_jfield = completed;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPositionTweens()
{
    this.lockObject = jboxAny(new JObjectBase());
    this.active_jfield = new ArrayList();
    this.sceneTransitions = new ArrayList();
    this.cameraTransitions = new ArrayList();
    this.completed = new WeakHashMap();
}

this()
{
    this.jfields_GDPositionTweens();
}
    

    static double eased(double t, string easing)
    {
        double progress;
        if (jstring_equals("swingFrom", easing) || jstring_equals("easeInBack", easing)) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if (jstring_equals("swingTo", easing) || jstring_equals("easeOutBack", easing)) {
            double u = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if (jstring_equals("bouncePast", easing)) {
            double center = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            double distance = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else if (jstring_equals("easeOutQuad", easing)) {
            progress = t * (2.0 - t);
        } else if (jstring_equals("easeInOutQuad", easing)) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if (jstring_equals("easeInOutCubic", easing)) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if (jstring_equals("easeInOutSine", easing)) {
            progress = (1.0 - Math.cos(t * Math.PI)) / 2.0;
        } else if (jstring_equals("easeOutSine", easing)) {
            progress = Math.sin(t * Math.PI / 2.0);
        } else if (jstring_equals("easeOutExpo", easing)) {
            progress = (t >= 1.0 ? 1 : 1.0 - Math.pow(2, cast(double) (-10) * t));
        } else if (jstring_equals("easeOutCubic", easing)) {
            double inverse = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (jstring_equals("easeInCirc", easing)) {
            progress = 1.0 - Math.sqrt(Math.max(0, 1.0 - t * t));
        } else if (jstring_equals("easeInCubic", easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }
    

    void startCamera(GDInstructionState state, string name, string layer, double x, double y, string easing, long duration)
    {
        {
            auto jmonitor_N89445 = jlockFor(this.lockObject); jmonitor_N89445.enter(); scope(exit) jmonitor_N89445.leave();
            for (int i = this.cameraTransitions.size() - 1; i >= 0; i--) {
                GDPositionTweens.CameraTransition prior = jcast!(GDPositionTweens.CameraTransition)(this.cameraTransitions.get(i));
                if (jstring_equals(prior.name, name) || prior.layer.equals(jbox(layer))) {
                    this.cameraTransitions.remove(i);
                }
            }
            GDPositionTweens.CameraTransition camera = new GDPositionTweens.CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera);
            }
        }
    }
    

    void startSceneVariable(GDSceneGlobals scene, GDInstructionVariables variables, string name, string path, double target, string easing, long start, long duration)
    {
        {
            auto jmonitor_N91472 = jlockFor(this.lockObject); jmonitor_N91472.enter(); scope(exit) jmonitor_N91472.leave();
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if (jstring_equals((jcast!(GDPositionTweens.SceneTransition)(this.sceneTransitions.get(index))).name, name)) {
                    this.sceneTransitions.remove(index);
                }
            }
            GDPositionTweens.SceneTransition transition = new GDPositionTweens.SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition);
            }
        }
    }
    

    void startVariable(GDGameLayer layer, string name, string path, GDInstructionVariables variables, double target, string easing, long start, long duration, bool destroy)
    {
        this.schedule(new GDPositionTweens.VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }
    

    void stop(GDGameLayer layer, string name, bool finish)
    {
        {
            auto jmonitor_N96227 = jlockFor(this.lockObject); jmonitor_N96227.enter(); scope(exit) jmonitor_N96227.leave();
            for (int index = this.active_jfield.size() - 1; index >= 0; index--) {
                GDPositionTweens.Transition item = jcast!(GDPositionTweens.Transition)(this.active_jfield.get(index));
                if (item.layer is layer && jstring_equals(item.name, name)) {
                    this.active_jfield.remove(index);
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
            auto jmonitor_N96817 = jlockFor(this.lockObject); jmonitor_N96817.enter(); scope(exit) jmonitor_N96817.leave();
            this.active_jfield.clear();
            this.sceneTransitions.clear();
            this.cameraTransitions.clear();
            this.completed.clear();
        }
    }
    

    bool finished(GDGameLayer layer, string name)
    {
        {
            auto jmonitor_N96949 = jlockFor(this.lockObject); jmonitor_N96949.enter(); scope(exit) jmonitor_N96949.leave();
            return this.completed.containsKey(layer.gdObject) && (jcast!(HashSet)(this.completed.get(layer.gdObject))).contains(jbox(name));
        }
        return false;
    }
    

    private void complete(GDPositionTweens.Transition transition)
    {
        if (transition.layer.gdObject !is transition.owner || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner);
            return;
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, new HashSet());
        }
        (jcast!(HashSet)(this.completed.get(transition.layer.gdObject))).add(jbox(transition.name));
    }
    

    double progress(GDGameLayer layer, string name, long now)
    {
        {
            auto jmonitor_N97573 = jlockFor(this.lockObject); jmonitor_N97573.enter(); scope(exit) jmonitor_N97573.leave();
            foreach (GDPositionTweens.Transition item; jiterableOf!(GDPositionTweens.Transition)(this.active_jfield)) {
                if (item.layer is layer && item.owner is layer.gdObject && jstring_equals(item.name, name)) {
                    return item.progress(now);
                }
            }
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
        return 0.0;
    }
    

    bool playing(GDGameLayer layer, string name)
    {
        {
            auto jmonitor_N97936 = jlockFor(this.lockObject); jmonitor_N97936.enter(); scope(exit) jmonitor_N97936.leave();
            foreach (GDPositionTweens.Transition item; jiterableOf!(GDPositionTweens.Transition)(this.active_jfield)) {
                if (item.layer is layer && item.owner is layer.gdObject && jstring_equals(item.name, name)) {
                    return true;
                }
            }
            return false;
        }
        return false;
    }
    

    void start(GDGameLayer layer, string name, bool horizontal, double target, string easing, long now, long duration, bool destroy)
    {
        this.schedule(new GDPositionTweens.Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }
    

    void startSize(GDGameLayer layer, string name, bool width, double target, string easing, long now, long duration, bool destroy)
    {
        GDPositionTweens.Transition item = new GDPositionTweens.Transition(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width_jfield : layer.gdObject.height_jfield);
        item.distance = target - item.initialSize;
        this.schedule(item);
    }
    

    void startOpacity(GDGameLayer layer, string name, double target, string easing, long now, long duration, bool destroy)
    {
        GDPositionTweens.Transition transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = Math.max(0, Math.min(255, target)) - transition.initialOpacity;
        this.schedule(transition);
    }
    

    void startScale(GDGameLayer layer, string name, double x, double y, string easing, long now, long duration, bool destroy)
    {
        GDPositionTweens.Transition transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x - transition.initialScaleX;
        transition.otherDistance = y - transition.initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }
    

    void startAngle(GDGameLayer layer, string name, double target, string easing, long now, long duration, bool destroy)
    {
        GDPositionTweens.Transition transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle();
        transition.distance = target - transition.initialAngle;
        this.schedule(transition);
    }
    

    void startPosition(GDGameLayer layer, string name, double x, double y, string easing, long now, long duration, bool destroy)
    {
        GDPositionTweens.Transition transition = new GDPositionTweens.Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = y - cast(double) (layer.getYP());
        this.schedule(transition);
    }
    

    private void schedule(GDPositionTweens.Transition next)
    {
        {
            auto jmonitor_N100989 = jlockFor(this.lockObject); jmonitor_N100989.enter(); scope(exit) jmonitor_N100989.leave();
            for (int index = this.active_jfield.size() - 1; index >= 0; index--) {
                GDPositionTweens.Transition item = jcast!(GDPositionTweens.Transition)(this.active_jfield.get(index));
                if (item.layer == next.layer && jstring_equals(item.name, next.name)) {
                    this.active_jfield.remove(index);
                }
            }
            if (this.completed.containsKey(next.layer.gdObject)) {
                (jcast!(HashSet)(this.completed.get(next.layer.gdObject))).remove(jbox(next.name));
            }
            if (next.update(next.start)) {
                this.complete(next);
            } else {
                this.active_jfield.add(next);
            }
        }
    }
    

    void update(long now)
    {
        {
            auto jmonitor_N101637 = jlockFor(this.lockObject); jmonitor_N101637.enter(); scope(exit) jmonitor_N101637.leave();
            for (int index = this.cameraTransitions.size() - 1; index >= 0; index--) {
                if ((jcast!(GDPositionTweens.CameraTransition)(this.cameraTransitions.get(index))).update(now)) {
                    this.cameraTransitions.remove(index);
                }
            }
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if ((jcast!(GDPositionTweens.SceneTransition)(this.sceneTransitions.get(index))).update(now)) {
                    this.sceneTransitions.remove(index);
                }
            }
            for (int index = this.active_jfield.size() - 1; index >= 0; index--) {
                GDPositionTweens.Transition transition = jcast!(GDPositionTweens.Transition)(this.active_jfield.get(index));
                if (transition.update(now)) {
                    this.active_jfield.remove(index);
                    this.complete(transition);
                }
            }
        }
    }

    static final class CameraTransition : JObjectBase
    {
        GDInstructionState state; alias state_jfield = state;
        string name; alias name_jfield = name;
        string layer; alias layer_jfield = layer;
        string easing; alias easing_jfield = easing;
        int fromX; alias fromX_jfield = fromX;
        int fromY; alias fromY_jfield = fromY;
        double toX = 0; alias toX_jfield = toX;
        double toY = 0; alias toY_jfield = toY;
        long start; alias start_jfield = start;
        long duration; alias duration_jfield = duration;
        

        this(GDInstructionState state, string name, string layer, double x, double y, string easing, long duration)
        {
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
        

        bool update(long now)
        {
            double t = (this.duration <= 0L ? 1 : Math.max(0, Math.min(1, cast(double) ((now - this.start)) / cast(double) (this.duration))));
            double progress = (t >= 1.0 ? 1 : GDPositionTweens.eased(t, this.easing));
            this.state.centerWorldView(this.layer, jprim!(int)(Math.round(cast(double) (this.fromX) + (this.toX - cast(double) (this.fromX)) * progress)), jprim!(int)(Math.round(cast(double) (this.fromY) + (this.toY - cast(double) (this.fromY)) * progress)));
            return t >= 1.0;
        }
    }

    static final class SceneTransition : JObjectBase
    {
        private GDSceneGlobals scene; alias scene_jfield = scene;
        private GDInstructionVariables variables; alias variables_jfield = variables;
        private string name; alias name_jfield = name;
        private string path; alias path_jfield = path;
        private string easing; alias easing_jfield = easing;
        private double initial = 0; alias initial_jfield = initial;
        private double target = 0; alias target_jfield = target;
        private long start; alias start_jfield = start;
        private long duration; alias duration_jfield = duration;
        

        this(GDSceneGlobals scene, GDInstructionVariables variables, string name, string path, double target, string easing, long start, long duration)
        {
            this.scene = scene;
            this.variables = variables;
            this.name = name;
            this.path = path;
            this.target_jfield = target;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            JObject value = jboxAny(variables.get(scene, path));
            this.initial = ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).doubleValue() : 0);
        }
        

        bool update(long now)
        {
            double t = (this.duration <= 0L ? 1 : Math.min(1, Math.max(0, cast(double) ((now - this.start)) / cast(double) (this.duration))));
            double value = (t >= 1.0 ? this.target_jfield : this.initial + (this.target_jfield - this.initial) * GDPositionTweens.eased(t, this.easing));
            this.variables.set(this.scene, this.path, Double.valueOf(value));
            return t >= 1.0;
        }
    }

    static class Transition : JObjectBase
    {
        GDGameLayer layer; alias layer_jfield = layer;
        GDObject owner; alias owner_jfield = owner;
        string name; alias name_jfield = name;
        bool horizontal; alias horizontal_jfield = horizontal;
        double distance = 0; alias distance_jfield = distance;
        bool angular; alias angular_jfield = angular;
        bool resizing; alias resizing_jfield = resizing;
        bool scaling; alias scaling_jfield = scaling;
        float initialScaleX = 0; alias initialScaleX_jfield = initialScaleX;
        float initialScaleY = 0; alias initialScaleY_jfield = initialScaleY;
        int initialSize; alias initialSize_jfield = initialSize;
        bool alpha; alias alpha_jfield = alpha;
        float initialOpacity = 0; alias initialOpacity_jfield = initialOpacity;
        int initialAngle; alias initialAngle_jfield = initialAngle;
        string easing; alias easing_jfield = easing;
        long start; alias start_jfield = start;
        long duration; alias duration_jfield = duration;
        bool destroy; alias destroy_jfield = destroy;
        int advanced; alias advanced_jfield = advanced;
        double otherDistance = 0; alias otherDistance_jfield = otherDistance;
        int otherAdvanced; alias otherAdvanced_jfield = otherAdvanced;
        

        this(GDGameLayer layer, string name, bool horizontal, double target, string easing, long start, long duration, bool destroy)
        {
            this.layer = layer;
            this.owner = layer.gdObject;
            this.name = name;
            this.horizontal = horizontal;
            this.distance = target - cast(double) (((horizontal ? layer.getXP() : layer.getYP())));
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            this.destroy = destroy;
        }
        

        double progress(long now)
        {
            return (this.duration <= 0L ? 1.0 : Math.max(0, Math.min(1, cast(double) ((now - this.start)) / cast(double) (this.duration))));
        }
        

        bool update(long now)
        {
            if (this.layer.gdObject !is this.owner || this.layer.isDestroyed()) {
                return true;
            }
            double t = this.progress(now);
            this.apply(GDPositionTweens.eased(t, this.easing));
            if (t >= 1.0 && this.destroy) {
                this.layer.setDestroyed(true);
            }
            return t >= 1.0;
        }
        

        void apply(double progress)
        {
            int amount = jprim!(int)(Math.round(this.distance * progress));
            int delta = amount - this.advanced;
            this.advanced = amount;
            int otherAmount = jprim!(int)(Math.round(this.otherDistance * progress));
            int otherDelta = otherAmount - this.otherAdvanced;
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.scaleX = cast(float) ((cast(double) (this.initialScaleX) + this.distance * progress));
                this.owner.scaleY = cast(float) ((cast(double) (this.initialScaleY) + this.otherDistance * progress));
                this.layer.updateGDObject(0);
            } else if (this.resizing) {
                int dimension = Math.max(0, this.initialSize + amount);
                this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width_jfield), (this.horizontal ? this.layer.gdObject.height_jfield : dimension));
                this.layer.updateSize();
            } else if (this.alpha) {
                this.layer.gdObject.opacity = cast(float) ((cast(double) (this.initialOpacity) + this.distance * progress));
                this.layer.updateGDObject(0);
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.gdObject.setAngle(cast(short) ((this.initialAngle + amount)), this.layer);
                }
            } else if (delta != 0 || otherDelta != 0) {
                this.layer.setPosition(this.layer.getXP() + ((this.horizontal ? delta : otherDelta)), this.layer.getYP() + ((this.horizontal ? otherDelta : delta)), this.layer.getZP());
                this.layer.updateGDObject(0);
            }
        }
    }

    static final class VariableTransition : GDPositionTweens.Transition
    {
        private GDInstructionVariables variables; alias variables_jfield = variables;
        private string path; alias path_jfield = path;
        private double initial = 0; alias initial_jfield = initial;
        private double target = 0; alias target_jfield = target;
        static if (__traits(hasMember, GDPositionTweens.Transition, "apply") && __traits(getOverloads, GDPositionTweens.Transition, "apply").length > 0) alias apply = GDPositionTweens.Transition.apply;
        

        this(GDGameLayer layer, string name, string path, GDInstructionVariables variables, double target, string easing, long start, long duration, bool destroy)
        {
            super(layer, name, true, layer.getXP(), easing, start, duration, destroy);
            this.variables = variables;
            this.path = path;
            this.target_jfield = target;
            JObject value = jboxAny(variables.get(this.owner, path));
            this.initial = ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).doubleValue() : 0.0);
        }
        

        override void apply(double progress)
        {
            this.variables.set(this.owner, this.path, Double.valueOf((progress == 1.0 ? this.target_jfield : this.initial + (this.target_jfield - this.initial) * progress)));
        }
    }
}

