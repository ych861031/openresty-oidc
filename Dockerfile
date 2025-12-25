FROM openresty/openresty:1.27.1.2-0-jammy


# ---------- 基本套件 ----------
RUN apt-get update && apt-get install -y \
    bash \
    curl \
    git \
    openssl \
    ca-certificates

# ---------- 安裝 opm ----------
# opm 已內建在 openresty image，這步主要是確保 path
ENV PATH="/usr/local/openresty/bin:/usr/local/openresty/luajit/bin:$PATH"

# ---------- 安裝 Lua 套件 ----------
RUN opm get zmartzone/lua-resty-openidc \
 && opm get bungle/lua-resty-session

# ---------- 建立目錄 ----------
RUN mkdir -p /etc/nginx/conf.d \
    /usr/local/openresty/nginx/lua

# ---------- 複製 Nginx / Lua 設定 ----------
# COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf
# COPY conf.d/ /etc/nginx/conf.d/
# COPY lua/ /usr/local/openresty/nginx/lua/

# ---------- 權限 ----------
RUN chown -R root:root /usr/local/openresty \
 && chmod -R 755 /usr/local/openresty

USER root

EXPOSE 8080 8443

CMD ["openresty", "-g", "daemon off;"]
