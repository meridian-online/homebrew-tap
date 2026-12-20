cask "brightfield" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "4d4ad88d1231657929760bc03f7e7e0a53ecdce3d89e3a7f1188a9c97edf67f9",
         intel: "3ebe50cebc13164225a71c491399053aea7af7a578a882e62ff7aeeafb317079"

  url "https://github.com/meridian-online/brightfield/releases/download/v#{version}/brightfield-v#{version}-#{arch}-apple-darwin.dmg"
  name "Brightfield"
  desc "Grammar-of-graphics renderer for Meridian data"
  homepage "https://meridian.online/brightfield"

  # The releases feed lists every release, pre-release or full. Releases
  # before 0.1.9 were pre-releases, which the GitHub strategies skip.
  livecheck do
    url "https://github.com/meridian-online/brightfield/releases.atom"
    strategy :page_match
    regex(%r{/releases/tag/v?(\d+(?:\.\d+)+)["<]}i)
  end

  depends_on :macos

  app "Brightfield.app"
  binary "brightfield.wrapper.sh", target: "brightfield"

  preflight_steps do
    run "/bin/sh", args: ["-c", <<~SH]
      prefixes="/opt/homebrew /usr/local"
      [ -n "${HOMEBREW_PREFIX:-}" ] && prefixes="$HOMEBREW_PREFIX $prefixes"
      for prefix in $prefixes; do
        link="$prefix/bin/brightfield"
        case "$(readlink "$link" 2>/dev/null)" in
          */Cellar/brightfield/*)
            echo "The brightfield formula is still installed, and it owns $link." >&2
            echo "Remove it first:  brew uninstall --formula brightfield" >&2
            exit 1 ;;
        esac
      done
    SH
    write_file "brightfield.wrapper.sh", <<~SH
      #!/bin/sh
      exec '{{appdir}}/Brightfield.app/Contents/MacOS/brightfield' "$@"
    SH
    set_permissions "brightfield.wrapper.sh", "0755"
  end

  # The full edition's identifier is online.meridian.brightfield.direct.
  # Releases up to 0.1.9 used online.meridian.brightfield, whose files an
  # upgraded install still holds. FineType's cache keeps the older name.
  zap trash: [
    "~/Library/Application Support/online.meridian.brightfield",
    "~/Library/Application Support/online.meridian.brightfield.direct",
    "~/Library/Caches/online.meridian.brightfield",
    "~/Library/Caches/online.meridian.brightfield.direct",
    "~/Library/Preferences/online.meridian.brightfield.direct.plist",
    "~/Library/Preferences/online.meridian.brightfield.plist",
    "~/Library/Saved Application State/online.meridian.brightfield.direct.savedState",
    "~/Library/Saved Application State/online.meridian.brightfield.savedState",
  ]
end
