import { useState } from 'react'
import medicationsData from './data/medications.json'

function App() {
  const [searchTerm, setSearchTerm] = useState('')
  const [selectedMed, setSelectedMed] = useState(null)

  const rubyRed = '#7d2431'
  const darkTeal = '#005567'

  const handleSearch = (term) => {
    setSearchTerm(term)
    if (term.length < 2) {
      setSelectedMed(null)
      return
    }
    const found = medicationsData.find(med =>
      med.searchTerms.some(t => t.includes(term.toLowerCase()))
    )
    setSelectedMed(found || null)
  }

  const getTierColor = (tier) => {
    if (tier === 'MM1') return { bg: '#4ade80', text: '#166534' } // Bright green
    if (tier === 'MM3') return { bg: '#f87171', text: '#991b1b' } // Bright red
    return { bg: '#fbbf24', text: '#92400e' } // Bright yellow
  }

  const getTierInfo = (tier) => {
    if (tier === 'MM1') {
      return {
        title: 'Compatible with pregnancy',
        description: 'Available human data and/or long clinical use do not show a clear increase in risk when the drug is used in standard doses. Still requires normal clinical judgment, but this is your "generally okay when indicated" bucket.'
      }
    }
    if (tier === 'MM2') {
      return {
        title: 'Use with caution',
        description: 'Data are limited, mixed, or suggest possible risk. Use only if benefits clearly outweigh risks, consider alternatives, and consider specialist input depending on context.'
      }
    }
    if (tier === 'MM3') {
      return {
        title: 'Avoid / specialist only',
        description: 'There is known or strongly suspected fetal risk, or the drug has a high-risk mechanism (e.g. retinoid, mycophenolate, ribavirin). Avoid if at all possible; if used, it should be under MFM / relevant specialist oversight with explicit risk–benefit discussion.'
      }
    }
  }

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 py-4 sm:py-6 md:py-12">
        <div className="grid grid-cols-1 md:grid-cols-12 gap-6 md:gap-8">

          {/* Sidebar */}
          <aside className="md:col-span-3 space-y-4 md:space-y-6 lg:space-y-8">
            <div className="hidden md:block">
              <div className="bg-white rounded-xl p-3 border border-gray-200 text-center">
                <p className="text-xs font-semibold text-gray-400 tracking-widest mb-2">CREATED FOR</p>
                <img src="/alcea-logo.png" alt="ALCEA Logo" className="w-full h-auto mb-2" />
                <p className="text-xs font-medium text-gray-500">© RME 2025</p>
              </div>
            </div>
          </aside>

          {/* Main - wrapped in white container */}
          <main className="md:col-span-9">
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 sm:p-8 md:p-10 lg:p-12">
            <div className="mb-4 md:mb-6">
              <img src="/medimagiclogo1.png" alt="MedMAGIC" className="h-16 sm:h-20 md:h-24 lg:h-28 w-auto mb-3 sm:mb-4" />
              <p className="text-xs text-gray-500 border-b border-gray-300 pb-3 mb-4 md:hidden">Made for Alcea Surrogacy, © RME 2025</p>
              <p className="text-base sm:text-lg text-gray-600 hidden md:block">
                Search comprehensive pregnancy safety information for hundreds of medications.
              </p>
            </div>

            {/* Search Box */}
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 md:p-6 lg:p-8 mb-6 md:mb-8">
              <div className="flex items-center gap-3 mb-4 sm:mb-6">
                <div className="w-10 h-10 sm:w-12 sm:h-12 rounded-xl flex items-center justify-center flex-shrink-0" style={{ backgroundColor: rubyRed + '20' }}>
                  <svg className="w-5 h-5 sm:w-6 sm:h-6" style={{ color: rubyRed }} fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                  </svg>
                </div>
                <h2 className="text-xl sm:text-2xl font-semibold" style={{ color: rubyRed }}>Search Medication Database</h2>
              </div>

              <div className="mb-6">
                <label className="block text-sm font-medium mb-2" style={{ color: darkTeal }}>
                  Enter Generic or Brand Name
                </label>
                <input
                  type="text"
                  value={searchTerm}
                  onChange={(e) => handleSearch(e.target.value)}
                  placeholder="e.g., acetaminophen, Tylenol, ibuprofen"
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2"
                />
              </div>
            </div>

            {/* Results */}
            {selectedMed && (
              <div className="space-y-4">
                {/* Tier Definition Box */}
                <div className="flex items-start gap-3 p-4 rounded-lg border-l-4" style={{
                  backgroundColor: getTierColor(selectedMed.mmTier).bg + '20',
                  borderColor: getTierColor(selectedMed.mmTier).bg
                }}>
                  <span className="px-3 py-1 rounded-lg text-sm font-bold flex-shrink-0" style={{
                    backgroundColor: getTierColor(selectedMed.mmTier).bg,
                    color: getTierColor(selectedMed.mmTier).text
                  }}>
                    {selectedMed.mmTier}
                  </span>
                  <div>
                    <h3 className="text-base font-bold mb-1" style={{ color: getTierColor(selectedMed.mmTier).text }}>
                      {getTierInfo(selectedMed.mmTier).title}
                    </h3>
                    <p className="text-sm text-gray-700">
                      {getTierInfo(selectedMed.mmTier).description}
                    </p>
                  </div>
                </div>

                {/* Medication Details */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 sm:p-6 hover:shadow-md transition-shadow">
                  <div className="flex items-start justify-between gap-3 mb-3">
                    <div className="flex-1">
                      <h3 className="text-lg sm:text-xl font-semibold mb-1" style={{ color: darkTeal }}>
                        {selectedMed.genericName}
                      </h3>
                      <div className="flex items-center gap-2 flex-wrap">
                        <span
                          className="inline-block px-2 py-0.5 rounded-md text-xs font-semibold"
                          style={{ backgroundColor: getTierColor(selectedMed.mmTier).bg, color: getTierColor(selectedMed.mmTier).text }}
                        >
                          {selectedMed.mmTier}
                        </span>
                        <span
                          className="inline-block px-2 py-0.5 rounded-md text-xs font-semibold"
                          style={{ backgroundColor: darkTeal + '20', color: darkTeal }}
                        >
                          {selectedMed.pregnancyFlag}
                        </span>
                      </div>
                    </div>
                  </div>

                {selectedMed.brandNames.length > 0 && (
                  <p className="text-sm sm:text-base text-gray-600 mb-3 sm:mb-4">
                    <strong>Brand names:</strong> {selectedMed.brandNames.join(', ')}
                  </p>
                )}

                <p className="text-sm sm:text-base text-gray-600 mb-3 sm:mb-4">
                  <strong>Drug class:</strong> {selectedMed.drugClass}
                </p>

                <p className="text-sm sm:text-base text-gray-700 mb-3 sm:mb-4">
                  {selectedMed.notes}
                </p>

                <div className="text-xs sm:text-sm text-gray-500 italic">
                  {selectedMed.evidenceLevel}
                </div>
              </div>
              </div>
            )}

            {!selectedMed && searchTerm.length >= 2 && (
              <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 text-center">
                <p className="text-gray-500">No medication found. Try another search term.</p>
              </div>
            )}

            {!searchTerm && (
              <div className="space-y-4">
                <div className="flex items-start gap-3 p-4 bg-green-50 rounded-lg border-l-4 border-green-500">
                  <span className="px-3 py-1 rounded-lg text-sm font-bold flex-shrink-0" style={{ backgroundColor: '#4ade80', color: '#166534' }}>
                    MM1
                  </span>
                  <div>
                    <h3 className="text-base font-bold mb-1" style={{ color: '#166534' }}>Compatible with pregnancy</h3>
                    <p className="text-sm text-gray-700">Available human data and/or long clinical use do not show a clear increase in risk when the drug is used in standard doses. Still requires normal clinical judgment, but this is your "generally okay when indicated" bucket.</p>
                  </div>
                </div>

                <div className="flex items-start gap-3 p-4 bg-yellow-50 rounded-lg border-l-4 border-yellow-500">
                  <span className="px-3 py-1 rounded-lg text-sm font-bold flex-shrink-0" style={{ backgroundColor: '#fbbf24', color: '#92400e' }}>
                    MM2
                  </span>
                  <div>
                    <h3 className="text-base font-bold mb-1" style={{ color: '#92400e' }}>Use with caution</h3>
                    <p className="text-sm text-gray-700">Data are limited, mixed, or suggest possible risk. Use only if benefits clearly outweigh risks, consider alternatives, and consider specialist input depending on context.</p>
                  </div>
                </div>

                <div className="flex items-start gap-3 p-4 bg-red-50 rounded-lg border-l-4 border-red-500">
                  <span className="px-3 py-1 rounded-lg text-sm font-bold flex-shrink-0" style={{ backgroundColor: '#f87171', color: '#991b1b' }}>
                    MM3
                  </span>
                  <div>
                    <h3 className="text-base font-bold mb-1" style={{ color: '#991b1b' }}>Avoid / specialist only</h3>
                    <p className="text-sm text-gray-700">There is known or strongly suspected fetal risk, or the drug has a high-risk mechanism (e.g. retinoid, mycophenolate, ribavirin). Avoid if at all possible; if used, it should be under MFM / relevant specialist oversight with explicit risk–benefit discussion.</p>
                  </div>
                </div>
              </div>
            )}
            </div>
          </main>
        </div>
      </div>
    </div>
  )
}

export default App
