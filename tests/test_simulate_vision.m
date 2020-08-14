% Test hdrvdp_simu;ate_vision on a set of SDR images in a given directory,
% generate an HTML report

img_dir = 'C:\Users\manti\Dropbox\db_projects\2020_aging_vision_simulation\xrite_images';
report_dir_base = 'simualte_vision_report';

if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
end

D = dir( fullfile( img_dir, '*.png' ) );


test_dim = struct();
pp = 1;

test_dim(pp).short_name = 'view_dist';
test_dim(pp).name = 'Viewing distance';
test_dim(pp).value_format = 'Viewing distance %g m';
test_dim(pp).values = [0.5 1 2];

pp = pp+1;
test_dim(pp).short_name = 'sensitvity';
test_dim(pp).name = 'Sensitivity';
test_dim(pp).value_format = 'Sensitivity corection %g db';
test_dim(pp).values = [12 0 -6 -12 -20];

pp = pp+1;
test_dim(pp).short_name = 'age';
test_dim(pp).name = 'Age';
test_dim(pp).value_format = 'Age %g years';
test_dim(pp).values = [24 65 80];

N_total = 0;
for tt=1:length(test_dim) % For each test dimension
    N_total = N_total + length(D)*length(test_dim(tt).values);
end

pp = 1;
for tt=1:length(test_dim) % For each test dimension
    
    report_dir = fullfile( report_dir_base, test_dim(tt).short_name );
    ht = html_open( fullfile( report_dir, 'index.html' ), 'Simulation of vision - HDR-VDP-3', [], 'style.css' );
    
    fprintf( ht.fh, '<h1>Simulation of vision - %s - HDR-VDP-3</h1>\n', test_dim(tt).name );
    fprintf( ht.fh, '<p>Click on an image to see the original</p>\n' );

    fprintf( ht.fh, '<p>Switch to \n' );
    for ll=1:length(test_dim) % For each test dimension
        if ll==tt
            cls_name = 'sel_button';
        else
            cls_name = 'button';
        end
        fprintf( ht.fh, '<a class="%s" href="../%s/index.html">%s</a> \n', cls_name, test_dim(ll).short_name, test_dim(ll).name );        
    end
    fprintf( ht.fh, '</p>\n' );
    
    
    % Generate for the following view distances
    values = test_dim(tt).values;
    
    % Display parameters
    Y_peak = 200;     % Peak luminance in cd/m^2 (the same as nit)
    contrast = 1000;  % Display contrast 1000:1
    gamma = 2.2;      % Standard gamma-encoding
    E_ambient = 100;  % Ambient light = 100 lux
    
    html_table_beg( ht, 'border_table' ); % You can specify the class of your table (must be present in the stylesheet file).
    for rr=1:length(D) % For each image
        html_table_row_beg(ht);
        
        html_table_cell_beg(ht);
        
        img_gamma = imread2double( fullfile( img_dir, D(rr).name ) );
        
        img_lin = hdrvdp_gog_display_model( img_gamma, Y_peak, contrast, gamma, E_ambient );
        
        % To introduce the same display rendering as for other images;
        img_ref_gamma = hdrvdp_gog_inv_display_model( img_lin, Y_peak, contrast, gamma, E_ambient );
        
        ref_fname = strcat( 'ref_', D(rr).name );
        html_insert_image( ht, img_ref_gamma, { 'dest_file_name', ref_fname, ...
            'title', sprintf( 'Original image "%s"', D(rr).name ) } )
        
        html_table_cell_end(ht);
        
        
        for cc=1:length(values) % For each viewing distance
            html_table_cell_beg(ht);
            
            fprintf( 1, 'Generating %s : %s\n', test_dim(tt).name, progress_str_etl( pp, N_total ) );
            pp = pp+1;
                                    
            % Find the angular resolution in pixels per visual degree:
            % 30" 4K monitor seen from a given distance in meters
            ppd = hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 );
            age = 24;
            sensitivity_correction = 0;
            
            switch( test_dim(tt).short_name )
                case 'view_dist'
                    ppd = hdrvdp_pix_per_deg( 30, [3840 2160], values(cc) );
                case 'sensitvity'
                    sensitivity_correction = values(cc)/20;
                case 'age'
                    age = values(cc);
                otherwise
                    error( 'Undefined test dimension %s', test_dim(tt).shortname );
            end
            
            img_sim_lin = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'age', age, 'sensitivity_correction', sensitivity_correction, 'mtf', 'none' } );
            
            img_sim_gamma = hdrvdp_gog_inv_display_model( img_sim_lin, Y_peak, contrast, gamma, E_ambient );
            
            sim_fname = strcat( strrep( sprintf( 'sim_%03g_', values(cc) ), '.', '_' ), D(rr).name );
            html_insert_image( ht, img_sim_gamma, { 'dest_file_name', sim_fname, ...
                'title', sprintf( test_dim(tt).value_format, values(cc) ), ...
                'mousedown_image', ref_fname, ...
                'mousedown_title', 'Original', ...
                } );
            
            html_table_cell_end(ht);
        end        
        
        html_table_row_end(ht);
    end
    html_table_end( ht );
    
    html_close( ht );
    
end


