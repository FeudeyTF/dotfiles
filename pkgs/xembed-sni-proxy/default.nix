{
  lib,
  fetchFromGitHub,
  stdenv,
  cmake,
  pkg-config,
  qt6,
  kdePackages,
  libx11,
  libxcb,
  xcbutil,
  xcbutilimage,
  xcbutilwm,
  libxtst,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "xembed-sni-proxy";
  version = "c3afbd4c1d26a19622cd7c2cae3db3d35fdd0d33";
  hash = "sha256-cxEOrPUPtNTFSgH8hsbft/1dmPsXhONQgFnOWuzFfTk=";

  src = fetchFromGitHub {
    owner = "BLumia";
    repo = "xembed-sni-proxy";
    rev = finalAttrs.version;
    hash = finalAttrs.hash;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    kdePackages.extra-cmake-modules
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    kdePackages.kwindowsystem
    libx11
    libxcb
    xcbutil
    xcbutilimage
    xcbutilwm
    libxtst
  ];

  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail 'set_package_properties(XCB PROPERTIES TYPE REQUIRED)' \
      'include(FeatureSummary)
    set_package_properties(XCB PROPERTIES TYPE REQUIRED)'
  '';

  meta = {
    description = "XEmbed system tray";
    mainProgram = "xembedsniproxy";
    platforms = lib.platforms.linux;
  };
})
