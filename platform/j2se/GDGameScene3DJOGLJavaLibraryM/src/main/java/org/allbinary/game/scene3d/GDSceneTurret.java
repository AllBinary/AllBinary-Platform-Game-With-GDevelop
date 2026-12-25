package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.util.HashMap;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Model hierarchy and parent-space transforms for the TankConfiguration extension. */
public final class GDSceneTurret {
    private final Piece body;
    final String top;
    final String barrel;
    private final double[] geometry;
    public double yaw;
    public double elevation;

    GDSceneTurret(final Piece body,final String top,final String barrel,final double[] geometry) {
        this.body=body;
        this.top=top;
        this.barrel=barrel;
        this.geometry=geometry;
        this.yaw=geometry[24];
        this.elevation=geometry[25];
    }

    void adjust(final boolean pitch,final String operator,final double amount) {
        final double current=pitch ? this.elevation : this.yaw;
        final double value="=".equals(operator) ? amount : current+("-".equals(operator) ? -amount : amount);
        if (pitch) { this.elevation=Math.max(-20,Math.min(5,value)); }
        else { this.yaw=value; }
    }

    public double[] vector(final boolean position) {
        final double[] g=this.geometry;
        final double angle=Math.toRadians(this.elevation);
        final double reach=position ? g[21] : 1;
        final double u=((position ? g[18] : 0)+reach*Math.cos(angle))*g[9];
        final double v=(position ? g[19] : 0)*g[10];
        final double turret=Math.toRadians(this.yaw);
        final double x=(position ? g[6] : 0)+u*Math.cos(turret)-v*Math.sin(turret);
        final double y=(position ? g[7] : 0)+u*Math.sin(turret)+v*Math.cos(turret);
        final double z=(position ? g[8]+g[20]*g[11] : 0)-reach*Math.sin(angle)*g[11];
        final double tilt=Math.toRadians(this.body.rotationY);
        final double heading=Math.toRadians(this.body.angle);
        final double forward=x*Math.cos(tilt)+z*Math.sin(tilt);
        final double scale=position ? 1 : Math.sqrt(x*x+y*y+z*z);
        return new double[]{(position ? this.body.x : 0)+(forward*Math.cos(heading)-y*Math.sin(heading))/scale,
                (position ? this.body.y : 0)+(forward*Math.sin(heading)+y*Math.cos(heading))/scale,
                (position ? this.body.z : 0)+(z*Math.cos(tilt)-x*Math.sin(tilt))/scale};
    }

    private void part(final GL2 gl,final GDLighting3D lighting,final GDGlbMesh mesh,final int index,final double angle) {
        final double[] g=this.geometry;
        gl.glPushMatrix();
        gl.glTranslated(g[index],-g[index+1],g[index+2]);
        gl.glRotated(angle,0,1,0);
        final double scale=Math.min(g[index+3]/mesh.width,Math.min(g[index+4]/mesh.height,g[index+5]/mesh.depth));
        gl.glScaled(scale,scale,scale);
        mesh.draw(gl,lighting,this.body.tint);
        gl.glPopMatrix();
    }

    void draw(final GL2 gl,final GDLighting3D lighting,final HashMap<String,GDGlbMesh> meshes) {
        this.part(gl,lighting,meshes.get(this.body.asset),0,0);
        final double[] g=this.geometry;
        gl.glTranslated(g[6],-g[7],g[8]);
        gl.glRotated(-this.yaw,0,0,1);
        gl.glScaled(g[9],g[10],g[11]);
        this.part(gl,lighting,meshes.get(this.top),12,0);
        this.part(gl,lighting,meshes.get(this.barrel),18,this.elevation);
    }
}
