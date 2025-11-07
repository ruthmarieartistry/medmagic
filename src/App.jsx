import { useState } from 'react'
import './App.css'
import medicationsData from './data/medications.json'

function App() {
  const [searchTerm, setSearchTerm] = useState('')
  const [selectedMedication, setSelectedMedication] = useState(null)
  const [searchResults, setSearchResults] = useState([])

  const handleSearch = (term) => {
    setSearchTerm(term)

    if (term.trim() === '') {
      setSearchResults([])
      return
    }

    const results = medicationsData.filter(med =>
      med.name.toLowerCase().includes(term.toLowerCase()) ||
      (med.alternativeNames && med.alternativeNames.some(alt =>
        alt.toLowerCase().includes(term.toLowerCase())
      ))
    )

    setSearchResults(results)
  }

  const selectMedication = (medication) => {
    setSelectedMedication(medication)
    setSearchTerm(medication.name)
    setSearchResults([])
  }

  const clearSearch = () => {
    setSearchTerm('')
    setSelectedMedication(null)
    setSearchResults([])
  }

  const getCategoryStyle = (category) => {
    const styles = {
      'PREFERRED': { bg: '#d4edda', color: '#155724', label: 'Preferred During Pregnancy' },
      'GENERALLY_SAFE': { bg: '#d1ecf1', color: '#0c5460', label: 'Generally Safe' },
      'USE_WITH_CAUTION': { bg: '#fff3cd', color: '#856404', label: 'Use With Caution' },
      'AVOID': { bg: '#f8d7da', color: '#721c24', label: 'Avoid During Pregnancy' },
      'CONTRAINDICATED': { bg: '#f8d7da', color: '#721c24', label: 'Contraindicated' }
    }
    return styles[category] || styles['USE_WITH_CAUTION']
  }

  return (
    <div className="app-container">
      <header className="app-header">
        <img src="/medsafe-logo.png" alt="MedSafe" className="header-logo" />
        <h1 className="app-title">MedSafe</h1>
        <p className="app-subtitle">Medication Safety During Pregnancy</p>
      </header>

      <main className="main-content">
        <div className="search-container">
          <div className="search-box">
            <input
              type="text"
              placeholder="Search for a medication (e.g., Tylenol, ibuprofen, aspirin)..."
              value={searchTerm}
              onChange={(e) => handleSearch(e.target.value)}
              className="search-input"
            />
            {searchTerm && (
              <button onClick={clearSearch} className="clear-button">
                Clear
              </button>
            )}
          </div>

          {searchResults.length > 0 && (
            <div className="search-results">
              {searchResults.map((med, index) => (
                <div
                  key={index}
                  className="search-result-item"
                  onClick={() => selectMedication(med)}
                >
                  <strong>{med.name}</strong>
                  {med.alternativeNames && (
                    <span className="alt-names"> ({med.alternativeNames.join(', ')})</span>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>

        {selectedMedication && (
          <div className="medication-details">
            <div className="medication-header">
              <h2>{selectedMedication.name}</h2>
              {selectedMedication.alternativeNames && (
                <p className="alternative-names">
                  Also known as: {selectedMedication.alternativeNames.join(', ')}
                </p>
              )}
              <div
                className="category-badge"
                style={{
                  backgroundColor: getCategoryStyle(selectedMedication.pregnancyCategory).bg,
                  color: getCategoryStyle(selectedMedication.pregnancyCategory).color
                }}
              >
                {getCategoryStyle(selectedMedication.pregnancyCategory).label}
              </div>
            </div>

            <div className="detail-section">
              <h3>Pregnancy Safety</h3>
              <p>{selectedMedication.pregnancySafety}</p>
            </div>

            {selectedMedication.birthDefectsRisk && (
              <div className="detail-section">
                <h3>Birth Defects Risk</h3>
                <p>{selectedMedication.birthDefectsRisk}</p>
              </div>
            )}

            {selectedMedication.breastfeedingSafety && (
              <div className="detail-section">
                <h3>Breastfeeding Safety</h3>
                <p>{selectedMedication.breastfeedingSafety}</p>
              </div>
            )}

            {selectedMedication.warnings && selectedMedication.warnings.length > 0 && (
              <div className="detail-section warnings-section">
                <h3>Important Warnings</h3>
                <ul>
                  {selectedMedication.warnings.map((warning, index) => (
                    <li key={index}>{warning}</li>
                  ))}
                </ul>
              </div>
            )}

            {selectedMedication.alternatives && selectedMedication.alternatives.length > 0 && (
              <div className="detail-section">
                <h3>Alternative Options</h3>
                <ul>
                  {selectedMedication.alternatives.map((alt, index) => (
                    <li key={index}>{alt}</li>
                  ))}
                </ul>
              </div>
            )}

            <div className="detail-section source-section">
              <h3>Source</h3>
              <p>
                <a href={selectedMedication.sourceUrl} target="_blank" rel="noopener noreferrer">
                  MotherToBaby Fact Sheet - {selectedMedication.name}
                </a>
              </p>
            </div>

            <div className="disclaimer">
              <strong>Disclaimer:</strong> This information is for educational purposes only and should not replace medical advice.
              Always consult with your healthcare provider before starting, stopping, or changing any medication during pregnancy.
            </div>
          </div>
        )}

        {!selectedMedication && searchTerm === '' && (
          <div className="welcome-message">
            <h2>Welcome to MedSafe</h2>
            <p>Search for any medication to view its safety information during pregnancy and breastfeeding.</p>
            <div className="info-box">
              <h3>About This Tool</h3>
              <p>
                MedSafe provides evidence-based medication safety information for pregnant and breastfeeding individuals.
                All information is sourced from MotherToBaby, a trusted resource from the Organization of Teratology
                Information Specialists (OTIS).
              </p>
              <h3>Popular Searches</h3>
              <div className="popular-medications">
                {medicationsData.slice(0, 6).map((med, index) => (
                  <button
                    key={index}
                    className="popular-med-button"
                    onClick={() => selectMedication(med)}
                  >
                    {med.name.split(' ')[0]}
                  </button>
                ))}
              </div>
            </div>
          </div>
        )}
      </main>

      <footer className="app-footer">
        <p>Powered by <a href="https://mothertobaby.org" target="_blank" rel="noopener noreferrer">MotherToBaby</a></p>
        <p className="footer-disclaimer">
          This tool is for informational purposes only. Always consult your healthcare provider.
        </p>
      </footer>
    </div>
  )
}

export default App
