function [TK2]= abc(diedai,getishu,dd,u,l,X,funName)


limit=5;

TK2=zeros(1,diedai);
ub=u*ones(1,dd);
lb=l*ones(1,dd);
trial=zeros(1,getishu);
food=X;

for i=1:getishu
    f1(i)=funTest(food(i,:),funName);
end
[ft1,qq1]=min(f1);
tp1=food(qq1,:);
   TK2(1,1)=ft1;
for mm=2:diedai
 
    
%     for i=1:getishu
%         Param2Change=fix(rand*dd)+1;
%         neighbour=fix(rand*(getishu))+1;
%          while(neighbour==i)
%                 neighbour=fix(rand*(getishu))+1;
%          end
%           sol=food(i,:);
%           sol(Param2Change)=food(i,Param2Change)+(food(i,Param2Change)-food(neighbour,Param2Change))*(rand-0.5)*2;
%           
%         ind=find(sol<lb);
%         sol(ind)=lb(ind);
%         ind=find(sol>ub);
%         sol(ind)=ub(ind);
%         
%   f2(i)=fitness(sol,dd);
%     
%     if f2(i)<f1(i)
%         f1(i)=f2(i);
%         food(i,:)=sol;
%         trial(i)=0;
%     else
%         trial(i)=trial(i)+1;
%     end
%     end
    
    prob=(0.9.*f1./max(f1))+0.1;
    
    i=1;
    t=0;
    
    while(t<getishu)
        if(rand<prob(i))
            t=t+1;
            Param2Change=fix(rand*dd)+1;
            neighbour=fix(rand*(getishu))+1;
            while(neighbour==i)
                neighbour=fix(rand*(getishu))+1;
            end
            
            sol=food(i,:);
             sol(Param2Change)=food(i,Param2Change)+(food(i,Param2Change)-food(neighbour,Param2Change))*(rand-0.5)*2;
          
        ind=find(sol<lb);
        sol(ind)=lb(ind);
        ind=find(sol>ub);
        sol(ind)=ub(ind);
      
    f3(i)=funTest(sol,funName);
    
    if f3(i)<f1(i)
        f1(i)=f3(i);
        food(i,:)=sol;
        trial(i)=0;
    else
        trial(i)=trial(i)+1;
    end
        end
        
     i=i+1;
    if (i==(getishu)+1) 
        i=1;
    end
    end
[ft2,qq2]=min(f1);
tp2=food(qq2,:);

if ft2<ft1
    ft1=ft2;
    tp1=tp2;
end
TK2(1,mm)=ft1;
ind=find(trial==max(trial));
ind=ind(end);
if (trial(ind)>limit)
    trial(ind)=0;
    sol=(ub-lb).*rand(1,dd)+lb;
    fitness_sol=funTest(sol,funName);
    food(ind,:)=sol;
    f1(ind)=fitness_sol;
end
end    
        


        