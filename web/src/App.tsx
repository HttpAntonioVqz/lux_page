import React from 'react'
import MapView from './MapView'
import ErrorBoundary from './ErrorBoundary'

export default function App() {
  return (
    <div style={{ display: 'flex', height: '100vh' }}>
      <div style={{ width: '360px', padding: '16px', boxSizing: 'border-box' }}>
        <h2>LuxChile - Ruteo</h2>
        <p>Planifica rutas optimizadas y visualízalas en el mapa.</p>
        <p>Permite Autocomplete (Places API), muestra distancia y duración.</p>
      </div>
      <div style={{ flex: 1 }}>
        <ErrorBoundary>
          <MapView />
        </ErrorBoundary>
      </div>
    </div>
  )
}
