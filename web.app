from flask import Flask
import random

app = Flask(__name__)

datos_peliculas = [
        'El 22 de marzo de 1895, los hermanos Lumière proyectaron la primera película.',
        'La película experimental más larga de la historia, Logistics (2012), dura 35 días y 17 horas (857 horas o 51 420 minutos).',
        'La película más corta de la historia dura 10 segundos, The Man(dirigida por Sathar Adhoor)',
        'Walt Disney ganó 22 premios Óscar en competencia, un récord que sigue en pie.',
        'Parásitos (2019) fue la primera película de habla no inglesa en ganar el Óscar a Mejor Película.',
        'La estatuilla del Óscar mide unos 34 cm y pesa alrededor de 3,8 kg.'
]

@app.route("/")
def home():
    return """<h1>Hola, mira un dato random de películas!!!</h1>
            <a href="/random_fact">¡Ver un dato aleatorio!</a>
"""



@app.route("/random_fact")
def datos_random():
    return f"""<p>{random.choice(datos_peliculas)}</p>
                <a href="/"Volver</a>
"""

if __name__ == "__main__":
    app.run(debug=True)
