function distrib_hdrvdp_marking( datasets, fit_options, datasetdir, extra_options )

if( ~exist( 'extra_options', 'var' ) )
    extra_options = '';
end

eopts = strsplit( extra_options, ',' );
extra_options = {};
for kk=1:length( eopts )
    ind_eq = strfind( eopts{kk}, '=' );
    value = eopts{kk}(ind_eq+1:end);
    if( value(1) == '-' || ...
            all(isstrprop( value(2:end), 'digit' ) | value(2:end)=='.' ) )
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            str2double( value ) );
    elseif( ismember( value, { 'true', 'false' } ) )
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            strcmp( value, 'true' ) );
    else
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            value );
    end
end


if( ~exist( 'datasetdir', 'var' ) || isempty( datasetdir ) )
    %datasetdir='/home/mantiuk/projects/threshold_stimuli';
    datasetdir='e:/projects/fraunhofer/locovis/experiments/experiment_lici_marking/';
end

if( strcmp( datasets((end-8):end), 'train.txt' ) )
    % Use a text file with the test and training set description
    ds = {};
    bn = {};
    fh = fopen( fullfile( datasetdir, datasets ), 'r' );
    ln = fgetl(fh);
    p = 1;
    while ischar(ln)
        C = strsplit( ln, '/' );
        ds{p} = C{1};
        bn{p} = C{2};
        ln = fgetl(fh);
        p = p+1;
    end
    fclose(fh);
    TS = dataset( { ds', 'dataset' }, { bn', 'base_fname' } );
    
    DSs = unique( TS.dataset );
    D = [];
    for kk=1:length(DSs)
        TSs = TS( strcmp( TS.dataset, DSs{kk} ), : );
        Dn = dataset( 'file', fullfile( datasetdir, ['marking_' DSs{kk}], 'marking_stimuli.csv' ), 'delimiter', ',' );
        Dn.dataset = repmat( { DSs{kk} }, [length(Dn) 1] );
        
        Dn = Dn(ismember(Dn.base_fname,TSs.base_fname),:);
        
        D = vertcat( D, Dn );
    end
    1;
    
else
    
    TS = strsplit( datasets, ':' );
    TS_weights = ones(size(TS));
    
    D = [];
    % Handle "* W" weight per dataset
    for kk=1:length(TS)
        ind_mul = strfind( TS{kk}, '*' );
        if( ~isempty( ind_mul ) )
            TS_weights(kk) = str2double( TS{kk}((ind_mul+1):end) );
            TS{kk} = TS{kk}(1:(ind_mul-1));
        end
        
        Dn = dataset( 'file', fullfile( datasetdir, ['marking_' TS{kk}], 'marking_stimuli.csv' ), 'delimiter', ',' );
        Dn.dataset = repmat( { TS{kk} }, [length(Dn) 1] );
        
        D = vertcat( D, Dn );
    end
    
end

%fprintf( 2, 'W %g\n', TS_weights );

%fprintf( 2, 'Total %d tests found', length(D) )

fit_for_options = strsplit( fit_options, ':' );

N = length( fit_for_options );

wait_time_total = 0;
computing_time_total = 0;
io_time_total = 0;
n_computed = 0;

debug = false;

while( true )
    
    if debug
        fprintf( 2, 'Waiting for input\n' );
    end
    tic;
    line = input(char(0),'s');
    wait_time = toc;
    wait_time_total = wait_time_total + wait_time;
    
    if debug
        fprintf( 2, 'Received %s, processing...\n', line );
    end
    
    if( isempty( line ) )
        break;
    end
    
    command = line(1);
    
    remain = line(3:end);
    params = {};
    ind = 1;
    while true
        [str, remain] = strtok(remain, ' ');
        if isempty(str),  break;  end
        params{ind} = str2double( str );
        if( isnan( params{ind} ) )
            params{ind} = str;
        end
        ind = ind + 1;
    end
    
    %    params = textscan( line, '%f' );
    %    params = params{1};
    switch command
        case { 'C', 'T' }
            
            if( length(params) ~= N+1 )
                error( 'Expecting exactly %d parameters per line', N+1 );
            end
            
            component_index = params{1}+1;
            [options, local_opt] = get_options( component_index );
            
            [img_test, img_reference, marking] = load_component_imgs( component_index );
            
            im_sz = size(img_test);
            if( length(im_sz) == 2 || im_sz(3) == 1 )
                local_opt.color_encoding = 'luminance';
            else
                local_opt.color_encoding = 'rgb-bt.709';
            end
            
            tic;
            res = run_metric( img_test, img_reference, local_opt, options );
            
            det_size = size(marking);
            P_map = imresize( res.P_map, det_size, 'box' );
            
            % MSE fiitness
            %fitness = sum( (P_map(:) - marking(:)).^2 );
            
            % Precomputed p(k[i]) for LICI side-by-side
            %            mark_x = [0    0.0526    0.1053    0.1579    0.2105    0.2632    0.3158    0.3684    0.4211    0.4737    0.5263    0.5789    0.6316    0.6842 0.7368    0.7895    0.8421    0.8947    0.9474    1.0000];
            %            mark_p = [0.2411    0.1626    0.0830    0.0555    0.0407    0.0345    0.0331    0.0334    0.0283    0.0381    0.0245    0.0259    0.0226    0.0201 0.0230    0.0335    0.0358    0.0336    0.0205    0.0102];
            %            P_mark = interp1( mark_x, mark_p, marking );
            
            if( 1 )
                fitness = -mes_likelihood_pobs(P_map, marking, datasetdir, D.dataset{component_index});
            else
                % Likelihood-based fittness funtion
                No = local_opt.obs_num; % number of observers
                P_mist = local_opt.p_mist;
                P_obs = local_opt.p_obs;
                l_map = binopdf( round(marking * No), No, P_mist + (1-P_mist)*P_map*P_obs ); % ./ P_mark;
                
                %fitness = mean( (P_map(:)-marking(:)).^2 );
                fitness = -mean(log(max(l_map(:),1e-100)));
            end
            
            %fitness = (res.C_max-1).^2 * TS_weights(T{component_index}.testset_index);
            %            fitness = (log10(res.C_max/c_thr)).^2 * TS_weights(T{component_index}.testset_index);
            
            computing_time = toc;
            computing_time_total = computing_time_total + computing_time;
            n_computed = n_computed + 1;
            if mod( n_computed-1, 100 ) == 99
              fprintf( 2, 'Mean time in seconds (wait:io:computing) = (%g:%g:%g)\n', wait_time_total/n_computed, ...
                       io_time_total/n_computed, computing_time_total/n_computed );

            end
            
            if debug
                fprintf( 2, 'Fitness computed for component %d, sending the result: %g\n', component_index, fitness );
            end
            
            fprintf('%f\n', fitness );
            
        case 'N'
            fprintf('%d\n', length(D) );
            
        otherwise
            error( 'Unknown command' );
    end
    
    
end

t_total = wait_time_total + io_time_total + computing_time_total;
fprintf( 2, 'Time ratio (wait:io:computing) = (%.3g:%.3g:%.3g)\n', wait_time_total/t_total*100, ...
    io_time_total/t_total*100, computing_time_total/t_total*100 );

fprintf( 2, 'Time in seconds (wait:io:computing) = (%g:%g:%g)\n', wait_time_total, ...
    io_time_total, computing_time_total );

fprintf( 2, 'Closing matlab worker\n' );
%    if( ~isempty( stats_file ) )
%      fh_stats = fopen( stats_file, 'a' );
%      fprintf( fh_stats, 'Computing time: %g secs  (%g%% active)\n', computing_time, computing_time/(wait_time+computing_time)*100 );
%      fclose( fh_stats );
%    end


    function [img_test, img_reference, marking] = load_component_imgs( component_index )
        tic;
        base_path = fullfile( datasetdir, [ 'marking_' D.dataset{component_index}], D.base_fname{component_index} );
        img_test = imread2double( [base_path '-test.png'] );
        img_reference = imread2double( [base_path '-reference.png'] );
        
        det_size = ceil([size(img_test,1) size(img_test,2)]/8);
        marking = mean( double(imread( [base_path '-marking.png'] )), 3 );
        marking = imresize( marking, det_size, 'box' )/255;
        io_time = toc;
        io_time_total = io_time_total + io_time;
    end

    function [options, local_opt] = get_options( component_index )
        %opt = cat( 2, extra_options, T{component_index}.options );
        options = extra_options;
        
        for kk=1:N
            % Check if the option applies only to a specific testset(s)
            ind_rngspec = strfind( fit_for_options{kk}, '{' );
            if isempty(ind_rngspec)
                error( 'Missing range specification in fitiing param' );
            end
            opt_name = fit_for_options{kk}(1:(ind_rngspec-1));
            ind = strfind( fit_for_options{kk}, '@' );
            if( ~isempty( ind ) )
                if( isempty( strfind( fit_for_options{kk}((ind+1):end), D.dataset{component_index}) ) )
                    continue;
                end
            end
            options = cat( 2, options, opt_name, params{kk+1} );
        end
        
        % Extract local options used by the metric script
        local_opt = struct();
        local_opt.pixels_per_degree = D.ppd(component_index);
        local_opt.peak_lum = D.peak_lum(component_index);
        local_opt.obs_num = D.n(component_index);
        local_opt.threshold_p = 0.5;
        local_opt.p_mist = 0.03;
        local_opt.p_obs = 0.97;
        local_opt.metric='hdrvdp';
        local_opt.task='side-by-side';
        for kk=1:2:length(options)
            if isfield( local_opt, options{kk} )
                local_opt.(options{kk}) = options{kk+1};
            end
        end
        
    end

    function res = run_metric( img_test, img_reference, local_opt, options )
        switch( local_opt.metric )
            case 'met_abs'
                res = met_abs( img_test, img_reference, options );
            case 'met_abs_mask'
                res = met_abs_mask( img_test, img_reference, options );
            case 'met_ssim'
                res = met_ssim( img_test, img_reference, options );
            case 'met_ciedeltae'
                res = met_ciedeltae2000( img_test, img_reference, options );
            case 'met_scielab'
                res = met_scielab( img_test, img_reference, local_opt.pixels_per_degree, options );
            case 'met_butteraugli'
                res = met_butteraugli( img_test, img_reference, options );                
            case 'met_fsim'
                res = met_fsim( img_test, img_reference, options );                
            case 'met_fsim_log'
                res = met_fsimLog( img_test, img_reference, options );                
            case 'met_vsi'
                res = met_vsi( img_test, img_reference, options );                
            case 'met_vsi_log'
                res = met_vsiLog( img_test, img_reference, options );                
            case 'hdrvdp'
                black_level = local_opt.peak_lum/1000;
                img_test_lin = local_opt.peak_lum*img_test.^2.2 + black_level;
                img_reference_lin = local_opt.peak_lum*img_reference.^2.2 + black_level;
                res = hdrvdp3( local_opt.task, img_test_lin, img_reference_lin, local_opt.color_encoding, local_opt.pixels_per_degree, options );
            otherwise
                error( 'Unknown metric' );
        end
        
    end



end

function error = error_func( log_con_fix, metric, reference_image, diff_img, options, image_name, threshold_p )

con_fix = 10.^(log_con_fix);
res = metric( reference_image + diff_img*con_fix, reference_image, options );

v1 = res.P_det;

% This heuristic ensures that the objective function is strictly
% monotonic for P_det == 1 and P_det == 0
m_rms = con_fix + (v1>=threshold_p)*2 - (v1<threshold_p)*2;
v2 = (1-exp( -(v1-threshold_p).^2 / (2*0.2^2) )) * m_rms;

P_val = v1 + v2;

error = P_val-threshold_p;
%error = abs( P_val-threshold_p );

%display( sprintf( '%s: CON = %f \tERR = %f', image_name, con_fix, error ) );

end
