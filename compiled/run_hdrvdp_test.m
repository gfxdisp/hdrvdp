function run_hdrvdp_test( testsets, fit_for, datasetdir, extra_opts )

if( ~exist( 'extra_opts', 'var' ) )
    extra_opts = '';
end

eopts = strsplit( extra_opts, ',' );
extra_options = {};
for kk=1:length( eopts )
    ind_eq = strfind( eopts{kk}, '=' );
    value = eopts{kk}(ind_eq+1:end);
    if( value(1) == '-' || ...
            all(isstrprop( value(2:end), 'digit' )) )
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


  if( ~exist( 'datasetdir', 'var' ) )
      %datasetdir='/home/mantiuk/projects/threshold_stimuli';
      datasetdir='/Users/rafal/Documents/Praca/threshold_stimuli';
  end
  
it = [];

TS = strsplit( testsets, ':' );
TS_weights = ones(size(TS));


% Handle "* W" weight per dataset
for kk=1:length(TS)
    ind_mul = strfind( TS{kk}, '*' );
    if( ~isempty( ind_mul ) )
        TS_weights(kk) = str2double( TS{kk}((ind_mul+1):end) );
        TS{kk} = TS{kk}(1:(ind_mul-1));
    end
end

T = {}; % Tests

ind = 1;
while true
    
    [it test_image reference_image options] = for_each_test( TS, it, '', ...
        { 'dataset_dir', datasetdir, 'return_filenames', true, ...
          'quiet', true } );
      
      
    if( isempty( it ) )
        break
    end
    
    T{ind}.test_image = test_image;
    T{ind}.reference_image = reference_image;
    T{ind}.options = options;
    T{ind}.testset = TS{it.current_testset};
    T{ind}.testset_index = it.current_testset;
    ind = ind + 1;
    
    %display( test_image )
end

fprintf( 2, 'Total %d tests found', length(T) )

fit_for_options = strsplit( fit_for, ':' );

N = length( fit_for_options );


wait_time_total = 0;
computing_time_total = 0;
io_time_total = 0;

while( true )
    
    %fprintf( 2, 'Waiting for input\n' );
    tic;
    line = input('','s');
    wait_time = toc;
    wait_time_total = wait_time_total + wait_time;
    
    %fprintf( 2, 'Received %s, processing...\n', line );
    
    if( isempty( line ) )
        break;
    end
    
    
    remain = line;
    params = {};
    ind = 1;
    while true
        [str, remain] = strtok(remain, ' ');
        if isempty(str),  break;  end
        if( any( isstrprop( str, 'alpha' ) ) )
            params{ind} = str;
        else
            params{ind} = str2double( str );
        end
        ind = ind + 1;
    end
    
%    params = textscan( line, '%f' );
%    params = params{1};
    
    if( length(params) ~= N+1 )
        error( 'Expecting exactly %d parameters per line', N+1 );
    end

    component_index = params{1}+1;
    opt = cat( 2, extra_options, T{component_index}.options );
    
    ppd = 30;
    for kk=1:2:length(opt)
        if( strcmp( opt{kk}, 'pixels_per_degree' ) )
            ppd = opt{kk+1};
        end
    end
    
    for kk=1:N
        % Check if the option applies only to a specific testset(s)
        ind_rngspec = strfind( fit_for_options{kk}, '{' );
        opt_name = fit_for_options{kk}(1:(ind_rngspec-1));
        ind = strfind( fit_for_options{kk}, '@' );
        if( ~isempty( ind ) )
            if( isempty( strfind( fit_for_options{kk}((ind+1):end), T{component_index}.testset ) ) )
                continue;
            end
        end
        opt = cat( 2, opt, opt_name, params{kk+1} );
    end 
    
    tic;
    img_test = hdrimread( T{component_index}.test_image );
    img_reference = hdrimread( T{component_index}.reference_image );
    io_time = toc;
    io_time_total = io_time_total + io_time;
        
    tic;
    res = hdrvdp( img_test, img_reference, 'luminance', ppd, opt );
    fitness = (res.C_max-1).^2 * TS_weights(T{component_index}.testset_index);
    computing_time = toc;
    computing_time_total = computing_time_total + computing_time;
    
    
    %    fprintf( 2, 'Fintness computed, sending the result\n', line );
    
    fprintf('%f\n', fitness );
    
    
end

t_total = wait_time_total + io_time_total + computing_time_total;
fprintf( 2, 'Time ratio (wait:io:computing) = (%.3g:%.3g:%.3g)\n', wait_time_total/t_total*100, ...
    io_time_total/t_total*100, computing_time_total/t_total*100 );

fprintf( 2, 'Closing matlab worker\n' );
%    if( ~isempty( stats_file ) )
%      fh_stats = fopen( stats_file, 'a' );
%      fprintf( fh_stats, 'Computing time: %g secs  (%g%% active)\n', computing_time, computing_time/(wait_time+computing_time)*100 );
%      fclose( fh_stats );
%    end




end
