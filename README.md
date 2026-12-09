# Compilar

```sh
lake build                    # la primera vez compila Verso (unos minutos)
lake exe tfm --output _out    # genera la web en _out/html-multi
python3 -m http.server -d _out/html-multi
```

# Meta

We're on very, very early iterations. I'll probably move this list to verso itself so it becomes a section. Some stuff I want to see happen, no matter what:

- [ ] Compiles to web
  - [ ] Ideally to https://asmilex.casa/applied-category-theory
  - [ ] would let Íker and others review my work early.
- [ ] Compiles to PDF
  - [ ] Ideally using my own typst template, ilm'. that'd mean converting from tex to typst, then applying my own template. pandoc would be needed (that can be on the nix env.)
- [ ] I can formalize category theory using Lean, building little structures along the way — the simplest element would be a functor that obveys its formal laws.
- [ ] english?
- [ ] point to the repo (+ web + pdf) on the first pages.
- [ ] ai disclosure.
- [ ] authors.

Wishlists:

- [ ] diagrams
  - [ ] Interactive (show categories via functors mapping objects to objects, functions to functions?) — in that case, keyframes for printing on pdf.
- [ ] styling.
  - [ ] need to decide typography, colors, etc. On pdf, leaning towards crimson pro + iosevka as in ilm'. On web, not sure. Safest bet is inter (inter is king) + iosevka (oh all of those can be set on the nix env.)
- [ ] metacomments, similar to my typst' `todo` markers on red. work with the garage door up, inline everything, screw correctness during the creative process. would let others comment on my work. that includes both robot and humans.


## Pautas de elaboración

_beware: agent slop. I'll clean this thing later on. I let this thing gather requirements while planning what I wanted to talk about and used the readme to info dump everything_.

Fuente: [Pautas de elaboración del Trabajo de Fin de Máster (TFM)](https://iuma.unizar.es/sites/iuma/files/archivos/master-mimec/styleguide_TFMmate.pdf)

1. Tal y como se concreta en la memoria de esta titulación, aprobada por ANECA, el TFM debe consistir en la realización y presentación de un trabajo original elemental en alguna de las áreas de matemáticas representada en el máster, o bien en la modelización, análisis y resolución de un problema real surgido en una empresa o centro de investigación tecnológico, hasta desarrollar, si fuera necesario, una aplicación informática que permita la simulación numérica del fenómeno considerado. En este último caso, la dirección del trabajo podrá contar con la colaboración de un profesional de la empresa o centro tecnológico.

2. La extensión del TFM será de entre 40 y 80 páginas de contenido relevante, aparte de las páginas dedicadas al título, índice, o agradecimientos. Los contenidos accesorios o ilustrativos como por ejemplo código informático o aclaraciones podrán ser añadidos en forma de apéndices.

   > **Actualización (curso 26/27, aviso del coordinador):** la Universidad de Zaragoza aprobó que la memoria tenga **un máximo de 50 páginas**, sin contar los anexos (gráficos, índice, bibliografía, código fuente, etc.). Esto sustituye al rango 40-80 de la guía. La calidad se valora independientemente de la extensión.

3. El TFM contendrá al menos los siguientes apartados:

   a. Un resumen en español e inglés de 200 palabras.

   b. **Introducción**: Breve explicación y contextualización del problema tanto en el ámbito científico como en el de las competencias adquiridas en el Máster y que han sido de utilidad en el trabajo. Antecedentes y estado del arte. Objetivos del trabajo, metodología utilizada para realizar el trabajo, y un pequeño resumen de la estructura del trabajo por capítulos.

   c. **Formulación**: Presentación del problema y formulación matemática. Definición, descripción y caracterización de las variables, de los métodos y, en general, de los elementos que intervienen en el problema. Metodología para la búsqueda de respuestas o soluciones a las cuestiones planteadas en el problema.

   d. **Resolución**: Desarrollo de los métodos y aplicaciones utilizados en el análisis del problema. Caracterización de las soluciones encontradas. Demostración de los resultados. Presentación de ejemplos o simulaciones que ilustren la casuística del problema y verifiquen la idoneidad de las técnicas utilizadas. Visualización gráfica de los resultados que permitan una buena comprensión de los aspectos más significativos de las soluciones al problema.

   e. **Conclusiones**: Descripción y discusión de los resultados obtenidos anteriormente. Identificación de las fortalezas del trabajo y de las limitaciones y dificultades encontradas. Presentación de las conclusiones y de las posibles variantes del problema que pudieran ser analizadas en un futuro.

   f. **Bibliografía**: Se valorará una bibliografía completa, actualizada y bien contextualizada.

4. La presencia en la memoria de material publicado por autores entre los que no se encuentre el propio autor del TFM y cuya fuente no sea declarada será considerada desfavorablemente y puede conllevar el suspenso. Se deberá indicar explícitamente qué parte del contenido es original y de autoría propia y que elementos no lo son.

5. En el caso de que alguno de los objetivos del TFM sea el de comparar técnicas o resultados de otros autores, a modo de revisión bibliográfica, se deberán dar detalles y una caracterización del material objeto de estudio de forma que se demuestre un profundo conocimiento y dominio de las técnicas analizadas.

6. El TFM se podrá redactar y defender en inglés, euskera o castellano. En el caso de que el trabajo realizado para el TFM esté orientado a la realización de un doctorado, a una publicación científica, a un informe técnico o a la utilización comercial de los resultados, es recomendable utilizar el inglés como lengua vehicular.

7. La memoria del TFM se redactará en un procesador de textos científicos, preferiblemente LaTeX.

8. Se deberá cuidar el aspecto técnico, el sintáctico y el formato de la memoria, en especial los siguientes aspectos:

   a. Es recomendable utilizar un corrector ortográfico de textos y cuidar el aspecto global de la memoria en cuanto a la secuencia de graficas, tablas y texto.

   b. Todas las figuras y tablas deben estar identificadas con el número del capítulo y el de la figura o tabla en orden correlativo, seguido de la explicación del contenido (leyenda), de forma que se puedan entender todos los símbolos significativos que aparecen.

   c. Todos los caracteres que aparecen en una figura o tabla no deben tener un tamaño inferior a los caracteres del texto de 8 puntos.

   d. Todas las fórmulas deben ir numeradas en el extremo derecho de la página.

   e. Todos los elementos y símbolos utilizados en la formulación deben ser previamente definidos para guardar un orden lógico y facilitar la comprensión del documento.

9. La memoria del TFM se entregará en un documento en formato pdf al responsable del Máster de la Universidad en la que se ha realizado la matrícula, que es la misma donde se defenderá dicho TFM.

   > **Actualización (curso 26/27):** al depositar la memoria, enviar también una copia por correo al coordinador del Máster, Jorge Delgado (jorgedel@unizar.es), para que la reenvíe cuanto antes al tribunal.

# Plazos (curso 26/27)

Según el aviso del coordinador, para el TFM de segundo semestre:

- **Antes del 14 de febrero de 2027:** propuesta (Anexo I) y acuerdo de tutela (Anexo II), rellenos y firmados por los responsables.
- **Antes del 1 de marzo de 2027:** asignación y publicación final de los trabajos.
- **Depósito:** en DEPOSITA, 6 días lectivos antes del periodo de defensa (ver el protocolo más abajo), y con copia por correo al coordinador.

Si el director o los directores pertenecen a departamentos sin docencia en el máster, hace falta un ponente que sí sea de esos departamentos: un profesor del máster de la UZ relacionado con los directores o con el tema del TFM.

# Normativa

- [Texto Refundido del Reglamento de los TFG y TFM de la Universidad de Zaragoza](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/normativa_tfe.pdf): reglamento general de la UZ (Resolución de 17 de mayo de 2018). El artículo 5 (Dirección) fija quién puede dirigir: al menos un director o codirector de la plantilla docente o investigadora de la UZ (si no, hace falta un ponente de la UZ), como máximo tres codirectores incluido el ponente, y es necesario ser doctor para dirigir un TFM.
- [PRC-001: Procedimiento para la elaboración, evaluación y gestión de los TFE en la Facultad de Ciencias](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/prc_001gestion.tfe_.pdf): procedimiento de la Facultad de Ciencias para proponer, asignar, depositar y defender los TFG y TFM. Según el apartado 6.2, cada propuesta debe indicar los directores y, en su caso, el ponente, junto con su relación contractual con la UZ.
- [Anexo I: Impreso para la propuesta de trabajo fin de máster](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/anexo_i_master_rell.pdf): formulario de propuesta de TFM, con director, codirector y ponente (y si son doctores). Incluye la regla de que el personal investigador contratado para un proyecto solo puede participar como codirector.
- [Memoria justificativa del Máster](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/memoriamastermodmatinv.pdf): memoria del título aprobada por ANECA. Describe qué debe ser un TFM y permite que un profesional de la empresa o centro tecnológico colabore en la dirección, pero no dice quién puede dirigir.
- [Fechas y procedimiento sobre el TFM en la Facultad de Ciencias](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/protocolo_tfm_general.pdf): calendario resumido del TFM. Los directores presentan propuestas (Anexo I) antes del 15 de octubre y la oferta definitiva se publica antes del 1 de noviembre. El estudiante entrega el acuerdo de tutela (Anexo II) antes del 10 de noviembre (TFM anual) o del 14 de febrero (segundo semestre), y la asignación se publica antes del 15 de noviembre o del 1 de marzo. El depósito (Anexo III, vía DEPOSITA) y el informe del director (Anexo IV) se entregan 6 días lectivos antes del periodo de defensa. Es un documento informativo; manda el PRC-001.
- [Normativa de la Facultad de Ciencias sobre TFG y TFM (2014)](https://ciencias.unizar.es/sites/ciencias/files/users/fmlou/pdf/Asuntos_academicos/2014_normativafacultadtfgym.pdf): adaptación del reglamento general a la Facultad (acuerdo de Junta de 15 de diciembre de 2014).
- Índices de normativa: [página del máster](https://ciencias.unizar.es/master-en-modelizacion-e-investigacion-matematica-estadistica-y-computacion-2014-15) y [normativas de asuntos académicos](https://ciencias.unizar.es/normativas-asuntos-academicos).

# Licencia y derechos de autor

- El artículo 14 del reglamento de la UZ garantiza los derechos de autor «conforme a la legislación vigente». La autoría es del estudiante y ninguna norma impone una licencia para publicar el trabajo por otros medios.
- El artículo 13.4 y el PRC-001 (6.6) dicen que, si estudiante y director dan su conformidad, el trabajo pasa al repositorio abierto Zaguán. Al depositar en [DEPOSITA](https://deposita.unizar.es) se elige entre acceso restringido y acceso completo. Con acceso completo, el trabajo queda bajo **CC BY-NC-SA 4.0**.
- Si el TFM se hiciera con una empresa bajo acuerdo de confidencialidad, habría que respetarlo. No es nuestro caso.
- Este repositorio usa **CC BY-NC-SA 4.0** para el texto, la misma licencia que Zaguán, y **Apache 2.0** para el código Lean (ver [LICENSE](LICENSE)).

# Licencia

El texto está bajo [CC BY-NC-SA 4.0](LICENSES/CC-BY-NC-SA-4.0.txt) y el código bajo [Apache 2.0](LICENSES/Apache-2.0.txt). Los detalles están en [LICENSE](LICENSE).
