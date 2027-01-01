// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath : JObjectBase
{
    double width_GDFieldPath;
    double height_GDFieldPath;
    double minimumLength_GDFieldPath;
    double[]@ x_GDFieldPath;
    double[]@ y_GDFieldPath;
    int count_GDFieldPath;
    int64 frame_GDFieldPath;
    double length_GDFieldPath;
    bool start_GDFieldPath;
    bool vertex_GDFieldPath;
    bool done_GDFieldPath;
    bool drawing_GDFieldPath;
    double hitX;
    double hitY;

    // Java field initializers run after the super constructor
    void jfields_GDFieldPath()
    {
    
    
    
    @this.x_GDFieldPath = array<double>(32);
    @this.y_GDFieldPath = array<double>(32);
    
    this.frame_GDFieldPath = int64(-1);
    
    
    
    
    
    
    
    }
    

    GDFieldPath@ jinit_GDFieldPath(double width, double height, double minimumLength)
    {
        this.jfields_GDFieldPath();
        this.width_GDFieldPath = Math::max(1, width);
        this.height_GDFieldPath = Math::max(1, height);
        this.minimumLength_GDFieldPath = minimumLength;
        return this;
    }
    

    void append(double x, double y)
    {
        if (this.count_GDFieldPath == int(this.x_GDFieldPath.length())) {
            @this.x_GDFieldPath = Arrays::copyOf(this.x_GDFieldPath, this.count_GDFieldPath * 2);
            @this.y_GDFieldPath = Arrays::copyOf(this.y_GDFieldPath, this.count_GDFieldPath * 2);
        }
        if (this.count_GDFieldPath > 0) {
            this.length_GDFieldPath = int(jdoubleToInt(this.length_GDFieldPath + Math::hypot(this.x_GDFieldPath[this.count_GDFieldPath - 1] - x, this.y_GDFieldPath[this.count_GDFieldPath - 1] - y)));
        }
        this.x_GDFieldPath[this.count_GDFieldPath] = x;
        this.y_GDFieldPath[this.count_GDFieldPath] = y;
        this.count_GDFieldPath++;
    }
    

    void reset(bool down, double x, double y)
    {
        this.start_GDFieldPath = false;
        this.vertex_GDFieldPath = false;
        this.done_GDFieldPath = false;
        this.drawing_GDFieldPath = down;
        this.count_GDFieldPath = 0;
        this.length_GDFieldPath = 0;
        if (down) {
            this.append(x, y);
        }
    }
    

    bool step(int64 frame, bool down, double x, double y)
    {
        if (this.frame_GDFieldPath == frame) {
            return false;
        }
        this.frame_GDFieldPath = frame;
        this.start_GDFieldPath = false;
        this.vertex_GDFieldPath = false;
        this.done_GDFieldPath = false;
        if (!this.drawing_GDFieldPath && down) {
            this.reset(true, x, y);
            this.start_GDFieldPath = true;
        } else if (this.drawing_GDFieldPath) {
            int last = this.count_GDFieldPath - 1;
            if (Math::floor((this.width_GDFieldPath == 0 ? jdiv(this.width_GDFieldPath, x) : x / this.width_GDFieldPath)) != Math::floor((this.width_GDFieldPath == 0 ? jdiv(this.width_GDFieldPath, this.x_GDFieldPath[last]) : this.x_GDFieldPath[last] / this.width_GDFieldPath)) || Math::floor((this.height_GDFieldPath == 0 ? jdiv(this.height_GDFieldPath, y) : y / this.height_GDFieldPath)) != Math::floor((this.height_GDFieldPath == 0 ? jdiv(this.height_GDFieldPath, this.y_GDFieldPath[last]) : this.y_GDFieldPath[last] / this.height_GDFieldPath))) {
                this.append(x, y);
                this.vertex_GDFieldPath = true;
            }
            if (!down) {
                this.drawing_GDFieldPath = false;
                this.done_GDFieldPath = this.minimumLength_GDFieldPath <= double(this.length_GDFieldPath);
                this.vertex_GDFieldPath = false;
            }
        }
        return true;
    }
    

    bool condition(string type)
    {
        if (String::endsWith(type, "::PathIsStarted")) {
            return this.start_GDFieldPath;
        }
        if (String::endsWith(type, "::VertexIsAdded")) {
            return this.vertex_GDFieldPath;
        }
        if (String::endsWith(type, "::PathIsDone")) {
            return this.done_GDFieldPath;
        }
        if (String::endsWith(type, "::IsDrawingPath")) {
            return this.drawing_GDFieldPath;
        }
        if (String::endsWith(type, "::PathIsLongEnough")) {
            return this.minimumLength_GDFieldPath <= double(this.length_GDFieldPath);
        }
        if (String::endsWith(type, "::HasIntersection")) {
            return this.crossed();
        }
        return false;
    }
    

    bool crossed()
    {
        int last = this.count_GDFieldPath - 1;
        if (last < 3) {
            return false;
        }
        double ax = this.x_GDFieldPath[last - 1];
        double ay = this.y_GDFieldPath[last - 1];
        double dx = this.x_GDFieldPath[last] - ax;
        double dy = this.y_GDFieldPath[last] - ay;
        for (int i = 1; i < last - 1; i++) {
            double ex = this.x_GDFieldPath[i] - this.x_GDFieldPath[i - 1];
            double ey = this.y_GDFieldPath[i] - this.y_GDFieldPath[i - 1];
            double divisor = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            double ux = this.x_GDFieldPath[i - 1] - ax;
            double uy = this.y_GDFieldPath[i - 1] - ay;
            double t = (divisor == 0 ? jdiv(divisor, (ux * ey - uy * ex)) : (ux * ey - uy * ex) / divisor);
            double u = (divisor == 0 ? jdiv(divisor, (ux * dy - uy * dx)) : (ux * dy - uy * dx) / divisor);
            if (0.0 <= t && t <= 1.0 && 0.0 <= u && u <= 1.0) {
                this.hitX = ax + t * dx;
                this.hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }
    

    bool intersects(GDMarchingField@ field, double x, double y)
    {
        for (int i = 0; i <= this.count_GDFieldPath; i++) {
            double px = (i == this.count_GDFieldPath ? x : this.x_GDFieldPath[i]);
            double py = (i == this.count_GDFieldPath ? y : this.y_GDFieldPath[i]);
            if (field.contains(px, py)) {
                this.hitX = px;
                this.hitY = py;
                return true;
            }
        }
        return false;
    }
    

    void deposit(GDMarchingField@ field)
    {
        for (int i = 1; i < this.count_GDFieldPath; i++) {
            field.stroke(this.x_GDFieldPath[i - 1], this.y_GDFieldPath[i - 1], this.x_GDFieldPath[i], this.y_GDFieldPath[i], 10, 1.5, false);
        }
    }
    

    void display(GDGameLayer@ layer, double x, double y)
    {
        if (!((cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null))) {
            return;
        }
        GDPrimitiveDrawing@ painter = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
        painter.clearShapes();
        if (!this.drawing_GDFieldPath) {
            return;
        }
        for (int i = 1; i <= this.count_GDFieldPath; i++) {
            double px = (i == this.count_GDFieldPath ? x : this.x_GDFieldPath[i]);
            double py = (i == this.count_GDFieldPath ? y : this.y_GDFieldPath[i]);
            auto jo1 = int(jdoubleToInt(this.x_GDFieldPath[i - 1])) - layer.getXP(); auto jo2 = int(jdoubleToInt(this.y_GDFieldPath[i - 1])) - layer.getYP(); auto jo3 = int(jdoubleToInt(px)) - layer.getXP(); painter.draw(false, jo1, jo2, jo3, int(jdoubleToInt(py)) - layer.getYP(), 4);
        }
    }
}

