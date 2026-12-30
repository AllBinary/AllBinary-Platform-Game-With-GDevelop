# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition
    attr_accessor :status, :error, :result, :success, :failed

    def jfields_org_allbinary_game_canvas_GDVoiceRecognition
        @status = ""
        @error = ""
        @result = ""
        @success = false unless instance_variable_defined?(:@success)
        @failed = false unless instance_variable_defined?(:@failed)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDVoiceRecognition
    end
    

    def listen(language)
        self.reject("Speech recognition unavailable")
    end
    

    def begin_(message)
        @success = false
        @failed = false
        @error = ""
        @result = ""
        @status = message
    end
    

    def reject(message)
        self.begin_(message)
        @error = message
        @failed = true
    end
    

    def recognized(text)
        self.begin_("Recognized")
        @result = text
        @success = true
    end
    

    def success()
        return @success
    end
    

    def failed()
        return @failed
    end
    

    def status()
        return @status
    end
    

    def error()
        return @error
    end
    

    def result()
        return @result
    end
end

end; end; end; end

