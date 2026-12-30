package org.allbinary.game.scene3d;

import jolt.math.Quat;

final class GDJoltBodiesEntry<Piece extends GDSceneBody> {
    final Piece piece;
    final int id;
    final GDJoltShape geometry;

    GDJoltBodiesEntry(final Piece piece, final GDJoltPhysics physics, final GDSceneSphereMotion<Piece> scene) {
        this.piece = piece;
        this.geometry = GDJoltShape.fromScene(piece,scene);
        final Quat rotation = GDJoltShape.rotation(piece);
        this.id = physics.addBody(this.geometry.shape,this.geometry.position(piece,rotation),
                rotation.multiplyQuaternion(this.geometry.localRotation),this.geometry.motion,(float) this.geometry.mass);
    }

    boolean matches(final Piece current) {
        return this.piece == current && this.geometry.matches(current);
    }
}
