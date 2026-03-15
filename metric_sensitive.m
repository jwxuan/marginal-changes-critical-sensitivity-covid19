clear;
clc;

load index;

load par_original;
load par_delta;
load par_omicron;

province_cases_ln = zeros(max(index),100);

baseline_par = {par_original,par_delta,par_omicron};


%% a1 sensitive

a1_percents = 0:0.01:1;
a1_sensitive_result = struct();
a1_sensitive_totalCases = zeros(length(a1_percents),1);
a1_sensitive_noCases_days = zeros(length(a1_percents),1);
for j = 1:length(a1_percents)
    percent = a1_percents(j);
    fieldName = ['p', num2str(percent*100)];
    res = sensitive(changePar_percent(baseline_par,2,percent),index);
    a1_sensitive_result.(fieldName) = res;
    a1_sensitive_totalCases(j) = res.anly_res.total_cases;
    a1_sensitive_noCases_days(j) = res.anly_res.noCases_days;
end

%% t1 sensitive

t1_adds = 0:0.01:8;
t1_sensitive_result = struct();
t1_sensitive_totalCases = zeros(length(t1_adds),1);
t1_sensitive_noCases_days = zeros(length(t1_adds),1);
for j = 1:length(t1_adds)
    add = t1_adds(j);
    fieldName = ['add', num2str(add*100)];
    res = sensitive(changePar_add(baseline_par,6,add),index);
    t1_sensitive_result.(fieldName) = res;
    t1_sensitive_totalCases(j) = res.anly_res.total_cases;
    t1_sensitive_noCases_days(j) = res.anly_res.noCases_days;
end

%% a2 sensitive

a2_percents = 0:0.01:0.999;
a2_sensitive_result = struct();
a2_sensitive_totalCases = zeros(length(a2_percents),1);
a2_sensitive_noCases_days = zeros(length(a2_percents),1);
for j = 1:length(a2_percents)
    percent = a2_percents(j);
    fieldName = ['p_', num2str(percent*100)];
    res = sensitive(changePar_percent(baseline_par,4,-percent),index);
    a2_sensitive_result.(fieldName) = res;
    a2_sensitive_totalCases(j) = res.anly_res.total_cases;
    a2_sensitive_noCases_days(j) = res.anly_res.noCases_days;
end

%% a1+t1 sensitive

a1_percents_bar = [0,0.05,0.1,0.2,0.2,0.3];
t1_adds_bar = [0,1,1,1,2,3];
a1t1_sensitive_result = struct();
a1t1_sensitive_totalCases = zeros(length(a1_percents_bar),1);
a1t1_sensitive_noCases_days = zeros(length(a1_percents_bar),1);
for j = 1:length(a1_percents_bar)
    percent = a1_percents_bar(j);
    add = t1_adds_bar(j);
    fieldName = ['p', num2str(percent*100),'add',num2str(add)];
    disp(fieldName);
    par = changePar_percent(baseline_par,2,percent);
    par = changePar_add(par,6,add);
    res = sensitive(par,index);
    a1t1_sensitive_result.(fieldName) = res;
    a1t1_sensitive_totalCases(j) = res.anly_res.total_cases;
    a1t1_sensitive_noCases_days(j) = res.anly_res.noCases_days;
end



%% figure
figure
fontsize = 12;
tiled_handle = tiledlayout(3,1,'TileSpacing','tight','Padding','compact');

% a1
nexttile;

plot(a1_percents,a1_sensitive_totalCases,'-');
ylabel('Total cases(log scale)','FontSize',fontsize);
ax = gca;
title('(a)','FontSize',fontsize);
set(gca,'FontName','Times New Roman');
ax.YColor = [0, 0.4470, 0.7410];
set(gca, 'YScale', 'log');
xlim([-0.02,1.02]);
xlabel('$a_1\ \mathrm{increase\ percent}$','FontSize',fontsize,'Interpreter','latex');

yyaxis right
plot(a1_percents,a1_sensitive_noCases_days,'--');
ylabel('Cumulative days','FontSize',fontsize);
ax.YColor = [0.8500, 0.3250, 0.0980];

% t1
nexttile;
plot(t1_adds,t1_sensitive_totalCases,'-');
ylabel('Total cases(log scale)','FontSize',fontsize);

ax = gca;
title('(b)','FontSize',fontsize);
set(gca,'FontName','Times New Roman');
ax.YColor = [0, 0.4470, 0.7410];
ax.YScale = 'log';
xlim([-0.2,8.2]);
xlabel('$t_1\ \mathrm{increase}$','FontSize',fontsize,'Interpreter','latex');

yyaxis right
plot(t1_adds,t1_sensitive_noCases_days,'--');
ylabel('Cumulative days','FontSize',fontsize);
ax.YColor = [0.8500, 0.3250, 0.0980];

% a2
nexttile;

plot(a2_percents,a2_sensitive_totalCases,'-');
ylabel('Total cases(log scale)','FontSize',fontsize);
ax.YScale = 'log';
ax = gca;
title('(c)','FontSize',fontsize);
set(gca,'FontName','Times New Roman');
ax.YColor = [0, 0.4470, 0.7410];
ax.YScale = 'log';
xlim([-0.02,1.02]);
xlabel('$a_2\ \mathrm{decrease\ percent}$','FontSize',fontsize,'Interpreter','latex');

yyaxis right
plot(a2_percents,a2_sensitive_noCases_days,'--');
ylabel('Cumulative days','FontSize',fontsize);
ax.YColor = [0.8500, 0.3250, 0.0980];


%%

plot(a1_percents,a1_sensitive_totalCases,'-',t1_adds,t1_sensitive_totalCases,'k-.');
legend('$a_1$','$t_1$','Location','northwest','Interpreter', 'latex');

title('(a)','FontSize',fontsize);
set(gca,'FontName','Times New Roman');
xlim([-0.02,1.02]);


nexttile;
plot(a2_percents,a2_sensitive_totalCases,'k--');
legend('$a_2$','Location','northwest','Interpreter', 'latex');
ylabel('Total cases','FontSize',fontsize);
title('(b)','FontSize',fontsize);
set(gca,'FontName','Times New Roman');
xlim([-1.02,0.02]);

nexttile;
plot(a1_percents,a1_sensitive_noCases_days,'r-',...
    t1_adds,t1_sensitive_noCases_days,'k-.');
legend('$a_1$','$a_2$','$t_1$', ...
    'Location','southwest','Interpreter', 'latex');
ylabel('Cumulative days','FontSize',fontsize);
title('(c)','FontSize',12);
set(gca,'FontName','Times New Roman');
xlim([-0.02,1.02]);

nexttile;
plot(a2_percents,a2_sensitive_noCases_days,'k--');
legend('$a_2$','Location','northwest','Interpreter', 'latex');
ylabel('Cumulative days','FontSize',fontsize);
title('(d)','FontSize',12);
set(gca,'FontName','Times New Roman');
xlim([-1.02,0.02]);

%%

function res = changePar_percent(par_cell,row_index,percent)
    [par_original,par_delta,par_omicron] = par_cell{:};
    par_original(row_index,:) = par_original(row_index,:).*(1+percent);
    par_delta(row_index,:) = par_delta(row_index,:).*(1+percent);
    par_omicron(row_index,:) = par_omicron(row_index,:).*(1+percent);
    res = {par_original,par_delta,par_omicron};
end

function res = changePar_add(par_cell,row_index,num)
    [par_original,par_delta,par_omicron] = par_cell{:};
    par_original(row_index,:) = par_original(row_index,:)+num;
    par_delta(row_index,:) = par_delta(row_index,:)+num;
    par_omicron(row_index,:) = par_omicron(row_index,:)+num;
    res = {par_original,par_delta,par_omicron};
end

function res = sensitive(par,province_index)
    cases_ln = zeros(max(province_index),100);
    [par_original,par_delta,par_omicron] = par{:};
    [cases_ln,cases_original] = calcNewCases(par_original,cases_ln,province_index);
    [cases_ln,cases_delta] = calcNewCases(par_delta,cases_ln,province_index);
    [cases_ln,cases_omicron] = calcNewCases(par_omicron,cases_ln,province_index);
    cases = exp(cases_ln);
    cases(cases==1) = 0;
    province_total_cases = sum(cases,2);
    total_cases = sum(province_total_cases);
    noCases_index = find(sum(cases,1) == 0);
    noCases_days = length(noCases_index);
    mean_noCases_duration = mean(diff(noCases_index));
    peak_noCases_duration = max(diff(noCases_index));
    res = struct();
    res.cases_ln = cases_ln;
    strain_cases = struct('original',cases_original,'delta',cases_delta,'omicron',cases_omicron);
    anly_res = struct('total_cases',total_cases, ...
        'noCases_days',noCases_days,...
        'mean_noCases_duration',mean_noCases_duration,...
        'peak_noCases_duration',peak_noCases_duration ...
        );
%     disp(anly_res);
    res.strain_cases = strain_cases;
    res.anly_res = anly_res;
end


function [new_res,strain_cases] = calcNewCases(par,res,province_index)
    startTimeOrder = par(1,:);
    a1=par(2,:);b1=par(3,:);
    a2=par(4,:);b2=par(5,:);
    t1=par(6,:);t2=par(7,:);
    strain_cases = zeros(max(province_index),10);
    for i=1:size(par,2)
        if a1(i)~=0
            incrPar = [a1(i) b1(i)];
            descPar = [a2(i) b2(i)];
            t = [t1(i) t2(i)];
            cases = LinearMod(incrPar,descPar,t);
            strain_cases(province_index(i), ...
                startTimeOrder(i):startTimeOrder(i)+length(cases)-1 ...
                ) = cases;
            res(province_index(i), ...
                startTimeOrder(i):startTimeOrder(i)+length(cases)-1 ...
                ) = cases;
        end
    end
    new_res = res;
end