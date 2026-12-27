package org.allbinary.game.scene3d;

/** Scene ray queries and the common native character controller. */
final class GDSceneCharacter3D<Piece extends GDSceneBody> extends GDSceneCharacterMotion<Piece> {
    GDSceneCharacter3D(final GDSceneDisplayState<Piece> scene,final Piece actor,final double[] physics,
            final double[] pointer,final String[] controls) {
        super(scene,actor,physics,pointer,controls);
    }

    static double hit(final GDSceneBody piece,final double[] origin,final double[] direction) {
        return piece.hit(origin,direction);
    }

    static <Piece extends GDSceneBody> boolean raycast(final GDSceneDisplayState<Piece> scene,final String type,final double limit) {
        final double slope=Math.cos(scene.pitch);
        final double[] origin={scene.cameraX,scene.cameraY,scene.cameraZ};
        final double[] forward={Math.cos(scene.yaw)*slope,Math.sin(scene.yaw)*slope,-Math.sin(scene.pitch)};
        return GDSceneCharacter3D.cast(scene,type,origin,forward,limit);
    }

    static <Piece extends GDSceneBody> boolean ray(final GDSceneDisplayState<Piece> scene,final String type,final double x,final double y,final double z,
            final double heading,final double elevation,final double limit) {
        final double yaw=Math.toRadians(heading);
        final double angle=Math.toRadians(elevation);
        final double slope=Math.cos(angle);
        return GDSceneCharacter3D.cast(scene,type,new double[]{x,y,z},new double[]{Math.cos(yaw)*slope,Math.sin(yaw)*slope,Math.sin(angle)},limit);
    }

    static <Piece extends GDSceneBody> boolean segment(final GDSceneDisplayState<Piece> scene,final String type,final double x,final double y,final double z,
            final double targetX,final double targetY,final double targetZ) {
        final double dx=targetX-x;
        final double dy=targetY-y;
        final double dz=targetZ-z;
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        if (length==0) { return false; }
        return GDSceneCharacter3D.cast(scene,type,new double[]{x,y,z},new double[]{dx/length,dy/length,dz/length},length);
    }

    static <Piece extends GDSceneBody> boolean cast(final GDSceneDisplayState<Piece> scene,final String type,final double[] origin,final double[] forward,final double limit) {
        double best=limit;
        scene.selection.remove(type);
        for (final Piece piece : scene.pieces) {
            if (!piece.matches(type)) { continue; }
            final double distance=GDSceneCharacter3D.hit(piece,origin,forward);
            if (distance<=best) {
                scene.selection.put(type,piece);
                best=distance;
            }
        }
        for (final String name : scene.grounds.keySet()) {
            if (!scene.belongs(name,type)) { continue; }
            final GDSceneTerrainData surface=scene.grounds.get(name);
            final double step=Math.max(0.25,best/128);
            for (double d=0;d<=best;d+=step) {
                if (origin[2]+forward[2]*d>surface.ground(origin[0]+forward[0]*d,origin[1]+forward[1]*d)) { continue; }
                double low=Math.max(0,d-step);
                double high=d;
                for (int i=0;i<10;i++) {
                    final double mid=(low+high)/2;
                    if (origin[2]+forward[2]*mid>surface.ground(origin[0]+forward[0]*mid,origin[1]+forward[1]*mid)) { low=mid; }
                    else { high=mid; }
                }
                best=high;
                scene.selection.put(type,scene.bounds.get(name));
                break;
            }
        }
        if (!scene.selection.containsKey(type)) { return false; }
        scene.selectRay(scene.selection.get(type));
        scene.rayDistance=best;
        scene.rayX=origin[0]+forward[0]*best;
        scene.rayY=origin[1]+forward[1]*best;
        scene.rayZ=origin[2]+forward[2]*best;
        scene.rayHits++;
        return true;
    }
}
