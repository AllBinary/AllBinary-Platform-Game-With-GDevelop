package org.allbinary.game.scene3d;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.ArrayList;

/** Common deterministic terrain coverage and grass geometry. */
final class GDSceneScatter {
    interface Values {
        String get(final String name,final String fallback);
    }
    interface Placement {
        void add(final double x,final double y,final double z,final double height,final double angle,final double stem);
    }
    private int random;
    private double next() {
        this.random^=this.random<<13;
        this.random^=this.random>>>17;
        this.random^=this.random<<5;
        return Integer.toUnsignedLong(this.random)/4294967296.0;
    }

    private static double number(final Values spec,final String name,final double fallback) throws Exception {
        final String value=spec.get(name,"");
        return value.isEmpty() ? fallback : Double.parseDouble(value);
    }

    private static double paint(final ArrayList<Values> strokes,final double u,final double v,final double initial) throws Exception {
        double mask=initial;
        for (int i=0;i<strokes.size();i++) {
            final Values edit=strokes.get(i);
            final double x=number(edit,"x",0.5);
            final double y=number(edit,"y",0.5);
            final double dx=number(edit,"toX",x)-x;
            final double dy=number(edit,"toY",y)-y;
            final double r=number(edit,"radius",0.1);
            final double square=dx*dx+dy*dy;
            final double t=square==0 ? 0 : Math.max(0,Math.min(1,((u-x)*dx+(v-y)*dy)/square));
            final double a=u-x-dx*t;
            final double b=v-y-dy*t;
            if (a*a+b*b>=r*r) { continue; }
            final double weight=Math.min(1,2*(1-(a*a+b*b)/(r*r)))*number(edit,"strength",1);
            final double target="erase".equals(edit.get("tool","")) ? 0 : number(edit,"density",1);
            mask+=weight*(target-mask);
        }
        return mask;
    }

    FloatBuffer populate(final String name,final Values config,final ArrayList<Values> strokes,
            final GDSceneTerrainData ground,final boolean grass,final double x,final double y,
            final double width,final double height,final Placement place) throws Exception {
        final double initial="Painted".equals(config.get("Coverage","")) ? 0 : 1;
        final double spacing=Math.max(100/Math.sqrt(number(config,"Density",0.3)),Math.sqrt(width*height/200000));
        final int cols=(int)Math.ceil(width/spacing);
        final int rows=(int)Math.ceil(height/spacing);
        final int seed=(int)number(config,"Seed",1);
        final double top=number(config,"MaxGroundZ",100000);
        final double bottom=number(config,"MinGroundZ",-100000);
        final double maxSlope=Math.tan(Math.toRadians(number(config,"MaxSlope",30)));
        final double size=number(config,"Size",100);
        final double min=number(config,"MinScale",0.8);
        final double max=number(config,"MaxScale",1.2);
        final double stem=number(config,"TrunkDiameter",0);
        final double blade=number(config,"BladeHeight",14);
        final double thickness=number(config,"BladeWidth",2);
        final float[] base=GDSceneLights.color(config.get("BaseColor","40;62;22"));
        final float[] tip=GDSceneLights.color(config.get("TipColor","112;130;52"));
        final FloatBuffer layer=ByteBuffer.allocateDirect(grass ? cols*rows*84 : 0).order(ByteOrder.nativeOrder()).asFloatBuffer();
        int count=0;
        for (int i=0;i<cols;i++) {
            for (int j=0;j<rows;j++) {
                int bits=i*374761393+j*668265263+seed*982451653;
                bits=(bits^(bits>>>13))*1274126177;
                this.random=bits^(bits>>>16);
                if (this.random==0) { this.random=1; }
                final double u=(i+this.next())*spacing;
                final double v=(j+this.next())*spacing;
                final double presence=this.next();
                final double growth=this.next();
                final double scale=min+(max-min)*this.next();
                final double angle=2*Math.PI*this.next();
                if (u>width || v>height || presence>=paint(strokes,u/width,v/height,initial)) { continue; }
                final double px=x+u;
                final double py=y+v;
                final double z=ground.ground(px,py);
                if (!Double.isFinite(z) || z>top || z<bottom || growth>ground.weight(px,py,1)) { continue; }
                if (Math.hypot(ground.ground(px+1,py)-z,ground.ground(px,py+1)-z)>maxSlope) { continue; }
                if (grass) {
                    final float dx=(float)(Math.cos(angle)*thickness/2);
                    final float dy=(float)(Math.sin(angle)*thickness/2);
                    layer.put((float)px-dx).put((float)-py-dy).put((float)z).put(base).put(1);
                    layer.put((float)px+dx).put((float)-py+dy).put((float)z).put(base).put(1);
                    layer.put((float)(px+dx*2)).put((float)-py).put((float)(z+scale*blade)).put(tip).put(1);
                } else {
                    place.add(px,py,z,size*scale,Math.toDegrees(angle),stem*scale);
                }
                count++;
            }
        }
        layer.flip();
        System.out.println("Vegetation "+name+" count="+count);
        return layer;
    }
}
