PKG_CODE="SSTsdn"
VERSION="2.2.0"
URL="https://github.com/libsdl-org/SDL_net/releases/download/release-2.2.0/SDL2_net-2.2.0.tar.gz"
SHA256="4e4a891988316271974ff4e9585ed1ef729a123d22c08bd473129179dc857feb"

build_sdl2_net() {
    banner "Building: SDL2_net ${VERSION}"
    local staging_destination="${STAGING}/sdl2-net"
    rm -rf "$staging_destination" "${WORK}/SDL2_net-${VERSION}"

    ensure_deps sdl2-net

    download "${URL}" "${SOURCES}/SDL2_net-${VERSION}.tar.gz"
    verify_sha256 "${SOURCES}/SDL2_net-${VERSION}.tar.gz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/SDL2_net-${VERSION}.tar.gz"

    std_cross_build sdl2-net "${WORK}/SDL2_net-${VERSION}" "$staging_destination" \
        SDL_CFLAGS="-I${SYSROOT}${PREFIX}/include/SDL2" \
        SDL_LIBS="-lSDL2"

    # Stage headers, libs, and pkgconfig for downstream
    cp -rP "${staging_destination}${PREFIX}/lib"/libSDL2_net*.so* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -rP "${staging_destination}${PREFIX}/lib"/libSDL2_net*.a   "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/SDL2_net*.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/sdl2-net"
}
