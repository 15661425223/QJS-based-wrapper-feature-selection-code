clear;
close all;
clc;
funName = 'F1';
diedai=500;
getishu=30;
dd=50;
M=100;
u=500;
l=-500;
for i=1:getishu
    for jjj=1:dd
        X(i,jjj)=(u-l)*rand+l;
    end
end
for j=1:M
     j
     tt1(j,:)=qjs(diedai,getishu,dd,u,l,X,funName);
     tt3(j,:)=js(diedai,getishu,dd,u,l,X,funName);
     tt5(j,:)=abc(diedai,getishu,dd,u,l,X,funName);
     tt6(j,:)=gwo(diedai,getishu,dd,u,l,X,funName);
     tt7(j,:)=QWOA(diedai,getishu,dd,u,l,X,funName);
     tt9(j,:)=pso(diedai,getishu,dd,u,l,X,funName);
     tt10(j,:)=fa(diedai,getishu,dd,u,l,X,funName);

end

TT1=mean(tt1);
 %TT2=mean(tt2);
 TT3=mean(tt3);
TT5=mean(tt5);
TT6=mean(tt6);
TT7=mean(tt7);
TT9=mean(tt9);
TT10=mean(tt10);

ST1=std(tt1);
% %ST2=std(tt2);
ST3=std(tt3);
ST5=std(tt5);
ST6=std(tt6);
ST7=std(tt7);
ST9=std(tt9);
ST10=std(tt10);


mt1=TT1(1,diedai);a1=smooth(TT1,20);
% %mt2=TT2(1,1000);
 mt3=TT3(1,diedai);b1=smooth(TT3,20);
mt4=TT5(1,diedai);c1=smooth(TT5,20);
mt5=TT6(1,diedai);d1=smooth(TT6,20);
mt6=TT7(1,diedai);e1=smooth(TT7,20);
mt7=TT9(1,diedai);f1=smooth(TT9,20);
mt8=TT10(1,diedai);g1=smooth(TT10,20);

st1=ST1(1,diedai);
st3=ST3(1,diedai);
st4=ST5(1,diedai);
st5=ST6(1,diedai);
st6=ST7(1,diedai);
st7=ST9(1,diedai);
st8=ST10(1,diedai);


 c=jet(20);

figure
set (gca,'position',[0.12,0.1,0.71,0.82] );
tp=1:diedai;
semilogy(tp,TT1,'Color','r','LineWidth',1.4)
hold on
semilogy(tp,TT3,'--o','MarkerIndices',1:100:diedai,'Color',c(4,:),'LineWidth',1.4)
hold on
semilogy(tp,TT5,'--+','MarkerIndices',1:100:diedai,'Color','m','LineWidth',1.4)
hold on
semilogy(tp,TT6,'--d','MarkerIndices',1:100:diedai,'Color',c(6,:),'LineWidth',1.4)
hold on
semilogy(tp,TT7,'--^','MarkerIndices',1:100:diedai,'Color',[0.6,0.3,0.7],'LineWidth',1.4)
hold on
semilogy(tp,TT9,'--*','MarkerIndices',1:100:diedai,'Color',c(15,:),'LineWidth',1.4)
hold on
semilogy(tp,TT10,'--k','Color','k','LineWidth',1.4)
hold on
axis('tight') 
legend('QJS','JS','ABC','GWO','QWOA','PSO','FA')
xlabel('Iteration times');
ylabel('Average of optimal objective function values');
title('\it{F}_{1}')
