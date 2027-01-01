/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const GDObject
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDPhysicsJoints } from './GDPhysicsJoints.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsJoints
// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
export class GDJointConnector extends Object {
    constructor() {
        super(...arguments);
        this.joint = 0;
        this.distance = 0.0;
        this.frequency = 0.0;
        this.damping = 0.0;
        this.breakingForce = 0.0;
        this.motor = false;
        this.speed = 0.0;
        this.torque = 0.0;
        this.limits = false;
        this.lower = 0.0;
        this.upper = 0.0;
    }
    static contains(area, point) {
        let angle = Math.toRadians(area.Angle$overload2());
        ;
        let cos = Math.cos(angle);
        ;
        let sin = Math.sin(angle);
        ;
        let dx = point.CenterX() - area.CenterX() | 0;
        ;
        let dy = point.CenterY() - area.CenterY() | 0;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(dx * cos + dy * sin) <= area.width * 0.5 && Math.abs(dy * cos - dx * sin) <= area.height * 0.5;
    }
    static number(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Double.toString(value);
        ;
    }
    //@Throws(Exception.constructor)
    static execute(data, type, picked, index) {
        let operation = type.substring((type.lastIndexOf("::") + 2 | 0));
        ;
        if (operation.startsWith("Create")) {
            let bodies = new ArrayList();
            ;
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.selection);
            for (const marker of data.selection) {
                data.state.jointConnector(marker).connect(data, operation, marker, bodies);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        data.collect(data.p(0), data.selection);
        if (index >= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return index < data.selection.size() && data.state.jointConnector(data.selection.get(index)).update(data, operation);
        }
        for (const marker of picked) {
            if (marker !=
                null
                && data.selection.contains(marker)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return data.state.jointConnector(marker).update(data, operation);
                ;
            }
        }
        for (const marker of data.selection) {
            if (!data.state.jointConnector(marker).update(data, operation)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    configure(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper) {
        this.distance = distance;
        this.frequency = frequency;
        this.damping = damping;
        this.breakingForce = breakingForce;
        this.motor = motor;
        this.speed = speed;
        this.torque = torque;
        this.limits = limits;
        this.lower = lower;
        this.upper = upper;
    }
    //@Throws(Exception.constructor)
    create(data, operation, marker, first, second, commonAnchor) {
        let a = (commonAnchor ? marker.gdObject : first.gdObject);
        ;
        let b = (commonAnchor ? marker.gdObject : second.gdObject);
        ;
        let x1 = Integer.toString(a.CenterX());
        ;
        let y1 = Integer.toString(a.CenterY());
        ;
        let x2 = Integer.toString(b.CenterX());
        ;
        let y2 = Integer.toString(b.CenterY());
        ;
        let angle = Integer.toString(second.gdObject.Angle$overload2() - first.gdObject.Angle$overload2());
        ;
        let args;
        ;
        let type;
        ;
        switch (operation) {
            case "CreateRevoluteJoints": {
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = [
                    "", "", x1, y1, "", x2, y2, String(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), String(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", ""
                ];
                break;
            }
            case "CreateWeldJoints": {
                type = "Physics2::AddWeldJoint";
                args = [
                    "", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""
                ];
                break;
            }
            case "CreateDistanceJoints": {
                type = "Physics2::AddDistanceJoint";
                args = [
                    "", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", ""
                ];
                break;
            }
            case "CreateRopeJoints": {
                type = "Physics2::AddRopeJoint";
                args = [
                    "", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", ""
                ];
                break;
            }
            default: {
                //if statement needs to be on the same line and ternary does not work the same way.
                return 0;
            }
        }
        let action = new GDInstruction(data.scene, data.game, [], type, false, args);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return data.state.physics().connect(type, first, second, action);
        ;
    }
    //@Throws(Exception.constructor)
    connect(data, operation, marker, bodies) {
        if (this.joint != 0 || marker.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let common = (operation === "CreateWeldJoints") || (operation === "CreateRevoluteJoints");
        ;
        let first = marker;
        ;
        for (const candidate of bodies) {
            if (candidate == first || candidate == marker || candidate.isDestroyed()) {
                continue;
            }
            if (!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if (first == marker) {
                first = candidate;
                GDInstruction.link(first, marker);
            }
            else {
                this.joint = this.create(data, operation, marker, first, candidate, common);
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker);
                    data.variables.set(marker.gdObject, GDJointConnector.ID, this.joint);
                }
                break;
            }
        }
    }
    //@Throws(Exception.constructor)
    update(data, operation) {
        switch (operation) {
            case "SetBreakingForce": {
                this.breakingForce = data.n(2);
                break;
            }
            case "SetEnableMotor":
            case "SetMotorEnabled": {
                this.motor = GDPhysicsJoints.enabled(data.p(2));
                break;
            }
            case "SetMotorStrength": {
                this.torque = data.n(2);
                break;
            }
            case "SetMotorSpeed": {
                this.speed = data.n(2);
                break;
            }
            case "SetEnableAngleLimits": {
                this.limits = GDPhysicsJoints.enabled(data.p(2));
                break;
            }
            case "SetClockwiseAngleLimit": {
                this.upper = data.n(2);
                break;
            }
            case "SetCounterClockwiseAngleLimit": {
                this.lower = data.n(2);
                break;
            }
            case "SetFrequency": {
                this.frequency = data.n(2);
                break;
            }
            case "SetDampingRatio": {
                this.damping = data.n(2);
                break;
            }
            case "SetMaxDistance": {
                this.distance = data.n(2);
                break;
            }
            case "BreakJointIfNeeded": {
                if (this.joint > 0 && data.state.physics().reactionForce(this.joint) >= this.breakingForce) {
                    data.state.physics().remove(this.joint);
                    this.joint = -1;
                }
                break;
            }
            default: {
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
}
GDJointConnector.ID = "JointID";
GDJointConnector.WELD_FREQUENCY = 30;
GDJointConnector.WELD_DAMPING = 1;
