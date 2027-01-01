/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.util.BasicArrayList

/** Converts the JointConnector extension's marker sprites into Physics2 constraints. */
final class GDJointConnector {
    import _root_.org.allbinary.game.canvas.GDJointConnector.{*}

    private var joint : Int = scala.compiletime.uninitialized

    private var distance : Double = scala.compiletime.uninitialized

    private var frequency : Double = scala.compiletime.uninitialized

    private var damping : Double = scala.compiletime.uninitialized

    private var breakingForce : Double = scala.compiletime.uninitialized

    private var motor : Boolean = scala.compiletime.uninitialized

    private var speed : Double = scala.compiletime.uninitialized

    private var torque : Double = scala.compiletime.uninitialized

    private var limits : Boolean = scala.compiletime.uninitialized

    private var lower : Double = scala.compiletime.uninitialized

    private var upper : Double = scala.compiletime.uninitialized

    def configure(distance : Double, frequency : Double, damping : Double, breakingForce : Double, motor : Boolean, speed : Double, torque : Double, limits : Boolean, lower : Double, upper : Double) : Unit = {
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

    private def create(data : GDInstruction, operation : String, marker : GDGameLayer, first : GDGameLayer, second : GDGameLayer, commonAnchor : Boolean) : Int = {
        val a : GDObject = (if (commonAnchor) marker.gdObject else first.gdObject)
        val b : GDObject = (if (commonAnchor) marker.gdObject else second.gdObject)
        val x1 : String = Integer.toString(a.CenterX())
        val y1 : String = Integer.toString(a.CenterY())
        val x2 : String = Integer.toString(b.CenterX())
        val y2 : String = Integer.toString(b.CenterY())
        val angle : String = Integer.toString(second.gdObject.Angle() - first.gdObject.Angle())
        var args : Array[String] = null
        var `type` : String = null
        operation match {
            case "CreateRevoluteJoints" => {
                `type` = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = Array[String]("", "", x1, y1, "", x2, y2, _root_.java.lang.Boolean.toString(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), _root_.java.lang.Boolean.toString(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", "")

            }
            case "CreateWeldJoints" => {
                `type` = "Physics2::AddWeldJoint"
                // The supplied script applies these final overrides inside its two-body branch.
                args = Array[String]("", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", "")

            }
            case "CreateDistanceJoints" => {
                `type` = "Physics2::AddDistanceJoint"
                args = Array[String]("", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", "")

            }
            case "CreateRopeJoints" => {
                `type` = "Physics2::AddRopeJoint"
                args = Array[String]("", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", "")

            }
            case _ => {
                return 0
            }
        }
        val action : GDInstruction = new GDInstruction(data.scene, data.game, new Array[BasicArrayList](0), `type`, false, args)
        return data.state.physics().connect(`type`, first, second, action)
    }

    private def connect(data : GDInstruction, operation : String, marker : GDGameLayer, bodies : ArrayList[GDGameLayer]) : Unit = {
        if ((this.joint != 0) || marker.isDestroyed()) {
            return
        }
        val common : Boolean = operation.equals("CreateWeldJoints") || operation.equals("CreateRevoluteJoints")
        var first : GDGameLayer = marker

        {
            val iterator_N90060 = bodies.iterator()
            scala.util.boundary { (break_N90060 : scala.util.boundary.Label[Unit]) ?=>
                while (iterator_N90060.hasNext()) {
                    val candidate : GDGameLayer = iterator_N90060.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N90060 : scala.util.boundary.Label[Unit]) ?=>
                        if (((candidate eq first) || (candidate eq marker)) || candidate.isDestroyed()) {
                            scala.util.boundary.break()(using continue_N90060)
                        }
                        if (!((if (common) GDJointConnector.contains(candidate.gdObject, marker.gdObject) else GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                            scala.util.boundary.break()(using continue_N90060)
                        }
                        if (first eq marker) {
                            first = candidate
                            GDInstruction.link(first, marker)
                        } else {
                            this.joint = this.create(data, operation, marker, first, candidate, common)
                            if (this.joint != 0) {
                                GDInstruction.link(candidate, marker)
                                data.variables.set(marker.gdObject, GDJointConnector.ID, Integer.valueOf(this.joint))
                            }
                            scala.util.boundary.break()(using break_N90060)
                        }
                    }
                }
            }
        }
    }

    private def update(data : GDInstruction, operation : String) : Boolean = {
        operation match {
            case "SetBreakingForce" => {
                this.breakingForce = data.n(2)

            }
            case "SetEnableMotor" | "SetMotorEnabled" => {
                this.motor = GDPhysicsJoints.enabled(data.p(2))

            }
            case "SetMotorStrength" => {
                this.torque = data.n(2)

            }
            case "SetMotorSpeed" => {
                this.speed = data.n(2)

            }
            case "SetEnableAngleLimits" => {
                this.limits = GDPhysicsJoints.enabled(data.p(2))

            }
            case "SetClockwiseAngleLimit" => {
                this.upper = data.n(2)

            }
            case "SetCounterClockwiseAngleLimit" => {
                this.lower = data.n(2)

            }
            case "SetFrequency" => {
                this.frequency = data.n(2)

            }
            case "SetDampingRatio" => {
                this.damping = data.n(2)

            }
            case "SetMaxDistance" => {
                this.distance = data.n(2)

            }
            case "BreakJointIfNeeded" => {
                if ((this.joint > 0) && (data.state.physics().reactionForce(this.joint) >= this.breakingForce)) {
                    data.state.physics().remove(this.joint)
                    // Keep the original ID on the marker and avoid reattaching broken pieces on later batches.
                    this.joint = -1
                }

            }
            case _ => {
                return false
            }
        }
        return true
    }

}

object GDJointConnector {
    private val ID : String = "JointID"

    private val WELD_FREQUENCY : Double = 30

    private val WELD_DAMPING : Double = 1

    def contains(area : GDObject, point : GDObject) : Boolean = {
        val angle : Double = Math.toRadians(area.Angle())
        val cos : Double = Math.cos(angle)
        val sin : Double = Math.sin(angle)
        val dx : Double = point.CenterX() - area.CenterX()
        val dy : Double = point.CenterY() - area.CenterY()
        return (Math.abs((dx * cos) + (dy * sin)) <= (area.width * 0.5)) && (Math.abs((dy * cos) - (dx * sin)) <= (area.height * 0.5))
    }

    private def number(value : Double) : String = {
        return _root_.java.lang.Double.toString(value)
    }

    def execute(data : GDInstruction, `type` : String, picked : Array[GDGameLayer], index : Int) : Boolean = {
        val operation : String = `type`.substring(`type`.lastIndexOf("::") + 2)
        if (operation.startsWith("Create")) {
            val bodies : ArrayList[GDGameLayer] = new ArrayList()
            data.collect(data.p(1), bodies)
            data.collect(data.p(3), data.selection)

            {
                val iterator_N92096 = data.selection.iterator()
                while (iterator_N92096.hasNext()) {
                    val marker : GDGameLayer = iterator_N92096.next().asInstanceOf[GDGameLayer]
                    data.state.jointConnector(marker).connect(data, operation, marker, bodies)
                }
            }
            return true
        }
        data.collect(data.p(0), data.selection)
        if (index >= 0) {
            return (index < data.selection.size()) && data.state.jointConnector(data.selection.get(index)).update(data, operation)
        }

        {
            val array_N92471 = picked
            var index_N92471 : Int = 0
            while (index_N92471 < array_N92471.length) {
                val marker : GDGameLayer = array_N92471(index_N92471)
                index_N92471 += 1
                if ((marker != null) && data.selection.contains(marker)) {
                    return data.state.jointConnector(marker).update(data, operation)
                }
            }
        }

        {
            val iterator_N92653 = data.selection.iterator()
            while (iterator_N92653.hasNext()) {
                val marker : GDGameLayer = iterator_N92653.next().asInstanceOf[GDGameLayer]
                if (!data.state.jointConnector(marker).update(data, operation)) {
                    return false
                }
            }
        }
        return true
    }

}


