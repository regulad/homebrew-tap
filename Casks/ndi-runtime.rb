cask "ndi-runtime" do
  arch arm: "aarch64-rpi4-linux-gnueabi", intel: "x86_64-linux-gnu"

  version "6.4.0.2"
  sha256 "1b066cca076d3e8b49a5f1dc7fbf77065967256807e3cb5ea387c574176eace6"

  url "https://downloads.ndi.tv/SDK/NDI_SDK_Linux/Install_NDI_SDK_v#{version.major}_Linux.tar.gz"
  name "NDI Runtime"
  desc "Network audio and video runtime for NDI applications"
  homepage "https://ndi.video/"

  depends_on :linux

  artifact "ndi-runtime", target: "#{HOMEBREW_PREFIX}/lib/ndi-runtime"

  # The Linux SDK carries the redistributable in a tarball embedded in
  # its interactive installer. Extract just the library and its licenses.
  preflight_steps do
    run "/bin/bash", chdir: ".", args: ["-ec", <<~SH]
      archive=Install_NDI_SDK_v#{version.major}_Linux.sh
      start=$(awk '/^__NDI_ARCHIVE_BEGIN__$/ { print NR+1; exit }' "$archive")
      test -n "$start"
      sdk="NDI SDK for Linux"
      version="#{version}"
      library="$sdk/lib/#{arch}/libndi.so.${version%.*}"
      tail -n +"$start" "$archive" | tar -xz \\
        "$library" \\
        "$sdk/NDI SDK License Agreement.txt" "$sdk/licenses/libndi_licenses.txt"
      mkdir ndi-runtime
      install -m 755 "$library" ndi-runtime/libndi.so.6
      install -m 644 "$sdk/NDI SDK License Agreement.txt" "$sdk/licenses/libndi_licenses.txt" ndi-runtime/
    SH
  end

  caveats <<~EOS
    Set NDI_RUNTIME_DIR_V6=#{HOMEBREW_PREFIX}/lib/ndi-runtime for native NDI applications.
  EOS
end
