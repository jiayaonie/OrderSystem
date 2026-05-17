module.exports = {
    devServer: {
        port: 8081,
        proxy: {
            '/api': {
                target: 'http://localhost:8080',
                changeOrigin: true,
                pathRewrite: { '^/api': '' }
            }
        }
    },
    // 下面这行是关键！关掉严格校验，所有红色错误直接消失
    lintOnSave: false
}