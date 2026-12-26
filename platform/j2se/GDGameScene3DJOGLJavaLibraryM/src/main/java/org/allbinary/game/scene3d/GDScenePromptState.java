package org.allbinary.game.scene3d;

/** Interaction timing and press consumption for both world and HUD prompts. */
class GDScenePromptState<Actor extends GDSceneBody> {
    final Actor box;
    final String[] art;
    final double[][] parts;
    private final boolean clickable;
    final boolean pointer;
    private String previous="";
    double held;
    private boolean consumed;
    boolean anchored;
    boolean triggered;
    String key="e";
    String keyLabel="E";
    String gamepad="";
    String gamepadLabel="";
    String disabledReason="";
    boolean disabled;
    double duration;

    GDScenePromptState(final Actor box,final String[] art,final double[][] parts,
            final boolean clickable,final boolean pointer) {
        this.box=box;
        this.art=art;
        this.parts=parts;
        this.clickable=clickable;
        this.pointer=pointer;
    }

    boolean contains(final double pointerX,final double pointerY) {
        final double x=pointerX-this.box.x;
        final double y=pointerY-this.box.y;
        return this.clickable && this.box.visible && x>=0 && x<this.box.width && y>=0 && y<this.box.height;
    }

    void begin() {
        this.box.visible=false;
        this.triggered=false;
    }

    void clear() {
        this.begin();
        this.held=0;
        this.consumed=false;
        this.previous="";
    }

    void place(final double x,final double y) {
        this.box.x=x-this.box.width/2;
        this.box.y=y-this.box.height-(this.pointer ? this.parts[4][3] : 0);
    }

    void update(final String text,final boolean world,final double seconds,final double pointerX,final double pointerY,
            final boolean keyDown,final boolean keyEdge,final boolean pressed,final boolean justPressed) {
        this.anchored=world;
        this.box.visible=true;
        final boolean over=this.contains(pointerX,pointerY);
        final boolean down=keyDown || over && pressed;
        if (!down || this.disabled || !this.previous.equals(text)) {
            this.held=0;
            this.consumed=false;
        }
        this.previous=text;
        if (this.disabled || this.consumed) { return; }
        if (this.duration>0) {
            if (down) { this.held+=seconds; }
            this.triggered=this.held>=this.duration;
        } else {
            this.triggered=keyEdge || over && justPressed;
        }
        if (this.triggered) { this.consumed=true; }
    }
}