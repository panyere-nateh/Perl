use strict; 
use warnings;

package Person {
    use overload '""' => 'stringify'; # helps us turn our objects into strings

    # constructing
    sub new {
        my ($class, %args) = @_;
        my $self = {
            name => $args{name} // 'Unknown', # "unknown" is a default value of the name attribute
            age   => $args{age}   // 0,
        };
        return bless $self, $class;
    }

    # string output
    sub stringify {
        my ($self) = @_;

        return sprintf("%s is a %d year old", $self->{name}, $self->{age}); # "%s" = string (name), "%d" = digit (age)
    }

    # accessor methods
    sub getName {
        my ($self) = @_;
        return $self->{name}
    }

    sub setName {
        my ($self, $n) = @_;
        $self->{name} = $n;
    }

    sub getAge {
        my ($self) = @_;
        return $self->{age}; 
    }

    sub setAge {
        my ($self, $a) = @_;
        $self->{age} = $a;
    }

    sub celebrateBirthday {
        my ($self) = @_;
        $self->{age}++; 
    }
}

# end your class file with 1, to designate it as "true". 
1; 