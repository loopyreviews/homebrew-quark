# Written by the release workflow of https://github.com/breezyindustries/quark from
# deploy/homebrew/quark.rb.in, for each release. A change made here is lost with the next one:
# change the template there.
class Quark < Formula
  desc "Queue jobs, run services and push images on a Quark cluster"
  homepage "https://github.com/breezyindustries/quark"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/breezyindustries/quark/releases/download/v0.2.1/quark-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "3cfa4a96b2c4f442270bc65bebef6fd2b05aa9ef64f3c3dc6b814c5b82444be5"
    end
    on_intel do
      url "https://github.com/breezyindustries/quark/releases/download/v0.2.1/quark-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "5b7a00c6a613cd98d73e64c1fe323d62c1382af02802ba52dd60497971eebfd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/breezyindustries/quark/releases/download/v0.2.1/quark-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be202762b1e1767fb542a44e6103b9e2f93fd2900e040e2046ddab1abe50d2b7"
    end
    on_intel do
      url "https://github.com/breezyindustries/quark/releases/download/v0.2.1/quark-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41a06ade358da8d7300af32374f93f3c202851a6d28dfc4e6fd0019656ce070c"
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
