// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration {
    static Output output = Output();
    static bool platformInstalled = false;
    static final List<int> EMPTY = jTagJavaArray('INT', List<int>.filled(0, 0));
    late List<int> pattern;
    int index = 0;
    int remaining = 0;
    int pulseCount_jfield = 0;
    int lastPulse_jfield = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDDeviceVibration() {
    this.pattern = GDDeviceVibration.EMPTY;
    this.index = 0;
    this.remaining = 0;
    this.pulseCount_jfield = 0;
    this.lastPulse_jfield = 0;
    }

    GDDeviceVibration() {
        this.initFieldsGDDeviceVibration();
    }
    

    static void installPlatform(Output output) {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }
    

    static void installDisplay(Output output) {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }
    

    int pulseCount() {
        return this.pulseCount_jfield;
    }
    

    int lastPulse() {
        return this.lastPulse_jfield;
    }
    

    bool active() {
        return this.index < this.pattern.length;
    }
    

    void stop() {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }
    

    void start(int duration) {
        this.stop();
        if (duration > 0) {
            this.play(jTagJavaArray('INT', <int>[duration]));
        }
    }
    

    void startPattern(dynamic text) {
        final List<String?> parts = JString.split(text, ",", -1);
        final List<int> values = jTagJavaArray('INT', List<int>.filled(parts.length, 0));
        for (int i = 0; i < parts.length; i++) {
            try {
                values[i] = JMath.maxInt(0, Integer.parseInt(parts[i]!.trim()));
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                if (jIsException(jcaught, 'NumberFormatException')) {
                    final dynamic invalid = jcaught;
                return;
                } else {
                    rethrow;
                }
            }
        }
        this.stop();
        this.play(values);
    }
    

    void play(List<int> values) {
        this.pattern = values;
        this.remaining = values[0];
        this.advance(0, true);
    }
    

    void advance([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is int) {
            this.advance$1(p0);
            return;
        }
        if (!identical(p1, jnone) && p0 is int && p1 is bool) {
            this.advance$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'advance');
    }

    void advance$1(int elapsed) {
        if (elapsed > 0) {
            this.advance(elapsed, false);
        }
    }
    

    void advance$2(int elapsed, bool starting) {
        if (!this.active()) {
            return;
        }
        final int previous = this.index;
        int delta = (0 > elapsed ? 0 : elapsed);
        while (this.active() && delta >= this.remaining) {
            delta -= this.remaining;
            this.index = jint(this.index + 1);
            if (this.active()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            return;
        }
        this.remaining = jint(this.remaining - jint(delta));
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCount_jfield = jint(this.pulseCount_jfield + 1);
            this.lastPulse_jfield = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }
}

class Output {
        

        void vibrate(int milliseconds) {
        }
}

