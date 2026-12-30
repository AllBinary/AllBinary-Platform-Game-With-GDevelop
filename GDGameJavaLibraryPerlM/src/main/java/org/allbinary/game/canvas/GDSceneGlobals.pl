# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::canvas::GDSceneGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $ACTIVE, 'java::lang::LazyStatic', sub { 'java::lang::ThreadLocal'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{instructions} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionState'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionState'))->new();
    $self->{anyKeyProcessorArray} = [(undef) x (1)];
    $self->{inputProcessorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
    $self->{unmappedInputProcessorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub hasCurrent {
    my ($class) = @_;
        return defined($org::allbinary::game::canvas::GDSceneGlobals::ACTIVE->get());
}


sub deactivate {
    my ($self) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::canvas::GDSceneGlobals::ACTIVE->get(), $self)
            ) {
            $org::allbinary::game::canvas::GDSceneGlobals::ACTIVE->remove();
        }
}


sub current {
    my ($class) = @_;
        my $globals = $org::allbinary::game::canvas::GDSceneGlobals::ACTIVE->get();
        if (!defined($globals)) {
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', "No active GDevelop scene");
        }
        return $globals;
}


sub activate {
    my ($self) = @_;
        $org::allbinary::game::canvas::GDSceneGlobals::ACTIVE->set($self);
}
{
    # Public field names match the named children in a GDevelop coordinate array. 
    package org::allbinary::game::canvas::VariablePoint;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{X} = 0.0 unless exists $self->{X};
        $self->{Y} = 0.0 unless exists $self->{Y};
    }
    

    sub new {
        my ($class, $x, $y) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{X} = $x;
            $self->{Y} = $y;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
use java::lang::ThreadLocal ();
# lazy: use org::allbinary::game::canvas::GDInstructionState ();

1;

