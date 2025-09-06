function QJS = jQJS1(feat,label,opts,X)
% Parameters
lb    = 0;
ub    = 1; 
thres = 0.5;

if isfield(opts,'T'), diedai = opts.T; end
if isfield(opts,'N'), getishu = opts.N; end
if isfield(opts,'thres'), thres = opts.thres; end
fun = @jFitnessFunction;
dd = size(feat,2); 
% Objective function
ttk=zeros(1,diedai);
qob=X;
c1=2;
c2=0.3;
ob=zeros(getishu,dd);
f=zeros(1,getishu);
for i=1:getishu
ob(i,:)=(ub-lb)*qob(i,:)+lb;
f(i)=fun(feat,label,(ob(i,:) > thres),opts);
end
[Ft,qq]=min(f);
tp1=ob(qq,:);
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
          MSol=ob(index(ii),:);
     if abs(tf)>0.5     
        if rand>=0.5
            qob_tm(i,:)=(qob(i,:))+unifrnd(0,1)*(Meanvl-qob(i,:));
        else
            w=(abs(sin(2*pi*unifrnd(0,1)))+pi*unifrnd(0,1)*sin(2*pi*unifrnd(0,1)))*abs(pi*(sin(2*pi*mm/diedai)+cos(2*pi*mm/diedai)));
            qob_tm(i,:) = tp1+(c1*f(i)^c2)*(w*tp1-qob(i,:));
        end
        new_qob(i,:)=abs(qob(i,:).*cos(qob_tm(i,:))-sqrt(1-qob(i,:).^2).*sin(qob_tm(i,:)));
     else             
         if rand<=0.7
            qob_tm(i,:) =randn*tp1+abs(qob(mr,:)-qob(i,:));
            new_qob(i,:)=abs(qob(i,:).*cos(qob_tm(i,:))-sqrt(1-qob(i,:).^2).*sin(qob_tm(i,:)));
         else
            qob_tm(i,:)=tf1*(MSol)+sign(unifrnd(-1,1))*log10((qob(i,:)-qob(mr,:))+rand);
            new_qob(i,:)=abs(tp1.*cos(qob_tm(i,:))-sqrt(1-tp1.^2).*sin(qob_tm(i,:)));
         end 
     end
        new_ob(i,:)=(ub-lb)*new_qob(i,:)+lb;
        if new_ob(i,:)>ub
            new_ob(i,:)=rand;
        elseif new_ob(i,:)<lb
            new_ob(i,:)=rand;    
        end
        f1(i)=fun(feat,label,(new_ob(i,:) > thres),opts);
    if f1(i)<f(i)
        qob(i,:)=new_qob(i,:);
        ob(i,:)=new_ob(i,:);
        f(i)=f1(i);
    end
    end
    
    [Ft1,pp]=min(f);
    tp2=ob(pp,:);  
      if Ft1<Ft
        Ft=Ft1;
        tp1=tp2;
      end
    
     ttk(1,mm)=Ft;
end
% Select features
Pos   = 1:dd; 
Sf    = Pos((tp1 > thres) == 1); 
sFeat = feat(:,Sf);
% Store results
QJS.sf = Sf;
QJS.ff = sFeat; 
QJS.nf = length(Sf);
QJS.c  = ttk;
QJS.f  = feat; 
QJS.l  = label;
end