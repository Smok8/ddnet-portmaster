# BUILD — DDNet v1.4 H700

Base: https://github.com/ddnet/ddnet commit a49e52d7b81fbeae3d518ac045e612378ed20856 (20.4).
Aplicar `parches-codigo/parche-ddnet-v1.4.patch` sobre ese commit.

Compilación aarch64 con clang cruzado contra sysroot jammy, Rust
`aarch64-unknown-linux-gnu`, `H700_GLES=ON`, sin Vulkan, sin
grabación de vídeo, sin herramientas y sin actualizaciones.
Dependencias estáticas salvo SDL2/EGL/GLESv2/libm/libc del firmware;
GLIBC máximo 2.34. Script y toolchain de referencia en
`parches-codigo/build-h700.sh` y `toolchain-h700.cmake` (rutas del
host de Mini; adaptar prefijos de dependencias).
