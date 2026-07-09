# ruby-df-distroless  (🔴)

Bölüm 6 — Dockerfile varyantı: distroless Ruby runtime (nadir).
Builder = ruby:3.3-slim (glibc), runtime = gcr.io/distroless/base-debian12 (glibc).
GAP: komuta'nın libc trusted-source eşleşmesi distroless base'i doğru (glibc/debian → trusted)
sınıflandırıyor mu? Runtime çalışmasa bile libc-scan gözlemi alınır.
