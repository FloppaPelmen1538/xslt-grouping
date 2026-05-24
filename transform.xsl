<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

        <xsl:key name="by-city" match="item" use="@city"/>

    <xsl:key name="by-city-org" match="item" use="concat(@city, '|', @org)"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
                <title>Города</title>
            </head>
            <body>
                <h1>Города и компании</h1>
                <ul>
                    <xsl:for-each select="orgs/item[
                        generate-id() = generate-id(key('by-city', @city)[1])
                    ]">
                        <xsl:sort select="@city"/>
                        <xsl:call-template name="city-block">
                            <xsl:with-param name="city" select="@city"/>
                        </xsl:call-template>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>

    <xsl:template name="city-block">
        <xsl:param name="city"/>

        <xsl:variable name="city-items" select="key('by-city', $city)"/>

        <li>
            <h3><xsl:value-of select="$city"/></h3>
            <p>Всего товаров: <xsl:value-of select="count($city-items)"/></p>

            <xsl:for-each select="$city-items[
                generate-id() = generate-id(key('by-city-org', concat($city, '|', @org))[1])
            ]">
                <xsl:sort select="@org"/>
                <xsl:call-template name="org-block">
                    <xsl:with-param name="city" select="$city"/>
                    <xsl:with-param name="org"  select="@org"/>
                </xsl:call-template>
            </xsl:for-each>
        </li>
    </xsl:template>

    <xsl:template name="org-block">
        <xsl:param name="city"/>
        <xsl:param name="org"/>

        <xsl:variable name="org-items" select="key('by-city-org', concat($city, '|', $org))"/>

        <ul>
            <li>
                <h4><xsl:value-of select="$org"/></h4>
                <p>Всего товаров: <xsl:value-of select="count($org-items)"/></p>
                <ul>
                    <xsl:for-each select="$org-items">
                        <xsl:sort select="@title"/>
                        <li><xsl:value-of select="@title"/></li>
                    </xsl:for-each>
                </ul>
            </li>
        </ul>
    </xsl:template>

</xsl:stylesheet>
