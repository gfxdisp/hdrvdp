Display emission spectra
------------------------

Files emission_spectra_*cvs contain the spectrum of emitted light for a few standard displays. 

The first column contains wavelength in nm. The corresponding three columns contain emitted radiance when the display is showing the maximum brightness for red, green and blue primaries.

emission_spectra_oled.csv - measured for an OLED display in Oppo 9R smartphone
  - this is a wide color gamut display. It could be used to reproduce images rec.2020 color space.

emission_spectra_led-lcd.csv - measured for IPS LCD display with an LED backlight in LG Nexus 5x smarphone
  - the primaries are very close to the rec.709 primaries


The other emission spectra are historical. Their gamuts do not cover rec.709 so please use with care. 


Cone fundamentals and CMF
-------------------------

Cone fundamentals and color matching functions are downloaded from:

http://cvrl.ucl.ac.uk/

