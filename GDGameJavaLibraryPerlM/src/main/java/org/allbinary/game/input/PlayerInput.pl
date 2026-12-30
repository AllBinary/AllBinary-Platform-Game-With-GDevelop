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

package org::allbinary::game::input::PlayerInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::PlayerGameInput','org::allbinary::game::input::event::DownKeyEventListenerInterface','org::allbinary::game::input::event::UpKeyEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{keyEventList} = undef unless exists $self->{keyEventList};
    $self->{removalKeyEventList} = undef unless exists $self->{removalKeyEventList};
}


sub new {
    my ($class, $keyEventList, $removalKeyEventList, $gameKeyEventList, $removalGameKeyEventList, $playerInputId) = @_;
    my $self = $class->SUPER::new($gameKeyEventList, $removalGameKeyEventList, $playerInputId);
    _init_fields($self);
        # super(...) made $self above
        $self->{keyEventList} = $keyEventList;
        $self->{removalKeyEventList} = $removalKeyEventList;
    return $self;
}


sub onDownKey {
    my ($self, $keyInteger) = @_;
    return $self->SUPER::onDownKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDownKey');
        if (int($keyInteger // java::lang::Object::jnpe()) > 0) {
            $self->addKey($keyInteger);
        } else {
        }
}


sub onUpKeyEvent {
    my ($self, $keyInteger) = @_;
    return $self->SUPER::onUpKeyEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onUpKeyEvent');
        if (int($keyInteger // java::lang::Object::jnpe()) > 0) {
            $self->addKeyForRemoval($keyInteger);
        } else {
        }
}


sub addKey {
    my ($self, $keyInteger) = @_;
    return $self->SUPER::addKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addKey');
        if ($self->{isRemoveDuplicateKeyPresses} && $self->{keyEventList}->contains($keyInteger)) {
            return;
        }
        if (defined($keyInteger)) {
            $self->{keyEventList}->add($keyInteger);
        } else {
            $self->{logUtil}->putF("Danger Passed Null KeyEvent", $self, $self->{commonStrings}->{ADD});
        }
}


sub addKeyForRemoval {
    my ($self, $keyInteger) = @_;
    return $self->SUPER::addKeyForRemoval(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addKeyForRemoval');
        $self->{removalKeyEventList}->add($keyInteger);
}


sub isKeyForRemoval {
    my ($self, $keyInteger) = @_;
    return $self->SUPER::isKeyForRemoval(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isKeyForRemoval');
        return $self->{removalKeyEventList}->contains($keyInteger);
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->SUPER::clear();
        $self->{keyEventList}->clear();
}


sub removeNonAIInputGameKeyEvents {
    my ($self) = @_;
    return $self->SUPER::removeNonAIInputGameKeyEvents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeNonAIInputGameKeyEvents');
        $self->SUPER::removeNonAIInputGameKeyEvents();
        my $list = $self->{keyEventList};
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $list->removeAt($index);
        }
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::update();
        my $removeList = $self->{removalKeyEventList};
        my $list = $self->{keyEventList};
        my $size = $removeList->size();
        for (my $index = 0; $index < $size; $index++) {
            my $anyType = $removeList->{objectArray}->[$index];
            for (my $index2 = $list->size(); (--$index2 < -2147483648 ? ($index2 = 2147483647) : $index2) >= 0; ) {
                if (java::lang::Object::jsame($list->{objectArray}->[$index2], $anyType)
            ) {
                    $list->removeAt($index2);
                }
            }
        }
        $removeList->clear();
}

use java::lang::Object ();
use org::allbinary::game::input::event::DownKeyEventListenerInterface ();
use org::allbinary::game::input::event::UpKeyEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::input::PlayerGameInput ();

1;

