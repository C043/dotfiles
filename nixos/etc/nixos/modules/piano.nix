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

  # Sample libraries from github.com/sfzinstruments (licence/credit per line).
  sfzLib = repo: rev: hash: pkgs.fetchFromGitHub {
    name = repo;
    owner = "sfzinstruments";
    inherit repo rev hash;
  };
  libs = {
    cithara = sfzLib "cithara-barbarica" "a47c10dc4a26538a8a56d31d3436488138292ca2" "sha256-sidghLvMpmy4EZ34G8adnLE7bbW6TH/9KTsLmU82eoU="; # 10-string medieval lyre, CC0
    orgueEglise = sfzLib "OrgueEglise" "cd027185ed418b6c38783420da4648fad34947ce" "sha256-rX7CvwJRjadBFqmWLZG1CfZGZpmHH4wHdXjScmI5Xkk="; # church organ, converted by S. Christian Collins
    krumhorn = sfzLib "Krumhorn" "c708d3d07e84e435ca9f2daa5d98fa1dbfcecd74" "sha256-DKXqo4PP0xnaYcneOjRjI6MoP+STkkJIlO44VUdFWBs="; # krumhorn sampled from an Ensoniq EPS, converted by S. Christian Collins
    gtown = sfzLib "GTownChurchSamplingProject" "6a1454ad43c24a91b1a55ae053dd8b0e148969e4" "sha256-oMSGoVnTIshME9gNIRqowL7voIDIqWc0pyEedTWTAi4="; # G-Town Church Sampling Project by Tobias Marberger, CC Sampling Plus 1.0
    zither = sfzLib "hungarian_zither" "973d9445ba890661a4f4cd8e417d36134fb5f337" "sha256-QqvjQ/L3k7Ed1hb5e5arYxP/+wN7v6xoRf4YxrxMYE4="; # Hungarian zither in G, CC0
    erhu = sfzLib "aliexpress-erhu" "6615047b2fd06126877483e97b8bb4af9d00b080" "sha256-++TlGj3HLxmwFLbQ1jet8VDJ1uCxEuy44GX7iitORaM="; # erhu, CC0
    ePianos = sfzLib "GregSullivan.E-Pianos" "8c3e581acda3594b553948ff0222d4f84a698376" "sha256-tpPNz1ev6AcoTfPMGbfTTTu2wbp6OG1m0f6pCJi9KAM="; # Greg Sullivan's Wurlitzer EP200, Pianet T and CP80, CC-BY-3.0
    osiris = sfzLib "Osiris_Piano" "18c6afccb60cff458edbf7c394571783e074e1e9" "sha256-qtvajJLYe8Jwcu27WjepKhbZkgmVgRph3UL0bSmSm4g="; # Osiris Piano by Versilian Studios and Karoryfer, CC0
    scaryPiano = sfzLib "karoryfer.scarypiano" "46305e8cb71239bfa861fbe8487dd12b8d8de40c" "sha256-LDKzHo81o4REHLAbez+B3C7dWKGUg8GHMTyEKGXwjtU="; # Karoryfer Scarypiano, CC0
    steelDrum = sfzLib "jlearman.SteelDrum" "dc15a36ad69a43b0d240fcbd0cc78fbc61b2b47e" "sha256-ReKlaYaj/DNP13ke1l5xBr18owyza9QCCRjK04b/NZc="; # jSteelDrum by Jeff Learman, public domain (Unlicense)
    marimba = sfzLib "Terkelsen.Marimba" "473e8dc5df1d8cafe3cde8d934e5be40f72e1d1e" "sha256-6n5DQ+EzDsfTh9hQyivGVNpD+YEGygQ/CcfMJJ9WXe8="; # Terkelsen's Marimba, converted by S. Christian Collins
    cello = sfzLib "karoryfer-bigcat.cello" "6fd75fbfc1dbb3109bf26220ba1adea46188a18b" "sha256-AvrpoMLofTMHc3p4hkOsDUL8mzPwafJ0qIRxKgQ//Mc="; # Karoryfer x bigcat cello, CC0
    sax = sfzLib "MTG.SoloSax" "b494d256549b3d088fdec176ce82867f8a1f58b2" "sha256-nJi75mA/GBoUqBXMUwvOJQXhVPA1G3ElEPa/dtPd2KI="; # MTG solo saxophones, CC-BY-4.0
    flute = sfzLib "Ixox.Flute" "0cc54468bb0d2d9b32921958585caad65ba8df21" "sha256-aftQWu4X88x8yCJxWOa8g5mqfYzmZqr3C6T9dETJsPo="; # Ixox flute by Xavier Hosxe, CC-BY-4.0
    warTuba = sfzLib "karoryfer.war-tuba" "5b62dd6ef6b00281bb734769e44a63f5e013018a" "sha256-xuA6X6zyeJVNLcv9qEvP0CyC2PiIiIKpNs8wxPKthdg="; # Karoryfer War Tuba, CC0
    virtuosityDrums = sfzLib "virtuosity_drums" "9f04cf9a734527edfbb0a4eee1f674e45bbf71bc" "sha256-F7PtbG+gn4PvPH/BwUTgkto+5ex2HB6B4ZTGTAYEO4M="; # Virtuosity Drums jazz kit, CC0
    nakedDrums = sfzLib "WilkinsonAudio.NakedDrums" "407732a548606ac715ad8f3fbac63d9f4df77c0d" "sha256-BlNgTuU9LhkqkW+gLz5i206DWW+HTimwZ54+U1MiRwE="; # Wilkinson Audio Naked Drums, CC-BY-4.0
    retroDrums = sfzLib "TicTokMen.RetroDrums1" "0d1ba0a79f7616b302deb762f7390ba3c3cd1662" "sha256-sFBs2KNZ3l8XceI+C6/Q4x1vczO6n9ucF9zdIzia03Y="; # Tic Tok Men retro drum machines, converted by S. Christian Collins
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
      echo "usage: piano [--volume PERCENT] [SOUND]"
      echo "  --volume PERCENT   loudness, as in pavucontrol (100 = unchanged, e.g. 150)."
      echo "                     Without it the last volume is kept. Live: the \"Piano\""
      echo "                     stream in pavucontrol's Playback tab."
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
      echo "  --cithara          medieval lyre (E3-C5)"
      echo "  --church-organ     church organ, full stops"
      echo "  --krumhorn         krumhorn"
      echo "  --zither           Hungarian zither strums (G2-C5)"
      echo "  --erhu             erhu (D3-A4)"
      echo "  --glass-harmonica  glass harmonica (C4-G#5)"
      echo "  --toy-glockenspiel toy glockenspiel"
      echo "  --wood-pipe        wooden pipe"
      echo "  --waterbowl        water bowl (C3 up)"
      echo "  --mandolin         mandolin (C3 up)"
      echo "  --wurlitzer        Wurlitzer EP200 electric piano"
      echo "  --pianet           Hohner Pianet T"
      echo "  --cp80             Yamaha CP80 electric grand"
      echo "  --osiris           Osiris piano"
      echo "  --scary-piano      scary piano"
      echo "  --steel-drum       steel drum (F#3-F#6)"
      echo "  --marimba          marimba"
      echo "  --cello            cello, bowed"
      echo "  --cello-pizz       cello, pizzicato"
      echo "  --sax-soprano      soprano sax (C4 up)"
      echo "  --sax-alto         alto sax (C#3-A5)"
      echo "  --sax-tenor        tenor sax"
      echo "  --sax-baritone     baritone sax (C2-A4)"
      echo "  --flute            flute (C4-C7)"
      echo "  --war-tuba         war tuba (D#1-E4)"
      echo "  --drums            acoustic jazz kit, GM layout (C2 kick, D2 snare...)"
      echo "  --naked-drums      acoustic rock kit, GM layout"
      echo "  --retro-drums      retro drum machines, one per octave"
    }

    volume=
    sound=--piano
    while [ $# -gt 0 ]; do
      case "$1" in
        -h | --help) usage; exit 0 ;;
        --volume) [ $# -ge 2 ] || { usage >&2; exit 1; }; volume=$2; shift 2 ;;
        --volume=*) volume=''${1#--volume=}; shift ;;
        *) sound=$1; shift ;;
      esac
    done
    case "$volume" in
      *[!0-9]*) echo "piano: --volume takes a whole percentage, e.g. 150" >&2; exit 1 ;;
    esac

    case "$sound" in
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
      --cithara) sfz="${libs.cithara}/Programs/02-cithara_barbarica_finger.sfz" ;;
      --church-organ) sfz="${libs.orgueEglise}/Orgue Eglise Full.sfz" ;;
      --krumhorn) sfz="${libs.krumhorn}/Krumhorn.sfz" ;;
      --zither) sfz="${libs.zither}/Programs/hungarian_zither.sfz" ;;
      --erhu) sfz="${libs.erhu}/Programs/02-erhu_long.sfz" ;;
      --glass-harmonica) sfz="${libs.gtown}/G-Town Church Sampling Project/Fake_Glass_Harmonica.sfz" ;;
      --toy-glockenspiel) sfz="${libs.gtown}/G-Town Church Sampling Project/Toy_Glockenspiel.sfz" ;;
      --wood-pipe) sfz="${libs.gtown}/G-Town Church Sampling Project/Wood_Pipe.sfz" ;;
      --waterbowl) sfz="${libs.gtown}/G-Town Church Sampling Project/Waterbowl.sfz" ;;
      --mandolin) sfz="${libs.gtown}/G-Town Church Sampling Project/Mandolin.sfz" ;;
      --wurlitzer) sfz="${libs.ePianos}/Wurlitzer EP200/Wurlitzer EP200.sfz" ;;
      --pianet) sfz="${libs.ePianos}/Pianet T/Pianet T.sfz" ;;
      --cp80) sfz="${libs.ePianos}/CP80/CP80.sfz" ;;
      --osiris) sfz="${libs.osiris}/Programs/01-natural.sfz" ;;
      --scary-piano) sfz="${libs.scaryPiano}/Programs/Scarypiano.sfz" ;;
      --steel-drum) sfz="${libs.steelDrum}/jSteelDrum.sfz" ;;
      --marimba) sfz="${libs.marimba}/Terkelsen's Marimba - xfade.sfz" ;;
      --cello) sfz="${libs.cello}/Programs/01- Bowed (velocity layer).sfz" ;;
      --cello-pizz) sfz="${libs.cello}/Programs/03- Plucked.sfz" ;;
      --sax-soprano) sfz="${libs.sax}/MTG Solo Saxophones/MTG Soprano Sax.sfz" ;;
      --sax-alto) sfz="${libs.sax}/MTG Solo Saxophones/MTG Alto Sax.sfz" ;;
      --sax-tenor) sfz="${libs.sax}/MTG Solo Saxophones/MTG Tenor Sax.sfz" ;;
      --sax-baritone) sfz="${libs.sax}/MTG Solo Saxophones/MTG Baritone Sax.sfz" ;;
      --flute) sfz="${libs.flute}/Ixox Flute.sfz" ;;
      --war-tuba) sfz="${libs.warTuba}/Programs/2-solo-poly.sfz" ;;
      --drums) sfz="${libs.virtuosityDrums}/Programs/02-full-kit.sfz" ;;
      --naked-drums) sfz="${libs.nakedDrums}/Wilkinson Audio/Naked Drums/User/Naked Drums GM.sfz" ;;
      --retro-drums) sfz="${libs.retroDrums}/Tic Tok Men RetroDrums 1.sfz" ;;
      *) usage >&2; exit 1 ;;
    esac

    # sfizz has no gain setting and PipeWire can't set a JACK client's volume, so its
    # sound goes through a loopback stream: "Piano" in pavucontrol, where it can go
    # above 100%. Everything after it (speakers, Discord, Pianote) gets that volume.
    ${pkgs.pipewire}/bin/pw-loopback \
      --name piano-volume \
      --capture-props="node.name=piano-in node.autoconnect=false" \
      --playback-props="node.name=piano-out node.description=Piano media.name=Piano" &
    loopback=$!
    trap 'kill "$loopback" 2>/dev/null' EXIT
    trap 'exit 130' INT TERM HUP

    connect_audio() {
      for _ in $(${pkgs.coreutils}/bin/seq 50); do
        "$pw_link" -i | grep -q '^piano-in:input_FR$' && break
        ${pkgs.coreutils}/bin/sleep 0.1
      done
      "$pw_link" piano:output_1 piano-in:input_FL
      "$pw_link" piano:output_2 piano-in:input_FR
      if [ -n "$volume" ]; then
        # pavucontrol's percentage is cubic: 150% is 1.5^3 = 3.375x amplitude.
        gain=$(${pkgs.gawk}/bin/awk -v p="$volume" 'BEGIN { printf "%.4f", (p / 100) ^ 3 }')
        ${pkgs.pipewire}/bin/pw-cli set-param piano-out Props \
          "{ channelVolumes: [ $gain, $gain ] }" >/dev/null
      fi
      # Feed the "Mic + Piano" source too (audio.nix); its input follows the mic's channels.
      for out in piano-out:output_FL piano-out:output_FR; do
        "$pw_link" -i | grep '^discord-mix-in:' | while IFS= read -r in; do
          "$pw_link" "$out" "$in"
        done
      done
      # And the "Piano" source (audio.nix), left/right into its stereo input.
      "$pw_link" piano-out:output_FL piano-only-in:input_FL
      "$pw_link" piano-out:output_FR piano-only-in:input_FR
    }

    connect_keyboard() {
      keyboard=$("$pw_link" -o | grep -m1 'Keystation.*(USB MIDI)')
      if [ -n "$keyboard" ]; then
        "$pw_link" "$keyboard" piano:input
        echo "piano: ready"
      else
        echo "piano: Keystation not found, connect it and restart" >&2
      fi
    }

    # sfizz only exits once stdin closes, so Ctrl+C has to kill its stdin as well.
    ${pkgs.coreutils}/bin/sleep infinity |
      ${pkgs.coreutils}/bin/stdbuf -oL ${pkgs.pipewire.jack}/bin/pw-jack ${pkgs.sfizz}/bin/sfizz_jack \
      --client_name piano \
      --num_voices 128 \
      "$sfz" 2>&1 |
      while IFS= read -r line; do
        case "$line" in
          # A note arriving mid-load trips an assert in sfizz, so link only after it.
          "Instrument loaded:"*) connect_audio; connect_keyboard ;;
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
