# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDGroupEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::GDEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{source} = undef unless exists $self->{source};
    $self->{creationTime} = 0 unless exists $self->{creationTime};
    $self->{colorR} = 0 unless exists $self->{colorR};
    $self->{colorG} = 0 unless exists $self->{colorG};
    $self->{colorB} = 0 unless exists $self->{colorB};
    $self->{parametersExpressionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{eventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $eventFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDEventFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDEventFactory'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        $self->{source} = $jsonObject->getString($gdProjectStrings->{SOURCE});
        $self->{creationTime} = $jsonObject->getInt($gdProjectStrings->{CREATION_TIME});
        $self->{colorR} = $jsonObject->getInt($gdProjectStrings->{COLOR_R});
        $self->{colorG} = $jsonObject->getInt($gdProjectStrings->{COLOR_G});
        $self->{colorB} = $jsonObject->getInt($gdProjectStrings->{COLOR_B});
        my $expressionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{PARAMETERS});
        my $size = java::lang::Object::jstring_call($expressionJSONArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $self->{parametersExpressionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDExpression'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDExpression'))->new($expressionJSONArray->getString($index)));
        }
        my $eventJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{EVENTS});
        $size = java::lang::Object::jstring_call($eventJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $eventJSONArray->getJSONObject($index);
            $self->{eventList}->add($eventFactory->create($nextJSONObject));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::gdevelop::json::event::GDExpression ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDEventFactory ();

1;

