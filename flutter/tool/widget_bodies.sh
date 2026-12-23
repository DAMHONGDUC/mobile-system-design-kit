#!/usr/bin/env bash
# Owner's rule: whatever returns a widget has a body with `return`, never `=>`. Usage: widget_bodies.sh <folder>...
set -u
KIT=$(cd "$(dirname "$0")/../packages" && pwd)
exec perl -e '
use strict; use warnings; use File::Find;
my ($kit, @roots) = @ARGV;
my (%own, %widget);
sub sources { my ($into, @in) = @_; find({ no_chdir => 1, wanted => sub {
  return unless /\.dart$/ && !/\.g\.dart$/ && !m{/(gen|build|\.dart_tool)/};
  open my $file, "<", $_ or die "$_: $!"; local $/; my $text = <$file>;
  $text =~ s{^(\s*)//.*$}{$1}mg; $into->{$_} = $text; } }, @in); }
my %all; sources(\%all, $kit, @roots); sources(\%own, @roots);
for my $text (values %all) { $widget{$1} = 1 while $text =~ /class (\w+)(?:<[^{]*?>)? extends \w*Widget\b/g; }
$widget{$_} = 1 for qw(Align Center Column Container DecoratedBox Expanded FittedBox Flexible GestureDetector Icon Image InkWell ListView Material Opacity Padding Positioned Row SafeArea Scaffold Semantics SizedBox Stack SvgPicture Text Transform Wrap);
my $names = join "|", sort keys %widget;
my $params = qr/\((?:[^()]|\((?:[^()]|\([^()]*\))*\))*\)/;
my $call = qr/(\((?:[^()]++|(?-1))*+\))/;
my $found = 0;
for my $path (sort keys %own) { my $text = $own{$path};
  while ($text =~ /\b(?:Widget|PreferredSizeWidget)\??\s+(?:get\s+\w+|\w+\s*$params)\s*=>|(?<![\w>])(?!\([^()]*\b(?:null|true|false|final)\b[^()]*\))$params\s*=>\s*(?:const\s+)?(?:$names)(?:\.(?!show|open|resolve|of\b)\w+|<[^()]*>)?($call)(?!\s*\.)/g) {
    my $line = 1 + (substr($text, 0, $+[0]) =~ tr/\n//); print "$path:$line\n"; $found++; } }
print "$found widget(s) returned with an arrow: write { return ...; }\n" if $found;
exit($found ? 1 : 0);' "$KIT" "$@"
