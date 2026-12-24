package org.allbinary.game.layout;

public class GDPointer {
    private static GDPointer instance = new GDPointer();
    private boolean visible = true;
    private volatile int latestButton = 1;

    public void watchButtons() { }

    protected final void recordButton(final int button) { this.latestButton = button; }

    public final int latestButton() { return this.latestButton; }

    public static GDPointer getInstance() {
        return GDPointer.instance;
    }

    public static void install(final GDPointer pointer) {
        GDPointer.instance = pointer;
    }

    public final void setVisible(final boolean show) {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }

    protected void updateCursor(final boolean show) {
    }
}
