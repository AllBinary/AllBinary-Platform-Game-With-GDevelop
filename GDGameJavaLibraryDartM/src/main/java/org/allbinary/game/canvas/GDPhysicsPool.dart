// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/jbox2d/collision/AABB.dart';
import 'package:allbinary/org/jbox2d/collision/Collision.dart';
import 'package:allbinary/org/jbox2d/collision/Distance.dart';
import 'package:allbinary/org/jbox2d/collision/TimeOfImpact.dart';
import 'package:allbinary/org/jbox2d/common/Mat22.dart';
import 'package:allbinary/org/jbox2d/common/Mat33.dart';
import 'package:allbinary/org/jbox2d/common/Rot.dart';
import 'package:allbinary/org/jbox2d/common/Vec2.dart';
import 'package:allbinary/org/jbox2d/common/Vec3.dart';
import 'package:allbinary/org/jbox2d/dynamics/World.dart';
import 'package:allbinary/org/jbox2d/dynamics/contacts/Contact.dart';
import 'package:allbinary/org/jbox2d/pooling/IDynamicStack.dart';
import 'package:allbinary/org/jbox2d/pooling/IWorldPool.dart';
import 'package:allbinary/org/jbox2d/pooling/normal/DefaultWorldPool.dart';

// Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool implements IWorldPool {
    late DefaultWorldPool pool;
    late ArrayList rotationStack;
    late ArrayList vectorStack;
    int rotations = 0;
    int vectors = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDPhysicsPool() {
    this.pool = DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    this.rotationStack = ArrayList();
    this.vectorStack = ArrayList();
    this.rotations = 0;
    this.vectors = 0;
    }

    GDPhysicsPool() {
        this.initFieldsGDPhysicsPool();
    }
    

    void step(World world, double seconds, int velocityIterations, int positionIterations) {
        final int startRotations = this.rotations;
        final int startVectors = this.vectors;
        world.step(seconds, velocityIterations, positionIterations);
        if (this.rotations > startRotations) {
            this.pushRot(jint(this.rotations - startRotations));
        }
        if (this.vectors > startVectors) {
            this.pushVec2(jint(this.vectors - startVectors));
        }
    }
    

    Rot popRot() {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(Rot());
        }
        return this.rotationStack.get(jold(this.rotations, this.rotations = jint(this.rotations + 1)));
    }
    

    void pushRot(int count) {
        if (count < 0 || count > this.rotations) {
            throw JException('IllegalArgumentException', "Rotation pool underflow");
        }
        this.rotations = jint(this.rotations - count);
    }
    

    Vec2 popVec2() {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(Vec2());
        }
        return this.vectorStack.get(jold(this.vectors, this.vectors = jint(this.vectors + 1)));
    }
    

    List<Vec2?> popVec2Array(int count) {
        final List<Vec2?> values = List<Vec2?>.filled(count, null);
        for (int index = 0; index < count; index++) {
            values[index] = this.popVec2();
        }
        return values;
    }
    

    void pushVec2(int count) {
        if (count < 0 || count > this.vectors) {
            throw JException('IllegalArgumentException', "Vector pool underflow");
        }
        this.vectors = jint(this.vectors - count);
    }
    

    IDynamicStack getPolyContactStack() {
        return this.pool.getPolyContactStack();
    }
    

    IDynamicStack getCircleContactStack() {
        return this.pool.getCircleContactStack();
    }
    

    IDynamicStack getPolyCircleContactStack() {
        return this.pool.getPolyCircleContactStack();
    }
    

    IDynamicStack getEdgeCircleContactStack() {
        return this.pool.getEdgeCircleContactStack();
    }
    

    IDynamicStack getEdgePolyContactStack() {
        return this.pool.getEdgePolyContactStack();
    }
    

    IDynamicStack getChainCircleContactStack() {
        return this.pool.getChainCircleContactStack();
    }
    

    IDynamicStack getChainPolyContactStack() {
        return this.pool.getChainPolyContactStack();
    }
    

    Vec3 popVec3() {
        return this.pool.popVec3();
    }
    

    List<Vec3?> popVec3Array(int count) {
        return this.pool.popVec3Array(count);
    }
    

    void pushVec3(int count) {
        this.pool.pushVec3(count);
    }
    

    Mat22 popMat22() {
        return this.pool.popMat22();
    }
    

    List<Mat22?> popMat22Array(int count) {
        return this.pool.popMat22Array(count);
    }
    

    void pushMat22(int count) {
        this.pool.pushMat22(count);
    }
    

    Mat33 popMat33() {
        return this.pool.popMat33();
    }
    

    void pushMat33(int count) {
        this.pool.pushMat33(count);
    }
    

    AABB popAABB() {
        return this.pool.popAABB();
    }
    

    List<AABB?> popAABBArray(int count) {
        return this.pool.popAABBArray(count);
    }
    

    void pushAABB(int count) {
        this.pool.pushAABB(count);
    }
    

    Collision getCollision() {
        return this.pool.getCollision();
    }
    

    TimeOfImpact getTimeOfImpact() {
        return this.pool.getTimeOfImpact();
    }
    

    Distance getDistance() {
        return this.pool.getDistance();
    }
    

    List<double> getFloatArray(int count) {
        return this.pool.getFloatArray(count);
    }
    

    List<int> getIntArray(int count) {
        return this.pool.getIntArray(count);
    }
    

    List<Vec2?> getVec2Array(int count) {
        return this.pool.getVec2Array(count);
    }
}

