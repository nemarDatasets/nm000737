clear all; 

cd('./2023-06-02_004');
[snirf_saved, snirf_loaded, nirs] = snirf_load_save('2023-06-02_004.nirs');

% % % % change light intensity to optical density
d = snirf_loaded.data;   
dod = hmrR_Intensity2OD(d);  

% % % % transform OD to dc(column1=HbO,column2=HbR,column3=HbT)
probe = snirf_loaded.probe;
ppf = [6,6];
dc = hmrR_OD2Conc(dod, probe, ppf);   
hbo = dc.dataTimeSeries(:,1:3:end);
hbr = dc.dataTimeSeries(:,2:3:end);
hbt = dc.dataTimeSeries(:,3:3:end);

% % % % primarily regarding the presence of motion artifacts, baseline shifts and corrupted/saturated channels
% % % % plot OD time series
subplot(3,2,1)
plot(dod.time, dod.dataTimeSeries(:,1:40));  
xlim([0 dod.time(end)]); xlabel('Time (seconds)');
ylim([-1 1]); ylabel('OD (A.U.)');

subplot(3,2,2)
plot(dod.time, dod.dataTimeSeries(:,41:80));
xlim([0 dod.time(end)]); xlabel('Time (seconds)');
ylim([-1 1]); ylabel('OD (A.U.)');

subplot(3,2,3);
imagesc(dod.dataTimeSeries(:,1:40)',[-1,1]);
xlabel('Time (samples)'); ylabel('Channel');

subplot(3,2,4);
imagesc(dod.dataTimeSeries(:,41:80)',[-1,1]);
xlabel('Time (samples)'); ylabel('Channel');
colormap gray;

% % % % plot hbo time series
subplot(3,2,5);
plotTraces(hbo*1000,1:size(hbo,2));    
xlabel('Time (samples)');
ylim([0 size(hbo,2)+1]); ylabel('channel');

subplot(3,2,6);
plotTraces(hbr*1000,1:40); 
xlabel('Time (samples)');
ylim([0 size(hbr,2)+1]); ylabel('channel');

saveas(gcf,'D:\zhuhu\hututu\pro\data\check\2023-06-02_004_1','tif');
close;


% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % 
sf = 7.6;
N = size(hbo,1);
% % % % Calculate frequency range
freq = linspace(0, sf/2, N/2+1);
% % % % Compute Fourier Transform of HbO and HbR
fft_hbo = fft(hbo); % Fourier Transform HbO data
fft_hbo = 2*abs(fft_hbo(1:N/2+1, :)); % Keep only first half
fft_hbr = fft(hbr); % Fourier Transform HbR data
fft_hbr = 2*abs(fft_hbr(1:N/2+1, :)); % Keep only first half
 
% % % % Adjust labels based on sf (sf/2 = max)
freq_list = [0 ,1 ,2,3];
idx = zeros(1, length(freq_list));
for i = 1:length(freq_list)
    dist = abs(freq - freq_list(i));
    minDist = min(dist);
    idx (i) = find(dist == minDist);
end
freq_labels = {'0', '1', '2', '3'};

% % % % plot HbO PSD channel by channel
subplot(1,2,1)
imagesc(fft_hbo', [0,0.0002]);
set(gca, 'XTick', idx, 'XTickLabel', freq_labels);
xlabel('Frequency (Hertz)'); ylabel('Channels');
title ('PSD HbO (channel by channel)');
colorbar;
    
subplot(1,2,2)
imagesc(fft_hbr', [0,0.00008]);
set(gca, 'XTick', idx, 'XTickLabel', freq_labels);   
xlabel('Frequency (Hertz)'); ylabel('Channels');
title ('PSD HbR (channel by channel)');
colorbar;

saveas(gcf, 'D:\zhuhu\hututu\pro\data\check\check2\2023-06-02_004_2','tif');
close;