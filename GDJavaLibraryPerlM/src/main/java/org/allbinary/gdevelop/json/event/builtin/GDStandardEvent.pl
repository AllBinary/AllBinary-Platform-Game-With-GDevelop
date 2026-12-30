# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDStandardEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::GDEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{conditionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{actionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{eventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $eventFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDEventFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDEventFactory'))->getInstance();
        my $conditionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{CONDITIIONS});
        my $size = java::lang::Object::jstring_call($conditionJSONArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $conditionJSONArray->getJSONObject($index);
            $self->{conditionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDInstruction'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDInstruction'))->new($nextJSONObject));
        }
        my $actionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{ACTIONS});
        $size = java::lang::Object::jstring_call($actionJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $actionJSONArray->getJSONObject($index);
            $self->{actionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDInstruction'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDInstruction'))->new($nextJSONObject));
        }
        if ($jsonObject->has($gdProjectStrings->{EVENTS})) {
            my $eventJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{EVENTS});
            $size = java::lang::Object::jstring_call($eventJSONArray, 'length');
            for (my $index = 0; $index < $size; $index++) {
                $nextJSONObject = $eventJSONArray->getJSONObject($index);
                $self->{eventList}->add($eventFactory->create($nextJSONObject));
            }
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::gdevelop::json::event::GDInstruction ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDEventFactory ();

1;

