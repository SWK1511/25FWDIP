Ic = imread("YU.jpg");
imshow(Ic);
hold on;
plot(200,100,'r+', 'MarkerSize', 20, 'LineWidth', 20);

R=Ic(:,:,1);
figure(2)
imshow(R); 
I=zeros(size(Ic)); 
I(:,:,1)=R(:,:); 
figure(3) 
imshow(1);
