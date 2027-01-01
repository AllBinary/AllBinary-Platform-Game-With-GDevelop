/* Generated Code Do Not Modify */
package org.allbinary.game.layout;


@groovy.transform.CompileStatic
public class GDPointer {
    private static GDPointer instance = new GDPointer();

    private boolean visible = true;

    private volatile int latestButton = 1;

    private volatile int rightPresses;

    public void watchButtons() {
    }

    protected final void recordButton(final int button) {
        if (button == 3) {
            this.@rightPresses = this.rightPresses + 1;
        }
        this.@latestButton = button;
    }

    /** Counts the presses of the right button. */
    public final int rightPresses() {
        return this.rightPresses;
    }

    public final int latestButton() {
        return this.latestButton;
    }

    public static GDPointer getInstance() {
        return GDPointer.instance;
    }

    public static void install(final GDPointer pointer) {
        GDPointer.instance = pointer;
    }

    public final void setVisible(final boolean show) {
        if (this.visible != show) {
            this.@visible = show;
            this.updateCursor(show);
        }
    }

    protected void updateCursor(final boolean show) {
    }

}


