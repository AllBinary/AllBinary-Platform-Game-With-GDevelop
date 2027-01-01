# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(defn- Rot/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/common/Rot" "jnew_0" args))
(defn- Vec2/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/common/Vec2" "jnew_0" args))
(defn- World/jstatic_WORLD_POOL_SIZE [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/World" "jstatic_WORLD_POOL_SIZE" args))
(defn- World/jstatic_WORLD_POOL_CONTAINER_SIZE [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/World" "jstatic_WORLD_POOL_CONTAINER_SIZE" args))
(defn- DefaultWorldPool/jnew_2 [& args] (JR/call jfile "../../../../org/jbox2d/pooling/normal/DefaultWorldPool" "jnew_2" args))

# Keep solver scratch objects scoped to one Box2D step. 
# Java class GDPhysicsPool
(var jproto nil)
(var jnew_0 nil)
(var jm_step nil)
(var jm_popRot nil)
(var jm_pushRot nil)
(var jm_popVec2 nil)
(var jm_popVec2Array nil)
(var jm_pushVec2 nil)
(var jm_getPolyContactStack nil)
(var jm_getCircleContactStack nil)
(var jm_getPolyCircleContactStack nil)
(var jm_getEdgeCircleContactStack nil)
(var jm_getEdgePolyContactStack nil)
(var jm_getChainCircleContactStack nil)
(var jm_getChainPolyContactStack nil)
(var jm_popVec3 nil)
(var jm_popVec3Array nil)
(var jm_pushVec3 nil)
(var jm_popMat22 nil)
(var jm_popMat22Array nil)
(var jm_pushMat22 nil)
(var jm_popMat33 nil)
(var jm_pushMat33 nil)
(var jm_popAABB nil)
(var jm_popAABBArray nil)
(var jm_pushAABB nil)
(var jm_getCollision nil)
(var jm_getTimeOfImpact nil)
(var jm_getDistance nil)
(var jm_getFloatArray nil)
(var jm_getIntArray nil)
(var jm_getVec2Array nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPhysicsPool" :jname "org.allbinary.game.canvas.GDPhysicsPool" :f_pool nil :f_rotationStack nil :f_vectorStack nil :f_rotations 0 :f_vectors 0} jproto))
    (put this :f_pool (DefaultWorldPool/jnew_2 (World/jstatic_WORLD_POOL_SIZE) (World/jstatic_WORLD_POOL_CONTAINER_SIZE)))
    (put this :f_rotationStack (ArrayList/jnew_0))
    (put this :f_vectorStack (ArrayList/jnew_0))
    
    
    this))

    
(set jm_step (fn jm_step [this _world _seconds _velocityIterations _positionIterations]
        (var _startRotations (this :f_rotations))
        (var _startVectors (this :f_vectors))
        (JR/invoke _world :jm_step _seconds _velocityIterations _positionIterations)
        (if (> (this :f_rotations) _startRotations)
            (do
            (JR/invoke this :jm_pushRot (JR/i32 (- (this :f_rotations) _startRotations)))))
        (if (> (this :f_vectors) _startVectors)
            (do
            (JR/invoke this :jm_pushVec2 (JR/i32 (- (this :f_vectors) _startVectors)))))))
    
(set jm_popRot (fn jm_popRot [this]
        (if (= (this :f_rotations) (JR/invoke (this :f_rotationStack) :jm_size))
            (do
            (JR/invoke (this :f_rotationStack) :jm_add (Rot/jnew_0))))
        (JR/invoke (this :f_rotationStack) :jm_get (do (def jold (this :f_rotations)) (set (this :f_rotations) (JR/i32 (+ (this :f_rotations) 1))) jold))))
    
(set jm_pushRot (fn jm_pushRot [this _count]
        (if (or (< _count 0) (> _count (this :f_rotations)))
            (do
            (error (JR/newException "IllegalArgumentException" "Rotation pool underflow"))))
        (set (this :f_rotations) (JR/i32 (- (this :f_rotations) _count)))))
    
(set jm_popVec2 (fn jm_popVec2 [this]
        (if (= (this :f_vectors) (JR/invoke (this :f_vectorStack) :jm_size))
            (do
            (JR/invoke (this :f_vectorStack) :jm_add (Vec2/jnew_0))))
        (JR/invoke (this :f_vectorStack) :jm_get (do (def jold (this :f_vectors)) (set (this :f_vectors) (JR/i32 (+ (this :f_vectors) 1))) jold))))
    
(set jm_popVec2Array (fn jm_popVec2Array [this _count]
        (var _values (array/new-filled _count nil))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _count)
                (do
            (set (_values _index) (JR/invoke this :jm_popVec2)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _values))
    
(set jm_pushVec2 (fn jm_pushVec2 [this _count]
        (if (or (< _count 0) (> _count (this :f_vectors)))
            (do
            (error (JR/newException "IllegalArgumentException" "Vector pool underflow"))))
        (set (this :f_vectors) (JR/i32 (- (this :f_vectors) _count)))))
    
(set jm_getPolyContactStack (fn jm_getPolyContactStack [this]
        (JR/invoke (this :f_pool) :jm_getPolyContactStack)))
    
(set jm_getCircleContactStack (fn jm_getCircleContactStack [this]
        (JR/invoke (this :f_pool) :jm_getCircleContactStack)))
    
(set jm_getPolyCircleContactStack (fn jm_getPolyCircleContactStack [this]
        (JR/invoke (this :f_pool) :jm_getPolyCircleContactStack)))
    
(set jm_getEdgeCircleContactStack (fn jm_getEdgeCircleContactStack [this]
        (JR/invoke (this :f_pool) :jm_getEdgeCircleContactStack)))
    
(set jm_getEdgePolyContactStack (fn jm_getEdgePolyContactStack [this]
        (JR/invoke (this :f_pool) :jm_getEdgePolyContactStack)))
    
(set jm_getChainCircleContactStack (fn jm_getChainCircleContactStack [this]
        (JR/invoke (this :f_pool) :jm_getChainCircleContactStack)))
    
(set jm_getChainPolyContactStack (fn jm_getChainPolyContactStack [this]
        (JR/invoke (this :f_pool) :jm_getChainPolyContactStack)))
    
(set jm_popVec3 (fn jm_popVec3 [this]
        (JR/invoke (this :f_pool) :jm_popVec3)))
    
(set jm_popVec3Array (fn jm_popVec3Array [this _count]
        (JR/invoke (this :f_pool) :jm_popVec3Array _count)))
    
(set jm_pushVec3 (fn jm_pushVec3 [this _count]
        (JR/invoke (this :f_pool) :jm_pushVec3 _count)))
    
(set jm_popMat22 (fn jm_popMat22 [this]
        (JR/invoke (this :f_pool) :jm_popMat22)))
    
(set jm_popMat22Array (fn jm_popMat22Array [this _count]
        (JR/invoke (this :f_pool) :jm_popMat22Array _count)))
    
(set jm_pushMat22 (fn jm_pushMat22 [this _count]
        (JR/invoke (this :f_pool) :jm_pushMat22 _count)))
    
(set jm_popMat33 (fn jm_popMat33 [this]
        (JR/invoke (this :f_pool) :jm_popMat33)))
    
(set jm_pushMat33 (fn jm_pushMat33 [this _count]
        (JR/invoke (this :f_pool) :jm_pushMat33 _count)))
    
(set jm_popAABB (fn jm_popAABB [this]
        (JR/invoke (this :f_pool) :jm_popAABB)))
    
(set jm_popAABBArray (fn jm_popAABBArray [this _count]
        (JR/invoke (this :f_pool) :jm_popAABBArray _count)))
    
(set jm_pushAABB (fn jm_pushAABB [this _count]
        (JR/invoke (this :f_pool) :jm_pushAABB _count)))
    
(set jm_getCollision (fn jm_getCollision [this]
        (JR/invoke (this :f_pool) :jm_getCollision)))
    
(set jm_getTimeOfImpact (fn jm_getTimeOfImpact [this]
        (JR/invoke (this :f_pool) :jm_getTimeOfImpact)))
    
(set jm_getDistance (fn jm_getDistance [this]
        (JR/invoke (this :f_pool) :jm_getDistance)))
    
(set jm_getFloatArray (fn jm_getFloatArray [this _count]
        (JR/invoke (this :f_pool) :jm_getFloatArray _count)))
    
(set jm_getIntArray (fn jm_getIntArray [this _count]
        (JR/invoke (this :f_pool) :jm_getIntArray _count)))
    
(set jm_getVec2Array (fn jm_getVec2Array [this _count]
        (JR/invoke (this :f_pool) :jm_getVec2Array _count)))

(set jproto @{:java-type "GDPhysicsPool" :java-interfaces ["IWorldPool" ] :jm_step jm_step :types_jm_step_4 ["Any" "World" "FLOAT" "INT" "INT" ]  :jm_step_4 jm_step :jm_popRot jm_popRot :jm_popRot_0 jm_popRot :jm_pushRot jm_pushRot :jm_pushRot_1 jm_pushRot :jm_popVec2 jm_popVec2 :jm_popVec2_0 jm_popVec2 :jm_popVec2Array jm_popVec2Array :jm_popVec2Array_1 jm_popVec2Array :jm_pushVec2 jm_pushVec2 :jm_pushVec2_1 jm_pushVec2 :jm_getPolyContactStack jm_getPolyContactStack :jm_getPolyContactStack_0 jm_getPolyContactStack :jm_getCircleContactStack jm_getCircleContactStack :jm_getCircleContactStack_0 jm_getCircleContactStack :jm_getPolyCircleContactStack jm_getPolyCircleContactStack :jm_getPolyCircleContactStack_0 jm_getPolyCircleContactStack :jm_getEdgeCircleContactStack jm_getEdgeCircleContactStack :jm_getEdgeCircleContactStack_0 jm_getEdgeCircleContactStack :jm_getEdgePolyContactStack jm_getEdgePolyContactStack :jm_getEdgePolyContactStack_0 jm_getEdgePolyContactStack :jm_getChainCircleContactStack jm_getChainCircleContactStack :jm_getChainCircleContactStack_0 jm_getChainCircleContactStack :jm_getChainPolyContactStack jm_getChainPolyContactStack :jm_getChainPolyContactStack_0 jm_getChainPolyContactStack :jm_popVec3 jm_popVec3 :jm_popVec3_0 jm_popVec3 :jm_popVec3Array jm_popVec3Array :jm_popVec3Array_1 jm_popVec3Array :jm_pushVec3 jm_pushVec3 :jm_pushVec3_1 jm_pushVec3 :jm_popMat22 jm_popMat22 :jm_popMat22_0 jm_popMat22 :jm_popMat22Array jm_popMat22Array :jm_popMat22Array_1 jm_popMat22Array :jm_pushMat22 jm_pushMat22 :jm_pushMat22_1 jm_pushMat22 :jm_popMat33 jm_popMat33 :jm_popMat33_0 jm_popMat33 :jm_pushMat33 jm_pushMat33 :jm_pushMat33_1 jm_pushMat33 :jm_popAABB jm_popAABB :jm_popAABB_0 jm_popAABB :jm_popAABBArray jm_popAABBArray :jm_popAABBArray_1 jm_popAABBArray :jm_pushAABB jm_pushAABB :jm_pushAABB_1 jm_pushAABB :jm_getCollision jm_getCollision :jm_getCollision_0 jm_getCollision :jm_getTimeOfImpact jm_getTimeOfImpact :jm_getTimeOfImpact_0 jm_getTimeOfImpact :jm_getDistance jm_getDistance :jm_getDistance_0 jm_getDistance :jm_getFloatArray jm_getFloatArray :jm_getFloatArray_1 jm_getFloatArray :jm_getIntArray jm_getIntArray :jm_getIntArray_1 jm_getIntArray :jm_getVec2Array jm_getVec2Array :jm_getVec2Array_1 jm_getVec2Array})


