# frozen_string_literal: true

# ZTC, a coding agent with its self-contained desktop runtime.
class Ztc < Formula
  desc "Coding agent with its self-contained desktop runtime"
  homepage "https://zergai.com/ztc"
  url "https://zergai.com/downloads/ztc/releases/ztc-desktop-preview-v0.28.0-beta.1/ztc.app.tar.gz"
  version "0.28.0-beta.1"
  sha256 "f58331890a0b7c7cf5f6a7261e924cf3c3220d81209766e1466f77955a4879a6"
  depends_on arch: :arm64
  depends_on :macos

  def install
    app = buildpath/"ztc.app"
    app = buildpath unless app.directory?
    (libexec/"ztc.app").install app/"Contents"
    (bin/"ztc").write <<~SH
      #!/bin/sh
      exec '#{libexec}/ztc.app/Contents/MacOS/ZTerm' --ztc-cli "$@"
    SH
  end

  def caveats
    "Open #{libexec}/ztc.app for the desktop. Existing ~/.ztc profiles are shared."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ztc --version")
  end
end
