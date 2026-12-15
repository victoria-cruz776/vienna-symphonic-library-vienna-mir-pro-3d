//! Static build info for Vienna Symphonic Library Vienna Mir Pro 3D.

pub const BUILD_VERSION: &str  = "v1.8.19";
pub const BUILD_CHANNEL: &str  = "stable";
pub const BUILD_COMMIT: &str   = "d0da31e465ef";
pub const BUILD_TIMESTAMP: u64 = 1785687766;

pub fn version_tuple() -> (u16, u16, u16) {
    let mut parts = BUILD_VERSION.trim_start_matches('v').split('.');
    let major = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let minor = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let patch = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    (major, minor, patch)
}

pub fn user_agent() -> String {
    format!("{}/{} ({})", "Vienna Symphonic Library Vienna Mir Pro 3D", BUILD_VERSION, BUILD_CHANNEL)
}
