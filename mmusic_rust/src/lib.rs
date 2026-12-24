use std::ffi::{c_char, CString};

#[no_mangle]
pub extern "C" fn Java_com_mady_mmusic_util_RustCore_nativeMagicNumber(
    _env: *mut std::ffi::c_void,
    _cls: *mut std::ffi::c_void,
) -> i32 {
    2
}

#[no_mangle]
pub extern "C" fn Java_com_mady_mmusic_util_RustCore_nativeMixSeed(
    _env: *mut std::ffi::c_void,
    _cls: *mut std::ffi::c_void,
    count: i32,
    ts: i64,
) -> i64 {
    let mut x = (ts as u64) ^ ((count as u64).wrapping_mul(0x9E3779B97F4A7C15));
    x ^= x >> 30;
    x = x.wrapping_mul(0xBF58476D1CE4E5B9);
    x ^= x >> 27;
    (x & 0x7FFF_FFFF_FFFF_FFFF) as i64
}

#[no_mangle]
pub extern "C" fn Java_com_mady_mmusic_util_RustCore_nativeFilterTabsMask(
    _env: *mut std::ffi::c_void,
    _cls: *mut std::ffi::c_void,
    mask: i32,
) -> i32 {
    let m = mask & 0x1F;
    if m == 0 { 0x1F } else { m }
}

#[no_mangle]
pub extern "C" fn Java_com_mady_mmusic_util_RustCore_nativeIsBuildUpdate(
    _env: *mut std::ffi::c_void,
    _cls: *mut std::ffi::c_void,
    last_seen: i32,
    current_code: i32,
) -> u8 {
    if last_seen < current_code { 1 } else { 0 }
}

#[no_mangle]
pub extern "C" fn mmusic_format_hz(hz: i32, buf: *mut c_char, buf_len: usize) -> usize {
    if buf.is_null() || buf_len == 0 {
        return 0;
    }
    let s = if hz > 0 {
        format!("{} Hz", hz)
    } else {
        String::from("Lossless")
    };
    if let Ok(cs) = CString::new(s) {
        let bytes = cs.as_bytes_with_nul();
        let n = bytes.len().min(buf_len);
        unsafe {
            std::ptr::copy_nonoverlapping(bytes.as_ptr(), buf as *mut u8, n);
            *buf.add(n - 1) = 0;
        }
        n - 1
    } else {
        0
    }
}
