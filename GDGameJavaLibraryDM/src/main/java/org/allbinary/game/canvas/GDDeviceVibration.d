// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDDeviceVibration;

import jall;

//A vibration pattern alternates motor pulses and silent intervals, starting with a pulse.
final class GDDeviceVibration : JObjectBase
{
    private int[] pattern; alias pattern_jfield = pattern;
    private int index; alias index_jfield = index;
    private int remaining; alias remaining_jfield = remaining;
    private int pulseCount_jfield;
    private int lastPulse_jfield;
    private static __gshared GDDeviceVibration.Output jcell_output;
    static ref GDDeviceVibration.Output output() { jclinit(); return jcell_output; }
    private static __gshared bool jcell_platformInstalled;
    private static ref bool platformInstalled() { jclinit(); return jcell_platformInstalled; }
    private static __gshared int[] jcell_EMPTY;
    private static ref int[] EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_output = new GDDeviceVibration.Output();
    jcell_EMPTY = jnewArray!(int[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDeviceVibration()
{
    this.pattern = GDDeviceVibration.EMPTY;
}

this()
{
    this.jfields_GDDeviceVibration();
}
    

    static void installPlatform(GDDeviceVibration.Output output)
    {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }
    

    static void installDisplay(GDDeviceVibration.Output output)
    {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }
    

    int pulseCount()
    {
        return this.pulseCount_jfield;
    }
    

    int lastPulse()
    {
        return this.lastPulse_jfield;
    }
    

    bool active()
    {
        return this.index < cast(int) this.pattern.length;
    }
    

    void stop()
    {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }
    

    void start(int duration)
    {
        this.stop();
        if (duration > 0) {
            this.play(jtyped(cast(int[])[duration]));
        }
    }
    

    void startPattern(string text)
    {
        string[] parts = jstring_split(text, ",", -1);
        int[] values = jnewArray!(int[])(cast(int) parts.length);
        for (int i = 0; i < cast(int) parts.length; i++) {
            try {
                values[i] = Math.max(0, Integer.parseInt(jstring_trim(parts[i])));
            } catch (JNumberFormatException invalid) {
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
    

    void advance(long elapsed)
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
        long delta = Math.max(0L, elapsed);
        while (this.active() && delta >= cast(long) (this.remaining)) {
            delta -= this.remaining;
            this.index++;
            if (this.active()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            return;
        }
        this.remaining -= cast(int) (delta);
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCount_jfield++;
            this.lastPulse_jfield = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }

    static class Output : JObjectBase
    {
        

        void vibrate(int milliseconds)
        {
        }
    }
}

