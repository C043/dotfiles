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

  # pw-jack runs sfizz on PipeWire's JACK libs, so services.pipewire.jack stays off.
  piano = pkgs.writeShellScriptBin "piano" ''
    pw_link=${pkgs.pipewire}/bin/pw-link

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
      "${salamander}/Salamander Grand Piano V3.sfz" 2>&1 |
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
