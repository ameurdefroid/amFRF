set table "gnuplot/angiographie_correction/14.table"; set format "%.5f"
set samples 301.0; set parametric; plot [t=0:3] [] [] log10(10**t),180/3.1415957*(atan((30**2-(10**t)**2)/(2*0.3*30*10**t))-3.1415957/2)-180/3.1415957*(atan((30**2-(10**t)**2)/(2*0.15*30*10**t))-3.1415957/2)
