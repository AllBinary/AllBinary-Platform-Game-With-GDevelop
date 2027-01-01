// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPlatformerTrajectory.h"


JAVA_REFS_OF(GDPlatformerTrajectory, nullptr, -1);







static void GDPlatformerTrajectory_staticInitBody(void) {
}

void GDPlatformerTrajectory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPlatformerTrajectory", GDPlatformerTrajectory_staticInitBody);
}

void GDPlatformerTrajectory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPlatformerTrajectory", nullptr);
    java_register_class_name("GDPlatformerTrajectory", "org.allbinary.game.canvas.GDPlatformerTrajectory");
    java_register_method("GDPlatformerTrajectory", "<new>", (void*) GDPlatformerTrajectory_new);
    registered = true;
}


void GDPlatformerTrajectory_init(GDPlatformerTrajectory* this) {
    GDPlatformerTrajectory_register();
    GDPlatformerTrajectory_staticInit();
}

GDPlatformerTrajectory* GDPlatformerTrajectory_new(void) {
    GDPlatformerTrajectory* this = JAVA_NEW(GDPlatformerTrajectory);
    GDPlatformerTrajectory_init(this);
    return this;
}


double GDPlatformerTrajectory_jumpY(double time, double sustain, double speed, double gravity, double maxFall) {
    GDPlatformerTrajectory_staticInit();
        if (gravity <= 0.0) {
            return -speed * time;
        }
        double fallTime = J_X(J_X(JAVA_MIN(time, maxFall / gravity)));
        double falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        double held = J_X(J_X(JAVA_MIN(time, sustain)));
        double decay = J_X(J_X(JAVA_MIN(time - held, speed / gravity)));
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
}


double GDPlatformerTrajectory_peakTime(double sustain, double speed, double gravity, double maxFall) {
    GDPlatformerTrajectory_staticInit();
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (J_X(speed <= J_X(JAVA_MIN(maxFall, gravity * sustain)))) {
            return speed / gravity;
        }
        double peak = (sustain + speed / gravity) / 2.0;
        if (peak <= maxFall / gravity) {
            return peak;
        }
        return sustain + (speed - maxFall) / gravity;
}


double GDPlatformerTrajectory_speedForHeight(double height, double sustain, double gravity, double maxFall) {
    GDPlatformerTrajectory_staticInit();
        if (gravity <= 0.0) {
            return 0.0;
        }
        double energy = J_X(J_X(J_X(2 * J_X(JAVA_ABS(height))) * gravity));
        double heldSpeed = J_X(J_X(sqrt(energy)));
        double change = gravity * sustain;
        if (J_X(heldSpeed <= J_X(JAVA_MIN(change, maxFall)))) {
            return heldSpeed;
        }
        double common = J_X(J_X(sqrt(2.0 * (change * change + energy))));
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return J_X(J_X(maxFall - change + J_X(sqrt(J_X(JAVA_MAX(0, change * change + energy - maxFall * maxFall))))));
}


double GDPlatformerTrajectory_crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall) {
    GDPlatformerTrajectory_staticInit();
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        double peak = J_X(J_X(GDPlatformerTrajectory_peakTime(sustain, speed, gravity, maxFall)));
        if (J_X(y <= J_X(GDPlatformerTrajectory_jumpY(peak, sustain, speed, gravity, maxFall)))) {
            return peak;
        }
        if (!descending && y >= 0.0) {
            return 0.0;
        }
        double left = (descending ? peak : 0);
        double right = J_X(J_X((descending ? J_X(JAVA_MAX(sustain + speed / gravity, maxFall / gravity)) : peak)));
        if (descending) {
            double terminalY = J_X(J_X(GDPlatformerTrajectory_jumpY(right, sustain, speed, gravity, maxFall)));
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            }
        }
        for (int32_t i = 0; i < 48; i++) {
            double middle = (left + right) / 2.0;
            if (J_X((J_X(J_X(GDPlatformerTrajectory_jumpY(middle, sustain, speed, gravity, maxFall)) < y)) == descending)) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2.0;
}

