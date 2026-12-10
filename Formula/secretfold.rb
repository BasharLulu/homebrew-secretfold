# Homebrew formula for the Secretfold CLI. Rendered by scripts/release/homebrew.mjs into the
# tap repo (github.com/BasharLulu/homebrew-secretfold, Formula/secretfold.rb).
#   brew install basharlulu/secretfold/secretfold
class Secretfold < Formula
  desc "Encrypted vault for API keys, tokens and .env secrets"
  homepage "https://secretfold.com"
  version "0.3.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://secretfold.com/download/v0.3.5/secretfold-aarch64-apple-darwin.tar.gz"
      sha256 "7c6734ccad4ffe3bfb36fc74160da062e7f9068bb3e9c9acfbd24b833cc24162"
    end
    on_intel do
      url "https://secretfold.com/download/v0.3.5/secretfold-x86_64-apple-darwin.tar.gz"
      sha256 "f416d5c8df7a2f9c406dd8627245d0ed41a6d98f03aafab8a8a2408204106f0e"
    end
  end

  on_linux do
    on_arm do
      url "https://secretfold.com/download/v0.3.5/secretfold-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cdc309148b7cd5aabe944da89a49267688349055e9c91a988c91047435a4c01"
    end
    on_intel do
      url "https://secretfold.com/download/v0.3.5/secretfold-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f4bb7527e4a41bb63eb7babfe2109cc4c3fe552075d4af7eb5ed06de7f8b023"
    end
  end

  def install
    bin.install "secretfold"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretfold --version")
  end
end
