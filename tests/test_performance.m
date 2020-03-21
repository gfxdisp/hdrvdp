% test metric performance

%test = pfs_read_luminance( 'threshold_stimuli/hex_patterns/stimuli/t_12.exr' );
%reference = pfs_read_luminance( 'threshold_stimuli/hex_patterns/stimuli/r_12.exr' );

%test = pfs_read_luminance( 'threshold_stimuli/rovamo/stimuli/t_34.exr' );
%reference = pfs_read_luminance( 'threshold_stimuli/rovamo/stimuli/r_34.exr' );

test = pfs_read_luminance( '../threshold_stimuli/nachmias/stimuli/t_08.exr' );
reference = pfs_read_luminance( '../threshold_stimuli/nachmias/stimuli/ref.exr' );

tic

options = { 'psych_func_slope', 0.5441 }; %{ 'no_masking', 'true' };

res = hdrvdp3( 'detection', test, reference, 'luminance', 64, options );

toc

fprintf( 1, 'P_det = %g\nQ = %g\n', res.P_det, res.Q);
