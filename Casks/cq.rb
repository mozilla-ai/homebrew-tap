cask "cq" do
  version "0.21.0"

  on_macos do
    on_intel do
      url "https://github.com/mozilla-ai/cq/releases/download/cli/v0.21.0/cq_Darwin_x86_64.tar.gz"
      sha256 "42bb2b109c95a44f3e92729314e67d2a7bbea27845fe48f97c65076560c84991"
    end
    on_arm do
      url "https://github.com/mozilla-ai/cq/releases/download/cli/v0.21.0/cq_Darwin_arm64.tar.gz"
      sha256 "81220ee8044f9f79bec1905bb9fd32fc264b2ef7c92a4001873e1a9c867362bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mozilla-ai/cq/releases/download/cli/v0.21.0/cq_Linux_x86_64.tar.gz"
      sha256 "bc8610676a725c4507d9b0fe942b3c38f982d6fac31565486b51fa76fd4d0162"
    end
    on_arm do
      url "https://github.com/mozilla-ai/cq/releases/download/cli/v0.21.0/cq_Linux_arm64.tar.gz"
      sha256 "e5c6b14c216f2d94e2ee709c17283856f29cd620c9b5c53769714312a0b0a89a"
    end
  end

  name "cq"
  desc "cq is a shared knowledge store that helps agents avoid known pitfalls."
  homepage "https://github.com/mozilla-ai/cq"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "cq"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/cq"]
    end
  end
end
