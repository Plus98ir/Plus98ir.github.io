<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="en">
      <head>
        <title>XML Sitemap - corenetbase.com</title>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <style>
          body { font-family: system-ui, -apple-system, sans-serif; background: #0d0d0f; color: #e4e4e7; margin: 0; padding: 40px 20px; }
          .container { max-width: 820px; margin: 0 auto; }
          h1 { font-size: 24px; margin: 0 0 8px; color: #fff; }
          .badge { color: #ef4444; font-weight: 600; }
          p { color: #a1a1aa; font-size: 14px; margin: 0 0 24px; }
          table { width: 100%; border-collapse: collapse; background: #16161a; border-radius: 10px; overflow: hidden; border: 1px solid #27272a; }
          th { text-align: left; padding: 14px 18px; background: #1c1c21; color: #a1a1aa; font-size: 12px; text-transform: uppercase; letter-spacing: 0.05em; border-bottom: 1px solid #27272a; }
          td { padding: 12px 18px; border-bottom: 1px solid #232329; font-size: 14px; }
          tr:last-child td { border-bottom: none; }
          tr:hover td { background: #1f1f26; }
          a { color: #f4f4f5; text-decoration: none; transition: color 0.15s; }
          a:hover { color: #ef4444; }
          .num { color: #71717a; width: 40px; }
        </style>
      </head>
      <body>
        <div class="container">
          <h1>XML Sitemap <span class="badge">corenetbase.com</span></h1>
          <p>Total URLs: <strong><xsl:value-of select="count(sitemap:urlset/sitemap:url)"/></strong> — Used by search engines to index this site.</p>
          <table>
            <thead>
              <tr>
                <th class="num">#</th>
                <th>URL</th>
              </tr>
            </thead>
            <tbody>
              <xsl:for-each select="sitemap:urlset/sitemap:url">
                <tr>
                  <td class="num"><xsl:value-of select="position()"/></td>
                  <td>
                    <a href="{sitemap:loc}" target="_blank">
                      <xsl:value-of select="sitemap:loc"/>
                    </a>
                  </td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
