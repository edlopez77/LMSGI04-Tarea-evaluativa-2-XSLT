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
        <meta name="description" content="Página plantas" />
        <title>Web Jardin Botanico</title>
      </head>
      
      <body>
        <header>
          <img src= "../img/logotipo.png" alt= "Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main id="jardinbotanico">
          <h1>PLANTAS</h1>
          <!-- Seleccionamos las plantas que queremos mostrar y les aplicamos la plantilla --> 
          <xsl:apply-templates select="plantas/planta"/>  
        </main>
            
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
          </footer>
      </body>
    </html>  
  </xsl:template>      
  
  <!-- Plantilla para cada planta -->
  <xsl:template match="plantas/planta">
    <article class="articulo">
      <!-- Imagen de la planta usando el atributo 'foto' -->
      <img class="imagen" src="../img/{@foto}"/>
      <!-- Nombre y enlace de la planta -->
      <h2>
        <a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank">
          <xsl:value-of select="nombreComun"/>
        </a>
      </h2>
      
      <!-- si la luminosidad de la planta es "Alta" añadimos la imagen Alta.png -->
        <xsl:if test="luminosidad='Alta'">
            <img src="../img/Alta.png" class="alta-icono"/>
        </xsl:if>
      <!-- Tipo de planta -->
      <h3>
        <xsl:value-of select="luminosidad"/>
      </h3>
    </article>
  </xsl:template>
</xsl:stylesheet>  