function J = ResizeBilinear(I, scale, align)
% align: 'center' (기본) 또는 'corner'

if nargin < 3 || isempty(align)
    align = 'center';
end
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
epsv = 1e-7;

for j = 1:H2
    for i = 1:W2
        % 역매핑: center 또는 corner 정렬
        if strcmpi(align,'corner')
            % corner alignment: 원점(모서리) 정렬
            x = (i-1)/scale;    % 0 <= x <= W-1
            y = (j-1)/scale;    % 0 <= y <= H-1
        else
            % center alignment: 픽셀 중심 정렬 
            x = ((i-1)+0.5)/scale - 0.5;   % 0 <= x <= W-1 
            y = ((j-1)+0.5)/scale - 0.5;   % 0 <= y <= H-1
        end
        x = min(max(x, 0), W-1-epsv);
        y = min(max(y, 0), H-1-epsv);

        l = floor(x);  k = floor(y);
        a = x - l;     b = y - k;

        L  = l  + 1;  K  = k  + 1;      % 1-based
        L1 = l+1+1;    K1 = k+1+1;      % (l+1)+1, (k+1)+1
        if L1 > W, L1 = W; end
        if K1 > H, K1 = H; end

        for c = 1:C
            f11 = I(K , L , c);
            f21 = I(K , L1, c);
            f12 = I(K1, L , c);
            f22 = I(K1, L1, c);
            Jd(j,i,c) = (1-a)*(1-b)*f11 + a*(1-b)*f21 + (1-a)*b*f12 + a*b*f22;
        end
    end
end

Jd = min(max(Jd,0),1);
switch origClass
    case 'uint8'
        J = uint8(round(Jd*255));
    case 'uint16'
        J = uint16(round(Jd*65535));
    otherwise
        J = feval(origClass, Jd);
end
end