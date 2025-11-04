// Cookie Notice Management
document.addEventListener('DOMContentLoaded', function() {
    // Check if user has already made a choice
    if (!getCookie('cookie_consent')) {
        showCookieNotice();
    }
});

function showCookieNotice() {
    const notice = document.getElementById('cookie-notice');
    if (notice) {
        notice.style.display = 'block';
        // Add animation
        setTimeout(() => {
            notice.classList.add('show');
        }, 100);
    }
}

function hideCookieNotice() {
    const notice = document.getElementById('cookie-notice');
    if (notice) {
        notice.classList.remove('show');
        setTimeout(() => {
            notice.style.display = 'none';
        }, 300);
    }
}

function acceptAllCookies() {
    setCookie('cookie_consent', 'all', 365);
    setCookie('analytics_cookies', 'true', 365);
    setCookie('functional_cookies', 'true', 365);
    hideCookieNotice();
    
    // Log the consent for audit purposes
    logCookieConsent('all');
}

function acceptEssentialCookies() {
    setCookie('cookie_consent', 'essential', 365);
    setCookie('analytics_cookies', 'false', 365);
    setCookie('functional_cookies', 'false', 365);
    hideCookieNotice();
    
    // Close modal if open
    const modal = bootstrap.Modal.getInstance(document.getElementById('cookieConfigModal'));
    if (modal) {
        modal.hide();
    }
    
    // Log the consent for audit purposes
    logCookieConsent('essential');
}

function configureCookies() {
    const modal = new bootstrap.Modal(document.getElementById('cookieConfigModal'));
    modal.show();
}

function saveCustomCookiePreferences() {
    const analyticsEnabled = document.getElementById('analyticsSwitch').checked;
    const functionalEnabled = document.getElementById('functionalSwitch').checked;
    
    setCookie('cookie_consent', 'custom', 365);
    setCookie('analytics_cookies', analyticsEnabled ? 'true' : 'false', 365);
    setCookie('functional_cookies', functionalEnabled ? 'true' : 'false', 365);
    
    hideCookieNotice();
    
    // Close modal
    const modal = bootstrap.Modal.getInstance(document.getElementById('cookieConfigModal'));
    if (modal) {
        modal.hide();
    }
    
    // Log the consent for audit purposes
    const consentType = analyticsEnabled && functionalEnabled ? 'all' : 
                       !analyticsEnabled && !functionalEnabled ? 'essential' : 'custom';
    logCookieConsent(consentType);
}

function setCookie(name, value, days) {
    const expires = new Date();
    expires.setTime(expires.getTime() + (days * 24 * 60 * 60 * 1000));
    document.cookie = name + '=' + value + ';expires=' + expires.toUTCString() + ';path=/;SameSite=Lax';
}

function getCookie(name) {
    const nameEQ = name + "=";
    const ca = document.cookie.split(';');
    for (let i = 0; i < ca.length; i++) {
        let c = ca[i];
        while (c.charAt(0) === ' ') c = c.substring(1, c.length);
        if (c.indexOf(nameEQ) === 0) return c.substring(nameEQ.length, c.length);
    }
    return null;
}

function logCookieConsent(consentType) {
    // Send consent information to server for audit logging
    fetch('/api/log-cookie-consent', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
        },
        body: JSON.stringify({
            consent_type: consentType,
            timestamp: new Date().toISOString(),
            user_agent: navigator.userAgent,
            ip_address: null // Will be captured server-side
        })
    }).catch(error => {
        console.log('Cookie consent logging failed:', error);
    });
}

// Function to check if specific cookie type is allowed
function isCookieAllowed(type) {
    const consent = getCookie('cookie_consent');
    if (!consent || consent === 'essential') {
        return type === 'essential';
    }
    if (consent === 'all') {
        return true;
    }
    if (consent === 'custom') {
        switch (type) {
            case 'essential':
                return true;
            case 'analytics':
                return getCookie('analytics_cookies') === 'true';
            case 'functional':
                return getCookie('functional_cookies') === 'true';
            default:
                return false;
        }
    }
    return false;
}

// Export functions for use in other scripts
window.isCookieAllowed = isCookieAllowed;
window.acceptAllCookies = acceptAllCookies;
window.acceptEssentialCookies = acceptEssentialCookies;
window.configureCookies = configureCookies;
window.saveCustomCookiePreferences = saveCustomCookiePreferences;