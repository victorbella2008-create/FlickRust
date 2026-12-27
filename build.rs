fn main() {
    println!("cargo:rerun-if-changed=src/hardware.cpp");
    println!("cargo:rerun-if-changed=src/files.cpp");
    cc::Build::new()
        .cpp(true)
        .flag("/EHsc")
        .file("src/loop.cpp")
        .file("src/files.cpp")
        .file("src/hardware.cpp")
        .compile("capture_native");
    for lib in [
        "ole32",
        "user32",
        "uuid",
        "d2d1",
        "dwrite",
        "shell32",
        "mfplat",
        "mfuuid",
        "strmiids",
        "dwmapi",
        "mfreadwrite",
        "winmm",
        "mmdevapi",
        "dxgi",
        "d3d11",
    ] {
        println!("cargo:rustc-link-lib={lib}");
    }
}
