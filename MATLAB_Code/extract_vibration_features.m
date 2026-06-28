function feats = extract_vibration_features(sig, fs)

sig = sig(:);
N   = numel(sig);

rms_val   = rms(sig);
ptp_val   = max(sig) - min(sig);
kurt_val  = kurtosis(sig);
skew_val  = skewness(sig);

Y = abs(fft(sig));
f = (0:N-1)*fs/N;

halfN = floor(N/2);
Yh    = Y(1:halfN);
fh    = f(1:halfN);

[~, idxSorted] = sort(Yh, 'descend');
dom1_freq = fh(idxSorted(1));
dom2_freq = fh(idxSorted(2));

spec_centroid = sum(fh(:).*Yh(:)) / sum(Yh(:) + eps);

low_band   = fh >= 0   & fh < 50;
mid_band   = fh >= 50  & fh < 300;
high_band  = fh >= 300 & fh < 800;

bp_low  = sum(Yh(low_band).^2);
bp_mid  = sum(Yh(mid_band).^2);
bp_high = sum(Yh(high_band).^2);

feats = [ ...
    rms_val, ...
    ptp_val, ...
    kurt_val, ...
    skew_val, ...
    dom1_freq, ...
    dom2_freq, ...
    spec_centroid, ...
    bp_low, ...
    bp_mid, ...
    bp_high ...
    ];

end