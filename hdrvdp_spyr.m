classdef hdrvdp_spyr < hdrvdp_multscale
% Steerable pyramid

    properties
        steerpyr_filter;
        pyr;        
        pind;        
        sz;
    end
    
    methods
        
        function ms = hdrvdp_spyr( steerpyr_filter )
            ms.steerpyr_filter = steerpyr_filter;
        end
        
        function ms = decompose( ms, I )
            [ms.pyr,ms.pind] = buildSpyr( I, 'auto', ms.steerpyr_filter );
            ms.sz = ones( spyrHt( ms.pind ) + 2, 1 );
            ms.sz(2:end-1) = spyrNumBands( ms.pind );
        end
        
        function I = reconstruct( ms )
            I = abs(reconSpyr( ms.pyr, ms.pind, ms.steerpyr_filter ));
        end
        
        function B = get_band( ms, band, o )
            band_norm = 2^(band-1);  % This accounts for the fact that amplitudes increase in the steerable pyramid
            oc = min( o, ms.sz(band) );
            B = pyrBand( ms.pyr, ms.pind, sum(ms.sz(1:(band-1)))+oc )/band_norm;            
        end
            
        function ms = set_band( ms, band, o, B )
            band_norm = 2^(band-1);  % This accounts for the fact that amplitudes increase in the steerable pyramid
            ms.pyr(pyrBandIndices(ms.pind,sum(ms.sz(1:(band-1)))+o)) = B*band_norm;
        end
                    
        function bc = band_count( ms )
            bc = length(ms.sz);
        end
        
        function oc = orient_count( ms, band )
            oc = ms.sz(band);
        end
        
        function sz = band_size( ms, band, o )
            sz = ms.pind(sum(ms.sz(1:(band-1)))+o,:);
        end

        
    end
    
end