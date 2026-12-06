% Program Plot Ketinggian terhadap Waktu (parameter hanya gravitasi)
% 7 Desember 2026
% M Kalif R

h = input("Berapa ketinggian gedung (meter)? ");
g = input("Berapa besar percepatan gravitasi (meter/sekon^2)? ");

t_tanah = sqrt(2*h/g);
v_tanah = g * t_tanah;

t = linspace(0, t_tanah, 11);
y = h - g/2 * t.^2;

plot(t, y, "r.")
xlabel("Waktu (s)"), ylabel("Ketinggian (m)"), title("Grafik ketinggian terhadap waktu")
