# Adivina el Número - Prueba Técnica Flutter

Este proyecto presenta el desarrollo de una versión interactiva del juego "Adivina el número". La premisa servirá como base para implementar un manejo de estados sólido, validaciones estrictas y la construcción de una interfaz dinámica.

## Vista previa

<p align="center">
  <img src="screenshots/demo.gif" alt="Demo de Adivina el Número" width="280" />
</p>

## Sobre el proyecto

El objetivo central de la aplicación será desafiar al usuario a descubrir un número secreto generado aleatoriamente. Para lograrlo, el juego proporcionará retroalimentación visual continua ("mayor que" o "menor que") que ayudará a deducir la respuesta antes de agotar los intentos.

Además, el juego permite cambiar la dificultad, lo que presentará para el usuario un mayor desafío. Si se selecciona un nuevo nivel a mitad de una partida, el juego se reinicia de manera automática: ajustará el rango numérico y reiniciará los contadores, manteniendo la interfaz limpia y lista para el nuevo reto.


## Niveles de dificultad

El juego adaptará los rangos y la cantidad de intentos permitidos de la siguiente manera:

| Nivel | Rango del número secreto | Intentos permitidos |
| --- | --- | --- |
| **Fácil** | 1 al 10 | 5 |
| **Normal** | 1 al 20 | 8 |
| **Difícil** | 1 al 100 | 15 |
| **Extremo** | 1 al 1000 | 25 |
