/* ========================================
   Business Management System - Form Validation
   ======================================== */

/**
 * Form validation handler
 */
class FormValidator {
    constructor(formId) {
        this.form = document.getElementById(formId);
        this.errors = {};
        if (this.form) {
            this.form.addEventListener('submit', (e) => this.validateOnSubmit(e));
        }
    }

    /**
     * Validate form on submit
     */
    validateOnSubmit(e) {
        this.errors = {};
        const isValid = this.validateAllFields();

        if (!isValid) {
            e.preventDefault();
            this.displayErrors();
            return false;
        }
        return true;
    }

    /**
     * Validate all form fields
     */
    validateAllFields() {
        const inputs = this.form.querySelectorAll('input, textarea, select');
        let isValid = true;

        inputs.forEach(input => {
            if (!this.validateField(input)) {
                isValid = false;
            }
        });

        return isValid;
    }

    /**
     * Validate individual field
     */
    validateField(field) {
        const value = field.value.trim();
        const fieldName = field.name || field.id;
        const errorContainer = field.parentElement;

        // Clear previous error message
        const previousError = errorContainer.querySelector('.error-message');
        if (previousError) {
            previousError.remove();
        }

        // Remove error styling
        field.classList.remove('is-invalid');

        // Required field validation
        if (field.hasAttribute('required') && !value) {
            this.errors[fieldName] = `${this.getFieldLabel(field)} is required`;
            field.classList.add('is-invalid');
            return false;
        }

        // Email validation
        if (field.type === 'email' && value && !isValidEmail(value)) {
            this.errors[fieldName] = 'Please enter a valid email address';
            field.classList.add('is-invalid');
            return false;
        }

        // Phone validation
        if (field.getAttribute('data-type') === 'phone' && value && !isValidPhone(value)) {
            this.errors[fieldName] = 'Please enter a valid phone number';
            field.classList.add('is-invalid');
            return false;
        }

        // Min length validation
        const minLength = field.getAttribute('minlength');
        if (minLength && value && value.length < minLength) {
            this.errors[fieldName] = `${this.getFieldLabel(field)} must be at least ${minLength} characters`;
            field.classList.add('is-invalid');
            return false;
        }

        // Max length validation
        const maxLength = field.getAttribute('maxlength');
        if (maxLength && value && value.length > maxLength) {
            this.errors[fieldName] = `${this.getFieldLabel(field)} cannot exceed ${maxLength} characters`;
            field.classList.add('is-invalid');
            return false;
        }

        // Number validation
        if (field.type === 'number' && value) {
            const min = field.getAttribute('min');
            const max = field.getAttribute('max');
            const numValue = parseFloat(value);

            if (min && numValue < parseFloat(min)) {
                this.errors[fieldName] = `${this.getFieldLabel(field)} must be at least ${min}`;
                field.classList.add('is-invalid');
                return false;
            }

            if (max && numValue > parseFloat(max)) {
                this.errors[fieldName] = `${this.getFieldLabel(field)} cannot exceed ${max}`;
                field.classList.add('is-invalid');
                return false;
            }
        }

        // Custom validation
        if (field.hasAttribute('data-validate')) {
            const validationType = field.getAttribute('data-validate');
            if (!this.customValidation(value, validationType)) {
                this.errors[fieldName] = field.getAttribute('data-error-message') || 'Invalid format';
                field.classList.add('is-invalid');
                return false;
            }
        }

        return true;
    }

    /**
     * Custom validation types
     */
    customValidation(value, type) {
        if (!value) return true;

        switch (type) {
            case 'username':
                return /^[a-zA-Z0-9_]{3,20}$/.test(value);
            case 'password':
                return /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d@$!%*?&]{8,}$/.test(value);
            case 'url':
                try {
                    new URL(value);
                    return true;
                } catch {
                    return false;
                }
            default:
                return true;
        }
    }

    /**
     * Get user-friendly field label
     */
    getFieldLabel(field) {
        const label = document.querySelector(`label[for="${field.id}"]`);
        if (label) {
            return label.textContent.replace('*', '').trim();
        }
        return field.name || 'Field';
    }

    /**
     * Display error messages
     */
    displayErrors() {
        Object.keys(this.errors).forEach(fieldName => {
            const field = this.form.querySelector(`[name="${fieldName}"], #${fieldName}`);
            if (field) {
                const errorContainer = field.parentElement;
                const errorDiv = document.createElement('div');
                errorDiv.className = 'error-message';
                errorDiv.textContent = this.errors[fieldName];
                errorContainer.appendChild(errorDiv);
                field.classList.add('is-invalid');
            }
        });
        showToast('Please fix the errors below', 'error');
    }

    /**
     * Clear all errors
     */
    clearErrors() {
        this.errors = {};
        const errorMessages = this.form.querySelectorAll('.error-message');
        errorMessages.forEach(msg => msg.remove());
        const invalidFields = this.form.querySelectorAll('.is-invalid');
        invalidFields.forEach(field => field.classList.remove('is-invalid'));
    }
}

/**
 * Initialize form validators
 */
function initializeFormValidators() {
    const forms = document.querySelectorAll('[data-validate="true"]');
    forms.forEach(form => {
        new FormValidator(form.id);
    });
}

/**
 * Real-time field validation
 */
function attachFieldValidation(fieldId) {
    const field = document.getElementById(fieldId);
    if (!field) return;

    field.addEventListener('blur', function () {
        const validator = new FormValidator(this.form.id);
        validator.validateField(this);
    });

    field.addEventListener('input', function () {
        // Clear error message on input
        const errorContainer = this.parentElement;
        const previousError = errorContainer.querySelector('.error-message');
        if (previousError) {
            previousError.remove();
        }
        this.classList.remove('is-invalid');
    });
}

/**
 * Validate matching fields (e.g., password confirmation)
 */
function validateMatchingFields(field1Id, field2Id) {
    const field1 = document.getElementById(field1Id);
    const field2 = document.getElementById(field2Id);

    if (!field1 || !field2) return true;

    return field1.value === field2.value;
}

/**
 * Add custom validation rule
 */
function addCustomRule(fieldId, validationFn, errorMessage) {
    const field = document.getElementById(fieldId);
    if (!field) return;

    field.addEventListener('blur', function () {
        if (!validationFn(this.value)) {
            const errorContainer = this.parentElement;
            const errorDiv = document.createElement('div');
            errorDiv.className = 'error-message';
            errorDiv.textContent = errorMessage;
            errorContainer.appendChild(errorDiv);
            this.classList.add('is-invalid');
        }
    });
}

// Initialize validators on document ready
document.addEventListener('DOMContentLoaded', function () {
    initializeFormValidators();
});
