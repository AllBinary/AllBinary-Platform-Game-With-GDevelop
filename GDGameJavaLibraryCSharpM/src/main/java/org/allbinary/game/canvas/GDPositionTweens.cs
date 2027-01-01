// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Updates position relative to the layer's current position, including camera scrolling. 
public class GDPositionTweens
{
    private readonly object lockObject = new object();
    private readonly ArrayList<Transition> active = new ArrayList<Transition>();
    private readonly ArrayList<SceneTransition> sceneTransitions = new ArrayList<SceneTransition>();
    private readonly ArrayList<CameraTransition> cameraTransitions = new ArrayList<CameraTransition>();
    private static double eased(double t, string easing)
    {
        double progress = 0.0;
        if ("swingFrom".Equals(easing) || "easeInBack".Equals(easing)) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if ("swingTo".Equals(easing) || "easeOutBack".Equals(easing)) {
            double u = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if ("bouncePast".Equals(easing)) {
            double center = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            double distance = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else if ("easeOutQuad".Equals(easing)) {
            progress = t * (2.0 - t);
        } else if ("easeInOutQuad".Equals(easing)) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if ("easeInOutCubic".Equals(easing)) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if ("easeInOutSine".Equals(easing)) {
            progress = (1 - Math.Cos(t * Math.PI)) / 2;
        } else if ("easeOutSine".Equals(easing)) {
            progress = Math.Sin(t * Math.PI / 2);
        } else if ("easeOutExpo".Equals(easing)) {
            progress = (t >= 1.0 ? 1 : 1 - Math.Pow(2, ((double) (-10)) * t));
        } else if ("easeOutCubic".Equals(easing)) {
            double inverse = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if ("easeInCirc".Equals(easing)) {
            progress = 1 - Math.Sqrt(Math.Max(0, 1.0 - t * t));
        } else if ("easeInCubic".Equals(easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }

    public class CameraTransition
    {
        public readonly GDInstructionState state;
        public readonly string name;
        public readonly string layer;
        public readonly string easing;
        public readonly int fromX;
        public readonly int fromY;
        public readonly double toX;
        public readonly double toY;
        public readonly long start;
        public readonly long duration;
        public CameraTransition(GDInstructionState state, string name, string layer, double x, double y, string easing, long duration)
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

        public virtual bool update(long now)
        {
            double t = (this.duration <= 0L ? 1 : Math.Max(0, Math.Min(1, ((double) (now - this.start)) / ((double) this.duration))));
            double progress = (t >= 1.0 ? 1 : GDPositionTweens.eased(t, this.easing));
            this.state.centerWorldView(this.layer, ((int) global::java.lang.JavaMath.round(((double) this.fromX) + (this.toX - ((double) this.fromX)) * progress)), ((int) global::java.lang.JavaMath.round(((double) this.fromY) + (this.toY - ((double) this.fromY)) * progress)));
            return t >= 1.0;
        }

    }
    public virtual void startCamera(GDInstructionState state, string name, string layer, double x, double y, string easing, long duration)
    {
        lock (this.lockObject) {
            for (int i = this.cameraTransitions.size() - 1; i >= 0; i--) {
                CameraTransition prior = this.cameraTransitions.get(i);
                if (prior.name.Equals(name) || prior.layer.Equals(layer)) {
                    this.cameraTransitions.remove(i);
                }
            }
            CameraTransition camera = new CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera);
            }
        }
    }

    public class SceneTransition
    {
        internal readonly GDSceneGlobals scene;
        internal readonly GDInstructionVariables variables;
        internal readonly string name;
        internal readonly string path;
        internal readonly string easing;
        internal readonly double initial;
        internal readonly double target;
        internal readonly long start;
        internal readonly long duration;
        public SceneTransition(GDSceneGlobals scene, GDInstructionVariables variables, string name, string path, double target, string easing, long start, long duration)
        {
            this.scene = scene;
            this.variables = variables;
            this.name = name;
            this.path = path;
            this.target = target;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            object value = variables.get(scene, path);
            this.initial = (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) value))) : 0);
        }

        // throws Exception
        public virtual bool update(long now)
        {
            double t = (this.duration <= 0L ? 1 : Math.Min(1, Math.Max(0, ((double) (now - this.start)) / ((double) this.duration))));
            double value = (t >= 1.0 ? this.target : this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing));
            this.variables.set(this.scene, this.path, value);
            return t >= 1.0;
        }

    }
    // throws Exception
    public virtual void startSceneVariable(GDSceneGlobals scene, GDInstructionVariables variables, string name, string path, double target, string easing, long start, long duration)
    {
        lock (this.lockObject) {
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if (this.sceneTransitions.get(index).name.Equals(name)) {
                    this.sceneTransitions.remove(index);
                }
            }
            SceneTransition transition = new SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition);
            }
        }
    }

    public class Transition
    {
        public readonly GDGameLayer layer;
        public readonly GDObject owner;
        public readonly string name;
        public readonly bool horizontal;
        public double distance;
        public bool angular = false;
        public bool resizing = false;
        public bool scaling = false;
        public float initialScaleX = 0f;
        public float initialScaleY = 0f;
        public int initialSize = 0;
        public bool alpha = false;
        public float initialOpacity = 0f;
        public int initialAngle = 0;
        public readonly string easing;
        public readonly long start;
        public readonly long duration;
        public readonly bool destroy;
        public int advanced = 0;
        public double otherDistance = 0.0;
        public int otherAdvanced = 0;
        public Transition(GDGameLayer layer, string name, bool horizontal, double target, string easing, long start, long duration, bool destroy)
        {
            this.layer = layer;
            this.owner = layer.gdObject;
            this.name = name;
            this.horizontal = horizontal;
            this.distance = target - ((horizontal ? layer.getXP() : layer.getYP()));
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            this.destroy = destroy;
        }

        public virtual double progress(long now)
        {
            return (this.duration <= 0L ? 1.0 : Math.Max(0, Math.Min(1, ((double) (now - this.start)) / ((double) this.duration))));
        }

        // throws Exception
        public virtual bool update(long now)
        {
            if (this.layer.gdObject != this.owner || this.layer.isDestroyed()) {
                return true;
            }
            double t = this.progress(now);
            this.apply(GDPositionTweens.eased(t, this.easing));
            if (t >= 1.0 && this.destroy) {
                this.layer.setDestroyed(true);
            }
            return t >= 1.0;
        }

        // throws Exception
        public virtual void apply(double progress)
        {
            int amount = ((int) global::java.lang.JavaMath.round(this.distance * progress));
            int delta = amount - this.advanced;
            this.advanced = amount;
            int otherAmount = ((int) global::java.lang.JavaMath.round(this.otherDistance * progress));
            int otherDelta = otherAmount - this.otherAdvanced;
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.scaleX = ((float) (((double) this.initialScaleX) + this.distance * progress));
                this.owner.scaleY = ((float) (((double) this.initialScaleY) + this.otherDistance * progress));
                this.layer.updateGDObject(0);
            } else if (this.resizing) {
                int dimension = Math.Max(0, this.initialSize + amount);
                this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
                this.layer.updateSize();
            } else if (this.alpha) {
                this.layer.gdObject.opacity = ((float) (((double) this.initialOpacity) + this.distance * progress));
                this.layer.updateGDObject(0);
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.gdObject.setAngle(unchecked(((short) (this.initialAngle + amount))), this.layer);
                }
            } else if (delta != 0 || otherDelta != 0) {
                this.layer.setPosition(this.layer.getXP() + ((this.horizontal ? delta : otherDelta)), this.layer.getYP() + ((this.horizontal ? otherDelta : delta)), this.layer.getZP());
                this.layer.updateGDObject(0);
            }
        }

    }
    public class VariableTransition : Transition
    {
        internal readonly GDInstructionVariables variables;
        internal readonly string path;
        internal readonly double initial;
        internal readonly double target;
        public VariableTransition(GDGameLayer layer, string name, string path, GDInstructionVariables variables, double target, string easing, long start, long duration, bool destroy) : base(layer, name, true, layer.getXP(), easing, start, duration, destroy)
        {
            // Constructor invocation emitted in the initializer.
            this.variables = variables;
            this.path = path;
            this.target = target;
            object value = variables.get(this.owner, path);
            this.initial = (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) value))) : 0.0);
        }

        // throws Exception
        public override void apply(double progress)
        {
            this.variables.set(this.owner, this.path, (progress == 1.0 ? this.target : this.initial + (this.target - this.initial) * progress));
        }

    }
    // throws Exception
    public virtual void startVariable(GDGameLayer layer, string name, string path, GDInstructionVariables variables, double target, string easing, long start, long duration, bool destroy)
    {
        this.schedule(new VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }

    // throws Exception
    public virtual void stop(GDGameLayer layer, string name, bool finish)
    {
        lock (this.lockObject) {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                Transition item = this.active.get(index);
                if (item.layer == layer && item.name.Equals(name)) {
                    this.active.remove(index);
                    if (finish && item.update(JavaOps.plus(item.start, item.duration))) {
                        this.complete(item);
                    }
                }
            }
        }
    }

    private readonly WeakHashMap<GDObject, HashSet<string>> completed = new WeakHashMap<GDObject, HashSet<string>>();
    public virtual void clear()
    {
        lock (this.lockObject) {
            this.active.clear();
            this.sceneTransitions.clear();
            this.cameraTransitions.clear();
            this.completed.clear();
        }
    }

    public virtual bool finished(GDGameLayer layer, string name)
    {
        lock (this.lockObject) {
            return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject).contains(name);
        }
    }

    // throws Exception
    private void complete(Transition transition)
    {
        if (transition.layer.gdObject != transition.owner || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner);
            return;
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, new HashSet<string>());
        }
        this.completed.get(transition.layer.gdObject).add(transition.name);
    }

    public virtual double progress(GDGameLayer layer, string name, long now)
    {
        lock (this.lockObject) {
            foreach (Transition item in this.active) {
                if (item.layer == layer && item.owner == layer.gdObject && item.name.Equals(name)) {
                    return item.progress(now);
                }
            }
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
    }

    public virtual bool playing(GDGameLayer layer, string name)
    {
        lock (this.lockObject) {
            foreach (Transition item in this.active) {
                if (item.layer == layer && item.owner == layer.gdObject && item.name.Equals(name)) {
                    return true;
                }
            }
            return false;
        }
    }

    // throws Exception
    public virtual void start(GDGameLayer layer, string name, bool horizontal, double target, string easing, long now, long duration, bool destroy)
    {
        this.schedule(new Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }

    // throws Exception
    public virtual void startSize(GDGameLayer layer, string name, bool width, double target, string easing, long now, long duration, bool destroy)
    {
        Transition item = new Transition(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = target - item.initialSize;
        this.schedule(item);
    }

    // throws Exception
    public virtual void startOpacity(GDGameLayer layer, string name, double target, string easing, long now, long duration, bool destroy)
    {
        Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = Math.Max(0, Math.Min(255, target)) - transition.initialOpacity;
        this.schedule(transition);
    }

    // throws Exception
    public virtual void startScale(GDGameLayer layer, string name, double x, double y, string easing, long now, long duration, bool destroy)
    {
        Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x - transition.initialScaleX;
        transition.otherDistance = y - transition.initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }

    // throws Exception
    public virtual void startAngle(GDGameLayer layer, string name, double target, string easing, long now, long duration, bool destroy)
    {
        Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle();
        transition.distance = target - transition.initialAngle;
        this.schedule(transition);
    }

    // throws Exception
    public virtual void startPosition(GDGameLayer layer, string name, double x, double y, string easing, long now, long duration, bool destroy)
    {
        Transition transition = new Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = y - layer.getYP();
        this.schedule(transition);
    }

    // throws Exception
    private void schedule(Transition next)
    {
        lock (this.lockObject) {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                Transition item = this.active.get(index);
                if (item.layer == next.layer && item.name.Equals(next.name)) {
                    this.active.remove(index);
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

    // throws Exception
    public virtual void update(long now)
    {
        lock (this.lockObject) {
            for (int index_swtLocal0 = this.cameraTransitions.size() - 1; index_swtLocal0 >= 0; index_swtLocal0--) {
                if (this.cameraTransitions.get(index_swtLocal0).update(now)) {
                    this.cameraTransitions.remove(index_swtLocal0);
                }
            }
            for (int index_swtLocal1 = this.sceneTransitions.size() - 1; index_swtLocal1 >= 0; index_swtLocal1--) {
                if (this.sceneTransitions.get(index_swtLocal1).update(now)) {
                    this.sceneTransitions.remove(index_swtLocal1);
                }
            }
            for (int index_swtLocal2 = this.active.size() - 1; index_swtLocal2 >= 0; index_swtLocal2--) {
                Transition transition = this.active.get(index_swtLocal2);
                if (transition.update(now)) {
                    this.active.remove(index_swtLocal2);
                    this.complete(transition);
                }
            }
        }
    }

}

