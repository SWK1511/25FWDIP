
%data load/display
Ic = imread("YU.jpg");
figure(1)
imshow(Ic);
hold on;
plot(200,100,'r+', 'MarkerSize', 20, 'LineWidth', 30);
title('Input image','FontSize',15);
%image processing
R=Ic(:,:,1); %red channel
figure(2)
imshow(R)
imagesc(R), colormap jet %auto color mapping

Ir=uint8(zeros(size(Ic))); 
Ir(:,:,1)=R(:,:); 
figure(3) 
imshow(Ir);


%Resize
Iresized = imresize(R,0.5);
figure(4); imshow(Iresized); axis on
title('Resized image','FontSize',15);

Iresized2 = imresize(R,[200 200]);
figure(5); imshow(Iresized2); axis on

% bit resolution
nbit=1; %밝기 레벨 = 2
Ib = round(double (R)/(256/nbit));
Ib2=Ib*2^(8-nbit);

figure(6)
imshow(uint8(Ib2));
