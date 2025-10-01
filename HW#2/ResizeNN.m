function J = ResizeNN(I, scale)
% round((idx-1)/scale + 0.5) 공식 사용

origClass = class(I);
if isa(I,'uint8')
    I = double(I) / 255;
elseif isa(I,'uint16')
    I = double(I) / 65535;
else
    I = double(I);
end

[H, W, C] = size(I);
H2 = max(1, round(H*scale));
W2 = max(1, round(W*scale));
Jd = zeros(H2, W2, C);  

for j = 1:H2
    y = round((j-1)/scale + 0.5);
    y = min(max(y, 1), H);
    for i = 1:W2
        x = round((i-1)/scale + 0.5);
        x = min(max(x, 1), W);
        for c = 1:C
            Jd(j,i,c) = I(y,x,c);
        end
    end
end

Jd = min(max(Jd,0),1); % 클램프
switch origClass
    case 'uint8'
        J = uint8(round(Jd*255));
    case 'uint16'
        J = uint16(round(Jd*65535));
    otherwise
        J = feval(origClass, Jd);
end
end