import AgendarCita from './AgendarCita';
import SobreNosotros from './SobreNosotros';
import Registro from './Registro';
import Pedidos from './Pedidos';
import Inicio from './Inicio';
import Servicios from './Servicios';
import {Routes,Route, BrowserRouter} from 'react-router-dom'

function App() {
    return (
      <BrowserRouter>
          <Routes>
          <Route path="/agendar" element={<AgendarCita />} />
          <Route path="/registro" element={<Registro />} />
          <Route path="/nosotros" element={<SobreNosotros />} />
          <Route path="/pedidos" element={<Pedidos />} />
          <Route path="/servicios" element={<Servicios />} />
          <Route path='/' element={<Inicio/>}/>
        </Routes>
    </BrowserRouter>
  )
}

export default App