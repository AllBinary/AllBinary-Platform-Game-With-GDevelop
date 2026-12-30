// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
::GDJointConnector <- class(::JObject) {
    static jclassname = "GDJointConnector";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    joint = 0;
    distance = 0.0;
    frequency = 0.0;
    damping = 0.0;
    breakingForce = 0.0;
    motor = false;
    speed = 0.0;
    torque = 0.0;
    limits = false;
    lower = 0.0;
    upper = 0.0;

    function initFields_GDJointConnector() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_GDJointConnector_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDJointConnector();
        return this;
    }
    function staticGet_ID() {
        if (!("GDJointConnector.ID" in ::jstatic)) {
            ::jstatic["GDJointConnector.ID"] <- null;
            ::jstatic["GDJointConnector.ID"] <- "JointID";
        }
        return ::jstatic["GDJointConnector.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["GDJointConnector.ID"] <- value;
        return value;
    };
    function staticGet_WELD_FREQUENCY() {
        if (!("GDJointConnector.WELD_FREQUENCY" in ::jstatic)) {
            ::jstatic["GDJointConnector.WELD_FREQUENCY"] <- 0.0;
            ::jstatic["GDJointConnector.WELD_FREQUENCY"] <- 30.0;
        }
        return ::jstatic["GDJointConnector.WELD_FREQUENCY"];
    }
    function staticSet_WELD_FREQUENCY(value) {
        ::jstatic["GDJointConnector.WELD_FREQUENCY"] <- value;
        return value;
    };
    function staticGet_WELD_DAMPING() {
        if (!("GDJointConnector.WELD_DAMPING" in ::jstatic)) {
            ::jstatic["GDJointConnector.WELD_DAMPING"] <- 0.0;
            ::jstatic["GDJointConnector.WELD_DAMPING"] <- 1.0;
        }
        return ::jstatic["GDJointConnector.WELD_DAMPING"];
    }
    function staticSet_WELD_DAMPING(value) {
        ::jstatic["GDJointConnector.WELD_DAMPING"] <- value;
        return value;
    };
    

    function configure_10(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper) {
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
    

    function contains_2(area, point) {
        local angle = ::Math.toRadians_1(area.Angle_0());
        local cos = ::Math.cos_1(angle);
        local sin = ::Math.sin_1(angle);
        local dx = (::jint(point.CenterX_0() - area.CenterX_0())).tofloat();
        local dy = (::jint(point.CenterY_0() - area.CenterY_0())).tofloat();
        return ((::Math.abs_1(((dx * cos) + (dy * sin))) <= ((area.width).tofloat() * 0.5)) && (::Math.abs_1(((dy * cos) - (dx * sin))) <= ((area.height).tofloat() * 0.5)));
    }
    

    function number_1(value) {
        return ::Double.toString_1(value);
    }
    

    function create_6(data, operation, marker, first, second, commonAnchor) {
        local a = (commonAnchor ? marker.gdObject : first.gdObject);
        local b = (commonAnchor ? marker.gdObject : second.gdObject);
        local x1 = ::Integer.toString_1(a.CenterX_0());
        local y1 = ::Integer.toString_1(a.CenterY_0());
        local x2 = ::Integer.toString_1(b.CenterX_0());
        local y2 = ::Integer.toString_1(b.CenterY_0());
        local angle = ::Integer.toString_1(::jint(second.gdObject.Angle_0() - first.gdObject.Angle_0()));
        local args = null;
        local type_ = null;
        switch (operation) {
        case "CreateRevoluteJoints":
                type_ = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = ["", "", x1, y1, "", x2, y2, ::Boolean.toString_1(this.limits), angle, ::GDJointConnector.number_1(this.lower), ::GDJointConnector.number_1(this.upper), ::Boolean.toString_1(this.motor), ::GDJointConnector.number_1(this.speed), ::GDJointConnector.number_1(this.torque), "no", ""];
                break;
        case "CreateWeldJoints":
                type_ = "Physics2::AddWeldJoint";
                args = ["", "", x1, y1, "", x2, y2, angle, ::GDJointConnector.number_1(::GDJointConnector.staticGet_WELD_FREQUENCY()), ::GDJointConnector.number_1(::GDJointConnector.staticGet_WELD_DAMPING()), "no", ""];
                break;
        case "CreateDistanceJoints":
                type_ = "Physics2::AddDistanceJoint";
                args = ["", "", x1, y1, "", x2, y2, ::GDJointConnector.number_1(this.distance), ::GDJointConnector.number_1(this.frequency), ::GDJointConnector.number_1(this.damping), "no", ""];
                break;
        case "CreateRopeJoints":
                type_ = "Physics2::AddRopeJoint";
                args = ["", "", x1, y1, "", x2, y2, ::GDJointConnector.number_1(this.distance), "no", ""];
                break;
        default:
                return 0;
        }
        local action = ::GDInstruction().jinit_GDInstruction_6(data.scene, data.game, ::jnewarray(0, null), type_, false, args);
        return data.state.physics_0().connect_4(type_, first, second, action);
    }
    

    function connect_4(data, operation, marker, bodies) {
        if (((this.joint != 0) || marker.isDestroyed_0())) {
            return;
        }
        local common = (::jcall(operation, "equals_1", "CreateWeldJoints") || ::jcall(operation, "equals_1", "CreateRevoluteJoints"));
        local first = marker;
        foreach (candidate in ::jforeach(bodies)) {
            if ((((candidate == first) || (candidate == marker)) || candidate.isDestroyed_0())) {
                continue;
            }
            if (!((common ? ::GDJointConnector.contains_2(candidate.gdObject, marker.gdObject) : ::GDJointConnector.contains_2(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if ((first == marker)) {
                first = candidate;
                ::GDInstruction.link_2(first, marker);
            } else {
                this.joint = this.create_6(data, operation, marker, first, candidate, common);
                if ((this.joint != 0)) {
                    ::GDInstruction.link_2(candidate, marker);
                    data.variables.set_3(marker.gdObject, ::GDJointConnector.staticGet_ID(), this.joint);
                }
                break;
            }
        }
    }
    

    function update_2(data, operation) {
        switch (operation) {
        case "SetBreakingForce":
                this.breakingForce = data.n_1(2);
                break;
        case "SetEnableMotor":
        case "SetMotorEnabled":
                this.motor = ::GDPhysicsJoints.enabled_1(data.p_1(2));
                break;
        case "SetMotorStrength":
                this.torque = data.n_1(2);
                break;
        case "SetMotorSpeed":
                this.speed = data.n_1(2);
                break;
        case "SetEnableAngleLimits":
                this.limits = ::GDPhysicsJoints.enabled_1(data.p_1(2));
                break;
        case "SetClockwiseAngleLimit":
                this.upper = data.n_1(2);
                break;
        case "SetCounterClockwiseAngleLimit":
                this.lower = data.n_1(2);
                break;
        case "SetFrequency":
                this.frequency = data.n_1(2);
                break;
        case "SetDampingRatio":
                this.damping = data.n_1(2);
                break;
        case "SetMaxDistance":
                this.distance = data.n_1(2);
                break;
        case "BreakJointIfNeeded":
                if (((this.joint > 0) && (data.state.physics_0().reactionForce_1(this.joint) >= this.breakingForce))) {
                    data.state.physics_0().remove_1(this.joint);
                    this.joint = ::jint(-1);
                }
                break;
        default:
                return false;
        }
        return true;
    }
    

    function execute_4(data, type_, picked, index) {
        local operation = ::jcall(type_, "substring_1", ::jint(::jcall(type_, "lastIndexOf_1", "::") + 2));
        if (::jcall(operation, "startsWith_1", "Create")) {
            local bodies = ::ArrayList().jinit_ArrayList_0();
            data.collect_2(data.p_1(1), bodies);
            data.collect_2(data.p_1(3), data.selection);
            foreach (marker in ::jforeach(data.selection)) {
                data.state.jointConnector_1(marker).connect_4(data, operation, marker, bodies);
            }
            return true;
        }
        data.collect_2(data.p_1(0), data.selection);
        if ((index >= 0)) {
            return ((index < data.selection.size_0()) && data.state.jointConnector_1(data.selection.get_1(index)).update_2(data, operation));
        }
        foreach (marker in ::jforeach(picked)) {
            if (((marker != null) && ::jcall(data.selection, "contains_1", marker))) {
                return data.state.jointConnector_1(marker).update_2(data, operation);
            }
        }
        foreach (marker in ::jforeach(data.selection)) {
            if (!data.state.jointConnector_1(marker).update_2(data, operation)) {
                return false;
            }
        }
        return true;
    }
}


