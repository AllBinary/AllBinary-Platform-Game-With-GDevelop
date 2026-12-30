# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDLayout;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{basicColor} = undef unless exists $self->{basicColor};
    $self->{title} = undef unless exists $self->{title};
    $self->{standardSortMethod} = 0 unless exists $self->{standardSortMethod};
    $self->{stopSoundsOnStartup} = 0 unless exists $self->{stopSoundsOnStartup};
    $self->{disableInputWhenNotFocused} = 0 unless exists $self->{disableInputWhenNotFocused};
    $self->{objectList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{initialInstanceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{layerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{variableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{behaviorContentList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{eventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->createInstanceARGB(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ALPHA}, $jsonObject->getInt($gdProjectStrings->{R}), $jsonObject->getInt($gdProjectStrings->{G_V}), $jsonObject->getInt($gdProjectStrings->{B}), $self->{name});
        if ($jsonObject->has($gdProjectStrings->{TITLE})) {
            $self->{title} = $jsonObject->getString($gdProjectStrings->{TITLE});
        } else {
            $self->{title} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
        $self->{standardSortMethod} = $jsonObject->getBoolean($gdProjectStrings->{STANDARD_SORT_METHOD});
        $self->{stopSoundsOnStartup} = $jsonObject->getBoolean($gdProjectStrings->{STOP_SOUNDS_ON_STARTUP});
        $self->{disableInputWhenNotFocused} = $jsonObject->getBoolean($gdProjectStrings->{DISABLE_INPUT_WHEN_NOT_FOCUSED});
        my $objectFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDObjectFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDObjectFactory'))->getInstance();
        my $objectJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{OBJECTS});
        my $size = java::lang::Object::jstring_call($objectJSONArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $objectJSONArray->getJSONObject($index);
            $self->{objectList}->add($objectFactory->create($nextJSONObject));
        }
        my $initialInstancesJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{INSTANCES});
        $size = java::lang::Object::jstring_call($initialInstancesJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $initialInstancesJSONArray->getJSONObject($index);
            $self->{initialInstanceList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDInitialInstance'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDInitialInstance'))->new($nextJSONObject));
        }
        my $variableJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{VARIABLES});
        $size = java::lang::Object::jstring_call($variableJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{variableList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDVariable'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDVariable'))->new($variableJSONArray->getJSONObject($index)));
        }
        my $layersJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{LAYERS});
        $size = java::lang::Object::jstring_call($layersJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $layersJSONArray->getJSONObject($index);
            $self->{layerList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDLayer'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDLayer'))->new($nextJSONObject));
        }
        my $behaviorsJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{BEHAVIORS_SHARED_DATA});
        $size = java::lang::Object::jstring_call($behaviorsJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $behaviorsJSONArray->getJSONObject($index);
            $self->{behaviorContentList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDBehavior'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDBehavior'))->new($nextJSONObject));
        }
        my $eventFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDEventFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDEventFactory'))->getInstance();
        my $eventJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{EVENTS});
        $size = java::lang::Object::jstring_call($eventJSONArray, 'length');
        my $event = undef;
        for (my $index = 0; $index < $size; $index++) {
            $event = $eventFactory->create($eventJSONArray->getJSONObject($index));
            if (!java::lang::Object::jsame($event, ($org::allbinary::gdevelop::json::event::GDEvent::NULL_GDEVENT // java::lang::Object::jstatic('org::allbinary::gdevelop::json::event::GDEvent', 'NULL_GDEVENT')))
            ) {
                $self->{eventList}->add($event);
            } else {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, java::lang::Throwable::jnew('java::lang::Exception'));
            }
        }
    return $self;
}

use java::lang::Object ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDEventFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDObjectFactory ();
# lazy: use org::allbinary::gdevelop::json::GDInitialInstance ();
# lazy: use org::allbinary::gdevelop::json::GDVariable ();
# lazy: use org::allbinary::gdevelop::json::GDLayer ();
# lazy: use org::allbinary::gdevelop::json::GDBehavior ();

1;

