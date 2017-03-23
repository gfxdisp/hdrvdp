classdef hdrvdp_lpyr < hdrvdp_multscale
% Laplacian pyramid
    
    properties
        P;
    end
    
    methods
        
%        function ms = hdrvdp_lpyr( )
%        end
        
        function ms = decompose( ms, I )
            ms.P = laplacian_pyramid( I, 4 );
        end
        
        function I = reconstruct( ms )
            I = zeros( size(ms.P{1}) );
            for kk=1:length(ms.P)
                I = I + ms.P{kk};
            end
        end
        
        function B = get_band( ms, band, o )
            B = ms.P{band};
        end
            
        function ms = set_band( ms, band, o, B )
            ms.P{band} = B;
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

        
    end
    
end