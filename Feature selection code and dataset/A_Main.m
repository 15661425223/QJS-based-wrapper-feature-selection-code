clear, clc, close;
rng(50);
opts.k = 5; 
% Ratio of validation data
ho = 0.3;
% Common parameter settings 
opts.N  =30;     % number of solutions
opts.T  = 100;    % maximum number of iterations
% Parameters of PSO
opts.c1 = 2;
opts.c2 = 2;
opts.w  = 0.9;
% Load dataset
load sonar.mat; 
[feat, ps] = mapminmax(feat, 0, 1);
% Divide data into training and validation sets
HO = cvpartition(label,'HoldOut',ho); 
opts.Model = HO; 
dim = size(feat,2); 
% Perform feature selection 
X   = rand(opts.N,dim); 
%% 设置迭代次数
test_num =50;
for i =1:test_num
tic
FS1     = jfs('qjs',feat,label,opts,X);
t1(i)=toc;
value_fit1(i,:)=FS1.c;
 bf_num1(i) = FS1.nf;
 fsr1(i)= bf_num1(i)/dim;
 curve1(i) = min(FS1.c);
 p=0.01;
 test_acc11(i) = 1-((curve1(i)- p * fsr1(i)))/(1-p);
 tic
FS2     = jfs('js',feat,label,opts,X);
t2(i)=toc;
value_fit2(i,:)=FS2.c;
 bf_num2(i) = FS2.nf;
 fsr2(i)= bf_num2(i)/dim;
 curve2(i) = min(FS2.c);
 p=0.01;
 test_acc12(i) = 1-((curve2(i)- p * fsr2(i)))/(1-p);
 tic
FS3     = jfs('hho',feat,label,opts,X);
t3(i)=toc;
value_fit3(i,:)=FS3.c;
 bf_num3(i) = FS3.nf;
 fsr3(i)= bf_num3(i)/dim;
 curve3(i) = min(FS3.c);
 p=0.01;
 test_acc13(i) = 1-((curve3(i)- p * fsr3(i)))/(1-p);
 tic
FS4     = jfs('wsa',feat,label,opts,X);
t4(i)=toc;
value_fit4(i,:)=FS4.c;
 bf_num4(i) = FS4.nf;
 fsr4(i)= bf_num4(i)/dim;
 curve4(i) = min(FS4.c);
 p=0.01;
 test_acc14(i) = 1-((curve4(i)- p * fsr4(i)))/(1-p);
 tic
FS5     = jfs('epo',feat,label,opts,X);
t5(i)=toc;
value_fit5(i,:)=FS5.c;
 bf_num5(i) = FS5.nf;
 fsr5(i)= bf_num5(i)/dim;
 curve5(i) = min(FS5.c);
 p=0.01;
 test_acc15(i) = 1-((curve5(i)- p * fsr5(i)))/(1-p);
  tic
FS6     = jfs('sbo',feat,label,opts,X);
t6(i)=toc;
value_fit6(i,:)=FS6.c;
 bf_num6(i) = FS6.nf;
 fsr6(i)= bf_num6(i)/dim;
 curve6(i) = min(FS6.c);
 p=0.01;
 test_acc16(i) = 1-((curve6(i)- p * fsr6(i)))/(1-p);
end
tt11=mean(t1);tt22=mean(t2);tt33=mean(t3);tt44=mean(t4);tt55=mean(t5);tt66=mean(t6);
fit1=mean(curve1); fit2=mean(curve2); fit3=mean(curve3); fit4=mean(curve4); fit5=mean(curve5); fit6=mean(curve6); 
sfit1=std(curve1); sfit2=std(curve2); sfit3=std(curve3); sfit4=std(curve4); sfit5=std(curve5); sfit6=std(curve6); 
acc1=mean(test_acc11); acc2=mean(test_acc12); acc3=mean(test_acc13); acc4=mean(test_acc14); acc5=mean(test_acc15); acc6=mean(test_acc16); 
sacc1=std(test_acc11); sacc2=std(test_acc12); sacc3=std(test_acc13); sacc4=std(test_acc14); sacc5=std(test_acc15); sacc6=std(test_acc16);
fs1=mean(fsr1); fs2=mean(fsr2); fs3=mean(fsr3); fs4=mean(fsr4); fs5=mean(fsr5); fs6=mean(fsr6); 
sfs1=std(fsr1); sfs2=std(fsr2); sfs3=std(fsr3); sfs4=std(fsr4); sfs5=std(fsr5); sfs6=std(fsr6); 
b=mean(value_fit1);
c=mean(value_fit2);
d=mean(value_fit3);
e=mean(value_fit4);
f=mean(value_fit5);
g=mean(value_fit6);
cc=jet(20);
%% 适应度曲线
figure
set (gca,'position',[0.12,0.1,0.67,0.82] );
m=1:100;
plot(m,b,'Color','r','LineWidth',1.4);
hold on
plot(m,c,'--o','MarkerIndices',1:20:100,'Color','m','LineWidth',1.4);
plot(m,d,'--+','MarkerIndices',1:20:100,'Color',cc(15,:),'LineWidth',1.4);
plot(m,e,'--d','MarkerIndices',1:20:100,'Color',cc(4,:),'LineWidth',1.4);
plot(m,f,'--^','MarkerIndices',1:20:100,'Color',[0.6,0.3,0.7],'LineWidth',1.4);
plot(m,g,'--*','MarkerIndices',1:20:100,'Color',[0.4660 0.6740 0.1880],'LineWidth',1.4);
grid off
xlim([1 100]);
legend('QJS-KNN','JS-KNN','HHO-KNN','WSA-KNN','EPO-KNN','SBO-KNN');
xlabel('Iteration times'); 
ylabel('Average fitness value'); 
title('Sonar');
%% 箱线图
figure
x = [curve1;curve2;curve3;curve4;curve5;curve6]';
boxplot(x,["QJS-KNN","JS-KNN","HHO-KNN","WSA-KNN","EPO-KNN","SBO-KNN"]);
xlabel("Classification accuracy");
ylabel("Fitness value");
title('Sonar')

figure
x1 = [test_acc11;test_acc12;test_acc13;test_acc14;test_acc15;test_acc16]';
boxplot(x1,["QJS-KNN","JS-KNN","HHO-KNN","WSA-KNN","EPO-KNN","SBO-KNN"]);
xlabel("Search mechanism");
ylabel("Classification accuracy");
title('Sonar')