import React from "react"
import './css/App.css'; 
function AgendarCita() {React
    return (
      <div className="contenido">
        <h1>Agendar Cita</h1>
        <form>
          <input type="text" placeholder="Nombre de la mascota" required />
          <input type="date" required />
          <input type="time" required />
          <button type="submit">Agendar</button>
        </form>
      </div>
    )
  }
  
  export default AgendarCita