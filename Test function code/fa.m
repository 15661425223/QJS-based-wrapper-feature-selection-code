function ttk = fa(diedai,getishu,dd,u,l,X,funName)

ttk=zeros(1,diedai);

ub=u;
lb=l;

mu_getishu=5;
ex_num=6;
ex_rad=5;
a=0.3;
b=0.6;

x=X;
ex_spa=zeros(diedai,dd,getishu);
f=zeros(1,getishu);
    for i=1:getishu
        f(i)=funTest(x(i,:),funName);
    end
    [ft1,~]=min(f);
    fmin=min(f);
    fmax=max(f);
    ttk(1,1)=ft1;
for mm=2:diedai
    
    ex_R=zeros(1,getishu);
    ex_N=zeros(1,getishu);
    for i=1:getishu
        ex_R(i)=ex_rad*((f(i)-fmin+eps)/(sum(f)-getishu*fmin+eps));
        ex_N(i)=ex_num*((fmax-f(i)+eps)/(getishu*fmax-sum(f)+eps));
        if ex_N(i)<a*ex_num
            ex_N(i)=round(a*ex_num);
        elseif ex_N(i)>b*ex_num
            ex_N(i)=round(b*ex_num);
        else
            ex_N(i)=round(ex_N(i));
        end
        
        for j=2:(ex_N(i)+1)
            ex_spa(1,:,i)=x(i,:);
            h=ex_R(i)*(-1+2*rand(1,dd));
            ex_spa(j,:,i)=x(i,:)+h;
            for k=1:dd
                if ex_spa(j,k,i)>ub||ex_spa(j,k,i)<lb
                    ex_spa(j,k,i)=lb+rand*(ub-lb);
                end
            end
        end
    end
    
    Mut=randperm(getishu);
    for m1=1:mu_getishu
        m=Mut(m1);
        for n=1:ex_N(m)
            e=1+sqrt(1)*randn(1,dd);
            ex_spa(n,:,m)=ex_spa(n,:,m).*e;
            for k=1:dd
                if ex_spa(n,k,m)>ub||ex_spa(n,k,m)<lb
                    ex_spa(n,k,m)=lb+rand*(ub-lb);
                end
            end
        end
    end
    
    n=sum(ex_N)+getishu;
    q=1;
    f1=zeros(1,1);
    ex_sum=zeros(1,dd);
    for i=1:getishu
        for j=1:(ex_N(i)+1)
            ex_sum(q,:)=ex_spa(j,:,i);
            f1(q)=funTest(ex_sum(q,:),funName);
            q=q+1;
        end
    end
    [f1,X]=sort(f1);
    x(1,:)=ex_sum(X(1),:);
    dist=pdist(ex_sum);
    S=squareform(dist);
     P = zeros(1,n);
    for i=1:n                % 分别求各行之和
        P(i)=sum(S(i,:));
    end
    [P,Ix]=sort(P,'descend');% 将距离按降序排列，选取前N-1个，指的是如果个体密度较高，即该个体周围有很多其他候选者个体时，该个体被选择的概率会降低
    for i=1:(getishu-1)
        x(i+1,:)=ex_sum(Ix(i),:);
    end
     ttk(1,mm)=ft1;
end