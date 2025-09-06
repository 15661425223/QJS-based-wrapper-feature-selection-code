function Convergence_curve = QWOA(diedai,getishu,dd,u,l,~,funName)
% SearchAgents_no  种群数量
% Max_iteration 代数
% dim  维度
%lb ub 上下限
dim=dd;
lb= l.*ones( 1,dim );
ub= u.*ones( 1,dim );
bound = zeros(dim,2);
for i =1:dim
    bound(i,:) = [lb(:,i),ub(:,i)];   % 函数自变量的范围
end
Max_iteration=diedai;
%% 种群初始化  种群大小为n，每个鲸鱼的位置由d维和q位表示。
SearchAgents_no=getishu;     
sizepop=SearchAgents_no;       % 种群大小
%% 每个变量的二进制长度
lenchrom =[];
for i =1:dim
    a = 10;
    lenchrom = [lenchrom,a]; % 每个变量的二进制长度
end
%% 初始化种群
chrom=InitPop(sizepop*2,sum(lenchrom));
%% 对种群实施一次测量 得到二进制编码
binary=collapse(chrom); 
%% 求种群个体的适应度值，和对应的十进制值
[fitness,X]=FitnessFunction(binary,lenchrom,lb,ub,dim,funName);         % 使用目标函数计算适应度
%% 记录最佳个体到best
[SortFitness,indexSort] = sort(fitness); % 升序 第一个是最小的
%% 最优参数
Leader_pos = X(indexSort(1),:);
Leader_score = SortFitness(1);
Leader_binary =  binary(indexSort(1),:);
Leader_chrom =  chrom([2*indexSort(1)-1:2*indexSort(1)],:);
Convergence_curve=zeros(1,Max_iteration);%收敛曲线
Convergence_curve(1)=Leader_score;
%% 迭代优化
for t=2:Max_iteration
    
    % 控制参数a
    a=2-t*((2)/Max_iteration);
    % 更新l
    a2=-1+t*((-1)/Max_iteration);
    
    % 参数更新
    for i=1:size(X,1)
        % A和C更新
        r1=rand();
        r2=rand();
        A=2*a*r1-a;  %a=q;r1=r
        C=2*r2;
        % b和l更新
        b=1;
        l=(a2-1)*rand+1;
        
        % 更新个体
        for j=1:size(X,2)
            % 随机数p
            p = rand();
            if p<0.5
                if abs(A)>=1
                    % 搜索觅食机制
                    rand_leader_index = randi([1 SearchAgents_no]);
                    X_rand = X(rand_leader_index, :);
                    D_X_rand=abs(C*X_rand(j)-X(i,j));
                    X(i,j)=X_rand(j)-A*D_X_rand;
                elseif abs(A)<1
                    % 收缩包围机制
                    D_Leader=abs(C*Leader_pos(j)-X(i,j));
                    X(i,j)=Leader_pos(j)-A*D_Leader;
                end
           elseif p>=0.5
                % 螺旋更新位置
                distance2Leader=abs(Leader_pos(j)-X(i,j));
                X(i,j)=distance2Leader*exp(b.*l).*cos(l.*2*pi)+Leader_pos(j);
            end
        end
    end

    %% 量子算法更新位置和最佳适应度
    for i=1:size(X,1)
        %% 越限检查
        Flag4ub=X(i,:)>ub;
        Flag4lb=X(i,:)<lb;
        X(i,:)=(X(i,:).*(~(Flag4ub+Flag4lb)))+ub.*Flag4ub+lb.*Flag4lb;%超过最大值的设置成最大值，超过最小值的设置成最小值
        %% 十进制数据进行二进制转换
        binary(i,:)=bin10decFun(X(i,:),lenchrom,bound);
        %% 计算适应度，并转为十进制
        [fitness,~]=FitnessFunction(binary,lenchrom,lb,ub,dim,funName);
        [lowfitness,Lowindex] = sort(fitness); % 升序 第一个是最小的
        fitness(i) = lowfitness(Lowindex(1));
        % 最优更新
        if fitness(i)<Leader_score
            Leader_score=fitness(i);
            Leader_pos=X(i,:);
            Leader_binary = binary(i,:);
        end
    end

    %% 量子旋转门更新Qgate
    chrom=Qgate(chrom,fitness,Leader_score,binary,Leader_binary);
    binary=collapse(chrom);

    %% 二进制转换为十进制
    for i = 1:size(binary,1)
      X(i,:)=bin2decFun(binary(i,:),lenchrom,bound);  
    end
    %% 计算最佳适应度
    for i=1:size(X,1)
        %% 越限检查
        Flag4ub=X(i,:)>ub;
        Flag4lb=X(i,:)<lb;
        X(i,:)=(X(i,:).*(~(Flag4ub+Flag4lb)))+ub.*Flag4ub+lb.*Flag4lb;%超过最大值的设置成最大值，超过最小值的设置成最小值
        fitness(i)=funTest(X(i,:),funName);
        % 最优更新
        if fitness(i)<Leader_score
            Leader_score=fitness(i);
            Leader_pos=X(i,:);
            Leader_binary = binary(i,:);
            Leader_chrom = chrom(2*i-1:2*i,:);
        end
    end
    Convergence_curve(t)=Leader_score;
end
Best_pos = Leader_pos;
Best_score = Leader_score;
Best_binary = Leader_binary;
Best_chrom = Leader_chrom;
end

