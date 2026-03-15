clear;
clc;
load mean_data;
%%
figure
tiled_handle = tiledlayout(4,2,'TileSpacing','tight','Padding','compact');

col=[1 0 0; 0 1 0; 0 0 1];
ls={'-','--','-.',':','-*','-+'};
lineWidth=1.2;
markSize=3;

%% growth rate a1
a1=mean_data(1,:);b1=mean_data(2,:);
a2= mean_data(4,:);b2=mean_data(5,:);
t1=mean_data(3,:);
t2=mean_data(12,:);

y1=zeros(length(a1),10);
y11=zeros(length(a1),10);

a10=a1;
p=[0 0.05 0.1 0.3 0.5 0.7];

nexttile(1)
for j=1:length(p)
    a1=a10+a10*p(j);
    for i=1:length(a1)
        Par1=[a1(i) b1(i)];
        Par2=[a2(i) b2(i)];
        t=[round(t1(i)) round(t2(i))];
        f=LinearMod_delay(Par1,Par2,t);
        y11(i,1:length(f))=f;
        
        % plot
        hold on;
        plot(y11(i,:),char(ls(j)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
    end
    hold off;
end

legend('Original','Delta','Omicron','Box','off');


peakValue_a1=zeros(3,length(p));
cumCases_a1=zeros(3,length(p));
duration_a1=zeros(3,length(p));

nexttile(2)
for i=1:length(a1)
    for j=1:length(p)
        a1=a10+a10*p(j);

        Par1=[a1(i) b1(i)];
        Par2=[a2(i) b2(i)];
        t=[round(t1(i)) round(t2(i))];
        f=LinearMod_delay(Par1,Par2,t);
        y1(i,1:length(f))=f;
        
        % record
        peakValue_a1(i,j)=max(exp(y1(i,:)));
        cumCases_a1(i,j)=sum(exp(y1(i,:)));
        duration_a1(i,j)=length(find(y1(i,:)~=0));
    
        % plot
        hold on;
        plot(exp(y1(i,:)),char(ls(j)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
    end
    hold off;
end

legend('$\bar{a_1}$','$\bar{a_1}+0.05\bar{a_1}$', ...
    '$\bar{a_1}+0.1\bar{a_1}$','$\bar{a_1}+0.3\bar{a_1}$', ...
    '$\bar{a_1}+0.5\bar{a_1}$','$\bar{a_1}+0.7\bar{a_1}$', ...
    'interpreter','latex','Box', 'off')

%% growth duration t1
a1=mean_data(1,:);b1=mean_data(2,:); 
a2= mean_data(4,:);b2=mean_data(5,:);
t1=mean_data(3,:);
t2=mean_data(12,:);

y2=zeros(length(a1),10);

t10=t1;p=[0 1 2 3 5 7];

peakValue_t1=zeros(3,length(p));
cumCases_t1=zeros(3,length(p));
duration_t1=zeros(3,length(p));

for i=1:length(a1)
    for j=1:length(p)
        t1=t10+p(j);
        Par1=[a1(i) b1(i)];
        Par2=[a2(i) b2(i)];
        t=[round(t1(i)) round(t2(i))];
        f=LinearMod_delay(Par1,Par2,t);
        y2(i,1:length(f))=f;
        % records
        peakValue_t1(i,j)=max(exp(y2(i,:)));
        cumCases_t1(i,j)=sum(exp(y2(i,:)));
        duration_t1(i,j)=length(find(y2(i,:)~=0));
    
        % plot
        nexttile(3)
        hold on
        plot(y2(i,:),char(ls(j)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
        hold off
        nexttile(4)
        hold on
        plot(exp(y2(i,:)),char(ls(j)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
        hold off
    end
end

legend('$\bar{t_1}$', ...
    '$\bar{t_1}+1$', ...
    '$\bar{t_1}+2$', ...
    '$\bar{t_1}+3$', ...
    '$\bar{t_1}+5$', ...
    '$\bar{t_1}+7$', ...
    'interpreter','latex','Box', 'off')

%% decline rate a2
a1=mean_data(1,:);b1=mean_data(2,:); 
a2= mean_data(4,:);b2=mean_data(5,:); 
t1=mean_data(3,:);
t2=mean_data(12,:);

y4=zeros(length(a1),10);

a20=a2;p=[0 0.05 0.1 0.3 0.5 0.7];

peakValue_a2=zeros(3,length(p));
cumCases_a2=zeros(3,length(p));
duration_a2=zeros(3,length(p));

for i=1:length(a1)
    for j=1:length(p)
        a2=a20-a20*p(j);
        Par1=[a1(i) b1(i)];
        Par2=[a2(i) b2(i)];
        t=[round(t1(i)) round(t2(i))];
        f=LinearMod_delay(Par1,Par2,t);
        y4(i,1:length(f))=f;
        % records
        peakValue_a2(i,j)=max(exp(y4(i,:)));
        cumCases_a2(i,j)=sum(exp(y4(i,:)));
        duration_a2(i,j)=length(find(y4(i,:)~=0));
    
        % plot
        nexttile(5)
        hold on
        plot(y4(i,:),char(ls(j)),'color',col(:,i),'LineWidth',1.2,'MarkerSize',3);
        hold off
        nexttile(6)
        hold on
        plot(exp(y4(i,:)),char(ls(j)),'color',col(:,i),'LineWidth',1.2,'MarkerSize',3);
        hold off
    end
end

legend('$\bar{a_2}$', ...
    '$\bar{a_2}+0.05\bar{a_2}$', ...
    '$\bar{a_2}+0.1\bar{a_2}$', ...
    '$\bar{a_2}+0.3\bar{a_2}$', ...
    '$\bar{a_2}+0.5\bar{a_2}$', ...
    '$\bar{a_2}+0.7\bar{a_2}$', ...
    'interpreter','latex','Box', 'off')

%% RC 3 6 8
% a1=mean_data(1,:);
b1=mean_data(2,:); 
a2= mean_data(4,:);b2=mean_data(5,:); 
t1=mean_data(3,:);
t2=mean_data(12,:);

y3=zeros(length(a1),10);

Rc=[4 6 8];

peakValue_b1=zeros(3,3);
cumCases_b1=zeros(3,3);
duration_b1=zeros(3,3);

for i=1:length(a1)
    k=1;
    a1=(Rc-1)/5 ;

    Par1=[a1(i) b1(i)];
    Par2=[a2(i) b2(i)];
    t=[round(t1(i)) round(t2(i))];
    f=LinearMod_delay(Par1,Par2,t);
    y3(i,1:length(f))=f;
    
    % records
    peakValue_b1(i,k)=max(exp(y3(i,:)));
    cumCases_b1(i,k)=sum(exp(y3(i,:)));
    duration_b1(i,k)=length(find(y3(i,:)~=0));
    
    % plot
    nexttile(7)
    hold on
    plot(y3(i,:),char(ls(k)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
    hold off
  
    nexttile(8)
    hold on
    plot(exp(y3(i,:)),char(ls(k)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
    hold off
end
nexttile(7)
legend('$R_c=4$','$R_c=6$','$R_c=8$','interpreter','latex','Box', 'off')
%%
for plot_i = 1:8
    nexttile(plot_i);
    xlabel('$t$',Interpreter='latex');
    set(gca,'FontName','Times New Roman');
    title(['(',char(96+plot_i),')'])
    if mod(plot_i,2)==1
        ylabel('Daily cases(ln)');
        ylim([0,10]);
    else
        ylabel('Daily cases')
    end
end

nexttile(7);
ylim([0,20]);
 
%%
f_handle = figure();
subplot(5,3,15)

for i=1:length(a1)
    k=1;
    a1=(Rc-1)/5 ;

    Par1=[a1(i) b1(i)];
    Par2=[a2(i) b2(i)];
    t=[round(t1(i)) round(t2(i))];
    f=LinearMod_delay(Par1,Par2,t);
    y3(i,1:length(f))=f;
    
    % plot
    hold on
    plot(exp(y3(i,:)),char(ls(k)),'color',col(:,i),'LineWidth',lineWidth,'MarkerSize',markSize);
    hold off
end

xlim([0,50]);
ylim([0,1400]);
set(gca,'FontName','Times New Roman');
 
