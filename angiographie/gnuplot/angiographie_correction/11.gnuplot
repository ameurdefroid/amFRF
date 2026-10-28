set table "gnuplot/angiographie_correction/11.table"; set format "%.5f"
set samples 50.0; set parametric; plot [t=0:3] [] [] log10(10**t),(t<log10(30)?20*log10(1):+20*log10(1)+40*log10(30)-40*log10(10**t))-(t<log10(30)?20*log10(1):+20*log10(1)+40*log10(30)-40*log10(10**t))
