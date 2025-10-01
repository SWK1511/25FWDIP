clear; clc; close all;
I = imread('SWK.JPG');          
if size(I,3)==1, I = repmat(I,[1 1 3]); end

s = 2.0;                        

Inn  = ResizeNN(I, s);
Ibil = ResizeBilinear(I, s);
InnM  = imresize(I, s, 'nearest');   
IbilM = imresize(I, s, 'bilinear');

figure; 
subplot(2,2,1); imshow(Inn);  title('my NN');
subplot(2,2,2); imshow(InnM); title('imresize NN');
subplot(2,2,3); imshow(Ibil); title('my Bilinear');
subplot(2,2,4); imshow(IbilM);title('imresize Bilinear');

size(Inn), size(Ibil), size(InnM), size(IbilM)