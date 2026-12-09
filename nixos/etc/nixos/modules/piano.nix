{ pkgs, ... }:

let
  # Salamander Grand Piano V3 (Yamaha C5), CC-BY-3.0, by Alexander Holm.
  salamander = pkgs.fetchFromGitHub {
    name = "salamander-grand-piano";
    owner = "sfzinstruments";
    repo = "SalamanderGrandPiano";
    rev = "3382bf9496bba2486f5ab0de55a264d1dfc38404";
    hash = "sha256-PpTh8QPHgtU6JGYKZkbBrIhlQMg+ykJBGlOzge9Qfl8=";
  };

  # jRhodes3d: 1977 Rhodes Mark I Stage 73, samples CC-BY-4.0, by Jeff Learman.
  rhodes = pkgs.fetchFromGitHub {
    name = "jrhodes3d";
    owner = "jlearman";
    repo = "jRhodes3d";
    rev = "4508215a0ec6613a2af19d6f4dc7b329e0e7bba0";
    hash = "sha256-8WH1eP/HcH/EbvjcyTWR4ze4WcD8AUh9D0LcLHdgzyU=";
  };

  # The sounds below use sfizz's built-in oscillators, so no samples to download.
  # Velocity maps linearly from 10% to 100% gain (the SFZ default curve is
  # quadratic, which leaves soft notes nearly silent).
  velocity = ''
    amp_velcurve_1=0.1
    amp_velcurve_127=1
  '';

  # Detuned saw: 3 unison voices through a low-pass that opens with velocity, then
  # both filter and volume fade out like a plucked string while the key is held.
  synth = pkgs.writeText "synth.sfz" ''
    <global>
    sample=*saw
    oscillator_multi=3
    oscillator_detune=12
    volume=-6
    ${velocity}
    ampeg_attack=0.005
    ampeg_decay=4
    ampeg_sustain=0
    ampeg_release=0.4
    fil_type=lpf_2p
    cutoff=900
    resonance=6
    fil_veltrack=2400
    fileg_depth=2400
    fileg_attack=0.005
    fileg_decay=1.5
    fileg_sustain=0
    fileg_release=0.4
    <region>
  '';

  # 16-bit console lead: square wave with delayed vibrato, fading while held.
  chiptune = pkgs.writeText "chiptune.sfz" ''
    <global>
    sample=*square
    volume=-14
    ${velocity}
    ampeg_attack=0.002
    ampeg_decay=4
    ampeg_sustain=0
    ampeg_release=0.05
    pitchlfo_freq=6
    pitchlfo_depth=20
    pitchlfo_delay=0.3
    pitchlfo_fade=0.2
    <region>
  '';

  # Drawbar-style organ: sine partials at 16', 8', 4', 2 2/3' and 2'. Like a real
  # organ it ignores velocity and sustains while held. A region's volume replaces
  # the global one, so each partial sets its own.
  organ = pkgs.writeText "organ.sfz" ''
    <global>
    sample=*sine
    amp_veltrack=0
    ampeg_attack=0.005
    ampeg_release=0.08
    <region> transpose=-12 volume=-18
    <region>               volume=-18
    <region> transpose=12  volume=-21
    <region> transpose=19  volume=-26
    <region> transpose=24  volume=-27
  '';

  # Bell: sine partials at the inharmonic ratios of a struck bar (1, 2.76, 5.40,
  # 8.93) plus a hum an octave down and an octave partial. Higher partials die
  # sooner and need a harder strike, so soft notes are mellow and hard ones ring.
  bells = pkgs.writeText "bells.sfz" ''
    <global>
    sample=*sine
    ${velocity}
    ampeg_attack=0.001
    ampeg_sustain=0
    <region> transpose=-12        volume=-24 ampeg_decay=8   ampeg_release=8
    <region>                      volume=-14 ampeg_decay=6   ampeg_release=6
    <region> transpose=12         volume=-22 ampeg_decay=4   ampeg_release=4
    <region> transpose=17 tune=58 volume=-18 ampeg_decay=3   ampeg_release=3   amp_velcurve_1=0.02
    <region> transpose=29 tune=20 volume=-24 ampeg_decay=1.2 ampeg_release=1.2 amp_velcurve_1=0.01
    <region> transpose=37 tune=90 volume=-30 ampeg_decay=0.5 ampeg_release=0.5 amp_velcurve_1=0.01
  '';

  # Kalimba: a decaying sine, the tine's short metallic overtone (~6.3x) and a
  # click of filtered noise. Release matches decay, so letting go doesn't mute it.
  kalimba = pkgs.writeText "kalimba.sfz" ''
    <global>
    ${velocity}
    ampeg_attack=0.001
    ampeg_sustain=0
    <region> sample=*sine                      volume=-12 ampeg_decay=2.5   ampeg_release=2.5
    <region> sample=*sine transpose=31 tune=80 volume=-10 ampeg_decay=0.3   ampeg_release=0.3 amp_velcurve_1=0.02
    <region> sample=*noise fil_type=bpf_2p cutoff=2500 resonance=3 volume=-30 ampeg_decay=0.015 ampeg_release=0.015
  '';

  # Theremin: low-passed triangle (almost a sine) with a soft attack and delayed
  # vibrato. Polyphonic, unlike the real (monophonic) instrument.
  theremin = pkgs.writeText "theremin.sfz" ''
    <global>
    sample=*triangle
    volume=-12
    amp_velcurve_1=0.4
    amp_velcurve_127=1
    ampeg_attack=0.08
    ampeg_release=0.3
    fil_type=lpf_2p
    cutoff=600
    fil_keytrack=100
    pitchlfo_freq=5.5
    pitchlfo_depth=25
    pitchlfo_delay=0.15
    pitchlfo_fade=0.4
    <region>
  '';

  # Ocarina: nearly pure sine with faint 2nd and 3rd harmonics and a gentle
  # delayed vibrato.
  ocarina = pkgs.writeText "ocarina.sfz" ''
    <global>
    ${velocity}
    ampeg_attack=0.04
    ampeg_release=0.12
    pitchlfo_freq=5
    pitchlfo_depth=12
    pitchlfo_delay=0.3
    pitchlfo_fade=0.4
    <region> sample=*sine              volume=-13
    <region> sample=*sine transpose=12 volume=-35
    <region> sample=*sine transpose=19 volume=-39
  '';

  # Tibetan singing bowl: inharmonic bowl modes (1, 2.71, 5.12, 8.18), each split
  # into two sines a few cents apart, so they beat slowly while ringing ~15 s.
  tibetanBell = pkgs.writeText "tibetan-bell.sfz" ''
    <global>
    sample=*sine
    ${velocity}
    ampeg_attack=0.003
    ampeg_sustain=0
    <region>                      volume=-19 ampeg_decay=20  ampeg_release=20
    <region> tune=4               volume=-19 ampeg_decay=20  ampeg_release=20
    <region> transpose=17 tune=26 volume=-24 ampeg_decay=12  ampeg_release=12
    <region> transpose=17 tune=30 volume=-24 ampeg_decay=12  ampeg_release=12
    <region> transpose=28 tune=27 volume=-30 ampeg_decay=6   ampeg_release=6   amp_velcurve_1=0.02
    <region> transpose=28 tune=32 volume=-30 ampeg_decay=6   ampeg_release=6   amp_velcurve_1=0.02
    <region> transpose=36 tune=39 volume=-36 ampeg_decay=2.5 ampeg_release=2.5 amp_velcurve_1=0.01
  '';

  # Lo-fi piano: the Salamander made into a muffled felt piano (dark low-pass that
  # opens slightly on high notes, softened attack) in a dark room reverb.
  # Pitch wobble was dropped: sfizz LFOs run per note, so chords drift apart
  # instead of wobbling together like tape. The sfz includes Data/ and loads
  # Samples/ relative to itself, so both are linked next to the edited copy.
  lofiOpcodes = pkgs.writeText "lofi-opcodes" ''
    fil_type=lpf_2p
    cutoff=800
    fil_keytrack=30
    ampeg_attack=0.008
  '';
  lofiEffects = pkgs.writeText "lofi-effects" ''

    <effect>
    type=fverb
    reverb_type=large_room
    reverb_input=100
    reverb_size=50
    reverb_predelay=10
    reverb_tone=30
    reverb_damp=60
    reverb_dry=100
    reverb_wet=30
  '';
  lofiPiano = pkgs.runCommand "lofi-piano" { } ''
    mkdir $out
    ln -s ${salamander}/Data ${salamander}/Samples $out/
    sed '/^<global>$/r ${lofiOpcodes}' "${salamander}/Salamander Grand Piano V3.sfz" > $out/lofi-piano.sfz
    cat ${lofiEffects} >> $out/lofi-piano.sfz
  '';

  # Dungeon synth: 90s-style patches in a large hall. Each patch's opcodes are a
  # <group> so --dungeon can layer both on every key under a single reverb.
  # sfizz plays silence with oscillator_multi=2 (it's for ring/FM modes), so the
  # horn uses 3 voices.
  dungeonHall = ''
    <effect>
    type=fverb
    reverb_type=large_hall
    reverb_input=100
    reverb_size=90
    reverb_predelay=30
    reverb_tone=40
    reverb_damp=50
    reverb_dry=100
    reverb_wet=45
  '';
  # String pad: 5 detuned saws, slow swell and release, late gentle vibrato.
  dungeonStringsGroup = ''
    <group>
    sample=*saw
    oscillator_multi=5
    oscillator_detune=18
    volume=-12
    amp_velcurve_1=0.3
    amp_velcurve_127=1
    ampeg_attack=0.7
    ampeg_release=1.5
    fil_type=lpf_2p
    cutoff=1400
    fil_keytrack=40
    fil_veltrack=1200
    resonance=1
    pitchlfo_freq=4.5
    pitchlfo_depth=6
    pitchlfo_delay=0.6
    pitchlfo_fade=1
    <region>
  '';
  # Dark horn: saws behind a low-pass that swells open on each note, brighter
  # when played harder, with a delayed vibrato.
  dungeonHornGroup = ''
    <group>
    sample=*saw
    oscillator_multi=3
    oscillator_detune=6
    volume=-8
    amp_velcurve_1=0.15
    amp_velcurve_127=1
    ampeg_attack=0.12
    ampeg_release=0.5
    fil_type=lpf_2p
    cutoff=350
    fil_keytrack=60
    fil_veltrack=1800
    resonance=2
    fileg_depth=1800
    fileg_attack=0.25
    fileg_decay=0.8
    fileg_sustain=45
    fileg_release=0.5
    pitchlfo_freq=5
    pitchlfo_depth=10
    pitchlfo_delay=0.5
    pitchlfo_fade=0.6
    <region>
  '';
  dungeonStrings = pkgs.writeText "dungeon-strings.sfz" (dungeonStringsGroup + dungeonHall);
  dungeonHorn = pkgs.writeText "dungeon-horn.sfz" (dungeonHornGroup + dungeonHall);
  dungeon = pkgs.writeText "dungeon.sfz" (dungeonStringsGroup + dungeonHornGroup + dungeonHall);

  # pw-jack runs sfizz on PipeWire's JACK libs, so services.pipewire.jack stays off.
  piano = pkgs.writeShellScriptBin "piano" ''
    pw_link=${pkgs.pipewire}/bin/pw-link

    usage() {
      echo "usage: piano [SOUND]"
      echo "sounds:"
      echo "  --piano            Salamander Grand Piano (default)"
      echo "  --rhodes           Rhodes Mark I electric piano (mod wheel: stereo width)"
      echo "  --synth            detuned saw synth"
      echo "  --chiptune         16-bit square lead"
      echo "  --organ            drawbar organ (sustains while held)"
      echo "  --bells            bells"
      echo "  --kalimba          kalimba"
      echo "  --theremin         theremin"
      echo "  --ocarina          ocarina"
      echo "  --lofi             lo-fi felt piano"
      echo "  --tibetan-bell     Tibetan singing bowl"
      echo "  --dungeon          dungeon synth: strings and horn layered"
      echo "  --dungeon-strings  dungeon synth string pad"
      echo "  --dungeon-horn     dungeon synth horn"
    }

    case "''${1:---piano}" in
      --piano) sfz="${salamander}/Salamander Grand Piano V3.sfz" ;;
      --rhodes) sfz="${rhodes}/jRhodes3d-st.sfz" ;;
      --synth) sfz="${synth}" ;;
      --chiptune) sfz="${chiptune}" ;;
      --organ) sfz="${organ}" ;;
      --bells) sfz="${bells}" ;;
      --kalimba) sfz="${kalimba}" ;;
      --theremin) sfz="${theremin}" ;;
      --ocarina) sfz="${ocarina}" ;;
      --lofi) sfz="${lofiPiano}/lofi-piano.sfz" ;;
      --tibetan-bell) sfz="${tibetanBell}" ;;
      --dungeon) sfz="${dungeon}" ;;
      --dungeon-strings) sfz="${dungeonStrings}" ;;
      --dungeon-horn) sfz="${dungeonHorn}" ;;
      -h | --help) usage; exit 0 ;;
      *) usage >&2; exit 1 ;;
    esac

    connect_keyboard() {
      keyboard=$("$pw_link" -o | grep -m1 'Keystation.*(USB MIDI)')
      if [ -n "$keyboard" ]; then
        "$pw_link" "$keyboard" piano:input
        echo "piano: ready"
        # Feed the "Mic + Piano" source too (audio.nix); its input follows the mic's channels.
        for out in piano:output_1 piano:output_2; do
          "$pw_link" -i | grep '^discord-mix-in:' | while IFS= read -r in; do
            "$pw_link" "$out" "$in"
          done
        done
        # And the "Piano" source (audio.nix), left/right into its stereo input.
        "$pw_link" piano:output_1 piano-only-in:input_FL
        "$pw_link" piano:output_2 piano-only-in:input_FR
      else
        echo "piano: Keystation not found, connect it and restart" >&2
      fi
    }

    # sfizz only exits once stdin closes, so Ctrl+C has to kill its stdin as well.
    ${pkgs.coreutils}/bin/sleep infinity |
      ${pkgs.coreutils}/bin/stdbuf -oL ${pkgs.pipewire.jack}/bin/pw-jack ${pkgs.sfizz}/bin/sfizz_jack \
      --client_name piano \
      --jack_autoconnect=true \
      --num_voices 128 \
      "$sfz" 2>&1 |
      while IFS= read -r line; do
        case "$line" in
          # A note arriving mid-load trips an assert in sfizz, so link only after it.
          "Instrument loaded:"*) connect_keyboard ;;
          # Printed for every note when the loader threads can't get realtime priority.
          *"Cannot set current thread scheduling"*) ;;
          *) printf '%s\n' "$line" ;;
        esac
      done
  '';
in
{
  environment.systemPackages = [ piano ];
}
