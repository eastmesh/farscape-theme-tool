//! Data-directory helper shared with Farscape's theme storage.

/// Return the same per-user directory used by Farscape for custom themes.
pub fn data_dir() -> std::path::PathBuf {
    use std::env::var_os;
    use std::path::PathBuf;
    let base = if cfg!(windows) {
        var_os("APPDATA").map(PathBuf::from)
    } else if cfg!(target_os = "macos") {
        var_os("HOME").map(|h| PathBuf::from(h).join("Library/Application Support"))
    } else {
        var_os("XDG_DATA_HOME")
            .map(PathBuf::from)
            .or_else(|| var_os("HOME").map(|h| PathBuf::from(h).join(".local/share")))
    };
    let dir = base.unwrap_or_else(|| PathBuf::from(".")).join("meshcore-client");
    let _ = std::fs::create_dir_all(&dir);
    dir
}
