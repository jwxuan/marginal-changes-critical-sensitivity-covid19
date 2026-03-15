function result=PloyfitSSXJ(growth_series,decline_series)
    growth_t = 0:1:length(growth_series)-1;
    growth_lny = log(growth_series);
    figure;
    growth_par = polyfit(growth_t',growth_lny',1);
    growth_fit = polyval(growth_par,growth_t);
    hold on;
    plot(growth_t,growth_lny,'o',growth_t,growth_fit,'-sr')
    growth_t_delay=-growth_par(2)/growth_par(1):0.01:(length(growth_series)-1);
    growth_fit_delay=growth_par(1)*growth_t_delay+growth_par(2);
    plot(growth_t_delay,growth_fit_delay,'-')
    line([0 0],[0 max(growth_fit)+1],'LineStyle','--')

    t1 = length(growth_t)-1;
    decline_t = 0:1:length(decline_series)-1;
    decline_lny = log(decline_series);
    decline_par = polyfit(decline_t',decline_lny',1);
    decline_fit = polyval(decline_par,decline_t);
    plot(decline_t+t1,decline_lny,'o',decline_t+t1,decline_fit,'-sr')
    decline_t_delay=0:0.01:(-decline_par(2)/decline_par(1));
    decline_fit_delay=decline_par(1)*decline_t_delay+decline_par(2);
    plot(decline_t_delay+t1,decline_fit_delay,'r-');
    hold off;

    result = struct();
    result.growth_par = growth_par;
    result.decline_par = decline_par;
    result.actual = [growth_series,decline_series];
    result.fit = [growth_fit,decline_fit];
    result.mse = mean((result.actual-result.fit).^2);
    result.mape = mean(abs(result.actual-result.fit)/result.actual)*100;
    result.smape = mean(abs(result.actual-result.fit)/(result.actual+result.fit) * 2)*100;
end