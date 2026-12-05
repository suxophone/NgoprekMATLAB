% Program Menghitung Tagihan Patungan untuk n Orang
% 6 Desember 2026
% M Kalif R

n = input("Ada berapa orang? ");
nama = strings(1, n);

for b = 1:n;
    nama(b) = input("Siapa nama orang ke-" + b + "? ", "s");
end

[rowTagihan, colTagihan] = size(nama);
tagihan = zeros(rowTagihan, colTagihan);

for c = 1:n;
    tagihan(c) = input("Berapa tagihan " + nama(c) + "? ");
end

diskon = input("Berapa persen diskon? ");

persenPajak = input("Berapa persen pajak? ");
pajak = hargaDiskon*persenPajak/100;
disp("Pajak (" + pajak + "%) = Rp" + pajak)

subtotal = sum(tagihan);
disp("Subtotal = Rp" + subtotal)

hargaDiskon = subtotal*(100-diskon)/100;
disp("Harga diskon = Rp" + hargaDiskon)

total = hargaDiskon + pajak;
disp("Total = Rp" + total)

patungan = total/n;
disp("Patungan (sama rata) = Rp" + patungan)

proporsional = zeros(size(nama));
for d = 1:n
    proporsional(d) = (tagihan(d)/subtotal)*total;
    disp("Tagihan proporsional " + nama(d) + " = Rp" + proporsional(d))
end
