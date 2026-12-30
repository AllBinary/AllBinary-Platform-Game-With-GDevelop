# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDLinkEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::GDEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{target} = undef unless exists $self->{target};
    $self->{includeConfig} = 0 unless exists $self->{includeConfig};
    $self->{eventsGroupName} = undef unless exists $self->{eventsGroupName};
    $self->{includeStart} = 0 unless exists $self->{includeStart};
    $self->{includeEnd} = 0 unless exists $self->{includeEnd};
    $self->{linkWasInvalid} = 0 unless exists $self->{linkWasInvalid};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $includeConfigFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory'))->getInstance();
        my $includeJSONObject = $jsonObject->getJSONObject($gdProjectStrings->{INCLUDE});
        $self->{includeConfig} = $includeJSONObject->getInt($gdProjectStrings->{INCLUDE_CONFIG});
        $self->{target} = $jsonObject->getString($gdProjectStrings->{TARGET});
        if ($self->{includeConfig} == $includeConfigFactory->{INCLUDE_ALL}) {
            $self->{eventsGroupName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
        } elsif ($self->{includeConfig} == $includeConfigFactory->{INCLUDE_EVENTS_GROUP}) {
            $self->{eventsGroupName} = $includeJSONObject->getString($gdProjectStrings->{EVENTS_GROUP});
        } else {
            $self->{eventsGroupName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, java::lang::Throwable::jnew('java::lang::Exception'));
        }
        $self->{includeStart} = 0;
        $self->{includeEnd} = 0;
        $self->{linkWasInvalid} = 0;
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory ();

1;

