<?xml version="1.0" encoding="utf-8"?>
<!-- 
     Autor: Eduardo López Martin
     Asignatura: LMGSI
     Unidad: UD 4
     Tarea: Tarea evaluativa 2. XSLT.
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" doctype-system="about:legacy-compat" />  
  <xsl:template match='/jardinBotanico'>
    
    <html lang="es">
      
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <meta name="description" content="Página actividades" />
        <title>Web Jardin Botanico</title>
      </head>
      
      <body>
        <header>
          <img src= "../img/logotipo.png" alt= "Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main>
          <h1>Actividades del mes 11</h1>
          <!-- Seleccionamos las actividades que queremos mostrar, las odenamos de forma descencente por la fechaHora
               y les aplicamos la plantilla --> 
          <xsl:apply-templates select="actividades/actividad[substring(fechaHora, 6, 2) = '11']">   
          <xsl:sort select="substring(fechaHora,1,10)" order="descending" />
          </xsl:apply-templates>  
        </main>
        
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>  
  </xsl:template>      
  
  <xsl:template match="actividades/actividad">
    <!-- Variable fechaHora -->
    <xsl:variable name="variableFechaHora" select="fechaHora"/>
    <article class="actividades">
      <h4><xsl:value-of select="titulo"/> - <xsl:value-of select="count(responsables/responsable)"/> Responsables</h4>
      <h2>Fecha: <xsl:value-of select="substring($variableFechaHora,1,10)"/></h2>
      <h2>Hora: <xsl:value-of select="substring($variableFechaHora,12,5)"/></h2>
      <h2>Lugar: <xsl:value-of select="@sala"/></h2>
      <ul>
        <!-- Plantillas para responsables -->
        <xsl:apply-templates select="responsables/responsable"/>
      </ul>
    </article>
   </xsl:template>  
  
  <!-- Plantilla nombre responsables -->
  <xsl:template match="responsables/responsable">
    <li>
      <xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/>
    </li>
  </xsl:template>
  
</xsl:stylesheet>  