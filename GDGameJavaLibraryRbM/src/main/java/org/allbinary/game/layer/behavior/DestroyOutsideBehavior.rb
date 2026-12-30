#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.behavior

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/behavior/GDBehavior"

module ::Org; module Allbinary; module Game; module Layer; module Behavior

class DestroyOutsideBehavior < GDBehavior
    attr_accessor :gdUtil

    def jfields_org_allbinary_game_layer_behavior_DestroyOutsideBehavior
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_behavior_DestroyOutsideBehavior
    end
    

    def process_j3(gameLayerList, index, graphics)
        return self.process(gameLayerList, index, graphics, 0)
    end
    java_overload_classes(:process_j3) { [::Org::Allbinary::Util::BasicArrayList, nil, ::Javax::Microedition::Lcdui::Graphics] }
    

    def process_j4(gameLayerList, index, graphics, border)
        border = border.to_f
        return self.process(gameLayerList, index, graphics, border, self.SceneWindowWidth(), self.SceneWindowHeight())
    end
    java_overload_classes(:process_j4) { [::Org::Allbinary::Util::BasicArrayList, nil, ::Javax::Microedition::Lcdui::Graphics, nil] }
    

    def process_j6(gameLayerList, index, graphics, border, sceneWidth, sceneHeight)
        border = border.to_f
        gameLayer = gameLayerList.get(index)
        gdObject = gameLayer.gdObject
        if gdObject == nil
            return false
        end
        if gdObject.xP > sceneWidth + gdObject.Width(graphics) + border
            return true
        end
        if gdObject.yP > sceneHeight + gdObject.Height(graphics) + border
            return true
        end
        if gdObject.yP + gdObject.Height(graphics) < -border
            return true
        end
        if gdObject.xP + gdObject.Width(graphics) < -border
            return true
        end
        return false
    end
    java_overload_classes(:process_j6) { [::Org::Allbinary::Util::BasicArrayList, nil, ::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] }

    def process(*java_overload_args)
        return process_j3(*java_overload_args) if java_overload_args.length == 3
        return process_j4(*java_overload_args) if java_overload_args.length == 4
        return process_j6(*java_overload_args) if java_overload_args.length == 6
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method process takes #{java_overload_args.length} arguments"
    end
    

    def SceneWindowWidth()
        return @gdUtil.SceneWindowWidth()
    end
    java_overload :SceneWindowWidth, 0
    

    def SceneWindowHeight()
        return @gdUtil.SceneWindowHeight()
    end
    java_overload :SceneWindowHeight, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end; end

