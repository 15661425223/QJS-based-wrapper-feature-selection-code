function x=bin10decFun(Xten,lenchrom,bound)
%% 二进制转化成十进制
% 输入 x：十进制数
% lenchrom：各变量的二进制位数
% bound：各变量的范围
% 输出 X：二进制数

%% 还原为原始十进制
rowbin=round((Xten-bound(:,1)')./(bound(:,2)-bound(:,1))'.*(2.^lenchrom-1));
%% 转化为二进制
M=length(rowbin);
% x=zeros(1,sum(lenchrom));
x = [];
for i=1:M
    D = rowbin(:,i);
    bin = dec2bin(D,lenchrom(:,i));
    AA = str2num(bin(:));	%将字符转成逻辑量
    x = [x,AA'];
end
end