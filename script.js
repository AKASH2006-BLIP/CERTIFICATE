document.addEventListener('DOMContentLoaded', () => {
    // Hide the result div when the page loads
    document.getElementById('verification-result').style.display = 'none';
});

// Page navigation functions
function showMainPage() {
    document.getElementById('main-page').style.display = 'block';
    document.getElementById('admin-page').style.display = 'none';
    document.title = 'Certificate Validator - Government of Jharkhand';
}

function showAdminLogin() {
    document.getElementById('main-page').style.display = 'none';
    document.getElementById('admin-page').style.display = 'block';
    document.title = 'Admin Login - Government of Jharkhand';
}

async function handleFileChange(event) {
    const file = event.target.files[0];
    const resultDiv = document.getElementById('verification-result');
    
    if (!file) {
        resultDiv.innerHTML = 'Please select a file to upload.';
        resultDiv.className = 'error';
        resultDiv.style.display = 'block';
        return;
    }

    resultDiv.innerHTML = 'Verifying certificate...';
    resultDiv.className = '';
    resultDiv.style.display = 'block';

    const formData = new FormData();
    formData.append('file', file);

    try {
        // Use relative URL to connect to your backend
        const response = await fetch('/api/verify', {
            method: 'POST',
            body: formData
        });
        
        const data = await response.json();
        
        if (response.status === 200) {
            if (data.status === 'Authentic') {
                resultDiv.innerHTML = `
                    <strong>✅ ${data.status}</strong><br>
                    ${data.message}
                    ${data.details ? `<br><br><strong>Certificate Details:</strong><br>
                    Student: ${data.details.student_name}<br>
                    Roll Number: ${data.details.roll_number}<br>
                    Institution: ${data.details.institution_id}<br>
                    Degree: ${data.details.degree}<br>
                    Year: ${data.details.examination_year}` : ''}
                `;
                resultDiv.className = 'success';
            } else if (data.status === 'Forged') {
                resultDiv.innerHTML = `
                    <strong>⚠️ ${data.status}</strong><br>
                    ${data.message}
                `;
                resultDiv.className = 'error';
            } else {
                resultDiv.innerHTML = `
                    <strong>❌ ${data.status}</strong><br>
                    ${data.message}
                `;
                resultDiv.className = 'error';
            }
        } else {
            resultDiv.innerHTML = `<strong>Error:</strong> ${data.message}`;
            resultDiv.className = 'error';
        }
    } catch (error) {
        console.error('Network or server error:', error);
        resultDiv.innerHTML = `
            <strong>Error:</strong><br>
            Failed to verify certificate. Please try again.<br>
            <small>Make sure your backend is running and accessible.</small>
        `;
        resultDiv.className = 'error';
    }
}

function showHowItWorks() {
    alert(`How Certificate Validation Works:

1. Upload Certificate: Upload your academic certificate image
2. OCR Processing: Our AI extracts text from the certificate
3. Database Lookup: We search our secure database for matching records
4. Hash Verification: We verify the certificate hasn't been tampered with
5. Result: You get instant verification of authenticity

This system uses blockchain technology and AI to ensure secure, trustworthy verification of academic credentials.`);
}