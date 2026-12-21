# Written by the release workflow of https://github.com/loopyreviews/quark from
# deploy/homebrew/quark.rb.in, for each release. A change made here is lost with the next one:
# change the template there.
class Quark < Formula
  desc "Queue jobs, run services and push images on a Quark cluster"
  homepage "https://github.com/loopyreviews/quark"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/loopyreviews/quark/releases/download/v0.2.0/quark-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "1cbebf14b4f51fefea35ffa005f44286d5c05d67d5750b8b28c03b7242a9beb2"
    end
    on_intel do
      url "https://github.com/loopyreviews/quark/releases/download/v0.2.0/quark-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2007a227ce3ff6b0fdcf46d12599d7331411a83d4a6735c0ccb184afe9c32477"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loopyreviews/quark/releases/download/v0.2.0/quark-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20a941bd2545350d21346d8cc1ad3b6ab5635aaea7c183f15f21dd25efbd6a4e"
    end
    on_intel do
      url "https://github.com/loopyreviews/quark/releases/download/v0.2.0/quark-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "531c53f20758b3e4cecf8ce45abd336479cbbc5416841308e888d71e9800b7ad"
    end
  end

  def install
    bin.install "quark"
    generate_completions_from_executable(bin/"quark", "completion")
  end

  test do
    assert_match "quark #{version}", shell_output("#{bin}/quark --version")
  end
end
