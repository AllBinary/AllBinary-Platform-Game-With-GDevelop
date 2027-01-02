
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject

open class GDJointConnector : java.lang.Object {
    companion object {
        private val ID: String = "JointID"

        private val WELD_FREQUENCY: Double = 30.0

        private val WELD_DAMPING: Double = 1.0

        fun contains(area: GDObject?, point: GDObject?): Boolean {
            val angle: Double = Math.toRadians(area!!.Angle().toDouble())
            val cos: Double = Math.cos(angle)
            val sin: Double = Math.sin(angle)
            val dx: Double = (point!!.CenterX() - area!!.CenterX()).toDouble()
            val dy: Double = (point!!.CenterY() - area!!.CenterY()).toDouble()
            return Math.abs(dx * cos + dy * sin) <= area!!.width.toDouble() * 0.5 && Math.abs(dy * cos - dx * sin) <= area!!.height.toDouble() * 0.5
        }

        private fun number(value: Double): String? {
            return java.lang.Double.toString(value)
        }

        fun execute(data: GDInstruction?, type: String?, picked: Array<GDGameLayer?>?, index: Int): Boolean {
            val operation: String = type!!.substring((type!! as java.lang.String).lastIndexOf("::") + 2)
            if (operation.startsWith("Create")) {
                val bodies: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                data!!.collect(data!!.p(1), bodies)
                data!!.collect(data!!.p(3), data!!.selection)
                for (marker in data!!.selection) {
                    data!!.state!!.jointConnector(marker)!!.connect(data, operation, marker, bodies)
                }
                return true
            }
            data!!.collect(data!!.p(0), data!!.selection)
            if (index >= 0) {
                return index < data!!.selection.size && data!!.state!!.jointConnector(data!!.selection.get(index))!!.update(data, operation)
            }
            for (marker_1 in picked!!) {
                if (marker_1 != null && data!!.selection.contains(marker_1)) {
                    return data!!.state!!.jointConnector(marker_1)!!.update(data, operation)
                }
            }
            for (marker_2 in data!!.selection) {
                if (!data!!.state!!.jointConnector(marker_2)!!.update(data, operation)) {
                    return false
                }
            }
            return true
        }

    }

    constructor() : super()

    private var joint: Int = 0

    private var distance: Double = 0.0

    private var frequency: Double = 0.0

    private var damping: Double = 0.0

    private var breakingForce: Double = 0.0

    private var motor: Boolean = false

    private var speed: Double = 0.0

    private var torque: Double = 0.0

    private var limits: Boolean = false

    private var lower: Double = 0.0

    private var upper: Double = 0.0

    open fun configure(distance: Double, frequency: Double, damping: Double, breakingForce: Double, motor: Boolean, speed: Double, torque: Double, limits: Boolean, lower: Double, upper: Double) {
        this.distance = distance
        this.frequency = frequency
        this.damping = damping
        this.breakingForce = breakingForce
        this.motor = motor
        this.speed = speed
        this.torque = torque
        this.limits = limits
        this.lower = lower
        this.upper = upper
    }

    private fun create(data: GDInstruction?, operation: String?, marker: GDGameLayer?, first: GDGameLayer?, second: GDGameLayer?, commonAnchor: Boolean): Int {
        val a: GDObject = if (commonAnchor) marker!!.gdObject else first!!.gdObject
        val b: GDObject = if (commonAnchor) marker!!.gdObject else second!!.gdObject
        val x1: String? = java.lang.Integer.toString(a.CenterX())
        val y1: String? = java.lang.Integer.toString(a.CenterY())
        val x2: String? = java.lang.Integer.toString(b.CenterX())
        val y2: String? = java.lang.Integer.toString(b.CenterY())
        val angle: String? = java.lang.Integer.toString(second!!.gdObject.Angle().toInt() - first!!.gdObject.Angle().toInt())
        var args: Array<String?>? = null
        var type: String? = null
        when (operation!!) {
            "CreateRevoluteJoints" -> {
                type = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = arrayOf<String?>("", "", x1, y1, "", x2, y2, java.lang.Boolean.toString(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), java.lang.Boolean.toString(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", "")
            }
            "CreateWeldJoints" -> {
                type = "Physics2::AddWeldJoint"
                args = arrayOf<String?>("", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", "")
            }
            "CreateDistanceJoints" -> {
                type = "Physics2::AddDistanceJoint"
                args = arrayOf<String?>("", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", "")
            }
            "CreateRopeJoints" -> {
                type = "Physics2::AddRopeJoint"
                args = arrayOf<String?>("", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", "")
            }
            else -> {
                return 0
            }
        }
        val action: GDInstruction = GDInstruction(data!!.scene, data!!.game, arrayOfNulls<BasicArrayList>(0), type, false, args)
        return data!!.state!!.physics()!!.connect(type, first, second, action)
    }

    private fun connect(data: GDInstruction?, operation: String?, marker: GDGameLayer?, bodies: ArrayList<GDGameLayer?>?) {
        if (this.joint != 0 || marker!!.isDestroyed()) {
            return
        }
        val common: Boolean = operation!!.equals("CreateWeldJoints") || operation!!.equals("CreateRevoluteJoints")
        var first: GDGameLayer? = marker
        for (candidate in bodies!!) {
            if (candidate === first || candidate === marker || candidate!!.isDestroyed()) {
                continue
            }
            if (!(if (common) GDJointConnector.contains(candidate!!.gdObject, marker!!.gdObject) else GDJointConnector.contains(marker!!.gdObject, candidate!!.gdObject))) {
                continue
            }
            if (first === marker) {
                first = candidate
                GDInstruction.link(first, marker)
            } else {
                this.joint = this.create(data, operation, marker, first, candidate, common)
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker)
                    data!!.variables!!.set(marker!!.gdObject, GDJointConnector.ID, this.joint)
                }
                break
            }
        }
    }

    private fun update(data: GDInstruction?, operation: String?): Boolean {
        when (operation!!) {
            "SetBreakingForce" -> {
                this.breakingForce = data!!.n(2)
            }
            "SetEnableMotor", "SetMotorEnabled" -> {
                this.motor = GDPhysicsJoints.enabled(data!!.p(2))
            }
            "SetMotorStrength" -> {
                this.torque = data!!.n(2)
            }
            "SetMotorSpeed" -> {
                this.speed = data!!.n(2)
            }
            "SetEnableAngleLimits" -> {
                this.limits = GDPhysicsJoints.enabled(data!!.p(2))
            }
            "SetClockwiseAngleLimit" -> {
                this.upper = data!!.n(2)
            }
            "SetCounterClockwiseAngleLimit" -> {
                this.lower = data!!.n(2)
            }
            "SetFrequency" -> {
                this.frequency = data!!.n(2)
            }
            "SetDampingRatio" -> {
                this.damping = data!!.n(2)
            }
            "SetMaxDistance" -> {
                this.distance = data!!.n(2)
            }
            "BreakJointIfNeeded" -> {
                if (this.joint > 0 && data!!.state!!.physics()!!.reactionForce(this.joint) >= this.breakingForce) {
                    data!!.state!!.physics()!!.remove(this.joint)
                    this.joint = -1
                }
            }
            else -> {
                return false
            }
        }
        return true
    }

}


