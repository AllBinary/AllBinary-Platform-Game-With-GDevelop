# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDWhileEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::builtin::GDStandardEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{whileConditionInstructionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{infiniteLoopWarning} = 0 unless exists $self->{infiniteLoopWarning};
    $self->{justCreatedByTheUser} = 0 unless exists $self->{justCreatedByTheUser};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{justCreatedByTheUser} = 0;
        $self->{infiniteLoopWarning} = $jsonObject->getBoolean($gdProjectStrings->{INFINITE_LOOP_WARNING});
        my $whileConditionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{WHILE_CONDITIONS});
        my $size = java::lang::Object::jstring_call($whileConditionJSONArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $whileConditionJSONArray->getJSONObject($index);
            $self->{whileConditionInstructionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDInstruction'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDInstruction'))->new($nextJSONObject));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::event::GDExpression ();
# lazy: use org::allbinary::gdevelop::json::event::GDInstruction ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONObject ();
# lazy: use org::json::JSONArray ();
use org::allbinary::gdevelop::json::event::builtin::GDStandardEvent ();

1;

