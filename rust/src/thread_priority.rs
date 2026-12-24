//! Indexing runs in the background while the user reads: its threads yield the
//! CPU to the app's UI thread, which on a single weak core otherwise loses about
//! half of it to indexing. They still use every cycle nothing else wants.

/// Lowers the scheduling priority of the calling thread. Best effort: a failure
/// leaves the thread as it was.
pub(crate) fn lower_current_thread_priority() {
    // SAFETY: each call only changes the calling thread's own priority.
    unsafe {
        os::lower();
    }
}

#[cfg(any(target_os = "linux", target_os = "android"))]
mod os {
    use std::ffi::c_int;

    /// Android's THREAD_PRIORITY_BACKGROUND.
    const BACKGROUND_NICE: c_int = 10;
    const PRIO_PROCESS: c_int = 0;

    extern "C" {
        fn getpriority(which: c_int, who: u32) -> c_int;
        fn setpriority(which: c_int, who: u32, prio: c_int) -> c_int;
    }

    /// The nice value is per thread on Linux: `who = 0` is the calling thread.
    /// A thread that is already nicer (a process started with `nice -n 19`) keeps its
    /// value: with CAP_SYS_NICE setting 10 would raise it above the rest of the app.
    pub(super) unsafe fn lower() {
        if getpriority(PRIO_PROCESS, 0) < BACKGROUND_NICE {
            setpriority(PRIO_PROCESS, 0, BACKGROUND_NICE);
        }
    }
}

#[cfg(any(target_os = "macos", target_os = "ios"))]
mod os {
    const QOS_CLASS_UTILITY: u32 = 0x11;

    extern "C" {
        fn pthread_set_qos_class_self_np(qos_class: u32, relative_priority: i32) -> i32;
    }

    pub(super) unsafe fn lower() {
        pthread_set_qos_class_self_np(QOS_CLASS_UTILITY, 0);
    }
}

#[cfg(windows)]
mod os {
    use std::ffi::c_void;

    const THREAD_PRIORITY_BELOW_NORMAL: i32 = -1;

    #[link(name = "kernel32")]
    extern "system" {
        fn GetCurrentThread() -> *mut c_void;
        fn SetThreadPriority(thread: *mut c_void, priority: i32) -> i32;
    }

    pub(super) unsafe fn lower() {
        SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);
    }
}

#[cfg(not(any(
    target_os = "linux",
    target_os = "android",
    target_os = "macos",
    target_os = "ios",
    windows
)))]
mod os {
    pub(super) unsafe fn lower() {}
}

#[cfg(all(test, any(target_os = "linux", target_os = "android")))]
mod tests {
    use std::ffi::c_int;

    extern "C" {
        fn getpriority(which: c_int, who: u32) -> c_int;
    }

    fn own_nice() -> c_int {
        // SAFETY: reads the calling thread's nice value.
        unsafe { getpriority(0, 0) }
    }

    #[test]
    fn lowers_only_the_calling_thread() {
        let before = own_nice();
        let lowered = std::thread::spawn(|| {
            super::lower_current_thread_priority();
            own_nice()
        })
        .join()
        .unwrap();
        assert_eq!(lowered, before.max(10));
        assert_eq!(own_nice(), before);
    }

    #[test]
    fn indexing_threads_start_lowered() {
        let nice = crate::indexing_buffers::preparation_cpu(1, own_nice).unwrap();
        assert_eq!(nice, own_nice().max(10));
    }
}

#[cfg(all(test, windows))]
mod windows_tests {
    use std::ffi::c_void;

    const THREAD_PRIORITY_NORMAL: i32 = 0;
    const THREAD_PRIORITY_BELOW_NORMAL: i32 = -1;

    #[link(name = "kernel32")]
    extern "system" {
        fn GetCurrentThread() -> *mut c_void;
        fn GetThreadPriority(thread: *mut c_void) -> i32;
    }

    fn own_priority() -> i32 {
        // SAFETY: reads the calling thread's priority through its pseudo handle.
        unsafe { GetThreadPriority(GetCurrentThread()) }
    }

    #[test]
    fn lowers_only_the_calling_thread() {
        let lowered = std::thread::spawn(|| {
            super::lower_current_thread_priority();
            own_priority()
        })
        .join()
        .unwrap();
        assert_eq!(lowered, THREAD_PRIORITY_BELOW_NORMAL);
        assert_eq!(own_priority(), THREAD_PRIORITY_NORMAL);
    }

    #[test]
    fn indexing_threads_start_lowered() {
        let priority = crate::indexing_buffers::preparation_cpu(1, own_priority).unwrap();
        assert_eq!(priority, THREAD_PRIORITY_BELOW_NORMAL);
    }
}

#[cfg(all(test, any(target_os = "macos", target_os = "ios")))]
mod apple_tests {
    const QOS_CLASS_UTILITY: u32 = 0x11;

    extern "C" {
        fn qos_class_self() -> u32;
    }

    fn own_qos() -> u32 {
        // SAFETY: reads the calling thread's QoS class.
        unsafe { qos_class_self() }
    }

    #[test]
    fn lowers_only_the_calling_thread() {
        let lowered = std::thread::spawn(|| {
            super::lower_current_thread_priority();
            own_qos()
        })
        .join()
        .unwrap();
        assert_eq!(lowered, QOS_CLASS_UTILITY);
        assert_ne!(own_qos(), QOS_CLASS_UTILITY);
    }
}
