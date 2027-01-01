// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.canvas;

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
public class GDDeviceVibration
{
    public class Output
    {
        public virtual void vibrate(int milliseconds)
        {
        }

    }
    public static Output output = new Output();
    private static bool platformInstalled = false;
    public static void installPlatform(Output output)
    {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }

    public static void installDisplay(Output output)
    {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }

    private static readonly int[] EMPTY = new int[0];
    private int[] pattern = GDDeviceVibration.EMPTY;
    private int index = 0;
    private int remaining = 0;
    private int pulseCountField = 0;
    private int lastPulseField = 0;
    public virtual int pulseCount()
    {
        return this.pulseCountField;
    }

    public virtual int lastPulse()
    {
        return this.lastPulseField;
    }

    public virtual bool active()
    {
        return this.index < this.pattern.Length;
    }

    public virtual void stop()
    {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }

    public virtual void start(int duration)
    {
        this.stop();
        if (duration > 0) {
            this.play(new int[] { duration });
        }
    }

    public virtual void startPattern(string text)
    {
        string[] parts = text.split(",", -1);
        int[] values = new int[parts.Length];
        for (int i = 0; i < parts.Length; i++) {
            try {
                values[i] = Math.Max(0, JavaOps.parseInt(parts[i].trim()));
            } catch (FormatException invalid) {
                return;
            }
        }
        this.stop();
        this.play(values);
    }

    private void play(int[] values)
    {
        this.pattern = values;
        this.remaining = values[0];
        this.advance(0, true);
    }

    public virtual void advance(long elapsed)
    {
        if (elapsed > 0L) {
            this.advance(elapsed, false);
        }
    }

    private void advance(long elapsed, bool starting)
    {
        if (!this.active()) {
            return;
        }
        int previous = this.index;
        long delta = Math.Max(0L, elapsed);
        while (this.active() && delta >= unchecked(((long) this.remaining))) {
            delta -= this.remaining;
            this.index++;
            if (this.active()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            return;
        }
        this.remaining -= unchecked(((int) delta));
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCountField++;
            this.lastPulseField = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }

}

