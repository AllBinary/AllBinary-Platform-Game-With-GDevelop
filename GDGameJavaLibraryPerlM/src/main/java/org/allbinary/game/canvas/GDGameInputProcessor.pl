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

package org::allbinary::game::canvas::GDGameInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $LETTER_SCENES, 'java::lang::LazyStatic', sub { 'java::util::WeakHashMap'->new() };
tie our $NO_LETTERS, 'java::lang::LazyStatic', sub { 'java::util::concurrent::ConcurrentLinkedQueue'->new() };
tie our $activeLetters, 'java::lang::LazyStatic', sub { $org::allbinary::game::canvas::GDGameInputProcessor::NO_LETTERS };
our $boundLetters = 0;
tie our $SPACE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::PhysicalKey'->new(32) };
tie our $CONTROL, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::PhysicalKey'->new(17) };
tie our $RETURN, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::PhysicalKey'->new(($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))) };
tie our $DIGITS, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDGameInputProcessor'->createDigitKeys() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameInputStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance();
    $self->{heldLetters} = [(0) x (26)];
    $self->{currentLetters} = $org::allbinary::game::canvas::GDGameInputProcessor::NO_LETTERS;
    $self->{digitEvents} = $self->createDigitEvents();
    $self->{physicalSpace} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEvent'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEvent'))->createEvent($self, 0, $org::allbinary::game::canvas::GDGameInputProcessor::SPACE->{code});
    $self->{physicalControl} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEvent'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEvent'))->createEvent($self, 0, $org::allbinary::game::canvas::GDGameInputProcessor::CONTROL->{code});
    $self->{gameKeyEventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{removalGameKeyEventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{keyEventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{removalKeyEventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{playerGameInput} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlayerInput'} // java::lang::Object::jload('org::allbinary::game::input::PlayerInput'))->new($self->{keyEventList}, $self->{removalKeyEventList}, $self->{gameKeyEventList}, $self->{removalGameKeyEventList}, 0);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub enqueueBoundLetter {
    my ($class, $letter, $down) = @_;
        if ($letter < ord("A") || $letter > ord("Z") || ($org::allbinary::game::canvas::GDGameInputProcessor::boundLetters & (((((1 << ((((((($letter - ord("A")) & 4294967295) ^ 2147483648) - 2147483648))) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) == 0) {
            return 0;
        }
        return 'org::allbinary::game::canvas::GDGameInputProcessor'->enqueueLetter($letter, $down);
}


sub registerLetterInput {
    my ($class, $scene) = @_;
        {; # synchronized ($org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES)
            if (!($org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES->containsKey($scene))) {
                $org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES->put($scene, 'java::util::concurrent::ConcurrentLinkedQueue'->new());
            }
        }
}


sub enqueueLetter {
    my ($class, $letter, $down) = @_;
        my $events = $org::allbinary::game::canvas::GDGameInputProcessor::activeLetters;
        if (java::lang::Object::jsame($events, $org::allbinary::game::canvas::GDGameInputProcessor::NO_LETTERS)
             || $letter < ord("A") || $letter > ord("Z")) {
            return 0;
        }
        $events->offer(($down ? $letter : ((((-($letter)) & 4294967295) ^ 2147483648) - 2147483648)));
        return 1;
}


# throws Exception
sub processLetters {
    my ($self, $globals, $manager) = @_;
        my $events = undef;
        my $polled = $globals->{instructions}->polledLetterMask();
        {; # synchronized ($org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES)
            if ($polled != 0 && !($org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES->containsKey($globals))) {
                'org::allbinary::game::canvas::GDGameInputProcessor'->registerLetterInput($globals);
            }
            if (!($org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES->containsKey($globals))) {
                for (my $key = ord("a"); $key <= ord("z") && $key < scalar(@{$globals->{inputProcessorArray}}); (++$key > 2147483647 && ($key = -2147483648))) {
                    if ((Scalar::Util::blessed($globals->{inputProcessorArray}->[$key]) && $globals->{inputProcessorArray}->[$key]->isa('org::allbinary::game::input::GDRGameInputProcessor'))) {
                        'org::allbinary::game::canvas::GDGameInputProcessor'->registerLetterInput($globals);
                        last;
                    }
                }
            }
            $events = $org::allbinary::game::canvas::GDGameInputProcessor::LETTER_SCENES->getOrDefault($globals, $org::allbinary::game::canvas::GDGameInputProcessor::NO_LETTERS);
        }
        if (!java::lang::Object::jsame($self->{currentLetters}, $events)
            ) {
            for (my $i = 0; $i < scalar(@{$self->{heldLetters}}); $i++) {
                $self->{heldLetters}->[$i] = 0;
            }
            $self->{currentLetters} = $events;
        }
        $org::allbinary::game::canvas::GDGameInputProcessor::activeLetters = $events;
        if (java::lang::Object::jsame($events, $org::allbinary::game::canvas::GDGameInputProcessor::NO_LETTERS)
            ) {
            $org::allbinary::game::canvas::GDGameInputProcessor::boundLetters = 0;
            return;
        }
        my $edge = $events->poll();
        if (defined($edge)) {
            my $letter = ((((abs($edge)) & 4294967295) ^ 2147483648) - 2147483648);
            $globals->{instructions}->key($letter, $edge > 0);
            $self->{heldLetters}->[$letter - ord("A")] = $edge > 0;
        }
        my $bindings = $polled;
        for (my $i = 0; $i < scalar(@{$self->{heldLetters}}); $i++) {
            my $code = ((((ord("a") + $i) & 4294967295) ^ 2147483648) - 2147483648);
            if ($code >= scalar(@{$globals->{inputProcessorArray}}) || !(((Scalar::Util::blessed($globals->{inputProcessorArray}->[$code]) && $globals->{inputProcessorArray}->[$code]->isa('org::allbinary::game::input::GDRGameInputProcessor'))))) {
                next;
            }
            $bindings = (((($bindings | (((((1 << (($i) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            my $released = defined($edge) && $edge == ((((-((((((ord("A") + $i) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
            if (!($self->{heldLetters}->[$i]) && !($released)) {
                next;
            }
            my $key = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEvent'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEvent'))->createEvent($self, 0, $code);
            if ($released) {
                $globals->{inputProcessorArray}->[$code]->processReleasedEvent($manager, $key);
            } else {
                $globals->{inputProcessorArray}->[$code]->processEvent($manager, $key);
            }
        }
        $org::allbinary::game::canvas::GDGameInputProcessor::boundLetters = $bindings;
}


sub createDigitKeys {
    my ($class) = @_;
        my $keys = [(undef) x (10)];
        $keys->[0] = $org::allbinary::game::canvas::GDGameInputProcessor::RETURN;
        for (my $digit = 1; $digit < scalar(@{$keys}); $digit++) {
            $keys->[$digit] = 'org::allbinary::game::canvas::PhysicalKey'->new(((((($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')) + $digit) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return $keys;
}


sub createDigitEvents {
    my ($self) = @_;
        my $events = [(undef) x (scalar(@{$org::allbinary::game::canvas::GDGameInputProcessor::DIGITS}))];
        for (my $digit = 0; $digit < scalar(@{$events}); $digit++) {
            $events->[$digit] = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEvent'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEvent'))->createEvent($self, 0, $org::allbinary::game::canvas::GDGameInputProcessor::DIGITS->[$digit]->{code});
        }
        return $events;
}


sub enqueueDigit {
    my ($class, $digit, $down) = @_;
        return $org::allbinary::game::canvas::GDGameInputProcessor::DIGITS->[$digit]->enqueue($down);
}


sub enqueueControl {
    my ($class, $down) = @_;
        return $org::allbinary::game::canvas::GDGameInputProcessor::CONTROL->enqueue($down);
}


sub enqueueSpace {
    my ($class, $down) = @_;
        return $org::allbinary::game::canvas::GDGameInputProcessor::SPACE->enqueue($down);
}


sub enqueueReturn {
    my ($class, $down) = @_;
        return $org::allbinary::game::canvas::GDGameInputProcessor::RETURN->enqueue($down);
}


# throws Exception
sub process {
    my ($self, $allbinaryLayerManager, $specialAnimation) = @_;
        if (java::lang::Object::jsame($specialAnimation, ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))->getInstance())
            ) {
            return;
        }
        my $globals = ($specialAnimation)->getGlobals();
        $self->processLetters($globals, $allbinaryLayerManager);
        $org::allbinary::game::canvas::GDGameInputProcessor::SPACE->process($globals, $allbinaryLayerManager, $self->{physicalSpace});
        $org::allbinary::game::canvas::GDGameInputProcessor::CONTROL->process($globals, $allbinaryLayerManager, $self->{physicalControl});
        for (my $digit = 0; $digit < scalar(@{$org::allbinary::game::canvas::GDGameInputProcessor::DIGITS}); $digit++) {
            $org::allbinary::game::canvas::GDGameInputProcessor::DIGITS->[$digit]->process($globals, $allbinaryLayerManager, $self->{digitEvents}->[$digit]);
        }
        my $gameKeyEvent = undef;
        my $size = $self->{gameKeyEventList}->size();
        for (my $index = 0; $index < $size; $index++) {
            $gameKeyEvent = $self->{gameKeyEventList}->get($index);
            $globals->{instructions}->key($gameKeyEvent->getKey(), 1);
            $globals->{inputProcessorArray}->[$gameKeyEvent->getKey()]->processEvent($allbinaryLayerManager, $gameKeyEvent);
        }
        my $size2 = $self->{removalGameKeyEventList}->size();
        for (my $index = 0; $index < $size2; $index++) {
            $gameKeyEvent = $self->{removalGameKeyEventList}->get($index);
            $globals->{instructions}->key($gameKeyEvent->getKey(), 0);
            $globals->{inputProcessorArray}->[$gameKeyEvent->getKey()]->processReleasedEvent($allbinaryLayerManager, $gameKeyEvent);
        }
        my $keyAsInteger = undef;
        my $size3 = $self->{keyEventList}->size();
        if ($size3 > 0) {
            $keyAsInteger = $self->{keyEventList}->get(0);
            $globals->{anyKeyProcessorArray}->[0]->process($allbinaryLayerManager, $keyAsInteger);
        }
        for (my $index = 0; $index < $size3; $index++) {
            $keyAsInteger = $self->{keyEventList}->get($index);
            $globals->{unmappedInputProcessorArray}->[int($keyAsInteger // java::lang::Object::jnpe())]->process($allbinaryLayerManager, $keyAsInteger);
        }
        my $size4 = $self->{removalKeyEventList}->size();
        for (my $index = 0; $index < $size4; $index++) {
            $keyAsInteger = $self->{removalKeyEventList}->get($index);
            $globals->{unmappedInputProcessorArray}->[int($keyAsInteger // java::lang::Object::jnpe())]->processReleased($allbinaryLayerManager, $keyAsInteger);
        }
        $self->processInput($allbinaryLayerManager);
}


# throws Exception
sub processInput {
    my ($self, $allbinaryLayerManager) = @_;
        try {
            $self->{playerGameInput}->update();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{EXCEPTION}, $self, $self->{gameInputStrings}->{PROCESS_INPUT});
            } else { die $jexception; }}
}


sub getPlayerGameInput {
    my ($self) = @_;
        return $self->{playerGameInput};
}


sub getGameKeyEventList {
    my ($self) = @_;
        return $self->{gameKeyEventList};
}
{
    # Deliver physical keys to the active scene, one edge per game tick.
    package org::allbinary::game::canvas::PhysicalKey;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{code} = 0 unless exists $self->{code};
        $self->{edges} = 'java::util::concurrent::ConcurrentLinkedQueue'->new();
        $self->{bound} = 0 unless exists $self->{bound};
        $self->{held} = 0 unless exists $self->{held};
    }
    

    sub new {
        my ($class, $code) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{code} = $code;
        return $self;
    }
    

    sub enqueue {
        my ($self, $down) = @_;
            if (!($self->{bound})) {
                return 0;
            }
            $self->{edges}->offer($down);
            return 1;
    }
    

    # throws Exception
    sub process {
        my ($self, $globals, $manager, $key) = @_;
            my $hasHandler = (Scalar::Util::blessed($globals->{inputProcessorArray}->[$self->{code}]) && $globals->{inputProcessorArray}->[$self->{code}]->isa('org::allbinary::game::input::GDRGameInputProcessor'));
            if (!($hasHandler) && !($globals->{instructions}->pollsPhysicalKey($self->{code}))) {
                if ($self->{bound}) {
                    $self->{bound} = 0;
                    $self->{edges}->clear();
                }
                $self->{held} = 0;
                return;
            }
            $self->{bound} = 1;
            my $edge = $self->{edges}->poll();
            if (defined($edge)) {
                $self->{held} = $edge;
                $globals->{instructions}->key($self->{code}, $self->{held});
                if (!($self->{held}) && $hasHandler) {
                    $globals->{inputProcessorArray}->[$self->{code}]->processReleasedEvent($manager, $key);
                }
            }
            if ($self->{held} && $hasHandler) {
                $globals->{inputProcessorArray}->[$self->{code}]->processEvent($manager, $key);
            }
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::WeakHashMap ();
use java::util::concurrent::ConcurrentLinkedQueue ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::game::input::GDRGameInputProcessor ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::input::GameInputStrings ();
# lazy: use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::PlayerInput ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

