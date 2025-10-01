Ic=imread("dark.tif");
figure(1)
subplot(1,2,1); imshow(I); title('original image')
[count, center]=histogram(I(:), 0:1:255);
subplot(1,2,2); bar(center, count); title('histogram image')


I2=imread("light.tif");
figure(2)
subplot(1,2,1); imshow(I2); title('original image')
[count, center]=histogram(I2(:), 0:1:255);
subplot(1,2,2); bar(center, count); title('histogram image')