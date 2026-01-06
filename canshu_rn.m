%%
% f_el_op=45*7;%$/MWH
% f_hfc_op=84*7;%$/MWH
% f_ess_op=30*7;%$/MWH
% f_hss_op=50*7;%$/MWH
% f_pw_cut=2000;%$/MWH
% f_pv_cut=2000;%$/MWH
% f_dg_op=1400;%$/MWH
% kud=f_dg_op*3.5;

c_el_op=45*7;%$/MWH
c_el_su=65*7;%$/MWH
c_el_sd=65*7;%$/MWH

c_hfc_op=84*7;%$/MWH
% f_ess_op=30*7;%$/MWH
% f_hss_op=50*7;%$/MWH
c_pw_cut=2000;%$/MWH
c_pv_cut=2000;%$/MWH

c_dg_op=1400;%$/MWH

kud=1100;
%% Êý¾Ý
[PLOAD_FORCAST,PPW_FORCAST,PPV_FORCAST]=forcast_pw_pl();
%%
% figure()
% hold on
% plot(PPW_FORCAST)
% plot(PLOAD_FORCAST)
% legend('PW','PL')
% sum(sum( (PPW_FORCAST-PLOAD_FORCAST) ))*(1/60)/24

%% 
kt=15;
rng(1)
rr=1+(0.01*randn(3,96));
for t=1:1440/kt
PPW_FORCAST_rn(:,t)=mean(PPW_FORCAST(:,kt*(t-1)+1:kt*t));
PPV_FORCAST_rn(:,t)=mean(PPV_FORCAST(:,kt*(t-1)+1:kt*t));
PLOAD_FORCAST_rn(:,t)=mean(PLOAD_FORCAST(:,kt*(t-1)+1:kt*t));
end
PPW_FORCAST_rn=rr(1,:).*PPW_FORCAST_rn;
PPV_FORCAST_rn=rr(2,:).*PPV_FORCAST_rn;
PLOAD_FORCAST_rn=rr(3,:).*PLOAD_FORCAST_rn;

%
% figure()
% hold on
% plot(PPW_FORCAST_rn)
% plot(PPV_FORCAST_rn)
% plot(PLOAD_FORCAST_rn)
% legend('PW','PV','PL')

