classdef hdrvdp_lpyr_dec < hdrvdp_multscale
% Decimated laplacian pyramid
    
    properties
        P;
        
        ppd;
        base_ppd;
        img_sz;
        band_freqs;        
        height;
    end
    
    methods
               
        function ms = decompose( ms, I, ppd )
            
            ms.ppd = ppd;
            ms.img_sz = size(I);            
 
           % We want the minimum frequency the band of 0.5cpd or higher
           ms.height = max( ceil(log2(ppd)), 1 );
           
           % Corrected frequency peaks of each band
           ms.band_freqs = [1 0.3228*2.^-(0:(ms.height-1))] * ms.ppd/2;
           
%           ms.band_freqs = 2.^-(0:(height)) * ms.ppd / 2;            
            
            ms.P = laplacian_pyramid_dec( I, ms.height+1 );
        end
        
        function I = reconstruct( ms )

            I = ms.P{end};
            for i=(length(ms.P)-1):-1:1
                I = imresize( I, size(ms.P{i}), 'bicubic' );
                I = I + ms.P{i};
            end
            
        end
        
        function B = get_band( ms, band, o )
            
            if band == 1 || band == length(ms.P)
                band_mult = 1;
            else
                band_mult = 2;
            end
            
            B = ms.P{band} * band_mult;
        end
            
        function ms = set_band( ms, band, o, B )
            
            if band == 1 || band == length(ms.P)
                band_mult = 1;
            else
                band_mult = 2;
            end
            
            ms.P{band} = B/band_mult;
        end
                    
        function bc = band_count( ms )
            bc = length(ms.P);
        end
        
        function oc = orient_count( ms, band )
            oc = 1;
        end
        
        function sz = band_size( ms, band, o )
            sz = size( ms.P{band} );
        end

        function bf = get_freqs( ms )
            bf = ms.band_freqs;
        end
        
    end
    
end