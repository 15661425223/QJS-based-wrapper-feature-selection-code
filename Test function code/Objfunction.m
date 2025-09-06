function [Y,X]=Objfunction(x,lenchrom,lb,ub,dim,funName)
%% QWOA目标函数
% 输入     x：二进制编码
%   lenchrom：各变量的二进制位数
% 输出     Y：目标值
%          X：十进制数
% bound=[-3.0 12.1;4.1 5.8];   % 函数自变量的范围
bound = zeros(dim,2);
for i =1:dim
    bound(i,:) = [lb(:,i),ub(:,i)];   % 函数自变量的范围
end
%% 将binary数组转化成十进制数组
X=bin2decFun(x,lenchrom,bound);
%% 计算适应度-函数值
Y=funTest(X,funName);