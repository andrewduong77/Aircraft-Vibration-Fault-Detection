%% Aircraft Vibration & Fault Detection Project (R2015a Compatible)
clear; close all; clc;

%% Parameters
fs        = 2000;      % sampling frequency (Hz)
T         = 10;        % duration (s)
t         = 0:1/fs:T-1/fs;
nSamples  = numel(t);

% Number of signals per class
nPerClass = 80;

rng(1); % reproducibility

%% Define fault types
faultTypes = { ...
    'normal', ...           
    'unbalanced_fan', ...   
    'loose_panel', ...      
    'cracked_bracket', ...  
    'bearing_wear' ...      
};

nClasses = numel(faultTypes);

%% Generate dataset
fprintf('Generating dataset...\n');

allFeatures = [];
allLabels   = [];

for c = 1:nClasses
    for k = 1:nPerClass
        sig = generate_vibration_signal(t, fs, faultTypes{c});
        feats = extract_vibration_features(sig, fs);
        allFeatures = [allFeatures; feats];
        allLabels   = [allLabels; c];
    end
end

fprintf('Dataset size: %d samples, %d features\n', size(allFeatures,1), size(allFeatures,2));

%% Train/test split
cv = cvpartition(allLabels, 'HoldOut', 0.3);
Xtrain = allFeatures(training(cv), :);
Ytrain = allLabels(training(cv), :);
Xtest  = allFeatures(test(cv), :);
Ytest  = allLabels(test(cv), :);

%% Train multi-class SVM using ECOC (R2015a compatible)
fprintf('Training ECOC-SVM classifier...\n');

svmTemplate = templateSVM('KernelFunction','rbf','Standardize',true);

Mdl = fitcecoc(Xtrain, Ytrain, ...
    'Learners', {svmTemplate}, ...   % <-- MUST be a cell array in R2015a
    'ClassNames', 1:nClasses);

%% Evaluate
Ypred = predict(Mdl, Xtest);
acc   = mean(Ypred == Ytest);
fprintf('Test accuracy: %.2f %%\n', acc*100);

%% Confusion matrix (R2015a compatible)
C = confusionmat(Ytest, Ypred);

figure;
imagesc(C);
colormap('hot');
colorbar;
title('Confusion Matrix - Vibration Fault Classifier');
xlabel('Predicted Class');
ylabel('True Class');
set(gca,'XTick',1:nClasses,'XTickLabel',faultTypes);
set(gca,'YTick',1:nClasses,'YTickLabel',faultTypes);

%% Example plots
fprintf('Plotting example signals...\n');
figure;
for c = 1:nClasses
    sig = generate_vibration_signal(t, fs, faultTypes{c});
    subplot(nClasses,2,2*c-1);
    plot(t, sig);
    xlabel('Time (s)'); ylabel('Amplitude');
    title(['Time Signal - ' faultTypes{c}]);
    
    subplot(nClasses,2,2*c);
    N = numel(sig);
    Y = abs(fft(sig));
    f = (0:N-1)*fs/N;
    plot(f(1:floor(N/2)), Y(1:floor(N/2)));
    xlabel('Frequency (Hz)'); ylabel('|Y(f)|');
    title(['Spectrum - ' faultTypes{c}]);
    xlim([0 500]);
end
% sgtitle('Example Time & Frequency Responses for Each Fault Type');

annotation('textbox', [0 0.95 1 0.05], ...
    'String', 'Example Time & Frequency Responses for Each Fault Type', ...
    'HorizontalAlignment', 'center', ...
    'FontSize', 14, ...
    'FontWeight', 'bold', ...
    'LineStyle', 'none');

%% Real-time simulation
fprintf('Starting simple real-time simulation...\n');
real_time_vibration_demo(Mdl, fs, faultTypes);