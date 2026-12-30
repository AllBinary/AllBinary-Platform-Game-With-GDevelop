<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDObject"
require "org/allbinary/game/layout/GDObjectFactory"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutGDObjects name=Phase1
class GD0GDObjectsFactory
    attr_accessor :logUtil, :commonStrings, :stringUtil, :pointFactory, :basicColorUtil, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :Invader1GDObjectFactory, :Invader2GDObjectFactory, :Invader3GDObjectFactory, :ShipGDObjectFactory, :BackgroundGDObjectFactory, :BulletGDObjectFactory, :LeftGDObjectFactory, :RightGDObjectFactory, :FireGDObjectFactory, :ScoreTEXTGDObjectFactory, :ScoreNUMGDObjectFactory, :UFOGDObjectFactory, :BombGDObjectFactory, :CountGDObjectFactory, :BombTextNUMGDObjectFactory, :BaseGDObjectFactory, :EnemyGDObjectFactoryList
    #ObjectsGroups - GDObject
    class Enemy &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Enemy
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def initialize(width, height, name, type)
            super(width, height, name, type)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Enemy
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
    end
    class Invader1GDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Invader1.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    class Invader2GDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Invader2.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    class Invader3GDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Invader3.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Ship &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Ship
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = [@globals.SHIP]
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Ship
        end
        

        def getAnimationFromIndex(index)
            return @ANIMATION_NAMES[index]
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class ShipGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Ship.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Background &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Background
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Background
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class BackgroundGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Background.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Bullet &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Bullet
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Bullet
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class BulletGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Bullet.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Left &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Left
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Left
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class LeftGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Left.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Right &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Right
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Right
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class RightGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Right.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Fire &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Fire
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Fire
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class FireGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Fire.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class ScoreTEXT &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_ScoreTEXT
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_ScoreTEXT
        end
    end
    class ScoreTEXTGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return ScoreTEXT.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class ScoreNUM &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_ScoreNUM
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_ScoreNUM
        end
    end
    class ScoreNUMGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return ScoreNUM.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class UFO &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_UFO
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_UFO
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class UFOGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return UFO.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Bomb &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Bomb
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Bomb
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class BombGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Bomb.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Count &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>
        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Count
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Count
        end
    end
    class CountGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Count.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class BombTextNUM &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_BombTextNUM
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_BombTextNUM
        end
    end
    class BombTextNUMGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return BombTextNUM.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Base &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Base
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Base
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class BaseGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Base.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Invader1 &lt; Enemy
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader1
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = [@globals.INVADER]
        end
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader1
        end
        

        def getAnimationFromIndex(index)
            return @ANIMATION_NAMES[index]
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    #Generic GDObject
    class Invader2 &lt; Enemy
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader2
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader2
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    end
    #Generic GDObject
    class Invader3 &lt; Enemy
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader3
            @globals = GD0SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def initialize(width, height, name)
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD0GDObjectsFactory_Invader3
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end

    def jfields_org_allbinary_game_canvas_GD0GDObjectsFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @Invader1GDObjectFactory = Invader1GDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @Invader2GDObjectFactory = Invader2GDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @Invader3GDObjectFactory = Invader3GDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @ShipGDObjectFactory = ShipGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @BulletGDObjectFactory = BulletGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @LeftGDObjectFactory = LeftGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @RightGDObjectFactory = RightGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @FireGDObjectFactory = FireGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @ScoreTEXTGDObjectFactory = ScoreTEXTGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @ScoreNUMGDObjectFactory = ScoreNUMGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @UFOGDObjectFactory = UFOGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @BombGDObjectFactory = BombGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @CountGDObjectFactory = CountGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @BombTextNUMGDObjectFactory = BombTextNUMGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @BaseGDObjectFactory = BaseGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @EnemyGDObjectFactoryList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0GDObjectsFactory.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD0GDObjectsFactory
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        @EnemyGDObjectFactoryList.add(@Invader1GDObjectFactory)
        @EnemyGDObjectFactoryList.add(@Invader2GDObjectFactory)
        @EnemyGDObjectFactoryList.add(@Invader3GDObjectFactory)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    def getEnemyIndex(name)
        if name == @globals.INVADER1_OBJECT_NAME
            return 0
        elsif name == @globals.INVADER2_OBJECT_NAME
            return 1
        elsif name == @globals.INVADER3_OBJECT_NAME
            return 2
        end
        raise RuntimeError.new("Missing index for Name: " + (name).java_text)
    end
    

    def getEnemyName(name)
        if name == @globals.INVADER1_OBJECT_NAME
            return @globals.INVADER1_OBJECT_NAME
        elsif name == @globals.INVADER2_OBJECT_NAME
            return @globals.INVADER2_OBJECT_NAME
        elsif name == @globals.INVADER3_OBJECT_NAME
            return @globals.INVADER3_OBJECT_NAME
        elsif (name == @globals.INVADER1_OBJECT_NAME)
            return @globals.INVADER1_OBJECT_NAME
        elsif (name == @globals.INVADER2_OBJECT_NAME)
            return @globals.INVADER2_OBJECT_NAME
        elsif (name == @globals.INVADER3_OBJECT_NAME)
            return @globals.INVADER3_OBJECT_NAME
        end
        raise RuntimeError.new("Missing Name: " + (name).java_text)
    end

    def self.instance()
        GD0GDObjectsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0GDObjectsFactory.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0GDObjectsFactory.java_static_fields
            return GD0GDObjectsFactory.const_get(name, false) if GD0GDObjectsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SoftJoystickInterface, "org/allbinary/game/layer/SoftJoystickInterface" unless const_defined?(:SoftJoystickInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0GDObjectsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDObject"
require "org/allbinary/game/layout/GDObjectFactory"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutGDObjects name=Title
class GD1GDObjectsFactory
    attr_accessor :logUtil, :commonStrings, :stringUtil, :pointFactory, :basicColorUtil, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :BackgroundGDObjectFactory, :TitleGDObjectFactory, :Instruction1GDObjectFactory, :Instruction2GDObjectFactory, :Instruction1bGDObjectFactory
    #ObjectsGroups - GDObject
    class Enemy &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Enemy
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def initialize(width, height, name, type)
            super(width, height, name, type)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Enemy
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
    end
    #Generic GDObject
    class Background &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil, :ANIMATION_NAMES

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Background
            @globals = GD1SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
            @ANIMATION_NAMES = []
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, GD1SpecialAnimationGlobals.getInstance().SPRITE)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Background
        end
        

        def getAnimationFromIndex(index)
            return @stringUtil.EMPTY_STRING
        end
        java_overload :getAnimationFromIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        def getAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            index = 0
            while index &lt; size
                if @tsUtil.compareTo(@ANIMATION_NAMES[index], animationName) == 0
                    return @ANIMATION_NAMES[index]
                end
                index += 1
            end
            raise RuntimeError.new(animationName)
        end
        java_overload :getAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def setAnimation(animationName)
            size = @ANIMATION_NAMES.length
            index = 0
            while index &lt; size
                if @ANIMATION_NAMES[index] == animationName
                    if @animation != index
                        @animation = index
                        return true
                    elsif @ANIMATION_NAMES.length == 1
                        return true
                    else
                        return false
                    end
                end
                index += 1
            end
            return false
        end
        java_overload :setAnimation, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end
    class BackgroundGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Background.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Title &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Title
            @globals = GD1SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Title
        end
    end
    class TitleGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Title.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Instruction1 &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction1
            @globals = GD1SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction1
        end
    end
    class Instruction1GDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Instruction1.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Instruction2 &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction2
            @globals = GD1SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction2
        end
    end
    class Instruction2GDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Instruction2.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end
    #Generic GDObject
    class Instruction1b &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :globals, :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction1b
            @globals = GD1SpecialAnimationGlobals.getInstance()
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
        

        def initialize(width, height, name)
            super(width, height, name, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
            jfields_org_allbinary_game_canvas_GD1GDObjectsFactory_Instruction1b
        end
    end
    class Instruction1bGDObjectClassGDObjectFactory &lt; ::Org::Allbinary::Game::Layout::GDObjectFactory
        

        def get(width, height, name)
            return Instruction1b.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, @java_enclosing_instance); java_inner.__send__(:initialize, width, height, name) }
        end
        java_overload :get, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    end

    def jfields_org_allbinary_game_canvas_GD1GDObjectsFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD1SpecialAnimationGlobals.getInstance()
        @BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @TitleGDObjectFactory = TitleGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @Instruction1GDObjectFactory = Instruction1GDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @Instruction2GDObjectFactory = Instruction2GDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @Instruction1bGDObjectFactory = Instruction1bGDObjectClassGDObjectFactory.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1GDObjectsFactory.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD1GDObjectsFactory
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end

    def self.instance()
        GD1GDObjectsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1GDObjectsFactory.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1GDObjectsFactory.java_static_fields
            return GD1GDObjectsFactory.const_get(name, false) if GD1GDObjectsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SoftJoystickInterface, "org/allbinary/game/layer/SoftJoystickInterface" unless const_defined?(:SoftJoystickInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD1GDObjectsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
