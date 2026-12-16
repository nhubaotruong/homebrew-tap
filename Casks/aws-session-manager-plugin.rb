cask "aws-session-manager-plugin" do
  os linux: "linux"

  version "1.2.936.0"
  sha256 "f042771a760edf8397c05bcd163179b60016ef2c374cab8df3d9da91e5da6200"

  url "https://s3.amazonaws.com/session-manager-downloads/plugin/#{version}/ubuntu_64bit/session-manager-plugin.deb"
  name "AWS Session Manager Plugin"
  desc "Official Amazon AWS session manager plugin"
  homepage "https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html"

  livecheck do
    url "https://s3.amazonaws.com/session-manager-downloads/plugin/latest/VERSION"
    regex(/(\d+\.\d+\.\d+\.\d+)/i)
  end

  depends_on formula: "libarchive"
  depends_on :linux
  container type: :naked

  binary "usr/local/sessionmanagerplugin/bin/session-manager-plugin"

  preflight_steps do
    run "{{HOMEBREW_PREFIX}}/opt/libarchive/bin/bsdtar",
        args: ["-xf", "{{staged_path}}/session-manager-plugin.deb", "-C", "{{staged_path}}"]
    run "{{HOMEBREW_PREFIX}}/opt/libarchive/bin/bsdtar",
        args: ["-xf", "{{staged_path}}/data.tar.gz", "-C", "{{staged_path}}"]
  end
end
