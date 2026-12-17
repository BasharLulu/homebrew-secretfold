# Homebrew formula for the Secretfold CLI. Rendered by scripts/release/homebrew.mjs into the
# tap repo (github.com/BasharLulu/homebrew-secretfold, Formula/secretfold.rb).
#   brew install basharlulu/secretfold/secretfold
class Secretfold < Formula
  desc "Encrypted vault for API keys, tokens and .env secrets"
  homepage "https://secretfold.com"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://secretfold.com/download/v0.4.0/secretfold-aarch64-apple-darwin.tar.gz"
      sha256 "1c484b42bf45fd567305af2a10dce07f844186541f77cbfb842ceecb38823b19"
    end
    on_intel do
      url "https://secretfold.com/download/v0.4.0/secretfold-x86_64-apple-darwin.tar.gz"
      sha256 "42d33712e6bc4ba347ecab349f4beee359e500a5c270a3a51fe51785c387c43f"
    end
  end

  on_linux do
    on_arm do
      url "https://secretfold.com/download/v0.4.0/secretfold-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e33ac300b69ccd3009472a6a943784460ad8bf5e565fa374b3dd2157ca27366d"
    end
    on_intel do
      url "https://secretfold.com/download/v0.4.0/secretfold-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae7549c827f46277815ece5665ddd0f14bcceea4e5e49fb18fbb4e682a661cf4"
    end
  end

  def install
    if File.exist?("SecretfoldCLI.app/Contents/MacOS/secretfold")
      libexec.install "SecretfoldCLI.app"
      bin.install_symlink libexec/"SecretfoldCLI.app/Contents/MacOS/secretfold" => "secretfold"
    else
      bin.install "secretfold"
    end
    generate_completions_from_executable(bin/"secretfold", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretfold --version")
  end
end
