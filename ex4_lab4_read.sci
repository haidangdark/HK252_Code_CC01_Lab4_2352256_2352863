
[sig, fs] = wavread('D:\dsp_lab\HK252_Code_CC01_Lab4_2352256_2352863\example.wav');


plot2d(t(1:500), sig(1:500));


sound(sig, fs);
