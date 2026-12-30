package org.allbinary.game.spine;

import com.esotericsoftware.spine.SpineDrawPart;
import java.util.Arrays;
import java.util.HashMap;

/** Rasterizes Spine draw order to the straight ARGB surface used by AllBinary. */
public final class GDSpineRasterizer {
    private static final class RasterPage {
        final int width;
        final int height;
        final int[] pixels;

        RasterPage(final int width, final int height, final int[] pixels) {
            if (width<=0 || height<=0 || (long)width*height!=pixels.length) {
                throw new IllegalArgumentException("Atlas page dimensions");
            }
            this.width=width;
            this.height=height;
            this.pixels=pixels;
        }

        int sample(final float u, final float v) {
            final int x=Math.max(0,Math.min(this.width-1,(int)(u*this.width)));
            final int y=Math.max(0,Math.min(this.height-1,(int)(v*this.height)));
            return this.pixels[y*this.width+x];
        }
    }

    private final HashMap<String,RasterPage> pages=new HashMap<String,RasterPage>();
    private final int width;
    private final int height;
    private final int[] pixels;
    private final float scale;
    private final float originX;
    private final float originY;

    float horizontalAnchor() { return this.originX / this.width; }
    float verticalAnchor() { return this.originY / this.height; }
    private boolean[] clipMask=new boolean[0];
    private float[] intersections=new float[0];
    private boolean masked;
    private boolean inverseClip;

    public GDSpineRasterizer(final int width, final int height, final float x, final float y,
            final float boundsWidth, final float boundsHeight) {
        if (width<=0 || height<=0 || (long)width*height>Integer.MAX_VALUE ||
                !(boundsWidth>0) || !(boundsHeight>0)) {
            throw new IllegalArgumentException("Skeleton dimensions");
        }
        this.width=width;
        this.height=height;
        this.pixels=new int[width*height];
        this.scale=Math.min(width/boundsWidth,height/boundsHeight);
        this.originX=width*0.5f-(x+boundsWidth*0.5f)*this.scale;
        this.originY=height*0.5f+(y+boundsHeight*0.5f)*this.scale;
    }

    public void page(final String name, final int width, final int height, final int[] rgba) {
        this.pages.put(name,new RasterPage(width,height,rgba));
    }

    public boolean hasPage(final String name) { return this.pages.containsKey(name); }

    /** Reuses the same pixel array for all frames of this actor. */
    public int[] render(final GDSpineAnimation animation) {
        Arrays.fill(this.pixels,0);
        this.masked=false;
        int start=-1;
        for (int i=0;i<animation.getDrawCount();i++) {
            final SpineDrawPart part=animation.getDraw(i);
            if (part.getClipStartIndex()!=start) {
                start=part.getClipStartIndex();
                this.clip(part.getClipVertices(),part.isClipInverse());
            }
            this.draw(part.getTexture(),part.getVertices(),part.getUVs(),part.getTriangles(),
                    part.getTint(),part.getDarkTint(),part.getBlendMode(),part.isPremultipliedAlpha());
        }
        return this.pixels;
    }

    /** Convert the current world-space clipping attachment to even-odd scanline spans. */
    void clip(final float[] polygon, final boolean inverse) {
        this.masked=polygon.length>0;
        if (!this.masked) { return; }
        if (polygon.length<6 || (polygon.length&1)!=0) { throw new IllegalArgumentException("Invalid clipping attachment"); }
        this.inverseClip=inverse;
        if (this.clipMask.length==0) { this.clipMask=new boolean[this.pixels.length]; }
        Arrays.fill(this.clipMask,false);
        if (this.intersections.length<polygon.length/2) { this.intersections=new float[polygon.length/2]; }
        for (int y=0;y<this.height;y++) {
            final float row=(this.originY-y-0.5f)/this.scale;
            int count=0;
            int previous=polygon.length-2;
            for (int current=0;current<polygon.length;current+=2) {
                final float ay=polygon[previous+1];
                final float by=polygon[current+1];
                if ((ay>row)!=(by>row)) {
                    final float x=polygon[previous]+(row-ay)*(polygon[current]-polygon[previous])/(by-ay);
                    this.intersections[count++]=this.originX+this.scale*x;
                }
                previous=current;
            }
            Arrays.sort(this.intersections,0,count);
            for (int i=1;i<count;i+=2) {
                final int first=Math.max(0,(int)Math.ceil(this.intersections[i-1]-0.5f));
                final int last=Math.min(this.width,(int)Math.ceil(this.intersections[i]-0.5f));
                if (first<last) { Arrays.fill(this.clipMask,y*this.width+first,y*this.width+last,true); }
            }
        }
    }

    int[] draw(final String texture, final float[] xy, final float[] uv, final int[] indices,
            final int tint, final int dark, final String blend, final boolean premultiplied) {
        final RasterPage page=this.pages.get(texture);
        if (page==null) { throw new IllegalArgumentException("Unknown atlas page "+texture); }
        if (xy.length!=uv.length || (xy.length&1)!=0 || indices.length%3!=0) {
            throw new IllegalArgumentException("Invalid mesh");
        }
        final int mode="additive".equals(blend) ? 1 : "multiply".equals(blend) ? 2 : "screen".equals(blend) ? 3 : 0;
        for (int index=0;index<indices.length;index+=3) {
            final int a=indices[index]*2;
            int b=indices[index+1]*2;
            int c=indices[index+2]*2;
            final float ax=this.originX+xy[a]*this.scale;
            final float ay=this.originY-xy[a+1]*this.scale;
            float bx=this.originX+xy[b]*this.scale;
            float by=this.originY-xy[b+1]*this.scale;
            float cx=this.originX+xy[c]*this.scale;
            float cy=this.originY-xy[c+1]*this.scale;
            float area=(bx-ax)*(cy-ay)-(cx-ax)*(by-ay);
            if (Math.abs(area)<1e-6f) { continue; }
            if (area<0) {
                final int old=b;
                b=c;
                c=old;
                final float ox=bx;
                final float oy=by;
                bx=cx;
                by=cy;
                cx=ox;
                cy=oy;
                area=-area;
            }
            final int minX=Math.max(0,(int)Math.floor(Math.min(ax,Math.min(bx,cx))));
            final int minY=Math.max(0,(int)Math.floor(Math.min(ay,Math.min(by,cy))));
            final int maxX=Math.min(this.width,(int)Math.ceil(Math.max(ax,Math.max(bx,cx))));
            final int maxY=Math.min(this.height,(int)Math.ceil(Math.max(ay,Math.max(by,cy))));
            final float inverse=1f/area;
            final boolean ab=GDSpineRasterizer.topLeft(ax,ay,bx,by);
            final boolean bc=GDSpineRasterizer.topLeft(bx,by,cx,cy);
            final boolean ca=GDSpineRasterizer.topLeft(cx,cy,ax,ay);
            for (int y=minY;y<maxY;y++) {
                final float py=y+0.5f;
                for (int x=minX;x<maxX;x++) {
                    final float px=x+0.5f;
                    final float wa=(cx-bx)*(py-by)-(cy-by)*(px-bx);
                    final float wb=(ax-cx)*(py-cy)-(ay-cy)*(px-cx);
                    final float wc=(bx-ax)*(py-ay)-(by-ay)*(px-ax);
                    if (wa<0 || wb<0 || wc<0 || (wa==0 && !bc) || (wb==0 && !ca) || (wc==0 && !ab)) { continue; }
                    final float u=(uv[a]*wa+uv[b]*wb+uv[c]*wc)*inverse;
                    final float v=(uv[a+1]*wa+uv[b+1]*wb+uv[c+1]*wc)*inverse;
                    final int offset=y*this.width+x;
                    if (this.masked && this.clipMask[offset]==this.inverseClip) { continue; }
                    final int src=page.sample(u,v);
                    this.pixels[offset]=GDSpineRasterizer.blend(src,this.pixels[offset],tint,dark,mode,premultiplied);
                }
            }
        }
        return this.pixels;
    }

    // Two triangles sharing a diagonal must cover its pixel centres exactly once.
    private static boolean topLeft(final float ax, final float ay, final float bx, final float by) {
        return by<ay || (by==ay && bx>ax);
    }

    static int blend(final int src, final int dst, final int light, final int dark, final int mode, final boolean pma) {
        final int alpha=src>>>24;
        final int sa=(alpha*(light>>>24)+127)/255;
        if (sa==0) { return dst; }
        if (mode==0 && light==-1 && dark==0 && (alpha==255 || (dst==0 && !pma))) { return src; }
        final int da=dst>>>24;
        final int out=mode==1 ? Math.min(255,sa+da) : sa+((255-sa)*da+127)/255;
        int result=out<<24;
        for (int shift=0;shift<=16;shift+=8) {
            int s=src>>>shift&255;
            if (pma) { s=Math.min(255,(s*255+alpha/2)/alpha); }
            s=(s*(light>>>shift&255)+(255-s)*(dark>>>shift&255)+127)/255;
            final int d=dst>>>shift&255;
            int mixed=s;
            if (mode==2) { mixed=(s*d+127)/255; }
            if (mode==3) { mixed=255-((255-s)*(255-d)+127)/255; }
            final int numerator=mode==1 ? (s*sa+d*da)*255 :
                    s*sa*(255-da)+d*da*(255-sa)+mixed*sa*da;
            result|=Math.min(255,(numerator+out*127)/(out*255))<<shift;
        }
        return result;
    }
}
