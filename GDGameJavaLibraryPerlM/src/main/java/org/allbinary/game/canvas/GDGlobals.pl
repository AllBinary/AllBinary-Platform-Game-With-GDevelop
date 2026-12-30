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

package org::allbinary::game::canvas::GDGlobals;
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
    $self->{extensionNodes} = 'java::util::HashMap'->new();
    $self->{implicitStructureStrings} = 'java::util::HashMap'->new();
    $self->{selectedLeaderboardIndex} = 0 unless exists $self->{selectedLeaderboardIndex};
    $self->{highScoresTitle} = "";
    $self->{highScoresNameArray} = [(undef) x (0)];
    $self->{highScoresLongArray} = [(0) x (0)];
    $self->{masterVolume} = 100.0;
    $self->{listenerX} = 0.0 unless exists $self->{listenerX};
    $self->{listenerY} = 0.0 unless exists $self->{listenerY};
    $self->{listenerZ} = 0.0 unless exists $self->{listenerZ};
    $self->{pendingSoundPositions} = 'java::util::HashMap'->new();
    $self->{songShare} = 100;
    $self->{soundShare} = 100;
    $self->{songVolumes} = 'java::util::HashMap'->new();
    $self->{soundChannels} = 'java::util::HashMap'->new();
    $self->{musicChannels} = 'java::util::HashMap'->new();
    $self->{loadedSounds} = 'java::util::HashSet'->new();
    $self->{extensionSounds} = 'java::util::HashMap'->new();
    $self->{extraChannels} = 'java::util::HashMap'->new();
    $self->{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
    $self->{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))->getInstance();
    $self->{groupFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupFactory'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub registerExtensionNode {
    my ($self, $name, $node) = @_;
        if (defined($node)) {
            $self->{extensionNodes}->put($name, $node);
        }
}


# throws Exception
sub extensionNode {
    my ($self, $name, $registry) = @_;
        if ($self->{extensionNodes}->containsKey($name)) {
            return $self->{extensionNodes}->get($name);
        }
        return ref($registry)->getField($name)->get($registry);
}


sub positionSound {
    my ($self, $index, $x, $y, $z) = @_;
        my $sound = $self->{soundChannels}->get($index);
        if (!defined($sound)) {
            $self->{pendingSoundPositions}->put($index, [$x, $y, $z]);
            return;
        }
        $sound->{spatial} = 1;
        $sound->{x} = $x;
        $sound->{y} = $y;
        $sound->{z} = $z;
        $sound->setVolume($sound->{volume});
}


sub moveListener {
    my ($self, $x, $y, $z) = @_;
        if ($self->{listenerX} == $x && $self->{listenerY} == $y && $self->{listenerZ} == $z) {
            return;
        }
        $self->{listenerX} = $x;
        $self->{listenerY} = $y;
        $self->{listenerZ} = $z;
        for my $sound (@{java::lang::Object::jforeach($self->{soundChannels}->values())}) {
            if ($sound->{spatial}) {
                $sound->setVolume($sound->{volume});
            }
        }
}


sub masterVolume {
    my ($self) = @_;
        return $self->{masterVolume};
}


sub setPlaybackVolume {
    my ($self, $player, $requested) = @_;
        my $share = ($self->{songVolumes}->containsKey($player) ? $self->{songShare} : $self->{soundShare});
        my $level = int(java::lang::Object::jround_long($requested * $self->{masterVolume} / 100.0 * $share / 100.0));
        $player->setVolume($level, $level);
}


sub setSongVolume {
    my ($self, $player, $requested) = @_;
        $self->{songVolumes}->put($player, $requested);
        $self->setPlaybackVolume($player, $requested);
}


sub songLevel {
    my ($self, $requested) = @_;
        return int((((($requested * $self->{songShare}) & 4294967295) ^ 2147483648) - 2147483648) / 100);
}


sub setVolumeShares {
    my ($self, $songShare, $soundShare) = @_;
        if ($self->{songShare} == $songShare && $self->{soundShare} == $soundShare) {
            return;
        }
        $self->{songShare} = $songShare;
        $self->{soundShare} = $soundShare;
        for my $player (@{java::lang::Object::jforeach($self->{songVolumes}->keySet())}) {
            $self->setPlaybackVolume($player, $self->{songVolumes}->get($player));
        }
        for my $channel (@{java::lang::Object::jforeach($self->{soundChannels}->values())}) {
            $channel->setVolume($channel->{volume});
        }
        for my $channel (@{java::lang::Object::jforeach($self->{musicChannels}->values())}) {
            $channel->setVolume($channel->{volume});
        }
}


sub setMasterVolume {
    my ($self, $value) = @_;
        $self->{masterVolume} = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $value));
        for my $channel (@{java::lang::Object::jforeach($self->{soundChannels}->values())}) {
            $channel->setVolume($channel->{volume});
        }
        for my $channel (@{java::lang::Object::jforeach($self->{musicChannels}->values())}) {
            $channel->setVolume($channel->{volume});
        }
}


# throws Exception
sub playExtensionSound_j1 {
    my ($self, $name) = @_;
        $self->playExtensionSound($name, 100);
}


# throws Exception
sub playExtensionSound_j2 {
    my ($self, $name, $volume) = @_;
        if (!((substr($name, -length(".wav")) eq ".wav")) || (index($name, "/") >= 0) || (index($name, "\\") >= 0) || (index($name, "..") >= 0)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Expected a packaged WAV resource");
        }
        if (!($self->{extensionSounds}->containsKey($name))) {
            $self->{extensionSounds}->put($name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionSound'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionSound'))->new($name));
        }
        my $player = $self->prepareAudio($self->{extensionSounds}->get($name));
        $self->setPlaybackVolume($player, $volume);
        $player->start();
}

sub playExtensionSound {
    my ($invocant, @arguments) = @_;
    return playExtensionSound_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return playExtensionSound_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method playExtensionSound takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub prepareAudio {
    my ($self, $sound) = @_;
        $self->{loadedSounds}->add($sound);
        if (java::lang::Object::jsame($sound->getPlayerP(), ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER')))
            ) {
            $sound->init();
        }
        return $sound->getPlayerP();
}


# throws Exception
sub includeLoadedAudio {
    my ($self, $sounds) = @_;
        for (my $i = 0; $i < $sounds->size(); $i++) {
            $self->{loadedSounds}->add($sounds->get($i));
        }
}


# throws Exception
sub unloadAllAudio {
    my ($self, $channels) = @_;
        for my $sound (@{java::lang::Object::jforeach('java::util::HashSet'->new($self->{loadedSounds}))}) {
            $self->unloadAudio($sound);
        }
        $self->{musicChannels}->clear();
        $self->{pendingSoundPositions}->clear();
        $self->{soundChannels}->clear();
        $self->{extraChannels}->clear();
        for my $list (@{java::lang::Object::jforeach($channels)}) {
            if (defined($list)) {
                $list->clear();
            }
        }
}


# throws Exception
sub unloadAudio {
    my ($self, $sound) = @_;
        $self->{loadedSounds}->remove($sound);
        if (java::lang::Object::jsame($sound->getPlayerP(), ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER')))
            ) {
            return;
        }
        my $player = $sound->getPlayerP();
        $self->{soundChannels}->values()->removeIf(do {
            package org::allbinary::game::canvas::GDGlobals::AnonymousN72282 { our @ISA = ('java::lang::Object');
            

            sub test {
                my ($self, $channel) = @_;
                return java::lang::Object::jsame($channel->{player}, $self->{jcaptures}->{player})
            ;
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDGlobals::AnonymousN72282'->can('new') ? 'org::allbinary::game::canvas::GDGlobals::AnonymousN72282'->new() : bless({}, 'org::allbinary::game::canvas::GDGlobals::AnonymousN72282'); $anonymous->{jcaptures}->{player} = $player; $anonymous
        });
        $self->{musicChannels}->values()->removeIf(do {
            package org::allbinary::game::canvas::GDGlobals::AnonymousN72394 { our @ISA = ('java::lang::Object');
            

            sub test {
                my ($self, $channel) = @_;
                return java::lang::Object::jsame($channel->{player}, $self->{jcaptures}->{player})
            ;
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDGlobals::AnonymousN72394'->can('new') ? 'org::allbinary::game::canvas::GDGlobals::AnonymousN72394'->new() : bless({}, 'org::allbinary::game::canvas::GDGlobals::AnonymousN72394'); $anonymous->{jcaptures}->{player} = $player; $anonymous
        });
        $self->{songVolumes}->remove($player);
        $player->stop();
        $player->deallocate();
        $player->close();
        $sound->setPlayerP(($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER')));
}


sub musicPaused {
    my ($self, $index) = @_;
        my $music = $self->{musicChannels}->get($index);
        return defined($music) && $music->{paused};
}


sub musicPlaying {
    my ($self, $index) = @_;
        my $music = $self->{musicChannels}->get($index);
        return defined($music) && !($music->{paused}) && $music->{player}->getState() == ($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED'));
}


sub soundPaused {
    my ($self, $index) = @_;
        my $channel = $self->{soundChannels}->get($index);
        return defined($channel) && $channel->{paused};
}


sub soundStopped {
    my ($self, $index) = @_;
        my $channel = $self->{soundChannels}->get($index);
        if (!defined($channel)) {
            return 1;
        }
        if ($channel->{paused}) {
            return 0;
        }
        my $state = $channel->{player}->getState();
        return $state == ($javax::microedition::media::Player::PREFETCHED // java::lang::Object::jstatic('javax::microedition::media::Player', 'PREFETCHED')) || $state == ($javax::microedition::media::Player::CLOSED // java::lang::Object::jstatic('javax::microedition::media::Player', 'CLOSED'));
}


sub channelIndex {
    my ($self, $expression, $argument) = @_;
        my $objects = ["", $argument];
        $expression->processExtensionParams($objects, [(0) x (2)], [(0) x (2)], [(0.0) x (2)]);
        return int(($expression->getReturnValue()) // java::lang::Object::jnpe());
}


sub channelList {
    my ($self, $channels, $index) = @_;
        if ($index >= 0 && $index < scalar(@{$channels})) {
            return $channels->[$index];
        }
        if ($index < 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Negative channel " . $index);
        }
        if (!($self->{extraChannels}->containsKey($index))) {
            $self->{extraChannels}->put($index, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
        }
        return $self->{extraChannels}->get($index);
}


# throws Exception
sub stopSoundChannel {
    my ($self, $index) = @_;
        my $channel = $self->{soundChannels}->remove($index);
        if (defined($channel)) {
            $channel->{player}->stop();
        }
}


# throws Exception
sub stopMusicChannel {
    my ($self, $index) = @_;
        my $channel = $self->{musicChannels}->remove($index);
        if (defined($channel)) {
            $channel->{player}->stop();
        }
}


sub pitch {
    my ($class, $channel) = @_;
        if (!defined($channel)) {
            return 1.0;
        }
        my $control = $channel->{player}->getControl("RateControl");
        if ((Scalar::Util::blessed($control) && $control->isa('javax::microedition::media::control::RateControl'))) {
            return ($control)->getRate() / 100000.0;
        }
        return 1.0;
}


sub applyPitch {
    my ($class, $player, $pitch) = @_;
        my $control = $player->getControl("RateControl");
        if ((Scalar::Util::blessed($control) && $control->isa('javax::microedition::media::control::RateControl'))) {
            ($control)->setRate(int(java::lang::Object::jround_long(java::lang::Object::jfmax(0.5, java::lang::Object::jfmin(4, $pitch)) * 100000.0)));
        }
}


sub trackSound {
    my ($self, $index, $player, $volume) = @_;
        $self->{soundChannels}->put($index, do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Channel'->new($player, $volume) });
        my $pending = $self->{pendingSoundPositions}->remove($index);
        if (defined($pending)) {
            $self->positionSound($index, $pending->[0], $pending->[1], $pending->[2]);
        }
}


sub trackMusic {
    my ($self, $index, $player, $volume) = @_;
        $self->{songVolumes}->put($player, $volume);
        $self->{musicChannels}->put($index, do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Channel'->new($player, $volume) });
}
{
    # Sound and music channels have separate identifiers and persist across scenes.
    package org::allbinary::game::canvas::Channel;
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
        $self->{player} = undef unless exists $self->{player};
        $self->{volume} = 0 unless exists $self->{volume};
        $self->{volumeFraction} = 0.0 unless exists $self->{volumeFraction};
        $self->{paused} = 0 unless exists $self->{paused};
        $self->{spatial} = 0 unless exists $self->{spatial};
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{z} = 0.0 unless exists $self->{z};
    }
    

    sub setVolume {
        my ($self, $volume) = @_;
            $self->{volume} = $volume;
            if (!($self->{spatial})) {
                $self->{jouter}->setPlaybackVolume($self->{player}, $volume);
                return;
            }
            my $dx = $self->{x} - $self->{jouter}->{listenerX};
            my $dy = $self->{y} - $self->{jouter}->{listenerY};
            my $dz = $self->{z} - $self->{jouter}->{listenerZ};
            my $distance = sqrt($dx * $dx + $dy * $dy + $dz * $dz);
            my $horizontal = 'Math'->hypot($dx, $dz);
            my $pan = ($horizontal == 0.0 ? 0 : do { my $jl = $dx; my $jr = $horizontal; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            my $level = do { my $jl = $volume * $self->{jouter}->{masterVolume} * $self->{jouter}->{soundShare}; my $jr = (10000.0 * java::lang::Object::jfmax(1, $distance)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $angle = ($pan + 1.0) * 3.141592653589793 / 4;
            $self->{player}->setVolume(int(java::lang::Object::jround_long($level * cos($angle))), int(java::lang::Object::jround_long($level * sin($angle))));
    }
    

    sub new {
        my ($class, $player, $volume) = @_;
        my $self = bless({}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{player} = $player;
            $self->{volume} = $volume;
        return $self;
    }
    }


use java::lang::Object ();
use java::util::HashMap ();
use java::util::HashSet ();
# lazy: use javax::microedition::media::Control ();
# lazy: use javax::microedition::media::control::RateControl ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use javax::microedition::media::Player ();
# lazy: use org::allbinary::media::audio::CompositeSound ();
use org::allbinary::media::audio::NoPlayer ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::audio::PlayerComposite ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ArrayUtil ();
# use java::util::function::Predicate ();
# lazy: use org::allbinary::game::canvas::GDExtensionSound ();

1;

