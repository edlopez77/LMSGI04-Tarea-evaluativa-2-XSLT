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
        <link href="../css/estilo.css" rel="stylesheet" type="text/css"/>
        <meta charset="utf-8"/>
        <meta name="description" content="Página zonas" />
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
          <h1>ZONAS</h1>
          <table>
            <tr>
              <th>ZONA</th>
              <th>Ubicación</th>
              <th>Horario</th>
            </tr>
            
            <!-- Seleccionamos las zonas que queremos mostrar y les aplicamos la plantilla --> 
            <!-- Seleccionamos solo la que la hora de apertura es <= a las 10:00 -->
            <!-- Utilizo predicado que extra los caracteres que estan antes de los ":" y los filtramos por menor o igual a 10 -->
            <xsl:apply-templates select="zonas/zona[substring-before(horarioapertura,':') &lt;= 10]"/>
          </table>			
        </main>
        
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
</xsl:template>     
  
<!-- Plantilla para cada zona -->    
<xsl:template match="zonas/zona">
  <tr>
    <!-- Mostramos el nombre de la zona, la ubicacion y la hora de aerturea-cierre -->  
    <td><a><xsl:value-of select='nombre'/></a></td>
    <td>
        <!-- Aplica estilo "Azul" a la ubicación que contines la palabra "Exterior" y al resto no -->
        <xsl:choose>
          <xsl:when test='ubicacion=contains(.,"Exterior")'>
            <xsl:attribute name="class">azul</xsl:attribute>
            <xsl:value-of select='ubicacion'/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select='ubicacion'/>
          </xsl:otherwise>
        </xsl:choose>   
    </td>
    <td><xsl:value-of select='horarioapertura'/>-<xsl:value-of select='horariocierre'/></td>
  </tr>
</xsl:template>      
</xsl:stylesheet>  