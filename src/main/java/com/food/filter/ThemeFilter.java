/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
package com.food.filter;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletOutputStream;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.WriteListener;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpServletResponseWrapper;

/*
 * ThemeFilter
 * -----------
 * A filter runs for EVERY request, before and after the servlet / JSP.
 *
 * Problem it solves:
 *   The dark / light mode files (css/theme.css, css/light.css, js/mode.js)
 *   must be linked inside every page. If even one page forgets them, that
 *   page stays in one colour and has no switch button.
 *
 * What it does:
 *   1. lets the page (servlet / JSP / html) create its HTML as usual
 *   2. catches that HTML before it goes to the browser
 *   3. adds the theme files inside <head> if the page does not have them yet
 *   4. sends the finished HTML to the browser
 *
 * So all pages, including login, sign up, menu, cart and profile, always get
 * the same dark / light mode and the same switch button.
 *
 * Designed and developed by Suvetha.
 */
@WebFilter("/*")
public class ThemeFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        // images, css and js files are not pages, so leave them alone
        String path = req.getRequestURI().toLowerCase();
        if (path.matches(".*\\.(css|js|png|jpg|jpeg|gif|svg|ico|webp|woff|woff2|map)$")) {
            chain.doFilter(request, response);
            return;
        }

        // let the page create its HTML, but keep it in memory for now
        CaptureResponse capture = new CaptureResponse(resp);
        chain.doFilter(request, capture);

        byte[] data = capture.getData();
        if (data.length == 0) {
            return;                                   // redirects have no body
        }

        // only real HTML pages get the theme files
        String type = capture.getContentType();
        if (type != null && type.toLowerCase().startsWith("text/html")) {
            String html = new String(data, StandardCharsets.UTF_8);
            html = addTheme(html, req.getContextPath());
            data = html.getBytes(StandardCharsets.UTF_8);
        }

        resp.setContentLength(data.length);
        resp.getOutputStream().write(data);
        resp.getOutputStream().flush();
    }

    // Adds the theme files into the page if they are missing
    private String addTheme(String html, String ctx) {

        // the new home page has its own css and js, so do not touch it
        if (html.contains("css/home.css")) {
            return html;
        }

        // the page already has everything
        if (html.contains("css/light.css") && html.contains("js/mode.js")) {
            return html;
        }

        String lower = html.toLowerCase();
        int headClose = lower.indexOf("</head>");
        int headOpen = lower.indexOf("<head");
        if (headClose < 0 || headOpen < 0) {
            return html;                              // not a normal page
        }
        int headOpenEnd = html.indexOf(">", headOpen) + 1;

        // 1. right after <head>: choose dark / light BEFORE the page is drawn (no flash)
        String boot = "";
        if (!html.contains("fc-theme")) {
            boot = "<script>try{document.documentElement.setAttribute('data-theme',"
                 + "localStorage.getItem('fc-theme')==='light'?'light':'dark')}"
                 + "catch(e){document.documentElement.setAttribute('data-theme','dark')}</script>";
        }

        // 2. right before </head>: the css and js files
        String files = "";
        if (!html.contains("css/theme.css")) {
            files += "<link rel=\"stylesheet\" href=\"" + ctx + "/css/theme.css\">"
                   + "<script defer src=\"" + ctx + "/js/theme.js\"></script>";
        }
        if (!html.contains("css/light.css")) {
            files += "<link rel=\"stylesheet\" href=\"" + ctx + "/css/light.css\">";
        }
        if (!html.contains("js/mode.js")) {
            files += "<script defer src=\"" + ctx + "/js/mode.js\"></script>";
        }

        return html.substring(0, headOpenEnd) + boot
             + html.substring(headOpenEnd, headClose) + files
             + html.substring(headClose);
    }


    /*
     * CaptureResponse
     * ---------------
     * A "fake" response. The page writes its HTML into it, and it keeps
     * the HTML in memory instead of sending it to the browser.
     */
    private static class CaptureResponse extends HttpServletResponseWrapper {

        private final ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        private ServletOutputStream stream;
        private PrintWriter writer;

        CaptureResponse(HttpServletResponse response) {
            super(response);
        }

        @Override
        public ServletOutputStream getOutputStream() {
            if (stream == null) {
                stream = new ServletOutputStream() {
                    @Override
                    public void write(int b) {
                        buffer.write(b);
                    }

                    @Override
                    public boolean isReady() {
                        return true;
                    }

                    @Override
                    public void setWriteListener(WriteListener listener) {
                    }
                };
            }
            return stream;
        }

        @Override
        public PrintWriter getWriter() {
            if (writer == null) {
                writer = new PrintWriter(new OutputStreamWriter(buffer, StandardCharsets.UTF_8));
            }
            return writer;
        }

        // the real length is set after the theme files are added
        @Override public void setContentLength(int len) { }
        @Override public void setContentLengthLong(long len) { }

        // do not send anything to the browser yet
        @Override public void flushBuffer() { }

        @Override
        public void resetBuffer() {
            buffer.reset();
        }

        @Override
        public void reset() {
            buffer.reset();
            super.reset();
        }

        byte[] getData() {
            if (writer != null) {
                writer.flush();
            }
            return buffer.toByteArray();
        }
    }
}