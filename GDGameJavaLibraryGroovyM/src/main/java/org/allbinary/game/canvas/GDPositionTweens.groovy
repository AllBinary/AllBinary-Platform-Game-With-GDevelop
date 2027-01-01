/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Updates position relative to the layer's current position, including camera scrolling. */
@groovy.transform.CompileStatic
final class GDPositionTweens {
    private final Object lockObject = new Object();

    private final ArrayList<Transition> active = new ArrayList<>();

    private final ArrayList<SceneTransition> sceneTransitions = new ArrayList<>();

    private final ArrayList<CameraTransition> cameraTransitions = new ArrayList<>();

    private static double eased(final double t, final String easing) {
        final double progress;
        if ('swingFrom'.equals(easing) || 'easeInBack'.equals(easing)) {
            progress = t * t * (2.70158d * t - 1.70158d);
        } else if ('swingTo'.equals(easing) || 'easeOutBack'.equals(easing)) {
            final double u = t - 1;
            progress = u * u * (2.70158d * u + 1.70158d) + 1;
        } else if ('bouncePast'.equals(easing)) {
            final double center = t < 1 / 2.75d ? 0 : t < 2 / 2.75d ? 1.5d : t < 2.5d / 2.75d ? 2.25d : 2.625d;
            final double distance = 2.75d * t - center;
            progress = center == 0 ? distance * distance : (center == 1.5d ? 1.25d : center == 2.25d ? 1.0625d : 1.015625d) - distance * distance;
        } else if ('easeOutQuad'.equals(easing)) {
            progress = t * (2 - t);
        } else if ('easeInOutQuad'.equals(easing)) {
            progress = t < 0.5d ? 2 * t * t : 1 - 2 * (1 - t) * (1 - t);
        } else if ('easeInOutCubic'.equals(easing)) {
            progress = t < 0.5d ? 4 * t * t * t : 1 - 4 * (1 - t) * (1 - t) * (1 - t);
        } else if ('easeInOutSine'.equals(easing)) {
            progress = (1 - Math.cos(t * Math.PI)) / 2;
        } else if ('easeOutSine'.equals(easing)) {
            progress = Math.sin(t * Math.PI / 2);
        } else if ('easeOutExpo'.equals(easing)) {
            progress = t >= 1 ? 1 : 1 - Math.pow(2, -10 * t);
        } else if ('easeOutCubic'.equals(easing)) {
            final double inverse = 1 - t;
            progress = 1 - inverse * inverse * inverse;
        } else if ('easeInCirc'.equals(easing)) {
            progress = 1 - Math.sqrt(Math.max(0, 1 - t * t));
        } else if ('easeInCubic'.equals(easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }

    private static final class CameraTransition {
        @groovy.transform.PackageScope final GDInstructionState state;

        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final String layer;

        @groovy.transform.PackageScope final String easing;

        @groovy.transform.PackageScope final int fromX;

        @groovy.transform.PackageScope final int fromY;

        @groovy.transform.PackageScope final double toX;

        @groovy.transform.PackageScope final double toY;

        @groovy.transform.PackageScope final long start;

        @groovy.transform.PackageScope final long duration;

        CameraTransition(final GDInstructionState state, final String name, final String layer, final double x, final double y, final String easing, final long duration) {
            this.@state = state;
            this.@name = name;
            this.@layer = layer;
            this.@easing = easing;
            this.@fromX = state.cameraLeft(layer);
            this.@fromY = state.cameraTop(layer);
            this.@toX = x;
            this.@toY = y;
            this.@start = state.sceneTime();
            this.@duration = duration;
        }

        @groovy.transform.PackageScope boolean update(final long now) {
            final double t = this.duration <= 0 ? 1 : Math.max(0, Math.min(1, (now - this.start) / ((double) this.duration)));
            final double progress = t >= 1 ? 1 : GDPositionTweens.eased(t, this.easing);
            this.state.centerWorldView(this.layer, ((int) Math.round(this.fromX + (this.toX - this.fromX) * progress)), ((int) Math.round(this.fromY + (this.toY - this.fromY) * progress)));
            return t >= 1;
        }

    }

    @groovy.transform.PackageScope void startCamera(final GDInstructionState state, final String name, final String layer, final double x, final double y, final String easing, final long duration) {
        synchronized (this.lockObject) {
            for (int i = this.cameraTransitions.size() - 1; i >= 0; i--) {
                final CameraTransition prior = this.cameraTransitions.get(i);
                if (prior.@name.equals(name) || prior.@layer.equals(layer)) {
                    this.cameraTransitions.remove(i);
                }
            }
            final CameraTransition camera = new CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.@start)) {
                this.cameraTransitions.add(camera);
            }
        }
    }

    private static final class SceneTransition {
        private final GDSceneGlobals scene;

        private final GDInstructionVariables variables;

        private final String name;

        private final String path;

        private final String easing;

        private final double initial;

        private final double target;

        private final long start;

        private final long duration;

        SceneTransition(final GDSceneGlobals scene, final GDInstructionVariables variables, final String name, final String path, final double target, final String easing, final long start, final long duration) throws Exception {
            this.@scene = scene;
            this.@variables = variables;
            this.@name = name;
            this.@path = path;
            this.@target = target;
            this.@easing = easing;
            this.@start = start;
            this.@duration = duration;
            final Object value = variables.get(scene, path);
            this.@initial = value instanceof Number ? (((Number) value)).doubleValue() : 0;
        }

        @groovy.transform.PackageScope boolean update(final long now) throws Exception {
            final double t = this.duration <= 0 ? 1 : Math.min(1, Math.max(0, (now - this.start) / ((double) this.duration)));
            final double value = t >= 1 ? this.target : this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing);
            this.variables.set(this.scene, this.path, value);
            return t >= 1;
        }

    }

    @groovy.transform.PackageScope void startSceneVariable(final GDSceneGlobals scene, final GDInstructionVariables variables, final String name, final String path, final double target, final String easing, final long start, final long duration) throws Exception {
        synchronized (this.lockObject) {
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if (this.sceneTransitions.get(index).@name.equals(name)) {
                    this.sceneTransitions.remove(index);
                }
            }
            final SceneTransition transition = new SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition);
            }
        }
    }

    private static class Transition {
        @groovy.transform.PackageScope final GDGameLayer layer;

        @groovy.transform.PackageScope final GDObject owner;

        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final boolean horizontal;

        @groovy.transform.PackageScope double distance;

        @groovy.transform.PackageScope boolean angular;

        @groovy.transform.PackageScope boolean resizing;

        @groovy.transform.PackageScope boolean scaling;

        @groovy.transform.PackageScope float initialScaleX;

        @groovy.transform.PackageScope float initialScaleY;

        @groovy.transform.PackageScope int initialSize;

        @groovy.transform.PackageScope boolean alpha;

        @groovy.transform.PackageScope float initialOpacity;

        @groovy.transform.PackageScope int initialAngle;

        @groovy.transform.PackageScope final String easing;

        @groovy.transform.PackageScope final long start;

        @groovy.transform.PackageScope final long duration;

        @groovy.transform.PackageScope final boolean destroy;

        @groovy.transform.PackageScope int advanced;

        @groovy.transform.PackageScope double otherDistance;

        @groovy.transform.PackageScope int otherAdvanced;

        Transition(final GDGameLayer layer, final String name, final boolean horizontal, final double target, final String easing, final long start, final long duration, final boolean destroy) {
            this.@layer = layer;
            this.@owner = layer.@gdObject;
            this.@name = name;
            this.@horizontal = horizontal;
            this.@distance = target - (horizontal ? layer.getXP() : layer.getYP());
            this.@easing = easing;
            this.@start = start;
            this.@duration = duration;
            this.@destroy = destroy;
        }

        @groovy.transform.PackageScope double progress(final long now) {
            return this.duration <= 0 ? 1.0d : Math.max(0, Math.min(1, (now - this.start) / ((double) this.duration)));
        }

        @groovy.transform.PackageScope boolean update(final long now) throws Exception {
            if (this.layer.@gdObject !== this.owner || this.layer.isDestroyed()) {
                return true;
            }
            final double t = this.progress(now);
            this.apply(GDPositionTweens.eased(t, this.easing));
            if (t >= 1 && this.destroy) {
                this.layer.setDestroyed(true);
            }
            return t >= 1;
        }

        @groovy.transform.PackageScope void apply(final double progress) throws Exception {
            final int amount = ((int) Math.round(this.distance * progress));
            final int delta = amount - this.advanced;
            this.@advanced = amount;
            final int otherAmount = ((int) Math.round(this.otherDistance * progress));
            final int otherDelta = otherAmount - this.otherAdvanced;
            this.@otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.@scaleX = ((float) (this.initialScaleX + this.distance * progress));
                this.owner.@scaleY = ((float) (this.initialScaleY + this.otherDistance * progress));
                this.layer.updateGDObject(0);
            } else if (this.resizing) {
                final int dimension = Math.max(0, this.initialSize + amount);
                this.layer.@gdObject.updateSize(this.horizontal ? dimension : this.layer.@gdObject.@width, this.horizontal ? this.layer.@gdObject.@height : dimension);
                this.layer.updateSize();
            } else if (this.alpha) {
                this.layer.@gdObject.@opacity = ((float) (this.initialOpacity + this.distance * progress));
                this.layer.updateGDObject(0);
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.@gdObject.setAngle(((short) (this.initialAngle + amount)), this.layer);
                }
            } else if (delta != 0 || otherDelta != 0) {
                this.layer.setPosition(this.layer.getXP() + (this.horizontal ? delta : otherDelta), this.layer.getYP() + (this.horizontal ? otherDelta : delta), this.layer.getZP());
                this.layer.updateGDObject(0);
            }
        }

    }

    private static final class VariableTransition extends Transition {
        private final GDInstructionVariables variables;

        private final String path;

        private final double initial;

        private final double target;

        VariableTransition(final GDGameLayer layer, final String name, final String path, final GDInstructionVariables variables, final double target, final String easing, final long start, final long duration, final boolean destroy) throws Exception {
            super(layer, name, true, layer.getXP(), easing, start, duration, destroy);
            this.@variables = variables;
            this.@path = path;
            this.@target = target;
            final Object value = variables.get(this.@owner, path);
            this.@initial = value instanceof Number ? (((Number) value)).doubleValue() : 0.0d;
        }

        @Override
        @groovy.transform.PackageScope void apply(final double progress) throws Exception {
            this.variables.set(this.@owner, this.path, progress == 1.0d ? this.target : this.initial + (this.target - this.initial) * progress);
        }

    }

    @groovy.transform.PackageScope void startVariable(final GDGameLayer layer, final String name, final String path, final GDInstructionVariables variables, final double target, final String easing, final long start, final long duration, final boolean destroy) throws Exception {
        this.schedule(new VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }

    @groovy.transform.PackageScope void stop(final GDGameLayer layer, final String name, final boolean finish) throws Exception {
        synchronized (this.lockObject) {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition item = this.active.get(index);
                if (item.@layer === layer && item.@name.equals(name)) {
                    this.active.remove(index);
                    if (finish && item.update(item.@start + item.@duration)) {
                        this.complete(item);
                    }
                }
            }
        }
    }

    private final WeakHashMap<GDObject, HashSet<String>> completed = new WeakHashMap<>();

    @groovy.transform.PackageScope void clear() {
        synchronized (this.lockObject) {
            this.active.clear();
            this.sceneTransitions.clear();
            this.cameraTransitions.clear();
            this.completed.clear();
        }
    }

    @groovy.transform.PackageScope boolean finished(final GDGameLayer layer, final String name) {
        synchronized (this.lockObject) {
            return this.completed.containsKey(layer.@gdObject) && this.completed.get(layer.@gdObject).contains(name);
        }
    }

    private void complete(final Transition transition) throws Exception {
        if (transition.@layer.@gdObject !== transition.@owner || transition.@layer.isDestroyed()) {
            this.completed.remove(transition.@owner);
            return;
        }
        if (!this.completed.containsKey(transition.@layer.@gdObject)) {
            this.completed.put(transition.@layer.@gdObject, new HashSet<>());
        }
        this.completed.get(transition.@layer.@gdObject).add(transition.@name);
    }

    @groovy.transform.PackageScope double progress(final GDGameLayer layer, final String name, final long now) {
        synchronized (this.lockObject) {
            for (final Transition item : this.active) {
                if (item.@layer === layer && item.@owner === layer.@gdObject && item.@name.equals(name)) {
                    return item.progress(now);
                }
            }
            return this.finished(layer, name) ? 1.0d : 0.0d;
        }
    }

    @groovy.transform.PackageScope boolean playing(final GDGameLayer layer, final String name) {
        synchronized (this.lockObject) {
            for (final Transition item : this.active) {
                if (item.@layer === layer && item.@owner === layer.@gdObject && item.@name.equals(name)) {
                    return true;
                }
            }
            return false;
        }
    }

    @groovy.transform.PackageScope void start(final GDGameLayer layer, final String name, final boolean horizontal, final double target, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        this.schedule(new Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }

    @groovy.transform.PackageScope void startSize(final GDGameLayer layer, final String name, final boolean width, final double target, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        final Transition item = new Transition(layer, name, width, target, easing, now, duration, destroy);
        item.@resizing = true;
        item.@initialSize = width ? layer.@gdObject.@width : layer.@gdObject.@height;
        item.@distance = target - item.@initialSize;
        this.schedule(item);
    }

    @groovy.transform.PackageScope void startOpacity(final GDGameLayer layer, final String name, final double target, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        final Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.@alpha = true;
        transition.@initialOpacity = layer.@gdObject.@opacity;
        transition.@distance = Math.max(0, Math.min(255, target)) - transition.@initialOpacity;
        this.schedule(transition);
    }

    @groovy.transform.PackageScope void startScale(final GDGameLayer layer, final String name, final double x, final double y, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        final Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.@scaling = true;
        transition.@initialScaleX = layer.@gdObject.@scaleX;
        transition.@initialScaleY = layer.@gdObject.@scaleY;
        transition.@distance = x - transition.@initialScaleX;
        transition.@otherDistance = y - transition.@initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }

    @groovy.transform.PackageScope void startAngle(final GDGameLayer layer, final String name, final double target, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        final Transition transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.@angular = true;
        transition.@initialAngle = layer.@gdObject.Angle();
        transition.@distance = target - transition.@initialAngle;
        this.schedule(transition);
    }

    @groovy.transform.PackageScope void startPosition(final GDGameLayer layer, final String name, final double x, final double y, final String easing, final long now, final long duration, final boolean destroy) throws Exception {
        final Transition transition = new Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.@otherDistance = y - layer.getYP();
        this.schedule(transition);
    }

    private void schedule(final Transition next) throws Exception {
        synchronized (this.lockObject) {
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition item = this.active.get(index);
                if (item.@layer === next.@layer && item.@name.equals(next.@name)) {
                    this.active.remove(index);
                }
            }
            if (this.completed.containsKey(next.@layer.@gdObject)) {
                this.completed.get(next.@layer.@gdObject).remove(next.@name);
            }
            if (next.update(next.@start)) {
                this.complete(next);
            } else {
                this.active.add(next);
            }
        }
    }

    @groovy.transform.PackageScope void update(final long now) throws Exception {
        synchronized (this.lockObject) {
            for (int index = this.cameraTransitions.size() - 1; index >= 0; index--) {
                if (this.cameraTransitions.get(index).update(now)) {
                    this.cameraTransitions.remove(index);
                }
            }
            for (int index = this.sceneTransitions.size() - 1; index >= 0; index--) {
                if (this.sceneTransitions.get(index).update(now)) {
                    this.sceneTransitions.remove(index);
                }
            }
            for (int index = this.active.size() - 1; index >= 0; index--) {
                final Transition transition = this.active.get(index);
                if (transition.update(now)) {
                    this.active.remove(index);
                    this.complete(transition);
                }
            }
        }
    }

}


