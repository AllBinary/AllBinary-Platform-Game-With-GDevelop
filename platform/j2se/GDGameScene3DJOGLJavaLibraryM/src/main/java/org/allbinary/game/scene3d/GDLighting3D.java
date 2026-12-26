package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import com.jogamp.opengl.GL2ES2;
import java.util.ArrayList;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Static opaque boxes and linear light attenuation for Scene3D layer lights. */
final class GDLighting3D extends GDSceneLights {
    private static final String VERTEX =
            "#version 120\n" +
            "uniform mat4 world; varying vec3 point, normal; varying vec4 tint;\n" +
            "void main(){\n" +
            " vec4 eye=gl_ModelViewMatrix*gl_Vertex; gl_Position=gl_ProjectionMatrix*eye;\n" +
            " point=(world*eye).xyz; normal=normalize(mat3(world)*gl_NormalMatrix*gl_Normal);\n" +
            " gl_TexCoord[0]=gl_MultiTexCoord0; tint=gl_Color;\n" +
            "}\n";
    private int program;

    private static int shader(final GL2 gl,final int type,final String source) {
        final int id=gl.glCreateShader(type);
        final int[] status={0};
        gl.glShaderSource(id,1,new String[]{source},null,0);
        gl.glCompileShader(id);
        gl.glGetShaderiv(id,GL2ES2.GL_COMPILE_STATUS,status,0);
        if (status[0]==0) {
            final byte[] error=new byte[4096];
            gl.glGetShaderInfoLog(id,error.length,status,0,error,0);
            throw new IllegalStateException(new String(error,0,status[0]));
        }
        return id;
    }

    void initialize(final GL2 gl,final ArrayList<Piece> pieces,final double ambient) {
        boolean shadows=false;
        for (int i=0;i<this.count;i++) { shadows|=this.parameters[i*4+2]>0.5f; }
        final ArrayList<Piece> occluders=new ArrayList<>();
        if (shadows) {
            for (final Piece piece : pieces) {
                if (piece.visible && piece.casts && !piece.model) { occluders.add(piece); }
            }
        }
        final int capacity=Math.max(1,occluders.size());
        final float[] low=new float[capacity*4];
        final float[] high=new float[capacity*4];
        this.program=gl.glCreateProgram();
        final int vs=GDLighting3D.shader(gl,GL2ES2.GL_VERTEX_SHADER,GDLighting3D.VERTEX);
        final int fs=GDLighting3D.shader(gl,GL2ES2.GL_FRAGMENT_SHADER,GDSceneLights.fragment(capacity,false));
        gl.glAttachShader(this.program,vs);
        gl.glAttachShader(this.program,fs);
        gl.glLinkProgram(this.program);
        gl.glDeleteShader(vs);
        gl.glDeleteShader(fs);
        final int[] linked={0};
        gl.glGetProgramiv(this.program,GL2ES2.GL_LINK_STATUS,linked,0);
        if (linked[0]==0) { throw new IllegalStateException("Light program did not link"); }
        gl.glUseProgram(this.program);
        int n=0;
        for (final Piece p : occluders) {
            final int k=n++*4;
            low[k]=(float)p.x;
            low[k+1]=(float)(-p.y-p.height);
            low[k+2]=(float)p.z;
            high[k]=(float)(p.x+p.width);
            high[k+1]=(float)-p.y;
            high[k+2]=(float)(p.z+p.depth);
        }
        gl.glUniform3f(gl.glGetUniformLocation(this.program,"ambient"),(float)ambient,(float)ambient,(float)ambient);
        gl.glUniform1i(gl.glGetUniformLocation(this.program,"lights"),this.count);
        gl.glUniform1i(gl.glGetUniformLocation(this.program,"shapes"),n);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"lo"),n,low,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"hi"),n,high,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"light"),this.count,this.positions,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"power"),this.count,this.colors,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"cone"),this.count,this.cones,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"params"),this.count,this.parameters,0);
        gl.glUseProgram(0);
        System.out.println("Lighting sources="+this.count+" shadow volumes="+n);
    }

    void ambient(final GL2 gl,final float value) {
        gl.glUniform3f(gl.glGetUniformLocation(this.program,"ambient"),value,value,value);
        gl.glUniform1i(gl.glGetUniformLocation(this.program,"lights"),this.count);
    }
    void overlay(final GL2 gl,final float value) {
        this.ambient(gl,value);
        gl.glUniform1i(gl.glGetUniformLocation(this.program,"lights"),0);
        gl.glUniform1f(gl.glGetUniformLocation(this.program,"density"),0);
        gl.glUniform2f(gl.glGetUniformLocation(this.program,"fogDistances"),0,0);
    }

    void connect(final Piece light) {
        light.lampOffset=4*this.count-1;
        light.brightness=this.colors[light.lampOffset];
        final int i=light.lampOffset-3;
        light.x=this.positions[i];
        light.y=-this.positions[i+1];
        light.z=this.positions[i+2];
        light.angle=Math.toDegrees(Math.atan2(-this.cones[i+1],this.cones[i]));
        light.rotationY=Math.toDegrees(Math.asin(-this.cones[i+2]));
    }

    void begin(final GL2 gl,final ArrayList<Piece> sources,final float near,final float far,final float[] color,final float density) {
        final float[] view=new float[16];
        gl.glGetFloatv(GL2.GL_MODELVIEW_MATRIX,view,0);
        final float[] inverse=new float[16];
        for (int i=0;i<3;i++) {
            for (int j=0;j<3;j++) { inverse[4*i+j]=view[4*j+i]; }
            inverse[12+i]=-(view[4*i]*view[12]+view[4*i+1]*view[13]+view[4*i+2]*view[14]);
        }
        inverse[15]=1;
        gl.glUseProgram(this.program);
        for (final Piece light : sources) {
            this.colors[light.lampOffset]=light.visible ? (float)light.brightness : 0;
            final int i=light.lampOffset-3;
            this.positions[i]=(float)light.x;
            this.positions[i+1]=(float)-light.y;
            this.positions[i+2]=(float)light.z;
            final double angle=Math.toRadians(light.angle);
            final double tilt=Math.toRadians(light.rotationY);
            this.cones[i]=(float)(Math.cos(angle)*Math.cos(tilt));
            this.cones[i+1]=(float)(-Math.sin(angle)*Math.cos(tilt));
            this.cones[i+2]=(float)-Math.sin(tilt);
        }
        gl.glUniform1f(gl.glGetUniformLocation(this.program,"density"),density);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"light"),this.count,this.positions,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"cone"),this.count,this.cones,0);
        gl.glUniform4fv(gl.glGetUniformLocation(this.program,"power"),this.count,this.colors,0);
        gl.glUniform2f(gl.glGetUniformLocation(this.program,"fogDistances"),near,far);
        gl.glUniform3fv(gl.glGetUniformLocation(this.program,"fogColor"),1,color,0);
        gl.glUniformMatrix4fv(gl.glGetUniformLocation(this.program,"world"),1,false,inverse,0);
        gl.glUniform1i(gl.glGetUniformLocation(this.program,"textured"),1);
    }

    void textured(final GL2 gl) {
        if (this.program!=0) { gl.glUniform1i(gl.glGetUniformLocation(this.program,"textured"),1); }
    }

    void untextured(final GL2 gl) {
        if (this.program!=0) { gl.glUniform1i(gl.glGetUniformLocation(this.program,"textured"),0); }
    }

    void dispose(final GL2 gl) {
        if (this.program!=0) { gl.glDeleteProgram(this.program); }
    }
}
