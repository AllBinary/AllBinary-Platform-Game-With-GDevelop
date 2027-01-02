
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.HashSet
import java.util.WeakHashMap

open class GDPositionTweens : java.lang.Object {
    companion object {
        private fun eased(t: Double, easing: String?): Double {
            var progress: Double = 0.0
            if ("swingFrom".equals(easing) || "easeInBack".equals(easing)) {
                progress = t * t * (2.70158 * t - 1.70158)
            } else if ("swingTo".equals(easing) || "easeOutBack".equals(easing)) {
                val u: Double = t - 1.0
                progress = u * u * (2.70158 * u + 1.70158) + 1.0
            } else if ("bouncePast".equals(easing)) {
                val center: Double = if (t < 1.0 / 2.75) 0.0 else if (t < 2.0 / 2.75) 1.5 else if (t < 2.5 / 2.75) 2.25 else 2.625
                val distance: Double = 2.75 * t - center
                progress = if (center == 0.0) distance * distance else (if (center == 1.5) 1.25 else if (center == 2.25) 1.0625 else 1.015625) - distance * distance
            } else if ("easeOutQuad".equals(easing)) {
                progress = t * (2.0 - t)
            } else if ("easeInOutQuad".equals(easing)) {
                progress = if (t < 0.5) 2.0 * t * t else 1.0 - 2.0 * (1.0 - t) * (1.0 - t)
            } else if ("easeInOutCubic".equals(easing)) {
                progress = if (t < 0.5) 4.0 * t * t * t else 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t)
            } else if ("easeInOutSine".equals(easing)) {
                progress = (1.0 - Math.cos(t * Math.PI)) / 2.0
            } else if ("easeOutSine".equals(easing)) {
                progress = Math.sin(t * Math.PI / 2.0)
            } else if ("easeOutExpo".equals(easing)) {
                progress = if (t >= 1.0) 1.0 else 1.0 - Math.pow(2.0, -10.0 * t)
            } else if ("easeOutCubic".equals(easing)) {
                val inverse: Double = 1.0 - t
                progress = 1.0 - inverse * inverse * inverse
            } else if ("easeInCirc".equals(easing)) {
                progress = 1.0 - Math.sqrt(Math.max(0.0, 1.0 - t * t))
            } else if ("easeInCubic".equals(easing)) {
                progress = t * t * t
            } else {
                progress = t
            }
            return progress
        }

    }

    constructor() : super()

    private val lockObject: Any = java.lang.Object()

    private val active: ArrayList<GDPositionTweens.Transition?> = ArrayList<GDPositionTweens.Transition?>()

    private val sceneTransitions: ArrayList<GDPositionTweens.SceneTransition?> = ArrayList<GDPositionTweens.SceneTransition?>()

    private val cameraTransitions: ArrayList<GDPositionTweens.CameraTransition?> = ArrayList<GDPositionTweens.CameraTransition?>()

    open class CameraTransition : java.lang.Object {
        @JvmField var state: GDInstructionState? = null

        @JvmField var name: String? = null

        @JvmField var layer: String? = null

        @JvmField var easing: String? = null

        @JvmField var fromX: Int = 0

        @JvmField var fromY: Int = 0

        @JvmField var toX: Double = 0.0

        @JvmField var toY: Double = 0.0

        @JvmField var start: Long = 0L

        @JvmField var duration: Long = 0L

        constructor(state: GDInstructionState?, name: String?, layer: String?, x: Double, y: Double, easing: String?, duration: Long) : super() {
            this.state = state
            this.name = name
            this.layer = layer
            this.easing = easing
            this.fromX = state!!.cameraLeft(layer)
            this.fromY = state!!.cameraTop(layer)
            this.toX = x
            this.toY = y
            this.start = state!!.sceneTime()
            this.duration = duration
        }

        open fun update(now: Long): Boolean {
            val t: Double = if (this.duration <= 0L) 1.0 else Math.max(0.0, Math.min(1.0, (now - this.start).toDouble() / this.duration.toDouble()))
            val progress: Double = if (t >= 1.0) 1.0 else GDPositionTweens.eased(t, this.easing)
            this.state!!.centerWorldView(this.layer, Math.round(this.fromX.toDouble() + (this.toX - this.fromX.toDouble()) * progress).toInt(), Math.round(this.fromY.toDouble() + (this.toY - this.fromY.toDouble()) * progress).toInt())
            return t >= 1.0
        }

    }

    open fun startCamera(state: GDInstructionState?, name: String?, layer: String?, x: Double, y: Double, easing: String?, duration: Long) {
        kotlin.synchronized(this.lockObject) {
            var i: Int = this.cameraTransitions.size - 1
            while (i >= 0) {
                val prior: GDPositionTweens.CameraTransition? = this.cameraTransitions.get(i)
                if (prior!!.name!!.equals(name) || prior!!.layer!!.equals(layer)) {
                    this.cameraTransitions.removeAt(i)
                }
                i--
            }
            val camera: GDPositionTweens.CameraTransition = GDPositionTweens.CameraTransition(state, name, layer, x, y, easing, duration)
            if (!camera.update(camera.start)) {
                this.cameraTransitions.add(camera)
            }
        }
    }

    open class SceneTransition : java.lang.Object {
        private var scene: GDSceneGlobals? = null

        private var variables: GDInstructionVariables? = null

        internal var name: String? = null

        private var path: String? = null

        private var easing: String? = null

        private var initial: Double = 0.0

        private var target: Double = 0.0

        private var start: Long = 0L

        private var duration: Long = 0L

        constructor(scene: GDSceneGlobals?, variables: GDInstructionVariables?, name: String?, path: String?, target: Double, easing: String?, start: Long, duration: Long) : super() {
            this.scene = scene
            this.variables = variables
            this.name = name
            this.path = path
            this.target = target
            this.easing = easing
            this.start = start
            this.duration = duration
            val value: Any? = variables!!.get(scene, path)
            this.initial = if (value is Number) (value as Number?)!!.toDouble() else 0.0
        }

        open fun update(now: Long): Boolean {
            val t: Double = if (this.duration <= 0L) 1.0 else Math.min(1.0, Math.max(0.0, (now - this.start).toDouble() / this.duration.toDouble()))
            val value: Double = if (t >= 1.0) this.target else this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing)
            this.variables!!.set(this.scene, this.path, value)
            return t >= 1.0
        }

    }

    open fun startSceneVariable(scene: GDSceneGlobals?, variables: GDInstructionVariables?, name: String?, path: String?, target: Double, easing: String?, start: Long, duration: Long) {
        kotlin.synchronized(this.lockObject) {
            var index: Int = this.sceneTransitions.size - 1
            while (index >= 0) {
                if (this.sceneTransitions.get(index)!!.name!!.equals(name)) {
                    this.sceneTransitions.removeAt(index)
                }
                index--
            }
            val transition: GDPositionTweens.SceneTransition = GDPositionTweens.SceneTransition(scene, variables, name, path, target, easing, start, duration)
            if (!transition.update(start)) {
                this.sceneTransitions.add(transition)
            }
        }
    }

    open class Transition : java.lang.Object {
        @JvmField var layer: GDGameLayer? = null

        @JvmField var owner: GDObject? = null

        @JvmField var name: String? = null

        @JvmField var horizontal: Boolean = false

        @JvmField var distance: Double = 0.0

        @JvmField var angular: Boolean = false

        @JvmField var resizing: Boolean = false

        @JvmField var scaling: Boolean = false

        @JvmField var initialScaleX: Float = 0.0f

        @JvmField var initialScaleY: Float = 0.0f

        @JvmField var initialSize: Int = 0

        @JvmField var alpha: Boolean = false

        @JvmField var initialOpacity: Float = 0.0f

        @JvmField var initialAngle: Int = 0

        @JvmField var easing: String? = null

        @JvmField var start: Long = 0L

        @JvmField var duration: Long = 0L

        @JvmField var destroy: Boolean = false

        @JvmField var advanced: Int = 0

        @JvmField var otherDistance: Double = 0.0

        @JvmField var otherAdvanced: Int = 0

        constructor(layer: GDGameLayer?, name: String?, horizontal: Boolean, target: Double, easing: String?, start: Long, duration: Long, destroy: Boolean) : super() {
            this.layer = layer
            this.owner = layer!!.gdObject
            this.name = name
            this.horizontal = horizontal
            this.distance = target - (if (horizontal) layer!!.getXP() else layer!!.getYP()).toDouble()
            this.easing = easing
            this.start = start
            this.duration = duration
            this.destroy = destroy
        }

        open fun progress(now: Long): Double {
            return if (this.duration <= 0L) 1.0 else Math.max(0.0, Math.min(1.0, (now - this.start).toDouble() / this.duration.toDouble()))
        }

        open fun update(now: Long): Boolean {
            if (this.layer!!.gdObject !== this.owner || this.layer!!.isDestroyed()) {
                return true
            }
            val t: Double = this.progress(now)
            this.apply(GDPositionTweens.eased(t, this.easing))
            if (t >= 1.0 && this.destroy) {
                this.layer!!.setDestroyed(true)
            }
            return t >= 1.0
        }

        open fun apply(progress: Double) {
            val amount: Int = Math.round(this.distance * progress).toInt()
            val delta: Int = amount - this.advanced
            this.advanced = amount
            val otherAmount: Int = Math.round(this.otherDistance * progress).toInt()
            val otherDelta: Int = otherAmount - this.otherAdvanced
            this.otherAdvanced = otherAmount
            if (this.scaling) {
                this.owner!!.scaleX = (this.initialScaleX.toDouble() + this.distance * progress).toFloat()
                this.owner!!.scaleY = (this.initialScaleY.toDouble() + this.otherDistance * progress).toFloat()
                this.layer!!.updateGDObject(0L)
            } else if (this.resizing) {
                val dimension: Int = Math.max(0, this.initialSize + amount)
                this.layer!!.gdObject.updateSize(if (this.horizontal) dimension else this.layer!!.gdObject.width, if (this.horizontal) this.layer!!.gdObject.height else dimension)
                this.layer!!.updateSize()
            } else if (this.alpha) {
                this.layer!!.gdObject.opacity = (this.initialOpacity.toDouble() + this.distance * progress).toFloat()
                this.layer!!.updateGDObject(0L)
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer!!.gdObject.setAngle((this.initialAngle + amount).toShort(), this.layer)
                }
            } else if (delta != 0 || otherDelta != 0) {
                this.layer!!.setPosition(this.layer!!.getXP() + (if (this.horizontal) delta else otherDelta), this.layer!!.getYP() + (if (this.horizontal) otherDelta else delta), this.layer!!.getZP())
                this.layer!!.updateGDObject(0L)
            }
        }

    }

    open class VariableTransition : GDPositionTweens.Transition {
        private var variables: GDInstructionVariables? = null

        private var path: String? = null

        private var initial: Double = 0.0

        private var target: Double = 0.0

        constructor(layer: GDGameLayer?, name: String?, path: String?, variables: GDInstructionVariables?, target: Double, easing: String?, start: Long, duration: Long, destroy: Boolean) : super(layer, name, true, layer!!.getXP().toDouble(), easing, start, duration, destroy) {
            this.variables = variables
            this.path = path
            this.target = target
            val value: Any? = variables!!.get(this.owner, path)
            this.initial = if (value is Number) (value as Number?)!!.toDouble() else 0.0
        }

        public override fun apply(progress: Double) {
            this.variables!!.set(this.owner, this.path, if (progress == 1.0) this.target else this.initial + (this.target - this.initial) * progress)
        }

    }

    open fun startVariable(layer: GDGameLayer?, name: String?, path: String?, variables: GDInstructionVariables?, target: Double, easing: String?, start: Long, duration: Long, destroy: Boolean) {
        this.schedule(GDPositionTweens.VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
    }

    open fun stop(layer: GDGameLayer?, name: String?, finish: Boolean) {
        kotlin.synchronized(this.lockObject) {
            var index: Int = this.active.size - 1
            while (index >= 0) {
                val item: GDPositionTweens.Transition? = this.active.get(index)
                if (item!!.layer === layer && item!!.name!!.equals(name)) {
                    this.active.removeAt(index)
                    if (finish && item!!.update(item!!.start + item!!.duration)) {
                        this.complete(item)
                    }
                }
                index--
            }
        }
    }

    private val completed: WeakHashMap<GDObject?, HashSet<String?>?> = WeakHashMap<GDObject?, HashSet<String?>?>()

    open fun clear() {
        kotlin.synchronized(this.lockObject) {
            this.active.clear()
            this.sceneTransitions.clear()
            this.cameraTransitions.clear()
            this.completed.clear()
        }
    }

    open fun finished(layer: GDGameLayer?, name: String?): Boolean {
        kotlin.synchronized(this.lockObject) {
            return this.completed.containsKey(layer!!.gdObject) && this.completed.get(layer!!.gdObject)!!.contains(name)
        }
        throw IllegalStateException()
    }

    private fun complete(transition: GDPositionTweens.Transition?) {
        if (transition!!.layer!!.gdObject !== transition!!.owner || transition!!.layer!!.isDestroyed()) {
            this.completed.remove(transition!!.owner)
            return
        }
        if (!this.completed.containsKey(transition!!.layer!!.gdObject)) {
            this.completed.put(transition!!.layer!!.gdObject, HashSet<String?>())
        }
        this.completed.get(transition!!.layer!!.gdObject)!!.add(transition!!.name)
    }

    open fun progress(layer: GDGameLayer?, name: String?, now: Long): Double {
        kotlin.synchronized(this.lockObject) {
            for (item in this.active) {
                if (item!!.layer === layer && item!!.owner === layer!!.gdObject && item!!.name!!.equals(name)) {
                    return item!!.progress(now)
                }
            }
            return if (this.finished(layer, name)) 1.0 else 0.0
        }
        throw IllegalStateException()
    }

    open fun playing(layer: GDGameLayer?, name: String?): Boolean {
        kotlin.synchronized(this.lockObject) {
            for (item in this.active) {
                if (item!!.layer === layer && item!!.owner === layer!!.gdObject && item!!.name!!.equals(name)) {
                    return true
                }
            }
            return false
        }
        throw IllegalStateException()
    }

    open fun start(layer: GDGameLayer?, name: String?, horizontal: Boolean, target: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        this.schedule(GDPositionTweens.Transition(layer, name, horizontal, target, easing, now, duration, destroy))
    }

    open fun startSize(layer: GDGameLayer?, name: String?, width: Boolean, target: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        val item: GDPositionTweens.Transition = GDPositionTweens.Transition(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = if (width) layer!!.gdObject.width else layer!!.gdObject.height
        item.distance = target - item.initialSize.toDouble()
        this.schedule(item)
    }

    open fun startOpacity(layer: GDGameLayer?, name: String?, target: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        val transition: GDPositionTweens.Transition = GDPositionTweens.Transition(layer, name, true, layer!!.getXP().toDouble(), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer!!.gdObject.opacity
        transition.distance = Math.max(0.0, Math.min(255.0, target)) - transition.initialOpacity.toDouble()
        this.schedule(transition)
    }

    open fun startScale(layer: GDGameLayer?, name: String?, x: Double, y: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        val transition: GDPositionTweens.Transition = GDPositionTweens.Transition(layer, name, true, layer!!.getXP().toDouble(), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer!!.gdObject.scaleX
        transition.initialScaleY = layer!!.gdObject.scaleY
        transition.distance = x - transition.initialScaleX.toDouble()
        transition.otherDistance = y - transition.initialScaleY.toDouble()
        layer!!.setScalable()
        this.schedule(transition)
    }

    open fun startAngle(layer: GDGameLayer?, name: String?, target: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        val transition: GDPositionTweens.Transition = GDPositionTweens.Transition(layer, name, true, layer!!.getXP().toDouble(), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = layer!!.gdObject.Angle().toInt()
        transition.distance = target - transition.initialAngle.toDouble()
        this.schedule(transition)
    }

    open fun startPosition(layer: GDGameLayer?, name: String?, x: Double, y: Double, easing: String?, now: Long, duration: Long, destroy: Boolean) {
        val transition: GDPositionTweens.Transition = GDPositionTweens.Transition(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = y - layer!!.getYP().toDouble()
        this.schedule(transition)
    }

    private fun schedule(next: GDPositionTweens.Transition?) {
        kotlin.synchronized(this.lockObject) {
            var index: Int = this.active.size - 1
            while (index >= 0) {
                val item: GDPositionTweens.Transition? = this.active.get(index)
                if (item!!.layer === next!!.layer && item!!.name!!.equals(next!!.name)) {
                    this.active.removeAt(index)
                }
                index--
            }
            if (this.completed.containsKey(next!!.layer!!.gdObject)) {
                this.completed.get(next!!.layer!!.gdObject)!!.remove(next!!.name)
            }
            if (next!!.update(next!!.start)) {
                this.complete(next)
            } else {
                this.active.add(next)
            }
        }
    }

    open fun update(now: Long) {
        kotlin.synchronized(this.lockObject) {
            var index: Int = this.cameraTransitions.size - 1
            while (index >= 0) {
                if (this.cameraTransitions.get(index)!!.update(now)) {
                    this.cameraTransitions.removeAt(index)
                }
                index--
            }
            var index_1: Int = this.sceneTransitions.size - 1
            while (index_1 >= 0) {
                if (this.sceneTransitions.get(index_1)!!.update(now)) {
                    this.sceneTransitions.removeAt(index_1)
                }
                index_1--
            }
            var index_2: Int = this.active.size - 1
            while (index_2 >= 0) {
                val transition: GDPositionTweens.Transition? = this.active.get(index_2)
                if (transition!!.update(now)) {
                    this.active.removeAt(index_2)
                    this.complete(transition)
                }
                index_2--
            }
        }
    }

}


