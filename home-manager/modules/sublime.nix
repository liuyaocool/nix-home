{ pkgs, lib, config, ... }:
{
    home.activation.installSublime =
        lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            if [ ! -d "$HOME/soft/sublime_text" ]; then
                echo "====== Installing Sublime Text ======"

                tmpdir=$(mktemp -d)

                cat ${../soft/sublime_text_4134.aa} \
                    ${../soft/sublime_text_4134.ab} \
                    > "$tmpdir/sublime.zip"

                mkdir -p "$HOME/soft"

                ${pkgs.unzip}/bin/unzip \
                    "$tmpdir/sublime.zip" \
                    -d "$HOME/soft"

                rm -rf "$tmpdir"

                echo "====== Installing Sublime Text Finished ======"
            else
                echo "====== Sublime exists, skip ======"
            fi
        '';

    xdg.desktopEntries.sublime-text = {
        name = "Sublime Text";
        genericName = "Text Editor";
        comment = "Sublime text editor";
        exec = "${config.home.homeDirectory}/soft/sublime_text/sublime_text %F";
        icon = "${config.home.homeDirectory}/soft/sublime_text/Icon/128x128/sublime-text.png";
        terminal = false;
        startupNotify = true;
        categories = [
            "Development"
            "TextEditor"
        ];
        mimeType = [
            "text/plain"
        ];
        settings = {
            StartupWMClass = "sublime_text";
        };
    };
}