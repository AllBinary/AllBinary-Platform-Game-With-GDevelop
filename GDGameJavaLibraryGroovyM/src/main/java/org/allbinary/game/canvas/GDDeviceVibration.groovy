/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;


/** A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. */
@groovy.transform.CompileStatic
public final class GDDeviceVibration {
    public static class Output {
        public void vibrate(final int milliseconds) {
        }

    }

    public static Output output = new Output();

    private static boolean platformInstalled;

    public static void installPlatform(final Output output) {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }

    public static void installDisplay(final Output output) {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }

    private static final int[] EMPTY = new int[0];

    private int[] pattern = GDDeviceVibration.EMPTY;

    private int index;

    private int remaining;

    private int pulseCount;

    private int lastPulse;

    public int pulseCount() {
        return this.pulseCount;
    }

    public int lastPulse() {
        return this.lastPulse;
    }

    public boolean active() {
        return this.index < this.pattern.length;
    }

    public void stop() {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.@pattern = GDDeviceVibration.EMPTY;
        this.@index = 0;
        this.@remaining = 0;
    }

    public void start(final int duration) {
        this.stop();
        if (duration > 0) {
            this.play(new int[] {duration});
        }
    }

    public void startPattern(final String text) {
        final String[] parts = text.split(',', -1);
        final int[] values = new int[parts.length];
        for (int i = 0; i < parts.length; i++) {
            try {
                values[i] = Math.max(0, Integer.parseInt(parts[i].trim()));
            } catch (final NumberFormatException invalid) {
                return;
            }
        }
        this.stop();
        this.play(values);
    }

    private void play(final int[] values) {
        this.@pattern = values;
        this.@remaining = values[0];
        this.advance(0, true);
    }

    public void advance(final long elapsed) {
        if (elapsed > 0) {
            this.advance(elapsed, false);
        }
    }

    private void advance(final long elapsed, final boolean starting) {
        if (!this.active()) {
            return;
        }
        final int previous = this.index;
        long delta = Math.max(0L, elapsed);
        while (this.active() && delta >= this.remaining) {
            delta -= this.remaining;
            this.index++;
            if (this.active()) {
                this.@remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            return;
        }
        this.@remaining -= ((int) delta);
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCount++;
            this.@lastPulse = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }

}


