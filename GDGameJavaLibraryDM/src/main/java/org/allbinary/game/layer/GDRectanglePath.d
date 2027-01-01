// Generated Code Do Not Modify
module org_allbinary_game_layer_GDRectanglePath;

import jall;
static import org_allbinary_game_layer_GDGameLayer;

//Clockwise phase follows the four edge durations, with a movable origin.
final class GDRectanglePath : JObjectBase
{
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private double left = 0; alias left_jfield = left;
    private double right = 0; alias right_jfield = right;
    private double top = 0; alias top_jfield = top;
    private double bottom = 0; alias bottom_jfield = bottom;
    private double horizontal = 0; alias horizontal_jfield = horizontal;
    private double vertical = 0; alias vertical_jfield = vertical;
    private double progress = 0; alias progress_jfield = progress;
    private string easing = ""; alias easing_jfield = easing;
    private int previousX; alias previousX_jfield = previousX;
    private int previousY; alias previousY_jfield = previousY;
    private bool clockwise; alias clockwise_jfield = clockwise;
    private static __gshared GDRectanglePath jcell_EMPTY;
    static ref GDRectanglePath EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDRectanglePath();
}
    

    this()
    {
    }
    

    this(GDGameLayer layer, double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        this.previousX = layer.getXP();
        this.previousY = layer.getYP();
        this.left_jfield = this.previousX - ((jstring_contains(corner, "right") ? width : 0));
        this.top_jfield = this.previousY - ((jstring_startsWith(corner, "Bottom") ? height : 0));
        this.right = this.left_jfield + width;
        this.bottom = this.top_jfield + height;
        this.horizontal = Math.max(0.001, horizontal);
        this.vertical = Math.max(0.001, vertical);
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner(corner);
    }
    

    private double duration()
    {
        return 2.0 * (this.horizontal + this.vertical);
    }
    

    void nearestCorner(double x, double y)
    {
        bool rightSide = Math.abs(this.right - x) < Math.abs(this.left_jfield - x);
        bool bottomSide = Math.abs(this.bottom - y) < Math.abs(this.top_jfield - y);
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }
    

    void corner(string corner)
    {
        switch (corner) {
        case "Top-right corner": {
                this.progress = this.horizontal / this.duration();
                break;
        }
        case "Bottom-right corner": {
                this.progress = 0.5;
                break;
        }
        case "Bottom-left corner": {
                this.progress = 0.5 + this.horizontal / this.duration();
                break;
        }
        default: {
                this.progress = 0.0;
            break;
        }
        }
    }
    

    private int edge()
    {
        double t = this.progress * this.duration();
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }
    

    bool matches(string condition)
    {
        int edge = this.edge();
        int moving = (edge + ((this.clockwise ? 0 : 2))) % 4;
        switch (condition) {
        case "IsMovingClockwise": {
                return this.clockwise;
        }
        case "IsMovingRight": {
                return moving == 0;
        }
        case "IsMovingDown": {
                return moving == 1;
        }
        case "IsMovingLeft": {
                return moving == 2;
        }
        case "IsMovingUp": {
                return moving == 3;
        }
        case "IsOnTop": {
                return edge == 0;
        }
        case "IsOnRight": {
                return edge == 1;
        }
        case "IsOnBottom": {
                return edge == 2;
        }
        case "IsOnLeft": {
                return edge == 3;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException(condition));
        }
        }
        return false;
    }
    

    double value(string property)
    {
        switch (property) {
        case "HorizontalEdgeDuration": {
                return this.horizontal;
        }
        case "VerticalEdgeDuration": {
                return this.vertical;
        }
        case "Left": {
                return this.left_jfield;
        }
        case "Right": {
                return this.right;
        }
        case "Top": {
                return this.top_jfield;
        }
        case "Bottom": {
                return this.bottom;
        }
        case "Width": {
                return this.right - this.left_jfield;
        }
        case "Height": {
                return this.bottom - this.top_jfield;
        }
        case "LoopDuration": {
                return this.duration();
        }
        case "CurrentTime": {
                return this.progress * this.duration();
        }
        default: {
                throw jthrowable(new JIllegalArgumentException(property));
        }
        }
        return 0.0;
    }
    

    void toggle()
    {
        this.clockwise = !this.clockwise;
    }
    

    void set(string property, double value)
    {
        switch (property) {
        case "SetLeft": {
                this.left_jfield = value;
                break;
        }
        case "SetRight": {
                this.right = value;
                break;
        }
        case "SetTop": {
                this.top_jfield = value;
                break;
        }
        case "SetBottom": {
                this.bottom = value;
                break;
        }
        case "SetHorizontalEdgeDuration": {
                this.horizontal = Math.max(0.001, value);
                break;
        }
        case "SetVerticalEdgeDuration": {
                this.vertical = Math.max(0.001, value);
                break;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException(property));
        }
        }
    }
    

    private double ease(double t)
    {
        if (jstring_equals("easeInOutSine", this.easing)) {
            return (1.0 - Math.cos(Math.PI * t)) * 0.5;
        }
        if (jstring_equals("easeInOutBack", this.easing)) {
            double s = 1.70158 * 1.525;
            double x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if (jstring_equals("easeInOutQuad", this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
    }
    

    void step(GDGameLayer layer, long millis)
    {
        if (this is GDRectanglePath.EMPTY) {
            return;
        }
        int dx = layer.getXP() - this.previousX;
        int dy = layer.getYP() - this.previousY;
        this.left_jfield += dx;
        this.right += dx;
        this.top_jfield += dy;
        this.bottom += dy;
        double time = this.duration() * this.progress;
        int edge = this.edge();
        double x = this.left_jfield;
        double y = this.top_jfield;
        double width = this.right - this.left_jfield;
        double height = this.bottom - this.top_jfield;
        switch (edge) {
        case 0: {
                x += width * this.ease(time / this.horizontal);
                break;
        }
        case 1: {
                x = this.right;
                y += height * this.ease((time - this.horizontal) / this.vertical);
                break;
        }
        case 2: {
                y = this.bottom;
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal);
                break;
        }
        case 3: {
                y = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical);
                break;
        }
        default: {
                throw jthrowable(new JIllegalStateException());
        }
        }
        this.previousX = jprim!(int)(Math.round(x));
        this.previousY = jprim!(int)(Math.round(y));
        layer.gdObject.setX(this.previousX);
        layer.gdObject.setY(this.previousY);
        layer.updatePosition();
        jold(this.progress).op!"+"(cast(double) (cast(long) (((this.clockwise ? 1 : -1))) * millis) / (1000.0 * this.duration()));
        this.progress -= Math.floor(this.progress);
    }
}

