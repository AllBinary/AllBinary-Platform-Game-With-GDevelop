/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

/** Converts the JointConnector extension's marker sprites into Physics2 constraints. */
@groovy.transform.CompileStatic
public final class GDJointConnector {
    private static final String ID = 'JointID';

    private static final double WELD_FREQUENCY = 30;

    private static final double WELD_DAMPING = 1;

    private int joint;

    private double distance;

    private double frequency;

    private double damping;

    private double breakingForce;

    private boolean motor;

    private double speed;

    private double torque;

    private boolean limits;

    private double lower;

    private double upper;

    public void configure(final double distance, final double frequency, final double damping, final double breakingForce, final boolean motor, final double speed, final double torque, final boolean limits, final double lower, final double upper) {
        this.@distance = distance;
        this.@frequency = frequency;
        this.@damping = damping;
        this.@breakingForce = breakingForce;
        this.@motor = motor;
        this.@speed = speed;
        this.@torque = torque;
        this.@limits = limits;
        this.@lower = lower;
        this.@upper = upper;
    }

    @groovy.transform.PackageScope static boolean contains(final GDObject area, final GDObject point) {
        final double angle = Math.toRadians(area.Angle());
        final double cos = Math.cos(angle);
        final double sin = Math.sin(angle);
        final double dx = point.CenterX() - area.CenterX();
        final double dy = point.CenterY() - area.CenterY();
        return Math.abs(dx * cos + dy * sin) <= area.@width * 0.5d && Math.abs(dy * cos - dx * sin) <= area.@height * 0.5d;
    }

    private static String number(final double value) {
        return Double.toString(value);
    }

    private int create(final GDInstruction data, final String operation, final GDGameLayer marker, final GDGameLayer first, final GDGameLayer second, final boolean commonAnchor) throws Exception {
        final GDObject a = commonAnchor ? marker.@gdObject : first.@gdObject;
        final GDObject b = commonAnchor ? marker.@gdObject : second.@gdObject;
        final String x1 = Integer.toString(a.CenterX());
        final String y1 = Integer.toString(a.CenterY());
        final String x2 = Integer.toString(b.CenterX());
        final String y2 = Integer.toString(b.CenterY());
        final String angle = Integer.toString(second.@gdObject.Angle() - first.@gdObject.Angle());
        String[] args;
        String type;
        switch (operation) {
            case 'CreateRevoluteJoints':
                type = 'Physics2::AddRevoluteJointBetweenTwoBodies';
                args = new String[] {'', '', x1, y1, '', x2, y2, Boolean.toString(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), Boolean.toString(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), 'no', ''};
                break;
            case 'CreateWeldJoints':
                type = 'Physics2::AddWeldJoint';
                // The supplied script applies these final overrides inside its two-body branch.
                args = new String[] {'', '', x1, y1, '', x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), 'no', ''};
                break;
            case 'CreateDistanceJoints':
                type = 'Physics2::AddDistanceJoint';
                args = new String[] {'', '', x1, y1, '', x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), 'no', ''};
                break;
            case 'CreateRopeJoints':
                type = 'Physics2::AddRopeJoint';
                args = new String[] {'', '', x1, y1, '', x2, y2, GDJointConnector.number(this.distance), 'no', ''};
                break;
            default:
                return 0;
        }
        final GDInstruction action = new GDInstruction(data.@scene, data.@game, new BasicArrayList[0], type, false, args);
        return data.@state.physics().connect(type, first, second, action);
    }

    private void connect(final GDInstruction data, final String operation, final GDGameLayer marker, final ArrayList<GDGameLayer> bodies) throws Exception {
        if (this.joint != 0 || marker.isDestroyed()) {
            return;
        }
        final boolean common = operation.equals('CreateWeldJoints') || operation.equals('CreateRevoluteJoints');
        GDGameLayer first = marker;
        for (final GDGameLayer candidate : bodies) {
            if (candidate === first || candidate === marker || candidate.isDestroyed()) {
                continue;
            }
            if (!(common ? GDJointConnector.contains(candidate.@gdObject, marker.@gdObject) : GDJointConnector.contains(marker.@gdObject, candidate.@gdObject))) {
                continue;
            }
            if (first === marker) {
                first = candidate;
                GDInstruction.link(first, marker);
            } else {
                this.@joint = this.create(data, operation, marker, first, candidate, common);
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker);
                    data.@variables.set(marker.@gdObject, GDJointConnector.ID, this.joint);
                }
                break;
            }
        }
    }

    private boolean update(final GDInstruction data, final String operation) throws Exception {
        switch (operation) {
            case 'SetBreakingForce':
                this.@breakingForce = data.n(2);
                break;
            case 'SetEnableMotor':
            case 'SetMotorEnabled':
                this.@motor = GDPhysicsJoints.enabled(data.p(2));
                break;
            case 'SetMotorStrength':
                this.@torque = data.n(2);
                break;
            case 'SetMotorSpeed':
                this.@speed = data.n(2);
                break;
            case 'SetEnableAngleLimits':
                this.@limits = GDPhysicsJoints.enabled(data.p(2));
                break;
            case 'SetClockwiseAngleLimit':
                this.@upper = data.n(2);
                break;
            case 'SetCounterClockwiseAngleLimit':
                this.@lower = data.n(2);
                break;
            case 'SetFrequency':
                this.@frequency = data.n(2);
                break;
            case 'SetDampingRatio':
                this.@damping = data.n(2);
                break;
            case 'SetMaxDistance':
                this.@distance = data.n(2);
                break;
            case 'BreakJointIfNeeded':
                if (this.joint > 0 && data.@state.physics().reactionForce(this.joint) >= this.breakingForce) {
                    data.@state.physics().remove(this.joint);
                    // Keep the original ID on the marker and avoid reattaching broken pieces on later batches.
                    this.@joint = -1;
                }
                break;
            default:
                return false;
        }
        return true;
    }

    @groovy.transform.PackageScope static boolean execute(final GDInstruction data, final String type, final GDGameLayer[] picked, final int index) throws Exception {
        final String operation = type.substring(type.lastIndexOf('::') + 2);
        if (operation.startsWith('Create')) {
            final ArrayList<GDGameLayer> bodies = new ArrayList<>();
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.@selection);
            for (final GDGameLayer marker : data.@selection) {
                data.@state.jointConnector(marker).connect(data, operation, marker, bodies);
            }
            return true;
        }
        data.collect(data.p(0), data.@selection);
        if (index >= 0) {
            return index < data.@selection.size() && data.@state.jointConnector(data.@selection.get(index)).update(data, operation);
        }
        for (final GDGameLayer marker : picked) {
            if (marker != null && data.@selection.contains(marker)) {
                return data.@state.jointConnector(marker).update(data, operation);
            }
        }
        for (final GDGameLayer marker : data.@selection) {
            if (!data.@state.jointConnector(marker).update(data, operation)) {
                return false;
            }
        }
        return true;
    }

}


