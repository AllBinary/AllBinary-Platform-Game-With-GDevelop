package org.allbinary.game.scene3d;

import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Terrain3D Edits use normalized horizontal coordinates, before sculpt residuals. */
final class GDSceneTerrainBrush {
    private final int cells;
    private final int stride;
    private final float[] heights;
    private final float[] snapshot;
    final byte[] splat;
    final byte[] colors;

    GDSceneTerrainBrush(final int cells,final float[] heights) {
        this.cells=cells;
        this.stride=cells+1;
        this.heights=heights;
        this.snapshot=new float[heights.length];
        this.splat=new byte[4*heights.length];
        this.colors=new byte[4*heights.length];
        Arrays.fill(this.colors,(byte)255);
        for (int i=3;i<this.colors.length;i+=4) { this.colors[i]=0; }
        for (int i=0;i<heights.length;i++) { this.splat[i*4]=(byte)255; }
    }

    private static double number(final JSONObject edit,final String key,final double fallback) throws Exception {
        // The mobile JSONObject.optDouble expects strings. Strokes store JSON numbers.
        return edit.has(key) ? edit.getDouble(key) : fallback;
    }

    private static double clamp(final double value) { return Math.max(0,Math.min(1,value)); }

    static void mix(final byte[] data,final int index,final int target,final double amount) {
        final int old=data[index]&255;
        final double change=(target-old)*amount;
        data[index]=(byte)(old+(change>0 ? Math.ceil(change) : Math.floor(change)));
    }

    private double mean(final int x,final int y) {
        double sum=0;
        for (int j=y-1;j<=y+1;j++) {
            final int offset=this.stride*Math.max(0,Math.min(j,this.cells));
            for (int i=x-1;i<=x+1;i++) { sum+=this.snapshot[offset+Math.max(0,Math.min(i,this.cells))]; }
        }
        return sum/9;
    }

    void apply(final String resource) throws Exception {
        if (resource.isEmpty()) { return; }
        final JSONArray edits=new JSONArray(new String(GDGlbMesh.bytes(resource),StandardCharsets.UTF_8));
        for (int n=0;n<edits.length();n++) { this.stroke(edits.getJSONObject(n)); }
    }

    private void stroke(final JSONObject edit) throws Exception {
        final String tool=edit.getString("tool");
        final double ax=number(edit,"x",0.5);
        final double ay=number(edit,"y",0.5);
        final double bx=number(edit,"toX",ax);
        final double by=number(edit,"toY",ay);
        final double radius=number(edit,"radius",0.1);
        if (radius<=0) { return; }
        final double dx=bx-ax;
        final double dy=by-ay;
        final double squared=dx*dx+dy*dy;
        final double strength=clamp(number(edit,"strength",1));
        final double amount=number(edit,"height",0.1);
        final double start=clamp(number(edit,"z",0));
        final double end=clamp(number(edit,"toZ",start));
        final int layer=Math.max(0,Math.min(3,(int)number(edit,"layer",1)-1));
        final float[] tint=GDLighting3D.color(edit.optString("color","255;255;255"));
        final int wetness=(int)Math.round(255*clamp(number(edit,"amount",1)));
        final boolean smoothing="smooth".equals(tool);
        final int passes=smoothing ? Math.max(1,(int)Math.round((1+9*strength)*this.cells/256)) : 1;
        final int left=Math.max(0,(int)Math.floor((Math.min(ax,bx)-radius)*this.cells));
        final int right=Math.min(this.cells,(int)Math.ceil((Math.max(ax,bx)+radius)*this.cells));
        final int top=Math.max(0,(int)Math.floor((Math.min(ay,by)-radius)*this.cells));
        final int bottom=Math.min(this.cells,(int)Math.ceil((Math.max(ay,by)+radius)*this.cells));
        for (int pass=0;pass<passes;pass++) {
            if (smoothing) { System.arraycopy(this.heights,0,this.snapshot,0,this.heights.length); }
            for (int j=top;j<=bottom;j++) {
                final double y=j/(double)this.cells-ay;
                for (int i=left;i<=right;i++) {
                    final double x=i/(double)this.cells-ax;
                    final double t=squared>0 ? clamp((dx*x+dy*y)/squared) : 0;
                    final double u=x-t*dx;
                    final double v=y-t*dy;
                    final double fade=1-(u*u+v*v)/(radius*radius);
                    if (fade<=0) { continue; }
                    final double weight=fade*fade;
                    final int k=j*this.stride+i;
                    final double value=this.heights[k];
                    switch (tool) {
                        case "tint":
                            for (int c=0;c<3;c++) {
                                GDSceneTerrainBrush.mix(this.colors,4*k+c,Math.round(255*tint[c]),weight*strength);
                            }
                            break;
                        case "wetness":
                            GDSceneTerrainBrush.mix(this.colors,4*k+3,wetness,weight*strength);
                            break;
                        case "raise":
                            this.heights[k]=(float)clamp(value+weight*amount);
                            break;
                        case "flatten":
                            this.heights[k]=(float)(value+(start+t*(end-start)-value)*weight*strength);
                            break;
                        case "smooth":
                            this.heights[k]=(float)(value+(this.mean(i,j)-value)*weight);
                            break;
                        case "paint":
                            for (int c=0;c<4;c++) {
                                GDSceneTerrainBrush.mix(this.splat,4*k+c,c==layer ? 255 : 0,weight*strength);
                            }
                            break;
                        case "hole":
                            Arrays.fill(this.splat,4*k,4*k+4,(byte)0);
                            break;
                        default: throw new IllegalArgumentException("Unsupported Terrain3D edit "+tool);
                    }
                }
            }
        }
    }
}
