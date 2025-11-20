% function main
% IRI2020.m INPUTS
%   latitude(deg), longitude(deg), time(datenum or datetime), altitude(km)
%
% OUTPUTS
%   structure with fields
%   latitude(deg), longitude(deg), time(datetime), altitude(km),
%   electron density (Ne/m^3) and various profile parameters
clc;clear;

OutData = IRI2020(36,120,[2019 5 1 4 0 0],100:10:1000);

figure;
plot(OutData.Te,OutData.alt,'k-');
set(gca,'XMinorTick','on','YMinorTick','on');
xlabel('IED/(km)','fontsize',8);ylabel('Height/(km)','fontsize',8);
set(gca,'fontsize',8,'fontname','times')