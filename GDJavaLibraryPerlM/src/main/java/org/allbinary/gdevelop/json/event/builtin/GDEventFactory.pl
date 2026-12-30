# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDEventFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::event::builtin::GDEventFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::event::builtin::GDEventFactory::instance;
}


sub create {
    my ($self, $jsonObject) = @_;
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $eventTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory'))->getInstance();
        my $type = $jsonObject->getString($gdProjectStrings->{TYPE});
        if (("BuiltinCommonInstructions::JsCode" eq ($type // "\x{110000}"))) {
            return 'org::allbinary::gdevelop::json::event::GDEvent'->new($type, $jsonObject);
        }
        $type = $eventTypeFactory->get($type);
        if (($type // "\x{110000}") eq ($eventTypeFactory->{COMMENT} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDCommentEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDCommentEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{FOR_EACH} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDForEachEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDForEachEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{FOR_EACH_CHILD} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDForEachChildVariableEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDForEachChildVariableEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{GROUP} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDGroupEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDGroupEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{LINK} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDLinkEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDLinkEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{REPEAT} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDRepeatEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDRepeatEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{STANDARD} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDStandardEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDStandardEvent'))->new($type, $jsonObject);
        } elsif (($type // "\x{110000}") eq ($eventTypeFactory->{WHILE} // "\x{110000}")) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDWhileEvent'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDWhileEvent'))->new($type, $jsonObject);
        }
        return ($org::allbinary::gdevelop::json::event::GDEvent::NULL_GDEVENT // java::lang::Object::jstatic('org::allbinary::gdevelop::json::event::GDEvent', 'NULL_GDEVENT'));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDWhileEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDStandardEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDRepeatEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDLinkEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDGroupEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDForEachChildVariableEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDForEachEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDCommentEvent ();

1;

