# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts
    attr_accessor :previous, :current

    def jfields_org_allbinary_game_canvas_GDPhysicsContacts
        @previous = ::Java::Util::IdentityHashMap.new()
        @current = ::Java::Util::IdentityHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPhysicsContacts
    end
    

    def begin_(body)
        @previous.clear()
        edge = body.getContactList()
        while edge != nil
            if edge.contact.isTouching()
                @previous.put(edge.other, true)
            end
            edge = edge.next_
        end
        @current.clear()
    end
    

    def sample(body)
        edge = body.getContactList()
        while edge != nil
            if edge.contact.isTouching()
                @current.put(edge.other, true)
            end
            edge = edge.next_
        end
    end
    

    def touching(other, started)
        return @current.containsKey(other) && (!(started) || !(@previous.containsKey(other)))
    end
end

module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Org; module Jbox2d; module Dynamics; autoload :Body, "org/jbox2d/dynamics/Body" unless const_defined?(:Body, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; module Contacts; autoload :ContactEdge, "org/jbox2d/dynamics/contacts/ContactEdge" unless const_defined?(:ContactEdge, false); end; end; end; end

end; end; end; end

