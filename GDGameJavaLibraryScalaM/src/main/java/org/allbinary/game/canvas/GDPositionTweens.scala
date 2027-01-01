/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashSet
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Updates position relative to the layer's current position, including camera scrolling. */
final class GDPositionTweens {
    import _root_.org.allbinary.game.canvas.GDPositionTweens.{*}

    private val lockObject : Object = new Object()

    private val active : ArrayList[Transition] = new ArrayList()

    private val sceneTransitions : ArrayList[SceneTransition] = new ArrayList()

    private val cameraTransitions : ArrayList[CameraTransition] = new ArrayList()

    private val completed : WeakHashMap[GDObject, HashSet[String]] = new WeakHashMap()

    def startCamera(state : GDInstructionState, name : String, layer : String, x : Double, y : Double, easing : String, duration : Long) : Unit = {
        this.lockObject.synchronized {

            {
                var i : Int = this.cameraTransitions.size() - 1
                while (i >= 0) {
                    val prior : CameraTransition = this.cameraTransitions.get(i)
                    if (prior.name.equals(name) || prior.layer.equals(layer)) {
                        this.cameraTransitions.remove(i)
                    }
                    i -= 1
                }
            }
            val camera : CameraTransition = new CameraTransition(state, name, layer, x, y, easing, duration)
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera)
            }
        }
    }

    def startSceneVariable(scene : GDSceneGlobals, variables : GDInstructionVariables, name : String, path : String, target : Double, easing : String, start : Long, duration : Long) : Unit = {
        this.lockObject.synchronized {

            {
                var index : Int = this.sceneTransitions.size() - 1
                while (index >= 0) {
                    if (this.sceneTransitions.get(index).name.equals(name)) {
                        this.sceneTransitions.remove(index)
                    }
                    index -= 1
                }
            }
            val transition : SceneTransition = new SceneTransition(scene, variables, name, path, target, easing, start, duration)
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition)
            }
        }
    }

    def startVariable(layer : GDGameLayer, name : String, path : String, variables : GDInstructionVariables, target : Double, easing : String, start : Long, duration : Long, destroy : Boolean) : Unit = {
        this.schedule(new VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
    }

    def stop(layer : GDGameLayer, name : String, finish : Boolean) : Unit = {
        this.lockObject.synchronized {

            {
                var index : Int = this.active.size() - 1
                while (index >= 0) {
                    val item : Transition = this.active.get(index)
                    if ((item.layer eq layer) && item.name.equals(name)) {
                        this.active.remove(index)
                        if (finish && item.update(item.start + item.duration)) {
                            this.complete(item)
                        }
                    }
                    index -= 1
                }
            }
        }
    }

    def clear() : Unit = {
        this.lockObject.synchronized {
            this.active.clear()
            this.sceneTransitions.clear()
            this.cameraTransitions.clear()
            this.completed.clear()
        }
    }

    def finished(layer : GDGameLayer, name : String) : Boolean = {
        this.lockObject.synchronized {
            return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject).contains(name)
        }
        throw new IllegalStateException()
    }

    private def complete(transition : Transition) : Unit = {
        if ((transition.layer.gdObject ne transition.owner) || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner)
            return
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, new HashSet())
        }
        this.completed.get(transition.layer.gdObject).add(transition.name)
    }

    def progress(layer : GDGameLayer, name : String, now : Long) : Double = {
        this.lockObject.synchronized {

            {
                val iterator_N98180 = this.active.iterator()
                while (iterator_N98180.hasNext()) {
                    val item : Transition = iterator_N98180.next().asInstanceOf[Transition]
                    if (((item.layer eq layer) && (item.owner eq layer.gdObject)) && item.name.equals(name)) {
                        return item.progress(now)
                    }
                }
            }
            return (if (this.finished(layer, name)) 1.0 else 0.0)
        }
        throw new IllegalStateException()
    }

    def playing(layer : GDGameLayer, name : String) : Boolean = {
        this.lockObject.synchronized {

            {
                val iterator_N98543 = this.active.iterator()
                while (iterator_N98543.hasNext()) {
                    val item : Transition = iterator_N98543.next().asInstanceOf[Transition]
                    if (((item.layer eq layer) && (item.owner eq layer.gdObject)) && item.name.equals(name)) {
                        return true
                    }
                }
            }
            return false
        }
        throw new IllegalStateException()
    }

    def start(layer : GDGameLayer, name : String, horizontal : Boolean, target : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        this.schedule(new Transition(layer, name, horizontal, target, easing, now, duration, destroy))
    }

    def startSize(layer : GDGameLayer, name : String, width : Boolean, target : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        val item : Transition = new Transition(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = (if (width) layer.gdObject.width else layer.gdObject.height)
        item.distance = target - item.initialSize
        this.schedule(item)
    }

    def startOpacity(layer : GDGameLayer, name : String, target : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        val transition : Transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = Math.max(0, Math.min(255, target)) - transition.initialOpacity
        this.schedule(transition)
    }

    def startScale(layer : GDGameLayer, name : String, x : Double, y : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        val transition : Transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = x - transition.initialScaleX
        transition.otherDistance = y - transition.initialScaleY
        layer.setScalable()
        this.schedule(transition)
    }

    def startAngle(layer : GDGameLayer, name : String, target : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        val transition : Transition = new Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = layer.gdObject.Angle()
        transition.distance = target - transition.initialAngle
        this.schedule(transition)
    }

    def startPosition(layer : GDGameLayer, name : String, x : Double, y : Double, easing : String, now : Long, duration : Long, destroy : Boolean) : Unit = {
        val transition : Transition = new Transition(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = y - layer.getYP()
        this.schedule(transition)
    }

    private def schedule(next : Transition) : Unit = {
        this.lockObject.synchronized {

            {
                var index : Int = this.active.size() - 1
                while (index >= 0) {
                    val item : Transition = this.active.get(index)
                    if ((item.layer eq next.layer) && item.name.equals(next.name)) {
                        this.active.remove(index)
                    }
                    index -= 1
                }
            }
            if (this.completed.containsKey(next.layer.gdObject)) {
                this.completed.get(next.layer.gdObject).remove(next.name)
            }
            if (next.update(next.start)) {
                this.complete(next)
            } else {
                this.active.add(next)
            }
        }
    }

    def update(now : Long) : Unit = {
        this.lockObject.synchronized {

            {
                var index : Int = this.cameraTransitions.size() - 1
                while (index >= 0) {
                    if (this.cameraTransitions.get(index).update(now)) {
                        this.cameraTransitions.remove(index)
                    }
                    index -= 1
                }
            }

            {
                var index : Int = this.sceneTransitions.size() - 1
                while (index >= 0) {
                    if (this.sceneTransitions.get(index).update(now)) {
                        this.sceneTransitions.remove(index)
                    }
                    index -= 1
                }
            }

            {
                var index : Int = this.active.size() - 1
                while (index >= 0) {
                    val transition : Transition = this.active.get(index)
                    if (transition.update(now)) {
                        this.active.remove(index)
                        this.complete(transition)
                    }
                    index -= 1
                }
            }
        }
    }

}

object GDPositionTweens {
    private def eased(t : Double, easing : String) : Double = {
        var progress : Double = 0.0
        if ("swingFrom".equals(easing) || "easeInBack".equals(easing)) {
            progress = (t * t) * ((2.70158 * t) - 1.70158)
        } else if ("swingTo".equals(easing) || "easeOutBack".equals(easing)) {
            val u : Double = t - 1
            progress = ((u * u) * ((2.70158 * u) + 1.70158)) + 1
        } else if ("bouncePast".equals(easing)) {
            val center : Double = (if (t < (1 / 2.75)) 0 else (if (t < (2 / 2.75)) 1.5 else (if (t < (2.5 / 2.75)) 2.25 else 2.625)))
            val distance : Double = (2.75 * t) - center
            progress = (if (center == 0) distance * distance else ((if (center == 1.5) 1.25 else (if (center == 2.25) 1.0625 else 1.015625))) - (distance * distance))
        } else if ("easeOutQuad".equals(easing)) {
            progress = t * (2 - t)
        } else if ("easeInOutQuad".equals(easing)) {
            progress = (if (t < 0.5) (2 * t) * t else 1 - ((2 * (1 - t)) * (1 - t)))
        } else if ("easeInOutCubic".equals(easing)) {
            progress = (if (t < 0.5) ((4 * t) * t) * t else 1 - (((4 * (1 - t)) * (1 - t)) * (1 - t)))
        } else if ("easeInOutSine".equals(easing)) {
            progress = (1 - Math.cos(t * Math.PI)) / 2
        } else if ("easeOutSine".equals(easing)) {
            progress = Math.sin((t * Math.PI) / 2)
        } else if ("easeOutExpo".equals(easing)) {
            progress = (if (t >= 1) 1 else 1 - Math.pow(2, -10 * t))
        } else if ("easeOutCubic".equals(easing)) {
            val inverse : Double = 1 - t
            progress = 1 - ((inverse * inverse) * inverse)
        } else if ("easeInCirc".equals(easing)) {
            progress = 1 - Math.sqrt(Math.max(0, 1 - (t * t)))
        } else if ("easeInCubic".equals(easing)) {
            progress = (t * t) * t
        } else {
            progress = t
        }
        return progress
    }

    final class CameraTransition(param_state : GDInstructionState, param_name : String, param_layer : String, param_x : Double, param_y : Double, param_easing : String, param_duration : Long) {

        var state : GDInstructionState = scala.compiletime.uninitialized

        var name : String = scala.compiletime.uninitialized

        var layer : String = scala.compiletime.uninitialized

        var easing : String = scala.compiletime.uninitialized

        var fromX : Int = scala.compiletime.uninitialized

        var fromY : Int = scala.compiletime.uninitialized

        var toX : Double = scala.compiletime.uninitialized

        var toY : Double = scala.compiletime.uninitialized

        var start : Long = scala.compiletime.uninitialized

        var duration : Long = scala.compiletime.uninitialized

        //Constructor
        {
            val state : GDInstructionState = param_state
            val name : String = param_name
            val layer : String = param_layer
            val x : Double = param_x
            val y : Double = param_y
            val easing : String = param_easing
            val duration : Long = param_duration
            this.state = state
            this.name = name
            this.layer = layer
            this.easing = easing
            this.fromX = state.cameraLeft(layer)
            this.fromY = state.cameraTop(layer)
            this.toX = x
            this.toY = y
            this.start = state.sceneTime()
            this.duration = duration
        }

        def update(now : Long) : Boolean = {
            val t : Double = (if (this.duration <= 0) 1 else Math.max(0, Math.min(1, (now - this.start) / this.duration.toDouble)))
            val progress : Double = (if (t >= 1) 1 else GDPositionTweens.eased(t, this.easing))
            this.state.centerWorldView(this.layer, Math.round(this.fromX + ((this.toX - this.fromX) * progress)).toInt, Math.round(this.fromY + ((this.toY - this.fromY) * progress)).toInt)
            return t >= 1
        }

    }

    final class SceneTransition(param_scene : GDSceneGlobals, param_variables : GDInstructionVariables, param_name : String, param_path : String, param_target : Double, param_easing : String, param_start : Long, param_duration : Long) {

        private[GDPositionTweens] var scene : GDSceneGlobals = scala.compiletime.uninitialized

        private[GDPositionTweens] var variables : GDInstructionVariables = scala.compiletime.uninitialized

        private[GDPositionTweens] var name : String = scala.compiletime.uninitialized

        private[GDPositionTweens] var path : String = scala.compiletime.uninitialized

        private[GDPositionTweens] var easing : String = scala.compiletime.uninitialized

        private[GDPositionTweens] var initial : Double = scala.compiletime.uninitialized

        private[GDPositionTweens] var target : Double = scala.compiletime.uninitialized

        private[GDPositionTweens] var start : Long = scala.compiletime.uninitialized

        private[GDPositionTweens] var duration : Long = scala.compiletime.uninitialized

        //Constructor
        {
            val scene : GDSceneGlobals = param_scene
            val variables : GDInstructionVariables = param_variables
            val name : String = param_name
            val path : String = param_path
            val target : Double = param_target
            val easing : String = param_easing
            val start : Long = param_start
            val duration : Long = param_duration
            this.scene = scene
            this.variables = variables
            this.name = name
            this.path = path
            this.target = target
            this.easing = easing
            this.start = start
            this.duration = duration
            val value : Object = variables.get(scene, path)
            this.initial = (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).doubleValue() else 0)
        }

        def update(now : Long) : Boolean = {
            val t : Double = (if (this.duration <= 0) 1 else Math.min(1, Math.max(0, (now - this.start) / this.duration.toDouble)))
            val value : Double = (if (t >= 1) this.target else this.initial + ((this.target - this.initial) * GDPositionTweens.eased(t, this.easing)))
            this.variables.set(this.scene, this.path, _root_.java.lang.Double.valueOf(value))
            return t >= 1
        }

    }

    class Transition(param_layer : GDGameLayer, param_name : String, param_horizontal : Boolean, param_target : Double, param_easing : String, param_start : Long, param_duration : Long, param_destroy : Boolean) {

        var layer : GDGameLayer = scala.compiletime.uninitialized

        var owner : GDObject = scala.compiletime.uninitialized

        var name : String = scala.compiletime.uninitialized

        var horizontal : Boolean = scala.compiletime.uninitialized

        var distance : Double = scala.compiletime.uninitialized

        var angular : Boolean = scala.compiletime.uninitialized

        var resizing : Boolean = scala.compiletime.uninitialized

        var scaling : Boolean = scala.compiletime.uninitialized

        var initialScaleX : Float = scala.compiletime.uninitialized

        var initialScaleY : Float = scala.compiletime.uninitialized

        var initialSize : Int = scala.compiletime.uninitialized

        var alpha : Boolean = scala.compiletime.uninitialized

        var initialOpacity : Float = scala.compiletime.uninitialized

        var initialAngle : Int = scala.compiletime.uninitialized

        var easing : String = scala.compiletime.uninitialized

        var start : Long = scala.compiletime.uninitialized

        var duration : Long = scala.compiletime.uninitialized

        var destroy : Boolean = scala.compiletime.uninitialized

        var advanced : Int = scala.compiletime.uninitialized

        var otherDistance : Double = scala.compiletime.uninitialized

        var otherAdvanced : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val name : String = param_name
            val horizontal : Boolean = param_horizontal
            val target : Double = param_target
            val easing : String = param_easing
            val start : Long = param_start
            val duration : Long = param_duration
            val destroy : Boolean = param_destroy
            this.layer = layer
            this.owner = layer.gdObject
            this.name = name
            this.horizontal = horizontal
            this.distance = target - ((if (horizontal) layer.getXP() else layer.getYP()))
            this.easing = easing
            this.start = start
            this.duration = duration
            this.destroy = destroy
        }

        def progress(now : Long) : Double = {
            return (if (this.duration <= 0) 1.0 else Math.max(0, Math.min(1, (now - this.start) / this.duration.toDouble)))
        }

        def update(now : Long) : Boolean = {
            if ((this.layer.gdObject ne this.owner) || this.layer.isDestroyed()) {
                return true
            }
            val t : Double = this.progress(now)
            this.apply(GDPositionTweens.eased(t, this.easing))
            if ((t >= 1) && this.destroy) {
                this.layer.setDestroyed(true)
            }
            return t >= 1
        }

        def apply(progress : Double) : Unit = {
            val amount : Int = Math.round(this.distance * progress).toInt
            val delta : Int = amount - this.advanced
            this.advanced = amount
            val otherAmount : Int = Math.round(this.otherDistance * progress).toInt
            val otherDelta : Int = otherAmount - this.otherAdvanced
            this.otherAdvanced = otherAmount
            if (this.scaling) {
                this.owner.scaleX = (this.initialScaleX + (this.distance * progress)).toFloat
                this.owner.scaleY = (this.initialScaleY + (this.otherDistance * progress)).toFloat
                this.layer.updateGDObject(0)
            } else if (this.resizing) {
                val dimension : Int = Math.max(0, this.initialSize + amount)
                this.layer.gdObject.updateSize((if (this.horizontal) dimension else this.layer.gdObject.width), (if (this.horizontal) this.layer.gdObject.height else dimension))
                this.layer.updateSize()
            } else if (this.alpha) {
                this.layer.gdObject.opacity = (this.initialOpacity + (this.distance * progress)).toFloat
                this.layer.updateGDObject(0)
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer.gdObject.setAngle((this.initialAngle + amount).toShort, this.layer)
                }
            } else if ((delta != 0) || (otherDelta != 0)) {
                this.layer.setPosition(this.layer.getXP() + ((if (this.horizontal) delta else otherDelta)), this.layer.getYP() + ((if (this.horizontal) otherDelta else delta)), this.layer.getZP())
                this.layer.updateGDObject(0)
            }
        }

    }

    final class VariableTransition(param_layer : GDGameLayer, param_name : String, param_path : String, param_variables : GDInstructionVariables, param_target : Double, param_easing : String, param_start : Long, param_duration : Long, param_destroy : Boolean) extends Transition(param_layer, param_name, true, param_layer.getXP(), param_easing, param_start, param_duration, param_destroy) {

        private[GDPositionTweens] var variables : GDInstructionVariables = scala.compiletime.uninitialized

        private[GDPositionTweens] var path : String = scala.compiletime.uninitialized

        private[GDPositionTweens] var initial : Double = scala.compiletime.uninitialized

        private[GDPositionTweens] var target : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val name : String = param_name
            val path : String = param_path
            val variables : GDInstructionVariables = param_variables
            val target : Double = param_target
            val easing : String = param_easing
            val start : Long = param_start
            val duration : Long = param_duration
            val destroy : Boolean = param_destroy
            this.variables = variables
            this.path = path
            this.target = target
            val value : Object = variables.get(this.owner, path)
            this.initial = (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).doubleValue() else 0.0)
        }

        override def apply(progress : Double) : Unit = {
            this.variables.set(this.owner, this.path, _root_.java.lang.Double.valueOf((if (progress == 1.0) this.target else this.initial + ((this.target - this.initial) * progress))))
        }

    }

}


