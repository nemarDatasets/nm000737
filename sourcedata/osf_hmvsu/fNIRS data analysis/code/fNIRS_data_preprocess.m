% % % % % % % data preprocess % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
clear all; 
cd('./2023-06-02_004');

r = SnirfLoad('2023-06-02_004.snirf');

% % % % change light intensity to optical density 
dod = hmrR_Intensity2OD(r.data);  
    
% % % % Beer-Lambert law
dc = hmrR_OD2Conc(dod,r.probe,[6 6]);

% % % % % correlation-based signal improvement to correct for motion artifacts
mlActAuto = {ones(size(dc.dataTimeSeries,1),1)};
data_dc = hmrR_MotionCorrectCbsi(dc,mlActAuto,1);

% % % % % wtc denoise to correct system noise
denoised_hbo = wtc_denoise(data_dc.dataTimeSeries(:,1:3:end), 0.5);
denoised_hbr = wtc_denoise(data_dc.dataTimeSeries(:,2:3:end), 0.5);
denoised_hbt = wtc_denoise(data_dc.dataTimeSeries(:,3:3:end), 0.5);

save('data_preprocessed.mat');
