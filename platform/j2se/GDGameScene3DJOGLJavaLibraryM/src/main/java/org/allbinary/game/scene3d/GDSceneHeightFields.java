package org.allbinary.game.scene3d;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Random;

/** Dynamic HeightMap3D tiles. Noise is sampled in world coordinates so adjacent tile edges agree. */
public final class GDSceneHeightFields {
    private static final class Grid {
        final int columns;
        final int rows;
        final float[] color;
        final boolean physical;
        final ShortBuffer indices;
        final int bandHeight;
        final ArrayList<Tile> tiles=new ArrayList<>();
        final ArrayList<Tile> selected=new ArrayList<>();
        boolean filtered;

        Grid(final int columns,final int rows,final String color,final boolean physical) {
            if (columns<2 || rows<2 || columns>1025 || rows>1025) { throw new IllegalArgumentException("Invalid height field grid"); }
            this.columns=columns;
            this.rows=rows;
            this.color=GDSceneLights.color(color);
            this.physical=physical;
            this.bandHeight=Math.min(rows-1,65535/columns-1);
            this.indices=ByteBuffer.allocateDirect(12*(columns-1)*this.bandHeight).order(ByteOrder.nativeOrder()).asShortBuffer();
            for (int j=0;j<this.bandHeight;j++) {
                for (int i=0;i<columns-1;i++) {
                    final int k=j*columns+i;
                    this.indices.put((short)k).put((short)(k+columns)).put((short)(k+1));
                    this.indices.put((short)(k+1)).put((short)(k+columns)).put((short)(k+columns+1));
                }
            }
            this.indices.rewind();
        }
        ArrayList<Tile> targets() { return this.filtered ? this.selected : this.tiles; }
    }

    private static final class Tile {
        final Grid grid;
        final float[] z;
        final FloatBuffer points;
        final FloatBuffer colors;
        double x;
        double y;
        double width;
        double height;
        double depth;
        boolean dirty=true;

        Tile(final Grid grid,final double x,final double y) {
            this.grid=grid;
            this.x=x;
            this.y=y;
            this.z=new float[grid.columns*grid.rows];
            this.points=ByteBuffer.allocateDirect(12*this.z.length).order(ByteOrder.nativeOrder()).asFloatBuffer();
            this.colors=ByteBuffer.allocateDirect(16*this.z.length).order(ByteOrder.nativeOrder()).asFloatBuffer();
        }

        double ground(final double x,final double y,final GDSceneBody.ControllerShape projection) {
            if (x<this.x || y<this.y || x>this.x+this.width || y>this.y+this.height) { return Double.NEGATIVE_INFINITY; }
            final int stride=this.grid.columns;
            final double u=(x-this.x)*(stride-1)/this.width;
            final double v=(y-this.y)*(this.grid.rows-1)/this.height;
            final int i=Math.min((int)u,stride-2);
            final int j=Math.min((int)v,this.grid.rows-2);
            final int k=j*stride+i;
            return projection.surface(this.z,k,stride,u-i,v-j);
        }

        void refresh() {
            if (!this.dirty) { return; }
            this.points.clear();
            this.colors.clear();
            final int stride=this.grid.columns;
            final double dx=this.width/(stride-1);
            final double dy=this.height/(this.grid.rows-1);
            for (int k=0;k<this.z.length;k++) {
                final int x=k%stride;
                final int y=k/stride;
                final double sx=(this.z[x>0?k-1:k]-this.z[x+1<stride?k+1:k])/(2*dx);
                final double sy=(this.z[y>0?k-stride:k]-this.z[y+1<this.grid.rows?k+stride:k])/(2*dy);
                final float light=(float)(0.35+Math.max(0,(0.8-sx*0.6-sy*0.5)/Math.sqrt(1+sx*sx+sy*sy)));
                this.points.put((float)(this.x+x*dx)).put((float)(-this.y-y*dy)).put(this.z[k]);
                for (final float channel : this.grid.color) { this.colors.put(channel*light); }
                this.colors.put(1);
            }
            this.points.rewind();
            this.colors.rewind();
            this.dirty=false;
        }
    }

    private final HashMap<String,Grid> grids=new HashMap<>();
    private final int[] permutation=new int[256];
    private double frequency=1;
    private int octaves=1;
    private double lacunarity=2;
    private double persistence=0.5;
    public int updates;

    GDSceneHeightFields() {
        final Random random=new Random();
        for (int i=0;i<256;i++) {
            final int j=random.nextInt(i+1);
            this.permutation[i]=this.permutation[j];
            this.permutation[j]=i;
        }
    }
    void configure(final String property,final double value) {
        switch (property) {
            case "Noise::SetFrequency": this.frequency=value; break;
            case "Noise::SetOctaves": this.octaves=(int)value; break;
            case "Noise::SetLacunarity": this.lacunarity=value; break;
            case "Noise::SetPersistence": this.persistence=value; break;
            default: throw new IllegalArgumentException(property);
        }
    }

    private double corner(final int i,final int j,final double x,final double y) {
        final double falloff=0.5-x*x-y*y;
        if (falloff<=0) { return 0; }
        final int direction=this.permutation[(i+this.permutation[j&255])&255]%12;
        final double a=direction<8 ? ((direction&1)==0 ? x : -x) : 0;
        final double b=direction<4 ? ((direction&2)==0 ? y : -y) : direction<8 ? 0 : ((direction&1)==0 ? y : -y);
        return falloff*falloff*falloff*falloff*(a+b);
    }

    private double simplex(final double x,final double y) {
        final double s=(Math.sqrt(3)-1)/2;
        final double t=(3-Math.sqrt(3))/6;
        final int i=(int)Math.floor(x+(x+y)*s);
        final int j=(int)Math.floor(y+(x+y)*s);
        final double u=x-i+(i+j)*t;
        final double v=y-j+(i+j)*t;
        final int dx=u>v ? 1 : 0;
        final int dy=1-dx;
        return 70*(this.corner(i,j,u,v)+this.corner(i+dx,j+dy,u-dx+t,v-dy+t)+this.corner(i+1,j+1,u-1+2*t,v-1+2*t));
    }
    private double noise(final double x,final double y) {
        double rate=this.frequency;
        double weight=1;
        double sum=0;
        double total=0;
        for (int i=0;i<this.octaves;i++) {
            total+=weight*this.simplex(x*rate,y*rate);
            sum+=Math.abs(weight);
            weight*=this.persistence;
            rate*=this.lacunarity;
        }
        return (total/sum+1)*0.5;
    }
    void define(final String name,final int columns,final int rows,final String color,final boolean physical) {
        this.grids.put(name,new Grid(columns,rows,color,physical));
    }
    boolean has(final String name) { return this.grids.containsKey(name); }
    void create(final String name,final double x,final double y) {
        final Grid grid=this.grids.get(name);
        grid.tiles.add(new Tile(grid,x,y));
    }
    public int count(final String name) { return this.grids.get(name).tiles.size(); }
    public int at(final String name,final boolean horizontal,final double coordinate) {
        int count=0;
        for (final Tile tile : this.grids.get(name).tiles) {
            if ((horizontal ? tile.x : tile.y)==coordinate) { count++; }
        }
        return count;
    }
    boolean pick(final String name,final boolean horizontal,final double coordinate) {
        final Grid grid=this.grids.get(name);
        grid.selected.clear();
        grid.filtered=true;
        for (final Tile tile : grid.tiles) {
            if ((horizontal ? tile.x : tile.y)==coordinate) { grid.selected.add(tile); }
        }
        return !grid.selected.isEmpty();
    }
    void clear(final String name) { this.grids.get(name).filtered=false; }
    void restart() {
        for (final Grid grid : this.grids.values()) { grid.tiles.clear(); grid.selected.clear(); grid.filtered=false; }
    }
    void size(final String name,final double width,final double height) {
        for (final Tile tile : this.grids.get(name).targets()) { tile.width=width; tile.height=height; }
    }
    void depth(final String name,final double depth) {
        for (final Tile tile : this.grids.get(name).targets()) { tile.depth=depth; }
    }
    void move(final String name,final boolean horizontal,final String operator,final double amount) {
        for (final Tile tile : this.grids.get(name).targets()) {
            final double old=horizontal ? tile.x : tile.y;
            final double value="=".equals(operator) ? amount : old+("-".equals(operator)?-amount:amount);
            if (horizontal) { tile.x=value; } else { tile.y=value; }
            tile.dirty=true;
        }
    }
    void update(final String name) {
        final Grid grid=this.grids.get(name);
        for (final Tile tile : grid.targets()) {
            for (int y=0;y<grid.rows;y++) {
                for (int x=0;x<grid.columns;x++) {
                    tile.z[y*grid.columns+x]=(float)(tile.depth*this.noise(tile.x+x*tile.width/(grid.columns-1),tile.y+y*tile.height/(grid.rows-1)));
                }
            }
            tile.dirty=true;
            this.updates++;
        }
    }
    void borders(final String name,final double amount) {
        final Grid grid=this.grids.get(name);
        for (final Tile tile : grid.targets()) {
            for (int k=0;k<tile.z.length;k++) {
                if (k%grid.columns==0 || k%grid.columns==grid.columns-1) { tile.z[k]=(float)Math.max(0,tile.z[k]-amount*tile.depth); }
                if (k<grid.columns || k>=tile.z.length-grid.columns) { tile.z[k]=(float)Math.max(0,tile.z[k]-amount*tile.depth); }
            }
            tile.dirty=true;
        }
    }
    void refresh(final String name) {
        for (final Tile tile : this.grids.get(name).targets()) { tile.refresh(); }
    }
    double height(final String name,final double x,final double y) {
        return this.height(name,x,y,GDSceneBody.DEFAULT_SHAPE);
    }
    private double height(final String name,final double x,final double y,final GDSceneBody.ControllerShape projection) {
        for (final Tile tile : this.grids.get(name).tiles) {
            final double z=tile.ground(x,y,projection);
            if (Double.isFinite(z)) { return z; }
        }
        return Double.NEGATIVE_INFINITY;
    }
    double ground(final double x,final double y) {
        return this.ground(x,y,GDSceneBody.DEFAULT_SHAPE);
    }
    double ground(final double x,final double y,final GDSceneBody.ControllerShape projection) {
        double z=Double.NEGATIVE_INFINITY;
        for (final String name : this.grids.keySet()) {
            if (this.grids.get(name).physical) { z=Math.max(z,this.height(name,x,y,projection)); }
        }
        return z;
    }
    interface Draw {
        void triangles(final FloatBuffer points,final FloatBuffer colors,final ShortBuffer indices,final int count);
    }

    boolean empty() { return this.grids.isEmpty(); }

    void draw(final Draw renderer) {
        for (final Grid grid:this.grids.values()) {
            for (final Tile tile:grid.tiles) {
                tile.refresh();
                // Consecutive bands share the boundary row, keeping indices within 16 bits.
                for (int row=0;row<grid.rows-1;row+=grid.bandHeight) {
                    final int offset=row*grid.columns;
                    final int count=6*(grid.columns-1)*Math.min(grid.bandHeight,grid.rows-1-row);
                    tile.points.position(offset*3);
                    tile.colors.position(offset*4);
                    renderer.triangles(tile.points,tile.colors,grid.indices,count);
                }
                tile.points.rewind();
                tile.colors.rewind();
            }
        }
    }
}
