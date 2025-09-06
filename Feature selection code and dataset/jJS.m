function JS=jJS(feat,label,opts,X)
%% Problem Definition
% Parameters
Lb    = 0;
Ub    = 1; 
thres = 0.5;
ub=Ub;lb=Lb;
if isfield(opts,'T'), MaxIt = opts.T; end
if isfield(opts,'N'), nPop = opts.N; end
if isfield(opts,'thres'), thres = opts.thres; end

% Objective function
fun = @jFitnessFunction;
% Number of dimensions
nd = size(feat,2);                           % Number of Decision Variables
if isscalar(Lb)
    VarMin=Lb.*ones(1,nd);         % Lower Bound of Variables
    VarMax=Ub.*ones(1,nd);         % Upper Bound of Variables
else
    VarMin=Lb;
    VarMax=Ub;
end
popCost=zeros(1,nPop);
newsolCost=zeros(1,nPop);
XB=zeros(nPop,nd);
fbestvl=zeros(1,MaxIt);
newsol=zeros(nPop,nd);
%% AJS Parameters
% MaxIt = para(1);%1000;        % Maximum Number of Iterations
% nPop = para(2);%50;           % Population Size
% initialization using Logistic map using Eq. (18)
popi=X;
% Evaluate population
for i=1:nPop
    popCost(i) = fun(feat,label,(popi(i,:) > thres),opts);
end
fbestvl(1)=min(popCost);
%% AJS Main Loop
for it=2:MaxIt
    Meanvl=mean(popi,1);
    [~,index]=sort(popCost);
    BestSol=popi(index(1),:);
    BestCost=popCost(index(1));
    for i=1:nPop
        % Calculate time control c(t) using Eq. (17);
        Ar=(1-it*((1)/MaxIt))*(2*rand-1);
        if abs(Ar)>=0.1
            %% Folowing to ocean current using Eq. (11)
            for d=1:nd
            newsol(i,d) = popi(i,d)+ rand*(BestSol(d) - 0.1*rand*Meanvl(d));
            XB(i,d) = newsol(i,d); XB(XB > ub) = rand; XB(XB < lb) = rand;
            newsol(i,d) = XB(i,d);
            end
            newsolCost(i) = fun(feat,label,(newsol(i,:) > thres),opts);
            % Comparison
            if newsolCost(i)<popCost(i)
                popi(i,:) = newsol(i,:);
                popCost(i)=newsolCost(i);
                if popCost(i) < BestCost
                    BestCost=popCost(i);
                    BestSol = popi(i,:);
                end
            end
        else
            %% Moving inside swarm
            if rand<=(1-Ar)
                % Determine direction of jellyfish by Eq. (15)
                for d=1:nd
                j=i;
                while j==i
                    j=randperm(nPop,1);
                end
                Step = popi(i,d) - popi(j,d);
                if popCost(j) < popCost(i)
                    Step = -Step;
                end
                % Active motions (Type B) using Eq. (16)
                newsol(i,d) = popi(i,d) + rand*Step;
                XB(i,d) = newsol(i,d); XB(XB > ub) = rand; XB(XB < lb) = rand;
                newsol(i,d) = XB(i,d);
                end
            else
                % Passive motions (Type A) using Eq. (12)
                newsol(i,:) = popi(i,:) + 3*(VarMax-VarMin)*rand;
               for d = 1:nd
               XB(i,d) = newsol(i,d); XB(XB > ub) = rand; XB(XB < lb) = rand;
               newsol(i,d) = XB(i,d);
               end
            end
            newsolCost(i) = fun(feat,label,(newsol(i,:) > thres),opts);
            % Comparison
            if newsolCost(i)<popCost(i)
                popi(i,:) = newsol(i,:);
                popCost(i)=newsolCost(i);
                if popCost(i) < BestCost
                    BestCost=popCost(i);
                    BestSol = popi(i,:);
                end
            end
        end
    end
    %% Store Record for Current Iteration
    fbestvl(it)=BestCost;

 %   display(['JS At iteration ', num2str(it), ' the best fitness is ', num2str(fbestvl(it))]);
end
u=BestSol;
% Select features
Pos   = 1:nd; 
Sf    = Pos((u > thres) == 1); 
sFeat = feat(:,Sf);
% Store results
JS.sf = Sf;
JS.ff = sFeat; 
JS.nf = length(Sf);
JS.c  = fbestvl;
JS.f  = feat; 
JS.l  = label;

end
