FROM traffmonetizer/cli_v2:latest AS traffmonetizer
FROM earnfm/earnfm-client:latest AS earnfm

FROM ubuntu:22.04

# نصب سیستم ناظر و ابزارهای لازم
RUN apt-get update && apt-get install -y supervisor libc6 libstdc++6 CA-certificates && rm -rf /var/lib/apt/lists/*

# کپی کردن فایل‌های اجرایی Traffmonetizer
COPY --from=traffmonetizer /app /app

# کپی کردن فایل‌های اجرایی EarnFM
COPY --from=earnfm /usr/local/bin/earnfm-client /usr/local/bin/earnfm-client

# کپی کردن فایل تنظیمات ناظر
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

WORKDIR /app

# اجرای ناظر برای روشن کردن هم‌زمان هر دو برنامه
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
