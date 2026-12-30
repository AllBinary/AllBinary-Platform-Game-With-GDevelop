# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/jbox2d/pooling/IWorldPool"

module ::Org; module Allbinary; module Game; module Canvas

# Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool
    include ::Org::Jbox2d::Pooling::IWorldPool
    attr_accessor :pool, :rotationStack, :vectorStack, :rotations, :vectors

    def jfields_org_allbinary_game_canvas_GDPhysicsPool
        @pool = ::Org::Jbox2d::Pooling::Normal::DefaultWorldPool.new(::Org::Jbox2d::Dynamics::World::WORLD_POOL_SIZE, ::Org::Jbox2d::Dynamics::World::WORLD_POOL_CONTAINER_SIZE)
        @rotationStack = ::Java::Util::ArrayList.new()
        @vectorStack = ::Java::Util::ArrayList.new()
        @rotations = 0 unless instance_variable_defined?(:@rotations)
        @vectors = 0 unless instance_variable_defined?(:@vectors)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPhysicsPool
    end
    

    def step(world, seconds, velocityIterations, positionIterations)
        seconds = seconds.to_f
        startRotations = @rotations
        startVectors = @vectors
        world.step(seconds, velocityIterations, positionIterations)
        if @rotations > startRotations
            self.pushRot(((((@rotations - startRotations) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        if @vectors > startVectors
            self.pushVec2(((((@vectors - startVectors) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
    end
    java_overload :step, 4
    

    def popRot()
        if @rotations == @rotationStack.size()
            @rotationStack.add(::Org::Jbox2d::Common::Rot.new())
        end
        return @rotationStack.get((jp = @rotations; @rotations = ((((@rotations + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp))
    end
    java_overload :popRot, 0
    

    def pushRot(count)
        if count < 0 || count > @rotations
            raise ::Java::Lang::IllegalArgumentException.new("Rotation pool underflow")
        end
        @rotations = ((((@rotations - count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :pushRot, 1
    

    def popVec2_j0()
        if @vectors == @vectorStack.size()
            @vectorStack.add(::Org::Jbox2d::Common::Vec2.new())
        end
        return @vectorStack.get((jp = @vectors; @vectors = ((((@vectors + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp))
    end
    

    def popVec2_j1(count)
        values = Array.new(count, nil)
        index = 0
        while index < count
            values[index] = self.popVec2()
            index += 1
        end
        return values
    end

    def popVec2(*java_overload_args)
        return popVec2_j0(*java_overload_args) if java_overload_args.length == 0
        return popVec2_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method popVec2 takes #{java_overload_args.length} arguments"
    end
    

    def pushVec2(count)
        if count < 0 || count > @vectors
            raise ::Java::Lang::IllegalArgumentException.new("Vector pool underflow")
        end
        @vectors = ((((@vectors - count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :pushVec2, 1
    

    def getPolyContactStack()
        return @pool.getPolyContactStack()
    end
    java_overload :getPolyContactStack, 0
    

    def getCircleContactStack()
        return @pool.getCircleContactStack()
    end
    java_overload :getCircleContactStack, 0
    

    def getPolyCircleContactStack()
        return @pool.getPolyCircleContactStack()
    end
    java_overload :getPolyCircleContactStack, 0
    

    def getEdgeCircleContactStack()
        return @pool.getEdgeCircleContactStack()
    end
    java_overload :getEdgeCircleContactStack, 0
    

    def getEdgePolyContactStack()
        return @pool.getEdgePolyContactStack()
    end
    java_overload :getEdgePolyContactStack, 0
    

    def getChainCircleContactStack()
        return @pool.getChainCircleContactStack()
    end
    java_overload :getChainCircleContactStack, 0
    

    def getChainPolyContactStack()
        return @pool.getChainPolyContactStack()
    end
    java_overload :getChainPolyContactStack, 0
    

    def popVec3_j0()
        return @pool.popVec3()
    end
    

    def popVec3_j1(count)
        return @pool.popVec3(count)
    end

    def popVec3(*java_overload_args)
        return popVec3_j0(*java_overload_args) if java_overload_args.length == 0
        return popVec3_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method popVec3 takes #{java_overload_args.length} arguments"
    end
    

    def pushVec3(count)
        @pool.pushVec3(count)
    end
    java_overload :pushVec3, 1
    

    def popMat22_j0()
        return @pool.popMat22()
    end
    

    def popMat22_j1(count)
        return @pool.popMat22(count)
    end

    def popMat22(*java_overload_args)
        return popMat22_j0(*java_overload_args) if java_overload_args.length == 0
        return popMat22_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method popMat22 takes #{java_overload_args.length} arguments"
    end
    

    def pushMat22(count)
        @pool.pushMat22(count)
    end
    java_overload :pushMat22, 1
    

    def popMat33()
        return @pool.popMat33()
    end
    java_overload :popMat33, 0
    

    def pushMat33(count)
        @pool.pushMat33(count)
    end
    java_overload :pushMat33, 1
    

    def popAABB_j0()
        return @pool.popAABB()
    end
    

    def popAABB_j1(count)
        return @pool.popAABB(count)
    end

    def popAABB(*java_overload_args)
        return popAABB_j0(*java_overload_args) if java_overload_args.length == 0
        return popAABB_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method popAABB takes #{java_overload_args.length} arguments"
    end
    

    def pushAABB(count)
        @pool.pushAABB(count)
    end
    java_overload :pushAABB, 1
    

    def getCollision()
        return @pool.getCollision()
    end
    java_overload :getCollision, 0
    

    def getTimeOfImpact()
        return @pool.getTimeOfImpact()
    end
    java_overload :getTimeOfImpact, 0
    

    def getDistance()
        return @pool.getDistance()
    end
    java_overload :getDistance, 0
    

    def getFloatArray(count)
        return @pool.getFloatArray(count)
    end
    java_overload :getFloatArray, 1
    

    def getIntArray(count)
        return @pool.getIntArray(count)
    end
    java_overload :getIntArray, 1
    

    def getVec2Array(count)
        return @pool.getVec2Array(count)
    end
    java_overload :getVec2Array, 1
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Jbox2d; module Collision; autoload :AABB, "org/jbox2d/collision/AABB" unless const_defined?(:AABB, false); end; end; end
module ::Org; module Jbox2d; module Collision; autoload :Collision, "org/jbox2d/collision/Collision" unless const_defined?(:Collision, false); end; end; end
module ::Org; module Jbox2d; module Collision; autoload :Distance, "org/jbox2d/collision/Distance" unless const_defined?(:Distance, false); end; end; end
module ::Org; module Jbox2d; module Collision; autoload :TimeOfImpact, "org/jbox2d/collision/TimeOfImpact" unless const_defined?(:TimeOfImpact, false); end; end; end
module ::Org; module Jbox2d; module Common; autoload :Mat22, "org/jbox2d/common/Mat22" unless const_defined?(:Mat22, false); end; end; end
module ::Org; module Jbox2d; module Common; autoload :Mat33, "org/jbox2d/common/Mat33" unless const_defined?(:Mat33, false); end; end; end
module ::Org; module Jbox2d; module Common; autoload :Rot, "org/jbox2d/common/Rot" unless const_defined?(:Rot, false); end; end; end
module ::Org; module Jbox2d; module Common; autoload :Vec2, "org/jbox2d/common/Vec2" unless const_defined?(:Vec2, false); end; end; end
module ::Org; module Jbox2d; module Common; autoload :Vec3, "org/jbox2d/common/Vec3" unless const_defined?(:Vec3, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :World, "org/jbox2d/dynamics/World" unless const_defined?(:World, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; module Contacts; autoload :Contact, "org/jbox2d/dynamics/contacts/Contact" unless const_defined?(:Contact, false); end; end; end; end
module ::Org; module Jbox2d; module Pooling; autoload :IDynamicStack, "org/jbox2d/pooling/IDynamicStack" unless const_defined?(:IDynamicStack, false); end; end; end
module ::Org; module Jbox2d; module Pooling; module Normal; autoload :DefaultWorldPool, "org/jbox2d/pooling/normal/DefaultWorldPool" unless const_defined?(:DefaultWorldPool, false); end; end; end; end

end; end; end; end

