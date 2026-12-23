class Vex < Formula
  desc "Fast hybrid structural + semantic code search (vector + index)"
  homepage "https://github.com/tenatarika/vex"
  version "1.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tenatarika/vex/releases/download/v1.29.0/vex-aarch64-apple-darwin.tar.gz"
      sha256 "781a6e2e8a5b2760dae14dc785a65cbf867011b52940093b4f4c638b39e1575c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tenatarika/vex/releases/download/v1.29.0/vex-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "243adf51d9bb0f0fb6d9f400b895f90581a1a0c9a168fb7e5790413e66fdb7d1"
    end
  end

  head do
    url "https://github.com/tenatarika/vex.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      # Match the prebuilt bottle: bake CoreML into macOS source
      # builds. Linux --HEAD stays CPU (no vendor-agnostic EP; CUDA
      # needs a host SDK). See docs/GPU_SUPPORT.md §6.
      args = std_cargo_args
      args += ["--features", "gpu-coreml"] if OS.mac?
      system "cargo", "install", *args
    else
      bin.install "vex"
    end
  end

  test do
    # The prebuilt binary is built from the tag checkout and prints
    # the git-describe form "vex v1.27.2"; also accept the bare
    # "vex 1.27.2" of a build without .git. (No backticks in this
    # heredoc: it is unquoted, so the shell would run them.)
    assert_match(/\Avex v?#{Regexp.escape(version.to_s)}\z/, shell_output("#{bin}/vex --version").strip)
  end
end
