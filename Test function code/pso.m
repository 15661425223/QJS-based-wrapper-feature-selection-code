function TK=pso(diedai,getishu,dd,u,l,X,funName)
TK=zeros(1,diedai);


ub=u;
lb=l;
w=X;
for i=1:getishu
    for j=1:dd
       p(i,j)=((ub-lb)/5)*rand-((ub-lb)/10);
    end
end

for i=1:getishu
    f1(i)=funTest(w(i,:),funName);
end
[ft1,qq]=min(f1);
tp1=w(qq,:);
pt=w;
TK(1,1)=ft1;

for mm=2:diedai
    for i=1:getishu
        e=0.7-0.5*mm/diedai;
        p1(i,:)=e*p(i,:)+2*rand*(pt(i,:)-w(i,:))+2*rand*(tp1-w(i,:));
    for j=1:dd %速度边界限制
         if p1(i,j)>(ub-lb)/10
           p1(i,j)=(ub-lb)/10;
        elseif  p1(i,j)<-(ub-lb)/10
           p1(i,j)=-(ub-lb)/10;
         else 
           p1(i,j)=p1(i,j);
         end
    end
    w1(i,:)=w(i,:)+p1(i,:);
    end

    for i=1:getishu
          for j=1:dd
         if w1(i,j)>u
           w1(i,j)=u;
        elseif  w1(i,j)<l
           w1(i,j)=l;
         else 
           w1(i,j)=w1(i,j);
         end
          end
    f2(i)=funTest(w1(i,:),funName);
    end
    
    for i=1:getishu
    if f2(i)<f1(i)
        pt(i,:)=w1(i,:);
        f1(i)=f2(i);
    end
    end
    [ft2,pp]=min(f1);
    tp2=w1(pp,:);
    
    if ft2<ft1
        ft1=ft2;
        tp1=tp2;
    end
    
    w=w1;
    p=p1;
         TK(1,mm)=ft1;
end