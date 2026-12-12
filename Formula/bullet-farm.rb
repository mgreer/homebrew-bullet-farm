class BulletFarm < Formula
  desc "Turns Linear issues into reviewed pull requests with Claude Code, on your Mac"
  homepage "https://github.com/mgreer/bullet-farm"
  url "https://github.com/mgreer/bullet-farm/releases/download/v0.1.0/bullet-farm-0.1.0.tar.gz"
  sha256 "4b4904e632809e818cfa68c8c2cb81807c9dc32584030793606829ea86b41f9e"
  license "MIT"

  depends_on "gh"
  depends_on "git"
  depends_on "jq"
  depends_on :macos
  depends_on "uv"
  depends_on "yq"

  def install
    # The whole release folder is the engine ("BF_HOME"): scripts, prompt templates, migrations and the built page.
    libexec.install Dir["*"]
    # The command runs the engine through the opt path, which stays the same across upgrades. Installed jobs record
    # this path, so `brew cleanup` removing an old version must not leave them pointing at a deleted folder.
    (bin/"factory").write <<~SH
      #!/bin/bash
      exec "#{opt_libexec}/factory/bin/factory" "$@"
    SH
  end

  def caveats
    <<~EOS
      Set a project up in the browser (opens the dashboard's Setup tab):
        factory setup

      Claude Code is not installed by this formula. `factory doctor` checks it, with the Linear connector.

      After `brew upgrade bullet-farm`, the installed gate, dashboard and board sync keep running the previous
      scripts until you run:
        factory upgrade
      `factory doctor` reports the mismatch until then.

      Before `brew uninstall bullet-farm`, remove the launchd jobs (they run from #{opt_libexec}):
        #{opt_libexec}/scripts/install-watcher-gate.sh --uninstall --remove-shared-gate
        #{opt_libexec}/scripts/install-board-sync.sh --uninstall
        #{opt_libexec}/scripts/install-dashboard.sh --uninstall
      (In a release, each installer also needs --project <path to the project's repo>.)
      The guides write "$BF_HOME/..."; here BF_HOME is:
        export BF_HOME="#{opt_libexec}"
    EOS
  end

  test do
    assert_path_exists libexec/"RELEASE"
    assert_match version.to_s, (libexec/"VERSION").read
    assert_match "factory: the Bullet Farm command", shell_output("#{bin}/factory help")
  end
end
