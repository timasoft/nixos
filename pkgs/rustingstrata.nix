{
  lib,
  stdenv,
  rustPlatform,
  pkg-config,
  makeWrapper,
  autoAddDriverRunpath,
  oniguruma,
  vulkan-loader,
  cudaPkg,
  rustingstrataSrc,
}:

rustPlatform.buildRustPackage {
  pname = "rustingstrata";
  version = (builtins.fromTOML (builtins.readFile "${rustingstrataSrc}/Cargo.toml")).package.version;

  src = rustingstrataSrc;

  cargoLock = {
    lockFile = "${rustingstrataSrc}/Cargo.lock";
  };

  RUSTFLAGS = "-C target-cpu=native";
  CARGO_PROFILE_RELEASE_DEBUG = "0";
  doCheck = false;

  nativeBuildInputs = [
    pkg-config
    makeWrapper
    autoAddDriverRunpath
  ];

  buildInputs = [
    oniguruma
  ];

  # CUDA, Vulkan, and HIP libraries are loaded dynamically at runtime.
  # The wrapper adds common driver locations so the binary can find them.
  postFixup = ''
    wrapProgram $out/bin/rustingstrata \
      --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:${
        lib.makeLibraryPath [
          vulkan-loader
          stdenv.cc.cc.lib
          cudaPkg.cuda_nvrtc
        ]
      }
  '';

  meta = {
    description = "Pure-Rust GGUF inference engine for MoE models that do not fit in VRAM";
    homepage = "https://github.com/RustingStudio/RustingStrata";
    license = {
      fullName = "RustingStrata License 1.0";
      url = "https://github.com/RustingStudio/RustingStrata/blob/main/LICENSE.md";
      redistributable = true;
    };
    mainProgram = "rustingstrata";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
