function sig = generate_vibration_signal(t, fs, faultType)

wing_freq      = 5;
fuselage_freq  = 15;
engine_base    = 200;
engine_harm2   = 400;

wing_amp       = 0.3;
fuselage_amp   = 0.2;
engine_amp     = 0.1;
engine2_amp    = 0.05;

wing      = wing_amp      * sin(2*pi*wing_freq     * t);
fuselage  = fuselage_amp  * sin(2*pi*fuselage_freq * t);
engine    = engine_amp    * sin(2*pi*engine_base   * t);
engine2   = engine2_amp   * sin(2*pi*engine_harm2  * t);

noise = 0.05 * randn(size(t));

sig = wing + fuselage + engine + engine2 + noise;

switch lower(faultType)
    case 'normal'
        
    case 'unbalanced_fan'
        fault_amp = 0.25 + 0.05*randn;
        sig = sig + fault_amp * sin(2*pi*engine_base * t);
        
    case 'loose_panel'
        panel_freq = 3 + 0.5*randn;
        panel_amp  = 0.4 + 0.1*randn;
        sig = sig + panel_amp * sin(2*pi*panel_freq * t);
        
    case 'cracked_bracket'
        new_fuselage_freq = fuselage_freq + 1.5;
        fuselage2 = 0.25 * sin(2*pi*new_fuselage_freq * t);
        sig = wing + fuselage2 + engine + engine2 + noise;
        
    case 'bearing_wear'
        hf_noise = 0.15 * randn(size(t));
        sig = sig + hf_noise;
        
    otherwise
        error('Unknown fault type.');
end

sig = sig * (1 + 0.1*randn);

end