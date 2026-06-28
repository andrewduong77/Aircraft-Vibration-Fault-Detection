function real_time_vibration_demo(Mdl, fs, faultTypes)

Twin   = 2;
t      = 0:1/fs:Twin-1/fs;
nSteps = 40;

nClasses = numel(faultTypes);
faultSeq = randi(nClasses, nSteps, 1);

fig = figure('Name','Real-Time Vibration Fault Demo','NumberTitle','off');
ax1 = subplot(2,1,1);
ax2 = subplot(2,1,2);

for k = 1:nSteps
    if ~isvalid(fig)
        return;
    end
    
    faultIdx  = faultSeq(k);
    faultName = faultTypes{faultIdx};
    
    sig = generate_vibration_signal(t, fs, faultName);
    feats = extract_vibration_features(sig, fs);
    labelPred = predict(Mdl, feats);
    
    axes(ax1);
    plot(t, sig);
    xlabel('Time (s)'); ylabel('Amplitude');
    title(['True: ' faultName ' | Predicted: ' faultTypes{labelPred}]);
    grid on;
    
    N = numel(sig);
    Y = abs(fft(sig));
    f = (0:N-1)*fs/N;
    
    axes(ax2);
    plot(f(1:floor(N/2)), Y(1:floor(N/2)));
    xlabel('Frequency (Hz)'); ylabel('|Y(f)|');
    title('Magnitude Spectrum');
    xlim([0 500]);
    grid on;
    
    drawnow;
    pause(0.3);
end

end