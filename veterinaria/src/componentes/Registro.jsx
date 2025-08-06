import React from "react"

function Registro () {React
    return (
        <div classname="contenido">
            <h1> registro de mascota</h1>
            <form>
                <input type="text" placeholder="nombre de la mascota" required />
                <input type="text" placeholder="tipo (perro,gato...)" required />
                <input type="number" placeholder="Edad" required />
                <button type="submit"> Registrar </button>
            </form>
        </div>
    )
}
export default Registro