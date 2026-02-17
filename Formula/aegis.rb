class Aegis < Formula
  desc "Zero-trust runtime for AI agents with per-file observability and Cedar policy enforcement"
  homepage "https://github.com/markm39/aegis"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/markm39/aegis/releases/download/v#{version}/aegis-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7fb417f9e1a87b4bc67bbe34febebcc7145de65fd7f0d063f2ba910002bd6cdc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markm39/aegis/releases/download/v#{version}/aegis-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d0e5914725b4b35dea165c22d614c0b2533c44fd4c753414def4abc0e24bf1be"
    end
  end

  def install
    bin.install "aegis"

    generate_completions_from_executable(bin/"aegis", "completions")

    man_output = Utils.safe_popen_read(bin/"aegis", "manpage")
    (man1/"aegis.1").write(man_output)
  end

  def post_install
    system bin/"aegis", "setup"
  end

  def caveats
    <<~EOS
      To get started:
        aegis init            # interactive setup wizard
        aegis wrap -- claude  # observe any command
        aegis pilot -- claude # supervise with auto-approval

      Shell completions have been installed. Restart your terminal to activate them.
    EOS
  end

  test do
    assert_match "aegis", shell_output("#{bin}/aegis --version")
  end
end
