// 1. Khởi tạo các thông số
fs = 44100;                 // Tần số lấy mẫu (44.1 kHz là chuẩn audio thông thường)
t = 0:1/fs:2;               // Tạo trục thời gian kéo dài 2 giây

// 2. Tạo tín hiệu hình sin tần số 440Hz
f = 440;                    
sig = sin(2 * %pi * f * t); 

// 3. Ghi tín hiệu ra file WAV
wavwrite(sig, fs, 'D:\dsp_lab\HK252_Code_CC01_Lab4_2352256_2352863\example.wav');

disp('create file example.wav ');

