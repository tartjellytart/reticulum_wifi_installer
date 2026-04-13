#![no_std]
#![no_main]

extern crate alloc;
extern crate std;
 
use embassy_executor::{Spawner, raw};
use embassy_time::{Duration, Timer};
use esp_hal::clock::CpuClock;
use log::info;

// This creates a default app-descriptor required by the esp-idf bootloader.
esp_bootloader_esp_idf::esp_app_desc!();

// Manual entry point
#[unsafe(no_mangle)]
pub extern "C" fn app_main() {
    init_logger();
    info!("ESP32 Firmware Started!");
    
    // Initialize HAL
    let config = esp_hal::Config::default().with_cpu_clock(CpuClock::max());
    let peripherals = esp_hal::init(config);
    
    info!("HAL Initialized!");
    
    // Skip WiFi for now to focus on basic boot
    info!("Skipping WiFi initialization for minimal boot test");
    
    info!("Firmware booted. Ready.");
    
    loop {
        info!("System running...");
        // Just yield with a simple operation
        let _ = 1 + 1;
    }
}

fn init_logger() {
    #[cfg(feature = "log")]
    esp_println::logger::init_logger_from_env();
}
