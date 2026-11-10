// 1. Đọc và chuyển đổi ảnh
img = imread(fullpath(getIPCVpath() + "/images/lena.png"));
gray_img = rgb2gray(img);
figure(0);
imshow(img);
title("Ảnh gốc");

// 2. Vẽ biểu đồ Histogram
figure(1);
[counts, bins] = imhist(gray_img);
plot2d3(bins, counts);
title("Biểu dồ Histogram");

// 3. Cân bằng Histogram
eq_img = imhistequal(gray_img);
figure(2);
imshow(eq_img);
title("Ảnh sau khi cân bằng Histogram");

// 4. Làm mờ bằng Gaussian Blur
h_blur_strong = fspecial('gaussian', 25, 8.0);
blur_img = imfilter(img, h_blur_strong);
figure(3);
imshow(blur_img);
title("Ảnh sau khi làm mờ");

// 5. Đóng dấu Watermark
figure(4);
imshow(img);
xstring(50, 50, "THISISAWATERMARK");
_obj = gce();
_obj.font_color = 5;
_obj.font_size = 4;
_obj.font_style = 2;
title("Ảnh đã đóng dấu Watermark");
