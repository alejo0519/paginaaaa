import React from 'react';
import './css/App.css'; 

export default function Inicio() {
  return (
   <div className="inicio-container">
      <h1>Bienvenido a Huellitas Felices</h1>
      <p>Tu veterinaria de confianza para el cuidado y bienestar de tus mascotas.</p>

      <div className="servicios-destacados">
        <h2>Servicios Destacados</h2>
        <ul>
          <li> PEDIDOS</li>
          <li>REGISTRO</li>
          <li> SERVICIOS</li>
          <li> SOBRE NOSOTROS</li>
          <li> AGENDAR CITA</li>
        </ul>
      </div>
    </div> 
  
  )
}