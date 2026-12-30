# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDCommentEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::GDEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{r} = 0 unless exists $self->{r};
    $self->{g} = 0 unless exists $self->{g};
    $self->{b} = 0 unless exists $self->{b};
    $self->{textR} = 0 unless exists $self->{textR};
    $self->{textG} = 0 unless exists $self->{textG};
    $self->{textB} = 0 unless exists $self->{textB};
    $self->{comment1} = undef unless exists $self->{comment1};
    $self->{comment2} = undef unless exists $self->{comment2};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $colorJSONObject = $jsonObject->getJSONObject($gdProjectStrings->{COLOR});
        $self->{r} = $colorJSONObject->getInt($gdProjectStrings->{R});
        $self->{g} = $colorJSONObject->getInt($gdProjectStrings->{G});
        $self->{b} = $colorJSONObject->getInt($gdProjectStrings->{B});
        $self->{textR} = $colorJSONObject->getInt($gdProjectStrings->{TEXT_R});
        $self->{textG} = $colorJSONObject->getInt($gdProjectStrings->{TEXT_G});
        $self->{textB} = $colorJSONObject->getInt($gdProjectStrings->{TEXT_B});
        $self->{comment1} = $jsonObject->getString($gdProjectStrings->{COMMENT});
        if ($jsonObject->has($gdProjectStrings->{COMMENT2})) {
            $self->{comment2} = $jsonObject->getString($gdProjectStrings->{COMMENT2});
        } else {
            $self->{comment2} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::json::JSONObject ();

1;

