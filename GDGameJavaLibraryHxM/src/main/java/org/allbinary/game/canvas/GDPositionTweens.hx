// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Updates position relative to the layer's current position, including camera scrolling. 
@:allow(org.allbinary.game.canvas) class GDPositionTweens {
    private final lockObject : Any = {};
    private final active : ArrayList<GDPositionTweens_Transition> = new ArrayList();
    private final sceneTransitions : ArrayList<GDPositionTweens_SceneTransition> = new ArrayList();
    private final cameraTransitions : ArrayList<GDPositionTweens_CameraTransition> = new ArrayList();
    private static function eased(t : Float, easing : String) : Float {
        var progress : Float = 0.0;
        if (("swingFrom" == easing) || ("easeInBack" == easing)) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if (("swingTo" == easing) || ("easeOutBack" == easing)) {
            final u : Float = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if (("bouncePast" == easing)) {
            final center : Float = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            final distance : Float = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else if (("easeOutQuad" == easing)) {
            progress = t * (2.0 - t);
        } else if (("easeInOutQuad" == easing)) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutCubic" == easing)) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if (("easeInOutSine" == easing)) {
            progress = (1.0 - Math.cos(t* jre.lang.JavaNumber.toFloat(Math.PI))) / 2.0;
        } else if (("easeOutSine" == easing)) {
            progress = Math.sin(t* jre.lang.JavaNumber.toFloat(Math.PI) / 2.0);
        } else if (("easeOutExpo" == easing)) {
            progress = (t >= 1.0 ? 1 : 1.0 - Math.pow(2, -10 * t));
        } else if (("easeOutCubic" == easing)) {
            final inverse : Float = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (("easeInCirc" == easing)) {
            progress = 1.0 - Math.sqrt(jre.lang.JavaMath.dmax(0, 1.0 - t * t));
        } else if (("easeInCubic" == easing)) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
    }

    public function startCamera(state : GDInstructionState, name : String, layer : String, x : Float, y : Float, easing : String, duration : haxe.Int64) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN69285 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN69285 { ::jre::lang::JavaMonitor lock; ~JScopeN69285() { lock->leave(); } } jscopeN69285{ {0} }', jmonitorN69285);
        #end
            {
                var i : Int = this.cameraTransitions.size() - 1;
                while (i >= 0) {
                final prior : GDPositionTweens_CameraTransition = this.cameraTransitions.get(i);
                if (jre.lang.JavaObject.equals(prior.name, name) || jre.lang.JavaObject.equals(prior.layer, layer)) {
                    this.cameraTransitions.remove(i);
                }
                    i--;
                }
            }
            final camera : GDPositionTweens_CameraTransition = new GDPositionTweens_CameraTransition(state, name, layer, x, y, easing, duration);
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera);
            }
        }
    }

    // throws Exception
    public function startSceneVariable(scene : GDSceneGlobals, variables : GDInstructionVariables, name : String, path : String, target : Float, easing : String, start : haxe.Int64, duration : haxe.Int64) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN71289 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN71289 { ::jre::lang::JavaMonitor lock; ~JScopeN71289() { lock->leave(); } } jscopeN71289{ {0} }', jmonitorN71289);
        #end
            {
                var index : Int = this.sceneTransitions.size() - 1;
                while (index >= 0) {
                if (jre.lang.JavaObject.equals(this.sceneTransitions.get(index).name, name)) {
                    this.sceneTransitions.remove(index);
                }
                    index--;
                }
            }
            final transition : GDPositionTweens_SceneTransition = new GDPositionTweens_SceneTransition(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition);
            }
        }
    }

    // throws Exception
    public function startVariable(layer : GDGameLayer, name : String, path : String, variables : GDInstructionVariables, target : Float, easing : String, start : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        this.schedule(new GDPositionTweens_VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }

    // throws Exception
    public function stop(layer : GDGameLayer, name : String, finish : Bool) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN76019 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN76019 { ::jre::lang::JavaMonitor lock; ~JScopeN76019() { lock->leave(); } } jscopeN76019{ {0} }', jmonitorN76019);
        #end
            {
                var index : Int = this.active.size() - 1;
                while (index >= 0) {
                final item : GDPositionTweens_Transition = this.active.get(index);
                if (item.layer == layer && jre.lang.JavaObject.equals(item.name, name)) {
                    this.active.remove(index);
                    if (finish && item.update(item.start + item.duration)) {
                        this.complete(item);
                    }
                }
                    index--;
                }
            }
        }
    }

    private final completed : WeakHashMap<GDObject, HashSet<String>> = new WeakHashMap();
    public function clear() : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN76597 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN76597 { ::jre::lang::JavaMonitor lock; ~JScopeN76597() { lock->leave(); } } jscopeN76597{ {0} }', jmonitorN76597);
        #end
            this.active.clear();
            this.sceneTransitions.clear();
            this.cameraTransitions.clear();
            this.completed.clear();
        }
    }

    public function finished(layer : GDGameLayer, name : String) : Bool {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN76729 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN76729 { ::jre::lang::JavaMonitor lock; ~JScopeN76729() { lock->leave(); } } jscopeN76729{ {0} }', jmonitorN76729);
        #end
            return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject).contains(name);
        }
    }

    // throws Exception
    private function complete(transition : GDPositionTweens_Transition) : Void {
        if (transition.layer.gdObject != transition.owner || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner);
            return;
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, new HashSet());
        }
        this.completed.get(transition.layer.gdObject).add(transition.name);
    }

    public function progress(layer : GDGameLayer, name : String, now : haxe.Int64) : Float {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN77321 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN77321 { ::jre::lang::JavaMonitor lock; ~JScopeN77321() { lock->leave(); } } jscopeN77321{ {0} }', jmonitorN77321);
        #end
            for (jforeachN77329 in jre.lang.JavaIterable.of(this.active)) {
                var item : GDPositionTweens_Transition = jforeachN77329;
                if (item.layer == layer && item.owner == layer.gdObject && jre.lang.JavaObject.equals(item.name, name)) {
                    return jre.lang.JavaNumber.toFloat(item.progress(now));
                }
            }
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
    }

    public function playing(layer : GDGameLayer, name : String) : Bool {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN77684 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN77684 { ::jre::lang::JavaMonitor lock; ~JScopeN77684() { lock->leave(); } } jscopeN77684{ {0} }', jmonitorN77684);
        #end
            for (jforeachN77692 in jre.lang.JavaIterable.of(this.active)) {
                var item : GDPositionTweens_Transition = jforeachN77692;
                if (item.layer == layer && item.owner == layer.gdObject && jre.lang.JavaObject.equals(item.name, name)) {
                    return true;
                }
            }
            return false;
        }
    }

    // throws Exception
    public function start(layer : GDGameLayer, name : String, horizontal : Bool, target : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        this.schedule(new GDPositionTweens_Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }

    // throws Exception
    public function startSize(layer : GDGameLayer, name : String, width : Bool, target : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        final item : GDPositionTweens_Transition = new GDPositionTweens_Transition(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = target- jre.lang.JavaNumber.toFloat(item.initialSize);
        this.schedule(item);
    }

    // throws Exception
    public function startOpacity(layer : GDGameLayer, name : String, target : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        final transition : GDPositionTweens_Transition = new GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = cast (jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(255, target))- jre.lang.JavaNumber.toFloat(transition.initialOpacity));
        this.schedule(transition);
    }

    // throws Exception
    public function startScale(layer : GDGameLayer, name : String, x : Float, y : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        final transition : GDPositionTweens_Transition = new GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x- jre.lang.JavaNumber.toFloat(transition.initialScaleX);
        transition.otherDistance = y- jre.lang.JavaNumber.toFloat(transition.initialScaleY);
        layer.setScalable();
        this.schedule(transition);
    }

    // throws Exception
    public function startAngle(layer : GDGameLayer, name : String, target : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        final transition : GDPositionTweens_Transition = new GDPositionTweens_Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle();
        transition.distance = target- jre.lang.JavaNumber.toFloat(transition.initialAngle);
        this.schedule(transition);
    }

    // throws Exception
    public function startPosition(layer : GDGameLayer, name : String, x : Float, y : Float, easing : String, now : haxe.Int64, duration : haxe.Int64, destroy : Bool) : Void {
        final transition : GDPositionTweens_Transition = new GDPositionTweens_Transition(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = y- jre.lang.JavaNumber.toFloat(layer.getYP());
        this.schedule(transition);
    }

    // throws Exception
    private function schedule(next : GDPositionTweens_Transition) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN80737 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN80737 { ::jre::lang::JavaMonitor lock; ~JScopeN80737() { lock->leave(); } } jscopeN80737{ {0} }', jmonitorN80737);
        #end
            {
                var index : Int = this.active.size() - 1;
                while (index >= 0) {
                final item : GDPositionTweens_Transition = this.active.get(index);
                if (item.layer == next.layer && jre.lang.JavaObject.equals(item.name, next.name)) {
                    this.active.remove(index);
                }
                    index--;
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
    public function update(now : haxe.Int64) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN81357 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN81357 { ::jre::lang::JavaMonitor lock; ~JScopeN81357() { lock->leave(); } } jscopeN81357{ {0} }', jmonitorN81357);
        #end
            {
                var index : Int = this.cameraTransitions.size() - 1;
                while (index >= 0) {
                if (this.cameraTransitions.get(index).update(now)) {
                    this.cameraTransitions.remove(index);
                }
                    index--;
                }
            }
            {
                var index : Int = this.sceneTransitions.size() - 1;
                while (index >= 0) {
                if (this.sceneTransitions.get(index).update(now)) {
                    this.sceneTransitions.remove(index);
                }
                    index--;
                }
            }
            {
                var index : Int = this.active.size() - 1;
                while (index >= 0) {
                final transition : GDPositionTweens_Transition = this.active.get(index);
                if (transition.update(now)) {
                    this.active.remove(index);
                    this.complete(transition);
                }
                    index--;
                }
            }
        }
    }

    public function new() {
    }
}

