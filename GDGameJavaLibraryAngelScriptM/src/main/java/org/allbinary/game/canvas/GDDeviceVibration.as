// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration : JObjectBase
{
    int[]@ pattern_GDDeviceVibration;
    int index_GDDeviceVibration;
    int remaining_GDDeviceVibration;
    int pulseCount_GDDeviceVibration;
    int lastPulse_GDDeviceVibration;

    // Java field initializers run after the super constructor
    void jfields_GDDeviceVibration()
    {
    @this.pattern_GDDeviceVibration = GDDeviceVibration::EMPTY;
    
    
    
    
    }

    GDDeviceVibration@ jinit_GDDeviceVibration()
    {
        this.jfields_GDDeviceVibration();
        return this;
    }
    

    int pulseCount()
    {
        return this.pulseCount_GDDeviceVibration;
    }
    

    int lastPulse()
    {
        return this.lastPulse_GDDeviceVibration;
    }
    

    bool active()
    {
        return this.index_GDDeviceVibration < int(this.pattern_GDDeviceVibration.length());
    }
    

    void stop()
    {
        if (this.active()) {
            GDDeviceVibration::output.vibrate(0);
        }
        @this.pattern_GDDeviceVibration = GDDeviceVibration::EMPTY;
        this.index_GDDeviceVibration = 0;
        this.remaining_GDDeviceVibration = 0;
    }
    

    void start(int duration)
    {
        this.stop();
        if (duration > 0) {
            this.play(array<int> = {duration});
        }
    }
    

    void startPattern(string text)
    {
        string[]@ parts = String::split(text, ",", -1);
        int[]@ values = array<int>(int(parts.length()));
        for (int i = 0; i < int(parts.length()); i++) {
            try {
                values[i] = Math::max(0, Integer::parseInt(String::trim(parts[i])));
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<NumberFormatException>(jex0) !is null) {
                    NumberFormatException@ invalid = cast<NumberFormatException>(jex0);
                return;
                }
                else { jthrow(jex0); }
            }
        }
        this.stop();
        this.play(values);
    }
    

    void play(int[]@ values)
    {
        @this.pattern_GDDeviceVibration = values;
        this.remaining_GDDeviceVibration = values[0];
        this.advance(0, true);
    }
    

    void advance(int64 elapsed)
    {
        if (elapsed > 0) {
            this.advance(elapsed, false);
        }
    }
    

    void advance(int64 elapsed, bool starting)
    {
        if (!this.active()) {
            return;
        }
        int previous = this.index_GDDeviceVibration;
        int64 delta = Math::max(int64(0), elapsed);
        while (this.active() && delta >= int64(this.remaining_GDDeviceVibration)) {
            delta -= int64(this.remaining_GDDeviceVibration);
            this.index_GDDeviceVibration++;
            if (this.active()) {
                this.remaining_GDDeviceVibration = this.pattern_GDDeviceVibration[this.index_GDDeviceVibration];
            }
        }
        if (!this.active()) {
            return;
        }
        this.remaining_GDDeviceVibration -= int(delta);
        if ((this.index_GDDeviceVibration & 1) == 0 && (previous != this.index_GDDeviceVibration || starting)) {
            this.pulseCount_GDDeviceVibration++;
            this.lastPulse_GDDeviceVibration = this.pattern_GDDeviceVibration[this.index_GDDeviceVibration];
            GDDeviceVibration::output.vibrate(this.remaining_GDDeviceVibration);
        }
    }
}

namespace GDDeviceVibration
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_output = GDDeviceVibration_Output().jinit_GDDeviceVibration_Output();
        
        @jcell_EMPTY = array<int>(0);
    }

    GDDeviceVibration_Output@ jcell_output;
    GDDeviceVibration_Output@ get_output() property { jclinit(); return jcell_output; }
    void set_output(GDDeviceVibration_Output@ value) property { jclinit(); @jcell_output = value; }

    bool jcell_platformInstalled;
    bool get_platformInstalled() property { jclinit(); return jcell_platformInstalled; }
    void set_platformInstalled(bool value) property { jclinit(); jcell_platformInstalled = value; }

    int[]@ jcell_EMPTY;
    int[]@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(int[]@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void installPlatform(GDDeviceVibration_Output@ output)
    {
        @GDDeviceVibration::output = output;
        GDDeviceVibration::platformInstalled = true;
    }
    

    void installDisplay(GDDeviceVibration_Output@ output)
    {
        if (!GDDeviceVibration::platformInstalled) {
            @GDDeviceVibration::output = output;
        }
    }
}

class GDDeviceVibration_Output : JObjectBase
{

    GDDeviceVibration_Output@ jinit_GDDeviceVibration_Output()
    {
        return this;
    }
        

        void vibrate(int milliseconds)
        {
        }
}

