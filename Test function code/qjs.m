function ttk = qjs(diedai,getishu,dd,u,l,X,funName)
% Parameters
lb    = u;
ub    = l; 

ttk=zeros(1,diedai);
ob=X;
c1=2;
c2=0.3;
f=zeros(1,getishu);
qob=zeros(getishu,dd);
for i=1:getishu
f(i)=funTest(ob(i,:),funName);
qob(i,:)=((ob(i,:))-lb)./(ub-lb);
end
[Ft,qq]=min(f);
tp1=qob(qq,:);
ttk(1,1)=Ft;
for mm=2:diedai

    qob_tm=zeros(getishu,dd);
    f1=zeros(1,getishu);
    new_qob=zeros(getishu,dd);
    new_ob=zeros(getishu,dd);
    tf=exp((mm-diedai)/diedai)*(2*rand-1);
    tf1=exp((mm-diedai)/diedai);
    for i=1:getishu
          mr=randi([1,getishu],1,1);
          Meanvl=mean(qob,1);
          [~,index]=sort(f);
          ii=randi(4);
          MSol=qob(index(ii),:);
     if abs(tf)>0.5     
        if rand>=0.5
            qob_tm(i,:)=(qob(i,:))+unifrnd(0,1)*(Meanvl-qob(i,:));
            new_qob(i,:)=abs(qob(i,:).*cos(qob_tm(i,:))-sqrt(1-qob(i,:).^2).*sin(qob_tm(i,:)));
        else
            w=(abs(sin(2*pi*unifrnd(0,1)))+pi*unifrnd(0,1)*sin(2*pi*unifrnd(0,1)))*abs(pi*(sin(2*pi*mm/diedai)+cos(2*pi*mm/diedai)));
            qob_tm(i,:) = tp1+(c1*f(i)^c2)*(w*tp1-qob(i,:));
            new_qob(i,:)=abs(qob(i,:).*cos(qob_tm(i,:))-sqrt(1-qob(i,:).^2).*sin(qob_tm(i,:)));

        end
     else             
         if rand<=0.7
            qob_tm(i,:) =randn*tp1+abs(qob(mr,:)-qob(i,:));
            new_qob(i,:)=abs(qob(i,:).*cos(qob_tm(i,:))-sqrt(1-qob(i,:).^2).*sin(qob_tm(i,:)));
         else
            qob_tm(i,:)=tf1*(MSol)+sign(unifrnd(-1,1))*log10((qob(i,:)-qob(mr,:))+rand);
            new_qob(i,:)=abs(tp1.*cos(qob_tm(i,:))-sqrt(1-tp1.^2).*sin(qob_tm(i,:)));
         end 
     end
    end
   for i=1:getishu
    for j=1:dd 
         if new_qob(i,j)>1
           new_qob(i,j)=rand;
        elseif  new_qob(i,j)<0
           new_qob(i,j)=rand;
         else 
           new_qob(i,j)=new_qob(i,j);
         end
     end
    new_ob(i,:)=(ub-lb)*new_qob(i,:)+lb;
        f1(i)=funTest(new_ob(i,:),funName);
    if f1(i)<f(i)
        qob(i,:)=new_qob(i,:);
        ob(i,:)=new_ob(i,:);
        f(i)=f1(i);
    end
    end
    [Ft1,pp]=min(f);
    tp2=qob(pp,:);  
      if Ft1<Ft
        Ft=Ft1;
        tp1=tp2;
      end
     ttk(1,mm)=Ft;
end
