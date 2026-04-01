// 1. Install and load the library
// (Run atomsInstall('IPCV') in the Scilab console once if not installed)
atomsLoad('IPCV'); // Load the IPCV toolbox

// 2. Read the original image
img = imread('D:\dsp_lab\HK252_Code_CC01_Lab4_2352256_2352863\my_image.jpg'); 

// 3. Display the original image
figure(0);
imshow(img); 
title('Original Image');

// 4. Apply a blur filter 
// Initialize a 5x5 average filter for blurring
h = fspecial('average', 5); 
blurred_img = imfilter(img, h); 

// 5. Display the blurred image
figure(1);
imshow(blurred_img); 
title('Blurred Image');
